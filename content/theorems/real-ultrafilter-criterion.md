---
name: An ultrafilter criterion for realcompactness
kind: general
status: lean
lean: TopologyByExample.RealcompactSpace.of_real_ultrafilters
---
## Statement

Let $Y$ be a Tychonoff ([completely regular](../properties/completely-regular.md)
[T₁](../properties/t1.md)) space. Suppose that every
ultrafilter on $Y$ along which every continuous function $f : Y \to \mathbb{R}$
converges to a limit in $\mathbb{R}$ converges to a point of $Y$. Then $Y$ is
[realcompact](../properties/realcompact.md).

## Proof

Because $Y$ is Tychonoff, continuous real-valued functions separate points from
closed sets and separate distinct points, so the evaluation map
$e : Y \to \mathbb{R}^{C(Y, \mathbb{R})}$ defined by $e(y)(f) = f(y)$ is an
embedding. By the
[evaluation criterion for realcompactness](realcompact-evaluation-criterion.md),
it suffices to show that $e(Y)$ is closed in $\mathbb{R}^{C(Y, \mathbb{R})}$.

Let $z \in \overline{e(Y)}$. For every neighbourhood $U$ of $z$ in
$\mathbb{R}^{C(Y, \mathbb{R})}$, the preimage $e^{-1}(U)$ is nonempty, and
these preimages are closed under finite intersections, so they form a proper
filter base on $Y$. Extend the resulting filter to an ultrafilter $\mathcal{U}$
on $Y$. Then $e(\mathcal{U})$ converges to $z$, so for every
$f \in C(Y, \mathbb{R})$ the image ultrafilter $f(\mathcal{U})$ converges to
$z(f) \in \mathbb{R}$.

By hypothesis, $\mathcal{U}$ converges to some point $y \in Y$. By continuity
of each $f \in C(Y, \mathbb{R})$, the ultrafilter $f(\mathcal{U})$ also
converges to $f(y)$. Because $\mathbb{R}$ is Hausdorff, $z(f) = f(y)$ for every
$f \in C(Y, \mathbb{R})$, so $z = e(y) \in e(Y)$. Hence $e(Y)$ is closed, and $Y$
is realcompact. $\blacksquare$
