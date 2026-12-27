---
property: countable-tightness
value: false
when: [dense, long-levels]
status: lean
lean: TopologyByExample.InitialRows.not_tight
lean_proof: "TopologyByExample.InitialRows.not_tight h_dense.nonempty h_long_levels"
---
Let $a$ be the least length with uncountable $L_{<a}$. No countable
subset of $L_{<a}$ is cofinal there, since each segment ending at a
position below $a$ is countable.

Fix a row in $D$. Its prefix of length $a$ lies in the closure of
the set of all its shorter prefixes, since each finite test can be
met at some shorter length. Any countable family of these prefixes
has its lengths bounded by some $b<a$. Testing the bit at $b$ gives
a neighbourhood missing the family. $\blacksquare$
