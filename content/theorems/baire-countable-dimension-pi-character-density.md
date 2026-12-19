---
name: Density of countable-dimensional Baire spaces of countable π-character
kind: implication
hypotheses: [baire, countable-dimensional, countable-pi-character, countable-chain-condition]
conclusion: density-at-most-c
status: lean
lean: TopologyByExample.BaireDimensionDensity.dimensional
---
## Statement

A [countable-dimensional](../properties/countable-dimensional.md)
[Baire space](../properties/baire.md) of
[countable $\pi$-character](../properties/countable-pi-character.md)
satisfying the [countable chain condition](../properties/countable-chain-condition.md)
has [density at most $\mathfrak c$](../properties/density-at-most-c.md).

## Proof

Write $X=\bigcup_n A_n$ with each $A_n$ zero-dimensional. The open
sets $U_n=\operatorname{int}\overline{A_n}$ have dense union. Otherwise
a nonempty open set would lie in the union of the nowhere dense sets
$\overline{A_n}\setminus U_n$, contrary to the Baire property.

Each $B_n=A_n\cap U_n$ is dense in $U_n$ and regular because it has
a clopen base. The countable chain condition and countable
$\pi$-character pass to open subspaces and then to dense subspaces.
Indeed, disjoint nonempty open sets in a dense subspace lift to
disjoint open sets by density. Intersecting a local $\pi$-base
with the dense subspace keeps each member nonempty.

By the [density bound for regular spaces](regular-ccc-countable-pi-character-implies-density-at-most-c.md),
each $B_n$ has a dense subset $D_n$ of size at most $\mathfrak c$.
Its closure contains $U_n$, so $\bigcup_n D_n$ is dense in $X$
and still has size at most $\mathfrak c$. $\blacksquare$
