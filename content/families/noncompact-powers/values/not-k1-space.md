---
property: k1-space
value: false
status: lean
lean: TopologyByExample.WideDiscrete.not_k
lean_proof: 'TopologyByExample.WideDiscrete.not_k TopologyByExample.WideDiscrete.noncompact'
---
Take a closed discrete copy of $\mathbb N$ in $X$. Compact
coherence would pass to the closed subspace $\mathbb N^I$.

For each natural number $n$ let $A_n$ consist of the functions
whose values exceed $n$ except on at most $n$ coordinates.
Failure is witnessed by finitely many coordinates, so $A_n$ is
closed. The zero function is in the closure of $\bigcup_n A_n$
but outside it. On a compact set every coordinate has finite
range. Infinitely many coordinates share a common bound $N$,
since $I$ is uncountable. The compact set therefore misses $A_n$
for $n\ge N$, so its intersection with the union is closed in it. $\blacksquare$
