---
name: Neighbourhoods and closed sets in chain extensions
kind: transfer
operator: chain-extension
clauses:
  - [~result.alexandrov, arg1.alexandrov]
  - [~arg1.alexandrov, result.alexandrov]
  - [~result.locally-compact, arg1.locally-compact]
  - [~arg1.locally-compact, result.locally-compact]
  - [~result.quasi-sober, arg1.quasi-sober]
  - [~arg1.quasi-sober, result.quasi-sober]
  - [~arg1.locally-connected, result.locally-connected]
  - [~arg1.separable, result.baire]
  - [~arg1.separable, result.countable-pi-weight]
status: lean
lean: TopologyByExample.ChainExtension.quasiSober_iff
lean_proof: >-
  ⟨TopologyByExample.ChainExtension.alexandrovDiscrete_iff.mp,
  TopologyByExample.ChainExtension.alexandrovDiscrete_iff.mpr,
  TopologyByExample.ChainExtension.locallyCompact_iff.mp,
  TopologyByExample.ChainExtension.locallyCompact_iff.mpr,
  TopologyByExample.ChainExtension.quasiSober_iff.mp,
  TopologyByExample.ChainExtension.quasiSober_iff.mpr,
  fun h ↦ by let := h; exact TopologyByExample.ChainExtension.locallyConnected,
  fun h ↦ by let := h; exact TopologyByExample.ChainExtension.baire,
  fun h ↦ by let := h; exact TopologyByExample.ChainExtension.countablePiWeight⟩
---
## Statement

Let $C(X)$ be the [chain extension](../operators/chain-extension.md) of $X$.

* $C(X)$ is [Alexandrov](../properties/alexandrov.md),
  [locally compact](../properties/locally-compact.md) or
  [quasi-sober](../properties/quasi-sober.md) if and only if $X$ has the same
  property.
* If $X$ is [locally connected](../properties/locally-connected.md), so is $C(X)$.
* If $X$ is [separable](../properties/separable.md), then $C(X)$ is a
  [Baire space](../properties/baire.md) and has
  [countable $\pi$-weight](../properties/countable-pi-weight.md).

## Proof

If $X$ is empty or is not separable, then $C(X)=X$. The claims are then
immediate, since the empty space is a Baire space of countable $\pi$-weight.
Suppose that $X$ is nonempty and separable, and let $r$ be the collapse.

*The Alexandrov property.* The properties in the first claim pass to the closed subspace $X$. If arbitrary
intersections of open sets in $X$ are open, then each of the three conditions
for openness in $C(X)$ is preserved by arbitrary intersections.

*Compact and connected neighbourhoods.* Let $V$ be an open neighbourhood of $z$. If $z\in X$ and $K\subseteq V\cap X$ is
a neighbourhood of $z$ in $X$, then $r^{-1}(K)\subseteq V$ is a neighbourhood
of $z$. If $K$ is compact [so is $r^{-1}(K)$](chain-extension-covers.md). If
$K$ is connected so is $r^{-1}(K)$, since a relatively closed subset of
$r^{-1}(K)$ containing $y$ contains $r(y)$, and so a separation of
$r^{-1}(K)$ would restrict to a separation of $K$. If $z$ is a chain point,
its least open neighbourhood is finite, and is connected since each of its
points specialises to $z$. This proves the claims for local compactness and
local connectedness.

*Quasi-sobriety.* Let $F$ be an irreducible closed set in $C(X)$, with $X$ quasi-sober. If $F$
meets a chain $C_n$, let $z$ be the greatest point of $F\cap C_n$. The points of
$F$ in the least open neighbourhood of $z$ form a nonempty open subset of $F$,
which is dense by irreducibility. The only such point is $z$, so $F$ is the closure of
$\{z\}$. If $F$ meets no chain, it is an irreducible closed subset of $X$ and has a
generic point.

*The tops of the chains.* Every nonempty open set contains the top of some chain, because its trace on
$X$, if nonempty, contains a term of the dense sequence. The singletons of
the tops therefore form a countable $\pi$-base. Every dense set contains
all the tops, so any intersection of dense sets is dense. $\blacksquare$
