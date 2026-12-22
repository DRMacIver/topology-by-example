---
name: Creating a cut point in a product extension without closed points
kind: general
concerns:
  properties: [artinian, t0, finite, connected, hereditarily-connected, has-cut-point,
    has-closed-point, collectionwise-hausdorff, pseudonormal, normal, extremally-disconnected,
    dim-at-most-one, ultraconnected, countably-compact, lindelof, locally-finite, locally-countable]
status: lean
lean: TopologyByExample.Branches.product_extension
---
## Statement

Let $W=F\times Y$, with $F$ connected finite T₀ of size at least
two and $Y$ infinite Artinian T₀ without a
[closed point](../properties/has-closed-point.md).
Suppose $Y$ starts with a chain of $|F|+2$ points below all the
remaining points in the order $x\le y$ given by
$y\in\overline{\{x\}}$. Let $T$ be a nonempty hereditarily
connected Artinian T₀ space without closed points. Suppose
$|T|\le |W|$ and that each of local finiteness, local countability,
countable compactness and the Lindelöf property holds for $T$
whenever it holds for $W$.

There exists an Artinian T₀ space $E$ of the same cardinality as
$W$, agreeing with $W$ on the
[invariants of branch attachments](artinian-branches.md).
The space $E$ has a [cut point](../properties/has-cut-point.md)
and no closed point. It is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
neither [normal](../properties/normal.md) nor
[extremally disconnected](../properties/extremally-disconnected.md),
and satisfies the following equivalences.

* $E$ is [pseudonormal](../properties/pseudonormal.md) precisely when
  every nonempty closed subset of either $Y$ or $T$ is uncountable.
* $E$ has [dimension at most one](../properties/dim-at-most-one.md)
  precisely when $W$ does and $Y$ is
  [ultraconnected](../properties/ultraconnected.md).

## Proof

Write $b$ for the least point of $Y$. The product is connected,
[Artinian](product-artinian.md) and T₀. It has neither closed points
nor [cut points](product-has-cut-point-subsingleton-factor.md).
Choose $p,q\in F$ with $p\not\le q$ and $y>b$ in $Y$.
Then $(p,b)$ and $(q,y)$ are incomparable.

Mark $(x,b)$ at each closed point $x$ of $F$. Such points exist
by finiteness, and the marked closures are precisely the corresponding
closed vertical lines. The marks form an invariant antichain since
every homeomorphism [permutes the lines](product-initial-chain-vertical-lines.md)
and takes the least point on each line to the least point of its
image. Now [attach branches](artinian-branches.md) using $T$.
The joining points $c_i$ are cut points, and there are no closed
points. Hence every closed discrete subset is empty.

The closure of $\{c_i\}$ contains the corresponding closed vertical
line and the copy $T_i$ of $T$. These two closed sets are disjoint,
and any neighbourhood of either contains $c_i$, so normality fails.
The same obstruction works with any nonempty closed subset of either
set, so pseudonormality requires all these subsets to be uncountable.
Conversely, if all are uncountable, any nonempty closed set in $E$
is uncountable. Indeed, it meets $T_i$ for some $i$ or contains a
point of $W$, in which case its intersection with the vertical line
through that point is a nonempty closed subset of a copy of $Y$.

If the closure of the open singleton $\{c_i\}$ were open, all points
of $W$ below the corresponding mark would lie in it. Its trace on
$W$ is the marked line, on which the mark is least. Thus the mark
would be isolated in the Alexandrov space $W$, making its first
coordinate isolated in $F$. That coordinate is also closed, contrary
to connectedness and nontriviality.

The [dimension test](branch-dimension.md) applies when $Y$ is
ultraconnected, since $T$ is also ultraconnected. Otherwise there
are two disjoint nonempty closed subsets of a marked line. Together
with $T_i$ these give three disjoint closed sets meeting the closure
of $\{c_i\}$, which [forces dimension at least two](dimension-closed-point-closure-bound.md).
