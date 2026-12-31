---
name: 'Compactly generated spaces with only countable compact sets are sequential'
kind: implication
hypotheses: [k2-space, compact-sets-countable]
conclusion: sequential
status: lean
lean: TopologyByExample.CompactRadialLayers.sequential_of_compactCountable
lean_proof: >-
  @TopologyByExample.CompactRadialLayers.sequential_of_compactCountable X t h1 h2
---
## Statement

Every [compactly generated](../properties/k2-space.md) space with
[only countable compact subsets](../properties/compact-sets-countable.md)
is [sequential](../properties/sequential.md).

## Proof

Suppose $A$ is sequentially closed but not closed. Take a compact
Hausdorff space $K$, a continuous $f:K\to X$ and a point
$t\in\overline{f^{-1}A}$ with $p=f(t)\notin A$. Put $C=f[K]$.
For every $a\in A\cap C$ there is an open neighbourhood $U_a$ of
$p$ missing $a$, since otherwise the constant sequence at $a$ would
converge to $p$. There are only countably many of these neighbourhoods.

By regularity of $K$, choose decreasing closed neighbourhoods $F_n$
of $t$ with $\bigcap_n F_n\subseteq\bigcap_a f^{-1}U_a$. Choose
$t_n\in F_n\cap f^{-1}A$. Since every compact subspace is countable
and hence hereditarily Lindelöf, the
[compact intersection test](compact-subspaces-hereditarily-lindelof-tests.md)
gives a subsequence of $f(t_n)$ all of whose cluster points in $C$
belong to $A$. The corresponding subsequence of $t_n$ has a cluster
point in $K$, necessarily in every $F_n$. Its image belongs both
to $A\cap C$ and to every $U_a$, a contradiction. $\blacksquare$
