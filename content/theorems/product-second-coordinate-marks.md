---
name: Marking just the points moved in the second coordinate
kind: general
concerns:
  properties: [artinian, t0, finite, rigid, has-isolated-point, has-closed-point,
    has-cut-point, collectionwise-hausdorff, abelian-homeomorphism-group,
    torsion-homeomorphism-group]
  operators: [product]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.vertical_tests
---
## Statement

Let $F$ be a nontrivial finite [rigid](../properties/rigid.md)
[T₀ space](../properties/t0.md), and let $R$ be an infinite
[Artinian](../properties/artinian.md) T₀ space with
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
Suppose $R$ starts with a chain of $|F|+2$ points below all remaining
points in the specialisation order. Choose a nonidentity homeomorphism
$g$ of $R$ whose fixed points are fixed by all homeomorphisms of $R$.

Mark $(x,y)$ in $F\times R$ exactly when $g(y)\ne y$.
This is a proper set of marks satisfying the hypotheses for
[doubling the unmarked points](infinite-moving-marked-indiscrete-fibres.md).
In addition the following hold.

* There are no marked isolated points or marked cut points.
* Marked closed points exist exactly when $g$ moves a closed point
  of $R$. If they exist, two distinct ones have a common generisation.
  All closed points are marked exactly when $g$ moves every closed
  point of $R$.
* There are finitely many unmarked points if $g$ has finitely many
  fixed points.
* If $R$ has a homeomorphism of infinite order, so does the product,
  preserving the marks.

## Proof

The least point $b$ of $R$ is generic and is its only isolated point.
It is fixed by every homeomorphism. Thus every isolated point of the
product is unmarked, and pairing any isolated point of $F$ with $b$
gives a nonclosed isolated point. The product
[has no cut points](product-has-cut-point-subsingleton-factor.md).

Closed points are exactly pairs of closed points. Fix one closed point
$d$ of $F$, which exists by finiteness. If $g(y)\ne y$ for a closed
point $y$, then $(d,y)$ and $(d,g(y))$ are distinct marked closed
points with common generisation $(d,b)$. The unmarked set is the
product of $F$ with the fixed point set of $g$.

By the [initial chain action theorem](product-initial-chain-actions.md)
and rigidity of $F$, each homeomorphism acts within each vertical line.
These actions commute and fix all unmarked points. Acting by $g$ in
each line moves all marked points. Any homeomorphism of infinite order
on $R$ acts with infinite order on the product in the same way, preserving
the marks. $\blacksquare$
