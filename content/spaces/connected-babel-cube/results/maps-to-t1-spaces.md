---
name: Every map to a T₁ space is constant
status: lean
lean: TopologyByExample.ConnectedBabelCube.eq_of_t1Space
order: 1
---
## Statement

Let $T$ be a [T₁](../../../properties/t1.md) space and $f : \mathcal{C} \to T$ a continuous map.
Then $f(x) = f(y)$ for all $x, y \in \mathcal{C}$.

## Proof

*Changing one coordinate does not change $f$.* Fix $z \in \mathcal{C}$ and a factor $X$, and let
$g : X \to T$ send $a$ to $f$ of the point with $X$-coordinate $a$ and other coordinates those of
$z$. Then $g$ is continuous and its image $g(X)$ is finite. In a T₁ space points are closed, so
every subset of the finite set $g(X)$ is closed in it, and $g(X)$ is discrete. Since $X$ is
connected, so is its continuous image $g(X)$, and a connected discrete space has at most one point.
So $g$ is constant.

*Changing finitely many coordinates does not change $f$.* This follows by induction on the number
of coordinates changed.

*Conclusion.* Fix $x, y \in \mathcal{C}$. The fibre $f^{-1}(f(x))$ is closed, since $\{f(x)\}$ is
closed in $T$. Every basic open set $V$ containing $y$ restricts only a finite set $F$ of
coordinates; the point agreeing with $y$ on $F$ and with $x$ elsewhere lies in $V$, and by the
previous step it lies in $f^{-1}(f(x))$. So $y$ is in the closure of the fibre, hence in the fibre,
and $f(y) = f(x)$. $\blacksquare$

Taking $T = \mathbb{R}$, every continuous real-valued function on $\mathcal{C}$ is constant.
