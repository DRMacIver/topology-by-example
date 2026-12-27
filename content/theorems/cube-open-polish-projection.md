---
name: Open projections of a subspace of a cube
kind: general
concerns: {properties: [compact, baire, polish]}
status: lean
lean: TopologyByExample.ProductCoordinates.exists_open_projection
---
## Statement

Put $I=[0,1]$ and $K=I^J$. Suppose $e:Y\to K$ is continuous
and has a left inverse $f:K\to Y$ continuous at every point of
$e(Y)$. Every countable $S\subseteq J$ is contained in a countable
$M\subseteq J$ such that $p=\pi_M\circ e$ is open onto its image
and $p(Y)$ is a $G_\delta$ in $I^M$. Here $\pi_M$ is restriction
to $M$. In particular $p(Y)$ is [Polish](../properties/polish.md).

## Proof

Put $F=e\circ f$ and consider the open sets
$$
W_{i,n}=\operatorname{int}\{x\in K:|F(x)_i-x_i|<1/(n+1)\}.
$$
Each contains $e(Y)$ since $F$ is continuous there and fixes it
pointwise. Enlarge $S$ to a countable $M$ by the
[dense sections theorem](product-dense-sections.md). We claim that
$$
p(Y)=\bigcap_{i\in M}\bigcap_{n\in\mathbb N}\pi_M(W_{i,n}).
$$
The right side is a $G_\delta$ since coordinate projections are
open, as one sees on basic cylinders.

The inclusion from left to right is immediate. For $u$ on the
right, each indicated $W_{i,n}$ meets the fibre over $u$ densely.
The fibre is [compact](../properties/compact.md) Hausdorff, so
[Baire's theorem](../properties/baire.md) gives a dense intersection
there. At every point $x$ of that intersection,
$p(f(x))=\pi_M(F(x))=u$. This proves the claimed equality and shows
that such points $x$ are dense in every fibre over $p(Y)$.

For open $U\subseteq Y$ put $V=\operatorname{int}(f^{-1}(U))$.
Continuity at $e(Y)$ gives $e(U)\subseteq V$. If a fibre over
$u\in p(Y)$ meets $V$, it contains a point $x$ of $V$ with
$p(f(x))=u$, so $u\in p(U)$. Hence $p(U)=p(Y)\cap\pi_M(V)$,
open in $p(Y)$. $\blacksquare$
