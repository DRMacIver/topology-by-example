---
name: Counting $G_\delta$ points in semi-Hausdorff Lindelöf spaces of countable tightness
kind: implication
hypotheses: [lindelof, countable-tightness, semi-hausdorff, density-at-most-c, gdelta-points]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SmallNetworks.semiHausdorff
lean_proof: "@TopologyByExample.SmallNetworks.semiHausdorff X t h1 h2 h3 h4 h5"
---
## Statement

Let $X$ be a [Lindelöf](../properties/lindelof.md)
[semi-Hausdorff](../properties/semi-hausdorff.md) space of
[countable tightness](../properties/countable-tightness.md) with
[$G_\delta$ points](../properties/gdelta-points.md).
If $X$ has [density at most the continuum](../properties/density-at-most-c.md),
then its [cardinality is at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

Choose a dense set $D$ of size at most $\mathfrak c$.
The [network obtained from $D$](semi-hausdorff-exterior-network.md)
has at most $\mathfrak c$ members, since each can be specified by
a sequence of sequences in $D$ and $\mathfrak c^{\aleph_0}=\mathfrak c$.

For each $x\in X$, write $\{x\}=\bigcap_n V_n$ with the $V_n$ open.
Choose a network member $N_n$ with $x\in N_n\subseteq V_n$. Then
$\{x\}=\bigcap_n N_n$. There are at most $\mathfrak c$ such sequences
of network members. $\blacksquare$
