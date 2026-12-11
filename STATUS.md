# ArisanKu — Status

- Stage 1: Gno v1.8.0 toolchain (~/.gno/bin), testnet builderkey, address g1vvq0y874epwe4mwmje76mj4lcg7eka02x55gvj
- Stage 2-3 DONE 11 Dec: realm arisanku.gno (New/Join/Start/Claim/Render, chain/banker API, ClaimRound sends from cur.Address()), filetest green verified by Muse: create, insufficient-deposit panic, 2 joins with real coin transfers, start, claim round 1+2, final Render Completed. `GNOROOT=~/.gno/gno-src gno test .` => ok.
  - Root cause of claim panic: filetest SetOriginSend only simulates envelope; coins must actually SendCoins caller->realm before Join (wugnot pattern).
- README.md written.
- Deploy BLOCKED on faucet: builder address account null on Onyx (checked RPC abci_query 11 Dec), faucet https://faucet.gno.land requires hCaptcha (her tap or parent browser). 100 GNOT plenty.
- gnokey direct RPC fails TLS via VM proxy; curl RPC works. Deploy may need local RPC proxy workaround.
- No DoraHacks registration/submission yet. Close 18 Dec 08:00 WIB.

- DEPLOYED 11 Dec: v1 arisanku at height 1770505 (tx Jj8aF9787V3p+DKEmGz5MXXPlLWDzwjwtexIgFRLIsI=) but New/Join/Start were non-crossing (no cur realm) -> MsgCall rejected. Fixed signatures, renamed package/path to arisanku2, filetest green.
- arisanku2 DEPLOYED height 1770544 tx +WL6tk+1WA/bMYVwcScPvF4AhCaDNPboTHLdqZ0WojE=. Live smoke OK: fund member2 g1amgx88age0v8vh8zzy7pqkkm0mn275gxulpphs, New/Join x2/Start/Claim x2, Render Completed, gnoweb HTTP 200 https://onyx.testnets.gno.land/r/g1vvq0y874epwe4mwmje76mj4lcg7eka02x55gvj/arisanku2
- RPC note: rpc.onyx LB nodes at differing heights/catching_up; local proxy ~/workspace/tmp/rpcproxy.py retries on 502/timeout/null-account. gnokey password via -insecure-password-stdin (testnet key).
- GitHub repo: gh not logged in, connector not_connected -> needs her connect tap or parent browser with saved login.
- No DoraHacks submission yet. Close 18 Dec 08:00 WIB.
