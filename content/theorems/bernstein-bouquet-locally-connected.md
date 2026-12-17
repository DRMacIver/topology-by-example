---
name: Local connectedness of a Bernstein bouquet
kind: transfer
operator: bernstein-bouquet
conditions: [arg1.nonempty]
clauses: [[result.locally-connected]]
status: lean
lean: TopologyByExample.BernsteinBouquet.locallyConnected
---
## Statement

A [Bernstein bouquet](../operators/bernstein-bouquet.md) on a nonempty
index set is [locally connected](../properties/locally-connected.md).

## Proof

The part of branch $i$ away from the tip is the open set
$\{f:f(i)\ne p\}$. It is [isometric](bernstein-bouquet-metrizable.md)
to the open subspace $B\setminus\{p\}$ of the
[locally connected space $B$](../spaces/bernstein-connected-set/locally-connected.md).

Now let $r>0$ and choose a connected neighbourhood $V$ of $p$ in $B$
contained in the ball of radius $r$ about $p$. The sets $e_i[V]$ all
contain the tip, so their union is connected. This union is contained
in the ball of radius $r$ about the tip. Since $V$ contains some ball
of radius $s>0$ about $p$, the union contains the ball of radius $s$
about the tip. Thus the tip has a basis of connected neighbourhoods.
$\blacksquare$
