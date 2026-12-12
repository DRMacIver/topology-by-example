---
name: Totally path disconnected spaces with finitely generated total homology are finite
kind: implication
hypotheses: [totally-path-disconnected, finitely-generated-homology]
conclusion: finite
status: lean
lean: TopologyByExample.TotallyPathDisconnectedSpace.finite_of_finitelyGeneratedHomology
---
## Statement

Every [totally path disconnected](../properties/totally-path-disconnected.md) space
with [finitely generated total homology](../properties/finitely-generated-homology.md)
is finite.

## Proof

For such a space $X$, the group $H_0(X;\mathbb{Z})$ is finitely generated.
By the [singular chain calculation](totally-path-disconnected-implies-trivial-first-homology.md),
it consists of the finitely supported integer-valued functions on $X$. A finite
set of generators has supports whose union is finite. Every function they generate
vanishes outside this union. Since the indicator of each singleton belongs to
the group, the union must be all of $X$. $\blacksquare$
