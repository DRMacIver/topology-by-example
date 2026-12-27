---
property: has-countable-dispersion-set
value: false
when: [dense, uncountable-cofinality]
status: lean
lean: TopologyByExample.InitialRows.not_dispersion
lean_proof: "TopologyByExample.InitialRows.not_dispersion h_dense.nonempty h_uncountable_cofinality"
---
The lengths of any countable set of prefixes are bounded strictly
below some $a\in L$. Take prefixes of one row in $D$ at $a$ and at
a greater length. Both remain after removing the countable set, and
together they form a connected subspace since every open set containing
the shorter one [contains the longer](../results/specialisation.md). $\blacksquare$
