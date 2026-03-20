// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";

contract EblNotify is Initializable {

    struct EnterpriseInfo {
        string id;        // 链上唯一 id，企业信息文件 id
        bytes32 originHash; // 企业信息文件原文 hash 值
        uint256 createdAt;  // 创建时间
        address enterpriseAddress;    // 企业链上地址
        string did;        // 企业did
        address sender;
    }

    struct FileInfo {
        string id;        // 链上唯一 id，企业信息文件 id
        bytes32 originHash; // 企业信息文件原文 hash 值
        uint256 createdAt;  // 创建时间
        uint64 msgType;        // 文件消息通知类型
        address sender;
    }

    struct CallBackInfo {
        string id;        // 链上唯一 id，企业信息文件 id
        bytes32 originHash; // 企业信息文件原文 hash 值
        uint256 code;  // 错误码
        string errorMsg;        // 错误信息
        address sender;
    }

    // Storage
    address owner;
    mapping(string => EnterpriseInfo) private enterpriseInfos;
    mapping(string => FileInfo) private fileInfos;
    mapping(string => CallBackInfo) private callBackInfos;

    event EnterpriseNotifiedEvent(EnterpriseInfo enterpriseInfo, bool needCrossChain);
    event FileNotifiedEvent(FileInfo fileInfo, bool needCrossChain);
    event CallbackEvent(CallBackInfo callbackInfo);

    function initialize() initializer public {
        owner=msg.sender;
    }

    function NotifyEnterpriseInfo(string memory id,bytes32 originHash,uint256 createdAt,address enterpriseAddress,string memory did,bool needCrossChain) public {
        EnterpriseInfo memory enterpriseInfo;
        enterpriseInfo.id=id;
        enterpriseInfo.originHash=originHash;
        enterpriseInfo.createdAt=createdAt;
        enterpriseInfo.enterpriseAddress=enterpriseAddress;
        enterpriseInfo.did=did;
        enterpriseInfo.sender=msg.sender;
        enterpriseInfos[enterpriseInfo.id]=enterpriseInfo;
        emit EnterpriseNotifiedEvent(enterpriseInfo, needCrossChain);
    }

    function NotifyFileInfo(string memory id,bytes32 originHash,uint256 createdAt,uint64 msgType, bool needCrossChain) public{
        FileInfo memory fileInfo;
        fileInfo.id=id;
        fileInfo.originHash=originHash;
        fileInfo.createdAt=createdAt;
        fileInfo.msgType=msgType;
        fileInfo.sender=msg.sender;
        fileInfos[fileInfo.id]=fileInfo;
        emit FileNotifiedEvent(fileInfo, needCrossChain);
    }

    function Callback(string memory id,bytes32 originHash,uint256 code,string memory errorMsg) public{
        CallBackInfo memory callBackInfo;
        callBackInfo.id=id;
        callBackInfo.originHash=originHash;
        callBackInfo.code=code;
        callBackInfo.errorMsg=errorMsg;
        callBackInfo.sender=msg.sender;
        callBackInfos[callBackInfo.id]=callBackInfo;
        emit CallbackEvent(callBackInfo);
    }
}