---
property: countable-chain-condition
value: false
status: lean
lean: TopologyByExample.FiniteLevels.Point.not_ccc
lean_proof: 'TopologyByExample.FiniteLevels.Point.not_ccc h_several.le (Nat.zero_le k |>.trans_lt h_several)'
when: [several]
---
Fix $n-1$ elements and add one more in all possible ways.
Each resulting $n$-element set is isolated, giving uncountably
many disjoint open singletons. $\blacksquare$
