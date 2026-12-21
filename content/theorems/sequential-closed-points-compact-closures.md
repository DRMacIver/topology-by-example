---
name: Compact neighbourhood closures in sequential spaces of countable dimension
kind: implication
hypotheses: [t0, countable-dimensional, countably-metacompact, collectionwise-hausdorff, sequential, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.ClosedPointRetraction.local_of_sequential_dimension
---
## Statement

Let $X$ be a [sequential](../properties/sequential.md),
[countably metacompact](../properties/countably-metacompact.md),
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space of
[countable dimension](../properties/countable-dimensional.md).
If $X$ is [weakly locally compact](../properties/weakly-locally-compact.md),
then it is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Each $x$ [specialises to a closed point](t0-countably-metacompact-countable-dimensional-closed-point.md)
$r(x)$. Distinct closed points have disjoint open neighbourhoods, so
$r(x)$ is unique and the subspace $Y$ of closed points is Hausdorff.

To see that $r$ is continuous, let $F$ be closed in $X$ and suppose
$x_n\to x$ with $r(x_n)\in F$. The set $K$ consisting of the terms
and the limit is compact. Its closure is countably compact by the
[closed discrete set argument](t0-meta-lindelof-countably-metacompact-cwh-weak-implies-locally-relatively-compact.md),
which up to this point uses only collectionwise Hausdorffness and the
existence of closed specialisations. Hence $(r(x_n))$ has a cluster
point $y$ in the closed subset $\overline K\cap F$ of $\overline K$.

If $r(x)\notin F$, separate $r(x)$ and $r(y)\in F$ by disjoint open
neighbourhoods $U$ and $V$. Then $x\in U$, so eventually $x_n\in U$.
But $y\in V$, so $r(x_n)\in V$ for arbitrarily large $n$, and then
$x_n\in V$ too. This contradiction shows that $r^{-1}(F\cap Y)$ is
sequentially closed, hence closed.

For a compact neighbourhood $L$ of $x$, the compact set $r(L)$ is
closed in $Y$. Thus $r^{-1}(r(L))$ is closed in $X$. It is compact
as well, since any open sets covering $r(L)$ cover its inverse image.
The closure of the interior of $L$ is a closed subset of this compact
set, so it is compact. $\blacksquare$
