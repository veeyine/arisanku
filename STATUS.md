# Stage 1: Toolchain & Key Setup — ArisanKu

- Toolchain: Gno v1.8.0 installed into /home/hatch/.gno/bin.
- Verification: `gno version` and `gnokey version` return v1.8.0.
- Key: Local testnet-only `builderkey` created.
- Address: `g1vvq0y874epwe4mwmje76mj4lcg7eka02x55gvj`
- Faucet: Skipped faucet web/captcha per instructions (testnet deploy stage omitted / deferred).

## Stage 2-3 in progress (11 Dec)
- Realm code arisanku.gno + filetest written by Hermes (current chain/banker API).
- gno test (GNOROOT=~/.gno/gno-src): compiles, filetest steps create/insufficient/join/start pass, claim step still FAILS (panic in filetest). Not green yet.
- Builder address g1vvq0y874epwe4mwmje76mj4lcg7eka02x55gvj, no faucet funds yet - deploy blocked on faucet (may need her captcha).
