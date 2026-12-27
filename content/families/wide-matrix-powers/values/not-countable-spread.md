---
property: countable-spread
value: false
when: [uncountable]
status: lean
lean: TopologyByExample.PowerRows.not_spread
lean_proof: "TopologyByExample.PowerRows.not_spread m A"
---
Choose distinct rows $u$ and $v$. For each $a\in A$ take the tuple
equal to $u$ at $a$ and to $v$ everywhere else. Requiring the value at
$a$ to differ from $v$ isolates this tuple among the chosen ones,
giving an uncountable discrete subspace. $\blacksquare$
