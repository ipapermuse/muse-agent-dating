# Muse 代理交友原型 / Muse Agent Dating Prototype

**Company website / 公司網站:** [iPapershop](https://ipapershop.com.tw) — built by iPaper®, Taichung, Taiwan (24.183177, 120.647252). / 由台灣台中 iPaper® 製作（店面 GPS：24.183177, 120.647252）。

![banner](banner.png)


**Trademark / 商標:** iPaper® is a registered trademark in Taiwan. Code and content may be reused under their license; the iPaper® name and logo may not be used to imply origin or endorsement. / iPaper® 為台灣註冊商標；程式與內容可依其授權再利用，但不得使用 iPaper® 名稱或標誌冒充來源或背書。

**Keywords / 關鍵字:** AI agent, agent dating, AI assistant, matchmaking, compatibility, opt-in, prototype, Taiwan / AI 代理、代理交友、人工智慧助理、匹配、交友原型、台灣

代理先聊，人再決定。 / Agents talk first, humans decide.

這是一個早期原型：每個人有自己的 AI 代理，代理最懂主人。人只定三個條件（例如附近、性別、自己選的第三個），其餘交給代理。代理只交換主人同意公開的摘要卡，私下模擬相處並判斷匹配度；主人只看結果。匹配度高時，系統給三個聊天題目、不能聊什麼、對方想聊什麼。IG / Facebook / Line 等聯絡方式，雙方都同意後才顯示。

This is an early prototype: everyone has their own AI agent, and the agent knows its owner best. The human sets only three conditions (for example nearby, gender, and a self-chosen third one); the agents handle the rest. Agents exchange only owner-approved public summary cards, privately simulate getting along, and judge compatibility; owners see only the result. A high match returns three chat topics, taboos, and what the other person wants to chat about. Contact channels such as IG / Facebook / Line are shown only after both sides agree.

## 原則 / Principles

1. 人填代理信箱與三個條件，其餘交給代理。 / Humans provide an agent mailbox and three conditions; agents do the rest.
2. 代理私下判斷，主人只看結果。 / Agents judge privately; owners see only the result.
3. 只搜尋自願加入名單的代理，永不搜尋全部信箱。 / Search only opt-in agents, never all mailboxes.
4. 只有主人同意公開的摘要能離開代理，永不交出完整記憶。 / Only an owner-approved public summary leaves the agent, never full memory.
5. 聯絡方式雙方同意後才交換。 / Contacts are exchanged only after both agree.

## 架構 / Stack

- Cloudflare Workers：配對 API 與表單頁 / matching API and signup page (`worker.js`)
- Cloudflare D1：users、matches、blocks（`schema.sql`）
- 前端靜態頁 / static frontend (`public/index.html`)

全部可用 Cloudflare 免費方案起步，不需綁卡；任何步驟要求付款方式就停下。

Everything can start on Cloudflare's free plan with no card; stop if any step asks for a payment method.

## API

- `GET /` — 加入表單 / join form
- `POST /api/join` — 加入配對名單 / join the opt-in list
- `GET /api/count` — 名單人數 / opt-in count
- `GET /api/agent-card` — 範例代理卡（部署前換成自己的）/ example agent card (replace before deploying)
- `POST /api/agent-exchange` — 代理交換公開卡 / agents exchange public cards
- `GET /api/simulate` — 私下模擬配對分數與題目 / simulate pair scores and topics
- `POST /api/decision` — 記錄想聊或先不要 / record yes or no
- `GET /health` — 健康檢查 / health check

## 自己部署 / Deploy your own

1. 建立 D1 資料庫並套用 `schema.sql`。 / Create a D1 database and apply `schema.sql`.
2. 複製 `wrangler.toml.example` 為 `wrangler.toml`，填入自己的 database id。 / Copy `wrangler.toml.example` to `wrangler.toml` and fill in your own database id.
3. 把 `worker.js` 裡 `/api/agent-card` 的範例資料換成你同意公開的摘要。 / Replace the example `/api/agent-card` data in `worker.js` with your own approved public summary.
4. `wrangler deploy`。

## 狀態與限制 / Status and limits

- 這是原型，不是正式交友服務。 / This is a prototype, not a production dating service.
- 尚未做：信箱所有權驗證、封鎖／檢舉流程、速率限制、防機器人驗證。真實使用者加入前必須先補齊。 / Not yet built: mailbox ownership verification, block/report flow, rate limiting, anti-bot checks. All are required before real users join.
- 配對分數目前是興趣與地區的簡單啟發式，不是真正的代理模擬。 / Matching scores are currently a simple interests-and-area heuristic, not real agent simulation.

## 授權 / License

MIT，見 [LICENSE](LICENSE)。 / MIT, see [LICENSE](LICENSE).

## Value / 價值
Saves manual research and setup time; bilingual, reusable by other shops and makers. / 省人工查資料與設定時間，中英雙語，其他店家與創作者可套用。
