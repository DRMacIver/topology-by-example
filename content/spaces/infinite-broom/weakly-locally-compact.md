---
value: false
status: lean
lean: TopologyByExample.InfiniteBroom.not_weaklyLocallyCompactSpace
---
We show that the vertex $o$ has no compact neighbourhood in $B$. Suppose that $K$ is one. Then $K$
contains $B \cap W$ for some open set $W$ of the plane containing $o$, and $W$ contains the square
of points $(x, y)$ with $|x| < \varepsilon$ and $|y| < \varepsilon$ for some $\varepsilon > 0$.
Choose $x$ with $0 < x < \varepsilon$ and $x < 1/2$. For every $n$ the point
$p_n = (x, x/(n + 1))$ lies on the bristle $L_n$ and in that square, so $p_n \in K$. The set $K$
is compact, so it is closed in the plane, which is Hausdorff; hence the limit $(x, 0)$ of the
points $p_n$ lies in $K \subseteq B$. But $B$ contains no point $(x, 0)$ with $0 < x \le 1/2$.
$\blacksquare$

So the infinite broom is not
[locally relatively compact](../../properties/locally-relatively-compact.md) and not
[σ-locally compact](../../properties/sigma-locally-compact.md) either, by the theorems that
[locally relatively compact spaces are weakly locally compact](../../theorems/locally-relatively-compact-implies-weakly-locally-compact.md)
and [σ-locally compact spaces are weakly locally compact](../../theorems/sigma-locally-compact-implies-weakly-locally-compact.md).
