---
name: Homotopies of the identity preserve late fibres
kind: general
concerns: {properties: [t2, second-countable, metrizable, contractible]}
status: lean
lean: TopologyByExample.FibreHomotopy.stays
---
## Statement

Let $r:X\to Y$ be continuous, with $X$ [Hausdorff](../properties/t2.md)
and $Y$ [second countable](../properties/second-countable.md) and
[metrizable](../properties/metrizable.md). Suppose every path in $X$
meets at most countably many nonsingleton fibres of $r$. Here a
fibre is *nonsingleton* if it has at least two points.

Use a filter closed under countable intersections, as in the
[closed slice lemma](closed-slices-late-fibres.md). Let
$S_i=r^{-1}(a_i)$ be a family of eventually nonsingleton fibres.
Suppose each closed subset of $X$ eventually contains or misses $S_i$.

For any homotopy $H$ with $H_0=1_X$, eventually
$H_t(S_i)\subseteq S_i$ for all $t\in[0,1]$.

## Proof

The [closed slice lemma](closed-slices-late-fibres.md) applied to
$\{(t,x):H_t(x)=x\}$ says that eventually, at each time, either
every point of $S_i$ is fixed or none is. Apply the same lemma to
the inverse images under $r\circ H$ of the complements of a countable
basis of $Y$. Eventually, at every time, $r\circ H_t$ is constant
on $S_i$. Fix a nonsingleton $S_i$ satisfying both conclusions.

Choose $p\in S_i$ and write $g(t)=r(H_t(p))$. The times $B$ when
$H_t$ is constant on $S_i$ form a closed set. For $t\in B$ we cannot
have $g(t)=a_i$. Otherwise the common image would be in $S_i$ and
would be the unique fixed point there. Hence $g(B)$ is compact and
misses $a_i$.

Outside $B$ the path $t\mapsto H_t(p)$ is in nonsingleton fibres,
so $g([0,1]\setminus B)$ is countable. Thus the image of $g$ is
countable in some neighbourhood of $a_i=g(0)$. If it contained any
other point, the distances from $a_i$ would include a nondegenerate
interval starting at zero. This is impossible, so $g$ is constant. $\blacksquare$
