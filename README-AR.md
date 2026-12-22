# waleed-veeam-mcps

**اللغة:** [English](README.md) | العربية

صورة Docker واحدة تحمل **كلا** خادمي Veeam MCP:

- [waleed-vbr-mcp](https://github.com/xWaLeEdOoOx/waleed-vbr-mcp) — Veeam Backup & Replication (Streamable HTTP على **:8801**)
- [waleed-vone-mcp](https://github.com/xWaLeEdOoOx/waleed-vone-mcp) — مراقبة وتقارير Veeam ONE (Streamable HTTP على **:8802**)

يمكن تشغيل أو تعطيل كل خادم على حدة عبر `VBR_MCP_ENABLED` / `VONE_MCP_ENABLED`.
كلاهما يقدم Streamable HTTP على `/mcp` — سجّلهما في MetaMCP (أو أي عميل MCP)
كنقطتين HTTP من حاوية واحدة.

## البناء والتشغيل

```bash
git clone https://github.com/xWaLeEdOoOx/waleed-veeam-mcps.git
cd waleed-veeam-mcps
cp .env.example .env    # املأ المضيفات وبيانات الاعتماد
./build.sh              # يجلب المستودعين الشقيقين ويبني الصورة
docker compose up -d
```

يتوقع `build.sh` وجود المستودعين كشقيقين (`../waleed-vbr-mcp` و
`../waleed-vone-mcp`) ويستنسخهما إن لموجدا (الاستنسخ العلني فقط — للمستودعات
الخاصة استخدم نسخة موجودة لديك أو رمز نشر).

### اختيار إصدارات API

طابق إصدار كل خادم مع إصدارات Veeam لديك (`VONE_API_VERSION`؛ خادم VBR ثابت
على 1.3-rev1 الذي يغطي 13.0.1 فأحدث):

| المنتج | الإصدار | إصدار API |
|---|---|---|
| Veeam ONE | 13.2+ | 2.4 |
| Veeam ONE | 13.1 | 2.3 |
| Veeam ONE | 13.0 | 2.2 |
| VBR | 13.0.1+ | 1.3-rev1 |

أي عدم تطابق يعطي `UnsupportedApiVersion` (400) مع ما يدعمه الخادم.

## التسجيل في MetaMCP

وجّه upstream واحد لكل خادم على نفس الحاوية:

- `http://<host>:8801/mcp` → أدوات VBR
- `http://<host>:8802/mcp` → أدوات Veeam ONE

## الأمان

نقاط HTTP **لا تحتوي على مصادقة**. انشر المنفذين 8801/8802 فقط على شبكة موثوقة
(مثل Tailscale) أو خلف وسيط بروكسي يضيف المصادقة. بيانات الاعتماد موجودة فقط
في `.env` (مستثنى من git).

## الترخيص

MIT
