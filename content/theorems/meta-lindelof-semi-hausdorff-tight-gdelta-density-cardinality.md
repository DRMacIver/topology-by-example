---
name: Counting $G_\delta$ points in semi-Hausdorff meta-Lindelöf spaces of countable tightness
kind: implication
hypotheses: [meta-lindelof, countable-tightness, semi-hausdorff, density-at-most-c, gdelta-points]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SmallNetworks.semiHausdorff_meta
lean_proof: "@TopologyByExample.SmallNetworks.semiHausdorff_meta X t h1 h2 h3 h4 h5"
---
## Statement

Let $X$ be a [meta-Lindelöf](../properties/meta-lindelof.md),
[semi-Hausdorff](../properties/semi-hausdorff.md) space of
[countable tightness](../properties/countable-tightness.md) with
[$G_\delta$ points](../properties/gdelta-points.md).
If $X$ has [density at most the continuum](../properties/density-at-most-c.md),
then $X$ has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Choose a dense set $D$ of size at most $\mathfrak c$.
Each member of the [network from exterior samples](meta-lindelof-exterior-network.md)
is specified by a sequence of countable subsets of $D$. Since
$\mathfrak c^{\aleph_0}=\mathfrak c$, the network has at most
$\mathfrak c$ members.

Write $\{x\}=\bigcap_n V_n$ with the $V_n$ open and choose network
members $N_n$ with $x\in N_n\subseteq V_n$. Then $\{x\}=\bigcap_n N_n$.
There are at most $\mathfrak c$ such sequences, proving the bound.
$\blacksquare$
