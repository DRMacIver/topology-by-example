---
name: 'Local connectedness for finite critical orbits'
status: lean
lean: TopologyByExample.locallyConnectedSpace_juliaSet_of_finite
order: 13
when: [finite-orbit]
---
## Statement

If the forward orbit of $0$ is finite, $J_c$ is locally connected.

## Proof

If $0$ is periodic its cycle has multiplier zero, so the
[attracting case](attracting-landing.md) applies. Suppose it is strictly
preperiodic. We first show that every $a\in\mathbb C$ has a neighbourhood
whose connected inverse images under $f_c^n$ shrink uniformly as $n\to\infty$.

*Lifting at a branch point.* Write $q(t)=a+t^2$. Choose an open convex
neighbourhood $U$ of $0$ so that $q(U)$ meets the escaping set and $U$
contains no nonzero preimage under $q$ of any postcritical value $f_c^j(0)$,
$j>0$. A thin neighbourhood of a long segment in a direction avoiding
finitely many points works. On $U$ the map $q$ lifts holomorphically
through every $f_c^n$, with the lift prescribed at any one point.
Indeed, successive steps take square roots of the previous lift minus $c$.
A zero can occur only at $0$ in the $t$-plane. Until the first such step
the changes of coordinate are locally invertible, so that zero has order two.
Afterwards another such step would make the critical point periodic.
Thus the necessary square roots always exist.

*Shrinking.* For any lift $g$ through $f_c^n$ the escape rate satisfies
$G(g(t))=2^{-n}G(q(t))$. The lifts are locally bounded because $G$ has compact
sublevel sets. As in the [expansion argument](attracting-landing.md), every
locally uniform limit along $n\to\infty$ is constant. In fact it takes values
in $K_c$ and at a point with $G(q(t))>0$ it takes a boundary value.
Thus the images of a fixed small closed disc about $0$ in $U$ shrink
uniformly. Each lift maps its open disc onto a component of the inverse image
of the corresponding disc about $a$. The image is open and relatively closed
there since the bounding circle maps over the bounding circle. Prescribing
a lift through any preimage point accounts for every component.

*Passing to the boundary.* Over $\{G\le1\}$ the shrinking statement works for balls
of a common radius $r$ by a finite cover and a Lebesgue number. In the
[ray coordinates](attracting-landing.md) choose $0<\varepsilon<r$ and
$m$ so that connected pullbacks under $f_c^m$ of these balls have diameter
less than $\varepsilon/2$. Put $d=2^m$. The segments $s/d\le t\le s$
have diameter less than $\varepsilon/2$ uniformly in angle for arbitrarily
small $s$. To see this, start with the segment $1/d\le t\le 1$,
subdivide it uniformly into finitely many pieces of diameter less than $r$,
then pull back by a sufficiently high iterate. This gives $s=1/2^n$
with the required bound.

Inductively, all segments $s/d^k\le t\le s$ stay within $\varepsilon$
of the point at $s$. The part below $s/d$ maps under $f_c^m$ onto the
preceding segment at the new angle, so has diameter less than
$\varepsilon/2$. This proves uniform radial convergence and hence local
connectedness. $\blacksquare$
