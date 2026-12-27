---
property: pseudocompact
value: false
status: lean
lean: TopologyByExample.FibrePatches.Carrier.not_pseudocompact
lean_proof: 'TopologyByExample.FibrePatches.Carrier.not_pseudocompact D'
---
Choose a code $a$ such that every cylinder around $a$ contains
uncountably many codes with full fibres. Such a code exists because
there are countably many cylinders and uncountably many full fibres.
Enumerate $Y$ as $(y_i)$, allowing repetitions. Put
$$
V_n=\big(K\cap p^{-1}([a|n])\big)
      \setminus\bigcup_{i\le n}P_{(a,y_i)}.
$$
These are decreasing [clopen sets](../results/coordinates.md).
Each is nonempty because only countably many points are removed.
Their intersection is empty. Only points over $a$ could remain,
and each of these lies in its own patch. The real function sending
$x$ to the first $n$ with $x\notin V_n$ is locally constant
and unbounded. $\blacksquare$
