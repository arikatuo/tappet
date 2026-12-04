# 拍拍桌宠（TapPet）

Windows 10 / 11 轻量级桌面互动宠物，支持 **1:1 真实键盘逐键同步、迷你鼠标联动、多角色换肤、自带语音包导入、听歌摇摆、健康提醒与下班烟花**。

## 一句话 AI 自动安装（豆包工作版 / WorkBuddy / AI 助手）

直接把下面这句话发给你的 AI 助手即可自动下载、安装并打开：

> 帮我安装 github 的 `arikatuo/tappet` 并打开

### 命令行一键安装（Windows PowerShell）

```powershell
irm https://raw.githubusercontent.com/arikatuo/tappet/main/install.ps1 | iex
```

## 内置角色

- **键盘黑猫** — 经典圆滚滚黑猫 + 亮黄绿大眼
- **中分小鸡** — Q 版圆滚滚中分小鸡 + 铁山靠 + 专属语音
- **海绵宝宝** — 经典黄海绵 + 条纹袜黑皮鞋
- **齐天大圣** — 国风 Q 版美猴王 + 雉鸡翎 + 如意金箍棒
- **海洋打工鱼** — 原创打工人河豚

## 自定义角色包与语音包（`.petpack` / `.zip`）

支持直接将 `.petpack` 或 `.zip` 拖到桌宠身上换装，在 `manifest.json` 中配置可选 `sounds` 字段即可一并导入专属语音（支持 `.wav` / `.mp3`）：

```json
{
  "sounds": {
    "key": "sounds/key.mp3",
    "keyBig": "sounds/key_big.wav",
    "stretch": "sounds/stretch.mp3",
    "poke": "sounds/poke.wav",
    "pet": "sounds/pet.wav",
    "feed": "sounds/feed.wav"
  }
}
```

## 联系与反馈

- 定制皮肤 / 语音包、Bug 反馈、功能建议：`3869675431@qq.com`
