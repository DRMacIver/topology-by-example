---
property: hereditarily-separable
value: true
status: lean
lean: TopologyByExample.LeftDeletion.Line.hereditary
lean_proof: 'TopologyByExample.LeftDeletion.Line.hereditary I'
---
Given $S\subseteq\mathbb R$, choose a countable subset dense in
$S$ for its ordinary subspace topology. Add every $x\in S$ with a
gap $(x,b)$ disjoint from $S$. There are only countably many such
points since the chosen gaps are pairwise disjoint and each contains
a rational.

Every relative neighbourhood of $x$ in $S$ contains
$[x,b)\cap S$ for some $b>x$ by the
[right-hand neighbourhood condition](../results/neighbourhoods.md).
If $(x,b)\cap S$ is nonempty, it meets the original dense subset.
Otherwise $x$ was added. Thus the enlarged countable set is dense
in the refined subspace. $\blacksquare$
