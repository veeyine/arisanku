// PKGPATH: gno.land/r/g1vvq0y874epwe4mwmje76mj4lcg7eka02x55gvj/arisanku_test/main
package main

import (
	"chain"
	"chain/runtime/unsafe"
	"testing"
	"gno.land/r/g1vvq0y874epwe4mwmje76mj4lcg7eka02x55gvj/arisanku"
)

func main(cur realm) {
	creator := unsafe.OriginCaller()
	member2Addr := address("g1qqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqq")

	println("=== 1. Create Arisan ===")
	arisanku.NewArisan(1000, 2)
	println(arisanku.Render(""))

	println("=== 2. Insufficient Deposit Test ===")
	testing.IssueCoins(creator, chain.Coins{{Denom: "ugnot", Amount: 500}})
	testing.SetOriginCaller(creator)
	testing.SetOriginSend(chain.Coins{{Denom: "ugnot", Amount: 500}})
	if r := revive(func() {
		arisanku.JoinArisan()
	}); r != nil {
		println("Caught expected panic:", r)
	}

	println("=== 3. Join Arisan (Member 1) ===")
	testing.IssueCoins(creator, chain.Coins{{Denom: "ugnot", Amount: 2000}})
	testing.SetOriginCaller(creator)
	testing.SetOriginSend(chain.Coins{{Denom: "ugnot", Amount: 2000}})
	arisanku.JoinArisan()

	println("=== 3b. Join Arisan (Member 2) ===")
	testing.IssueCoins(member2Addr, chain.Coins{{Denom: "ugnot", Amount: 2000}})
	testing.SetOriginCaller(member2Addr)
	testing.SetOriginSend(chain.Coins{{Denom: "ugnot", Amount: 2000}})
	arisanku.JoinArisan()

	println("=== 4. Start Arisan ===")
	testing.SetOriginCaller(creator)
	arisanku.StartArisan()
	println(arisanku.Render(""))

	println("=== 5. Claim Round 1 ===")
	testing.SetOriginCaller(creator)
	arisanku.ClaimRound(cross(cur))
	println(arisanku.Render(""))
}
