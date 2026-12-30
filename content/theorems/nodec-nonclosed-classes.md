---
name: 'Nonclosed points of a nodec space with separated closed points have open indistinguishability classes'
kind: general
concerns:
  properties: [nodec, pseudonormal, collectionwise-hausdorff, t-half]
status: lean
lean: TopologyByExample.NodecDensity.nonclosed_classes
---
## Statement

Let $X$ be [nodec](../properties/nodec.md), and suppose any two
distinct closed points have disjoint open neighbourhoods. For each
point $x$ with $\{x\}$ not closed, the class of points topologically
indistinguishable from $x$ is open and consists entirely of nonclosed
points. The set of closed points is closed in $X$ and is
[Hausdorff](../properties/t2.md) as a subspace.

## Proof

Write $O_x=\operatorname{int}\overline{\{x\}}$. The nodec condition
ensures $O_x$ is nonempty. It contains $x$ since every open set
meeting $\overline{\{x\}}$ contains $x$.

There is at most one closed point in $\overline{\{x\}}$, as two
such points would have disjoint neighbourhoods both containing $x$.
Delete that possible closed singleton from $O_x$. The result is an
open neighbourhood of $x$. Each $y$ there belongs to $O_y$ by the
same argument. Since $y\in\overline{\{x\}}$, also $x\in O_y$.
Thus $x$ and $y$ are indistinguishable. Conversely every point
indistinguishable from $x$ belongs to the resulting open neighbourhood.

The complement of the closed points is therefore open, and the
pairwise separation assumption is inherited by the closed points. $\blacksquare$
