---
name: 'Compact neighbourhood closures at closed specialisations in sequential spaces'
kind: general
concerns:
  properties: [sequential, collectionwise-hausdorff, core-compact, weakly-locally-compact, locally-relatively-compact]
status: lean
lean: TopologyByExample.ClosedPointRetraction.relative_seq
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) and
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
Suppose every point specialises to a closed point. If $X$ is
[weakly locally compact](../properties/weakly-locally-compact.md) or
[core-compact](../properties/core-compact.md), then $X$ is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Two distinct closed points form a closed discrete set and hence
have disjoint open neighbourhoods. Thus the closed points form a
Hausdorff subspace and each $x$ has a unique closed specialisation $r(x)$.

We show that $x_n\to x$ implies $r(x_n)\to r(x)$. Otherwise, after
passing to a subsequence, some open neighbourhood $O$ of $r(x)$ contains
no $r(x_n)$. Put $D=\{r(x_n):n\in\mathbb N\}$. Let $q\ne r(x)$ be a
closed point and take disjoint open neighbourhoods $G$ of $r(x)$ and
$H$ of $q$. Then $x\in G$, so $x_n\in G$ for all large $n$. For these
$n$ we have $x_n\notin H$ and hence $r(x_n)\notin H$. Thus every closed
point has an open neighbourhood containing only finitely many points of
$D$, which is $O$ in the case of $r(x)$. Any $y\in X$ belongs to every
neighbourhood of $r(y)$, so the same holds at $y$. As the points of $D$
are closed, $D$ is closed and discrete, and so is $D\cup\{r(x)\}$.

Expand $D\cup\{r(x)\}$ to pairwise disjoint open neighbourhoods. The one
at $r(x)$ contains $x$ and hence some $x_n$. The one at $r(x_n)$ also
contains $x_n$, a contradiction.

Sequentiality now makes $r$ continuous. Apply the
[closed-point retraction criterion](closed-point-retractions-compact-neighbourhoods.md).
$\blacksquare$
