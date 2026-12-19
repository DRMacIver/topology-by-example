---
name: Cardinality of finite-dimensional radial spaces of countable π-character
kind: implication
hypotheses: [radial, countable-pi-character, t1, weight-at-most-c, finite-dimensional]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.RadialSpace.card_bound_dim
---
## Statement

A [finite-dimensional](../properties/finite-dimensional.md)
[$T_1$](../properties/t1.md) [radial](../properties/radial.md) space of
[countable $\pi$-character](../properties/countable-pi-character.md)
and [weight at most $\mathfrak c$](../properties/weight-at-most-c.md)
has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

Choose a dense set $D$ of size at most $\mathfrak c$ by taking one
point from each nonempty basic open set in a base of size at most
$\mathfrak c$. For any $x$, choosing a point of $D$ in each member of
a countable local $\pi$-base gives a countable set with $x$ in its closure.
By radiality a nonempty well-ordered subset converges to $x$.
List its elements with repetitions and take successive maxima to obtain
a cofinal sequence converging to $x$.

There are at most $\mathfrak c^{\aleph_0}=\mathfrak c$ sequences in $D$.
Each has [only finitely many limits](covering-dimension-bounds-limits.md),
so their limits together number at most $\mathfrak c$. $\blacksquare$
