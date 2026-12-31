---
name: 'Detecting transfinite limits by $G_\delta$ sets on closed separable subspaces'
kind: general
concerns:
  properties: [sequential, countable-tightness, separable, pseudoradial]
status: lean
lean: TopologyByExample.SequentialTraces.of_separable_gdelta
---
## Statement

Suppose $X$ is [pseudoradial](../properties/pseudoradial.md) and
has [countable tightness](../properties/countable-tightness.md).
In each closed [separable](../properties/separable.md) subspace $C$
suppose each $x\in C$ belongs to a relative $G_\delta$ set $G$ such that
$x\in\overline{\{y\}}$ for all $y\in G$.
Then $X$ is [sequential](../properties/sequential.md).

## Proof

By the [closed separable subspace test](sequential-closed-separable-test.md)
it suffices to work in $C$. Pseudoradiality passes to closed subspaces,
since a transfinite sequence from $C$ has all its limits in $C$.

If a sequentially closed set $A\subseteq C$ is not closed, take a
well-ordered net in $A$ converging to $x\in C\setminus A$.
Write $G=\bigcap_n U_n$ with $U_n$ open in $C$.
No term is in $G$, since the constant sequence at that term would
converge to $x$. For each $n$ choose an index from which all terms
are in $U_n$. These indices are unbounded, since a term past all of
them would be in $G$. Taking successive finite maxima gives an
ordinary sequence in $A$ converging to $x$, a contradiction. $\blacksquare$
