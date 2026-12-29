# AuraRoom（流光书房）—— HarmonyOS 7 沉浸光感示例

一个单模块 Stage 模型工程：用 ArkUI 的 `linearGradient`、`radialGradient`、`blur` 和 `Stack` 叠出“主光晕 / 灯芯 / 桌面反射”三层夜读角场景，支持晨雾、暮金、霓虹、深海四种光源，亮度与色温滑杆，以及一段 5.8 秒周期的呼吸节律。

## 目录

```text
.
├── AuraRoom/                         # 可运行工程
│   ├── AppScope/app.json5           # bundleName: com.example.auraroom
│   ├── entry/src/main/ets
│   │   ├── entryability/EntryAbility.ets
│   │   └── pages/Index.ets          # 全部界面、状态与光源配置
│   └── entry/src/main/module.json5
├── article.md                        # 技术文章
└── screenshots/                      # 两张带模拟器边框的运行截图
```

## 运行

环境：DevEco Studio（API 20 / HarmonyOS 7），已启动的 Mate 70 Pro 模拟器（`hdc list targets` 能看到 `127.0.0.1:5555`）。

```powershell
$env:DEVECO_SDK_HOME = "D:\Program Files\Huawei\DevEco Studio\sdk"
$env:NODE_HOME = "D:\Program Files\nodejs"
$env:JAVA_HOME = "D:\Program Files\Huawei\DevEco Studio\jbr"
$env:Path = "$env:NODE_HOME;$env:JAVA_HOME\bin;$env:Path"

Set-Location AuraRoom
& "D:\Program Files\Huawei\DevEco Studio\tools\hvigor\bin\hvigorw.bat" assembleHap --no-daemon

$hdc = "D:\Program Files\Huawei\DevEco Studio\sdk\default\openharmony\toolchains\hdc.exe"
& $hdc -t 127.0.0.1:5555 install -r "entry\build\default\outputs\default\entry-default-unsigned.hap"
& $hdc -t 127.0.0.1:5555 shell aa start -a EntryAbility -b com.example.auraroom
```

未配置签名，产物为 unsigned HAP，模拟器可直接安装；真机需按 DevEco Studio 自动签名流程配置签名。

## 交互

- 顶部场景显示当前光源、亮度与色温；顶部标注“呼吸中/静态光”随节律开关变化。
- 四枚光源按钮：晨雾（5600K）、暮金（3200K）、霓虹（4300K）、深海（4800K）。
- 亮度滑杆 30–100，色温滑杆 2700–6500K；拖动后读数即时刷新。
- 点“呼吸已开启”可暂停/恢复节律；点“记下这束光”累计读数次数并在下方显示最近一次配方。
- 页面滚动到下方可查看“光感解剖”三层说明与“当前光感配方”。

## 说明

- 只使用应用默认能力，无额外权限，不联网，不写数据库。
- 固定深色模式，因为光晕透明度按深色背景调校。
- 文案、配色与光感布局均为示例内原创内容。