---
name: A cardinal bound for finite-dimensional $T_1$ spaces of countable $\pi$-character
kind: implication
hypotheses: [t1, finite-dimensional, countable-pi-character, density-at-most-c]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.TupleCardinality.local_pi
---
## Statement

A [finite-dimensional](../properties/finite-dimensional.md)
[$T_1$](../properties/t1.md) space with
[countable $\pi$-character](../properties/countable-pi-character.md) and
[density at most the continuum](../properties/density-at-most-c.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Choose a dense set $D$ of cardinality at most $\mathfrak c$.
Every point lies in the closure of a countable subset of $D$. Indeed,
choose one point of $D$ in each member of a countable local $\pi$-base
at the given point. Every neighbourhood contains a member of this family
and hence contains a chosen point.

Record at each point the countable subsets of $D$ whose closures
contain the point. There are at most $\mathfrak c$ countable subsets
and hence at most $2^{\mathfrak c}$ possible records.

Suppose finitely many points have the same record, and choose an open
neighbourhood of each. All these neighbourhoods have a common point.
To see this, start with a countable subset $C$ of $D$ in the common
record. When handling the neighbourhood $V$ of a selected point $x$,
replace $C$ by $C\cap V$. Its closure still contains $x$ since $V$ is
open, so the new set is still in the common record. After the last step
it is nonempty and lies in every chosen neighbourhood.

Let $n$ bound the covering dimension. If $n+2$ distinct points had the
same record, label them $x_0,\ldots,x_{n+1}$ and let $U_i$ be the
complement of the other $n+1$ points. This is an open cover by the
$T_1$ property. In any shrinking that still covers the space, the
$i$th member contains $x_i$. Consequently every open shrinking has a
common point, contradicting the dimension bound. Thus each record
represents at most $n+1$ points, giving the claimed cardinality bound.
$\blacksquare$
