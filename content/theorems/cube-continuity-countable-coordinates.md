---
name: Countable dependence at points of continuity in a cube
kind: general
concerns: {properties: [compact, t2, gdelta-diagonal, baire]}
status: lean
lean: TopologyByExample.ProductCoordinates.countable_of_continuousAt
---
## Statement

Let $I=[0,1]$ and let $g:I^J\to Z$ be any function to a
[Hausdorff](../properties/t2.md) space with a
[Gδ diagonal](../properties/gdelta-diagonal.md). There is a
countable $M\subseteq J$ such that, if $g$ is continuous at both
$x$ and $y$ and $x|_M=y|_M$, then $g(x)=g(y)$.

## Proof

If $J$ is empty the assertion is immediate. Write the diagonal of
$Z$ as $\bigcap_n U_n$ with each $U_n$ open. On the square of the
cube let
$$
W_n=\operatorname{int}\{(x,y):(g(x),g(y))\in U_n\}.
$$
Whenever $g$ is continuous at $x$, the pair $(x,x)$ lies in all
the $W_n$.

Regard the square as $(I\times I)^J$. Apply the
[dense sections theorem](product-dense-sections.md) with the same
list $W_n$ at each coordinate, starting with a singleton, to get
a countable set $M$.

Take $x,y$ as in the statement. The fibre through $(x,y)$ contains
$(x,x)$, so every $W_n$ meets this fibre densely. The fibre is
[compact](../properties/compact.md) Hausdorff and hence
[Baire](../properties/baire.md). Thus the pairs $(u,v)$ with
$g(u)=g(v)$ are dense there. At $(x,y)$ both coordinates of the
map $(u,v)\mapsto(g(u),g(v))$ are continuous, so closedness of
the diagonal gives $g(x)=g(y)$. $\blacksquare$
