---
name: Finite connected graphs with abelian fundamental group admit H-space structures
kind: implication
hypotheses:
- cw-complex
- compact
- connected
- dim-at-most-one
- abelian-fundamental-group
- ~subsingleton
conclusion: h-space
status: lean
lean: TopologyByExample.CWComplexes.cw_compact_connected_dimAtMostOne_abelian_hSpace
---
## Statement

A [compact](../properties/compact.md) [connected](../properties/connected.md)
[CW-complex](../properties/cw-complex.md) of
[dimension at most one](../properties/dim-at-most-one.md) with at least two points
and [abelian fundamental group](../properties/abelian-fundamental-group.md)
[admits an H-space structure](../properties/h-space.md).

## Proof

Collapsing a spanning tree in the finite graph gives a bouquet of circles.
Its free fundamental group is abelian, so the bouquet is a point or a circle.
In either case there is a homotopy equivalence $f:X\to G$ to a topological
group. Let $g$ be a homotopy inverse and $H$ a homotopy from $gf$ to the
identity, so that $H(0,x)=g(f(x))$ and $H(1,x)=x$.

Having at least two points, the complex is nonempty. Choose a vertex $e$. The homotopy extension property gives a retraction $R$
of $X\times[0,1]$ onto $X\times\{0\}\cup\{e\}\times[0,1]$. Write
$R(x,1)=(p(x),s(x))$. Then $p$ is homotopic to the identity relative to $e$
and $p(x)=e$ whenever $s(x)>0$.

Put $a=\min(s(x),s(y))$. For $a=0$ set
$\mu(x,y)=g(f(p(x))f(e)^{-1}f(p(y)))$. On the closed set where
$p(x)=p(y)=e$ set $\mu(x,y)=H(a,e)$. These closed sets cover the product
and the formulas agree on their intersection. Both unit maps are
$x\mapsto H(s(x),p(x))$, since $s(e)=1$ and $p(e)=e$. In particular $\mu(e,e)=H(1,e)=e$. Replacing $s(x)$ by $\max(t,s(x))$ deforms each
to $p$ while fixing $e$, giving the required pointed homotopies.
$\blacksquare$
