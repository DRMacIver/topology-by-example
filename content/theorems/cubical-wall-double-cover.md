---
name: Descending a cubical wall through a two-sheeted identification
kind: general
concerns: {properties: [compact, connected]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cubical.Mirror.descend
---
## Statement

Let $X,Y$ be metric spaces with local isometric coordinates
$\pi,\rho$ in $\mathbb R^3$ as in the
[cutting theorem](cubical-wall-cuts.md).
Let $j\colon X\to X$ be a continuous involution with no fixed
point and $\pi j=\pi$. Let $f\colon X\to Y$ be continuous with
$\rho f=\pi$, and suppose that
$$
f(x)=f(y)\quad\Longrightarrow\quad x=y\ \text{or}\ x=j(y).
$$

Fix $a\in\mathbb R^3$ with all coordinates irrational. Call a
cubical wall *odd* for $a$ if its Euler characteristic is two
and an odd number of its points have coordinates on the ray
$$
L=\{(a_1,a_2,t):t\ge a_3\}.
$$
If there is an odd wall in $X$, there is one in $Y$.

## Proof

On the ray only the third axis can be active, since all active
levels are rational. Thus each meeting is isolated and the
number of meetings is finite by compactness. A continuous map
preserving coordinates is locally a homeomorphism, as it is
locally the identity in the given coordinates. Whenever it is
injective on a wall, the wall maps to a wall with the same
local models and count, by compactness.

Choose an odd wall $S$ minimising the number of components of
$S\cap T$, where $T=j(S)$. These walls are transverse. If some
axis were active on both at $x$, it would be active on $S$ at
$x$ and $j(x)$, contradicting the injectivity of $\pi$ there.
In particular the ray misses the intersection.

*Choosing the half.* Suppose there is a meeting. Take an
[innermost cut](cubical-wall-cuts.md) on $T$, with component
$C$ and half $D$ satisfying $D\cap S=C$. Choose the closed
side $W$ of $S$ on which $D$ lies near $C$, and cut $S$ along
$C$ into halves $A_0,A_1$, with $A_0$ on the side $j(W)$ of
$T$ near $C$. Exactly one of $A_0\cup D,A_1\cup D$ has odd
ray count, since the two counts add modulo two to the count
for $S$. Write $A$ for the half giving odd count.

If $j(C)=C$ then $A_0=j(D)$. Indeed the two halves agree near
$C$, and away from $C$ both are relatively open and closed in
$S\setminus C$. Their symmetric difference is then open and
closed in $S$ and misses $C$. Thus in this case $A_0\cup D$
has even count, forcing $A=A_1$.

*Moving away from the other sheet.* Use the
[cap motion](cubical-wall-surgery.md) to obtain a wall
$Q=u_t(A\cup D)$ of Euler characteristic two. In coordinate $i$
also require the displacement field to vanish near the closed
set $\pi(x)_i=a_i$. This is possible since the active locus of
$T$ on that axis is compact and disjoint from this set.
On the compact wall, for small $t$ all signs of the coordinate
differences from $a$ are then preserved, including equalities.
Thus $Q$ is odd.

The moved cap $u_t(D)$ misses $T$, and $j(u_t(D))$ misses $S$.
The two moved caps also miss one another for small $t$. Indeed
$D\cap j(D)\subseteq C\cap j(C)$, which is empty if the two
components differ. In that case compactness suffices. If they
coincide, all possible contacts must be near $C$. There $u_t(D)$
lies strictly outside $j(W)$ because the motion is towards
$A_1$. But $u_t$ preserves the side $W$ near $S$, so $j(u_t(D))$
lies in $j(W)$ near $C$.

Consequently all points of $Q\cap j(Q)$ lie in $S\cap T$ away
from $C$, and there the two new walls agree locally with the two
old walls. The new intersection is relatively open and closed
in the old one and has fewer components. This contradicts
minimality, so $S$ misses $j(S)$. Now $f$ is injective on $S$
and $f(S)$ is an odd wall in $Y$. $\blacksquare$
