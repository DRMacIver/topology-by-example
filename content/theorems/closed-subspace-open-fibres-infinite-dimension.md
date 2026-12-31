---
name: 'An open map with at most one-point fibres over a dense set and open fibres on a closed subspace over a Baire metrizable space has infinite-dimensional domain'
kind: general
concerns:
  properties: [finite-dimensional, baire, metrizable, has-isolated-point]
status: lean
lean: TopologyByExample.BoundaryGerms.open_fibres_dimension
---
## Statement

Let $f:X\to Y$ be an open map, not necessarily continuous,
whose fibres have size at most one over a dense subset of $Y$. On a closed subspace $P$ of
$X$ suppose $f$ factors as
$$
P\xrightarrow{q} Z\xrightarrow{g} Y,
$$
where $q$ and $g$ are continuous, $q$ is onto and its fibres
are open in $P$ over a dense subset of $Z$. Assume that $Z$
is nonempty, [metrizable](../properties/metrizable.md) and
[Baire](../properties/baire.md) with no
[isolated points](../properties/has-isolated-point.md).

Then $X$ is not [finite-dimensional](../properties/finite-dimensional.md).

## Proof

Apply the [countable closed set construction](dense-countable-closed-strata.md)
to the dense set of $z$ with $q^{-1}(z)$ open. This gives
increasing nonempty countable closed sets $C_i$ inside it
with $C_i\subseteq\overline{C_{i+1}\setminus C_i}$. Put
$L_i=C_{i+1}\setminus C_i$ and $E_i=q^{-1}(L_i)$.

Each $q^{-1}(C_i)$ is closed by continuity and open as a
union of open fibres. Thus the $E_i$ are closed in $P$, hence
closed in $X$. They are pairwise disjoint, and $E_0$ is
nonempty since $L_0$ accumulates on $C_0$ and $q$ is onto.

Since $L_i\subseteq C_{i+1}\subseteq\overline{L_{i+1}}$,
continuity of $g$ gives
$$
f[E_i]=g[L_i]\subseteq\overline{g[L_{i+1}]}
=\overline{f[E_{i+1}]}.
$$
Applying the [dimension bound for successive images](open-map-chain-dimension.md)
to arbitrarily long initial segments gives the conclusion.
$\blacksquare$
