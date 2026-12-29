---
name: Extending a small perturbation of the identity across a ball
kind: general
concerns:
  properties: [metrizable, locally-compact]
status: lean
lean: TopologyByExample.FixedPointIndex.fill_annulus
---
## Statement

Let $E$ be a real normed space in which closed balls are
[compact](../properties/compact.md). Write $B_r$ for the open ball of
radius $r$ about the origin. Suppose $h$ is an open embedding of
$1<\|x\|<10$ into $E$ with $\|h(x)-x\|<1/10$.

There is an open embedding $H:B_{10}\to E$ fixing $0$, agreeing with
$h$ on $6\le\|x\|<10$, and satisfying
$$
B_7\subseteq H(B_8)\subseteq B_9.
$$

## Proof

First, $h$ covers every $y$ with $1.9\le\|y\|\le9.1$. The image of the
closed annulus of radii $1.5$ and $9.5$ is compact and meets the open
ball of radius $0.2$ about $y$ at $h(y)$. Its intersection with this
ball is relatively open since neither boundary sphere maps into the
ball. Connectedness gives the assertion.

Let $P$ and $G$ preserve rays and change the radius $t$ respectively to
$$
\min\{t,\max\{t/2+1,2t/3,8t-68\}\},\qquad
\min\{t,\max\{t/10,10t-45\}\}.
$$
Both are homeomorphisms since their radius functions are continuous,
strictly increasing and onto $[0,\infty)$. Conjugate $P$ by $h$ and
extend by the identity, then compose on the left by $G$. This gives a
homeomorphism $k$ of $E$ because $P$ is supported in the compact shell
of radii $2$ and $9.8$.

We have $\|k(y)\|\le0.9\|y\|$ on the closed ball of radius $9.1$.
Up to radius $1.9$ only $G$ acts, dividing the radius by ten. For
larger radii write $y=h(x)$, so $\|x\|<9.2$. If $\|x\|\le4.4$ then
$\|h(Px)\|<4.5$ and again $G$ divides that radius by ten. Otherwise
$P$ reduces the radius by at least $1.2$, enough to give a reduction
of at least $1$ after conjugation.

For $x\ne0$ take the least $n\ge0$ such that $v=(3/2)^n x$ has norm
at least six. Set $H(x)=k^n(h(v))$ and $H(0)=0$. If $n>0$ then
$\|v\|<9$. Since $P$ multiplies radii in $[6,9]$ by $2/3$ and $G$ fixes
radii above five, we have $k(h(3x/2))=h(x)$ for $5.9<\|x\|<6$.
The formula with a fixed $n$ therefore works across the inner edge of
each shell. This gives continuity and openness away from zero.
The contraction estimate gives continuity at zero and $H(B_8)\subseteq B_9$.

The map is injective. Indeed for $6\le\|v\|<9$,
$k(h(v))=G(h(2v/3))$ has norm below $6.1$. If $G$ moves this point
its norm is below five. Otherwise injectivity of $h$ separates it from
the image under $h$ of $6\le\|x\|<10$. All later iterates have norm
below $5.9$. Cancelling common iterates of $k$ thus excludes collisions
between shells. No nonzero point maps to zero.

Finally the compact set $H(\overline B_8)$ is relatively open in the
punctured $B_7$ at each of its points there, since the radius-eight
sphere maps outside $B_7$. It meets the ball of radius $0.2$ about
every point of norm six, so contains each such ball by connectedness.
Applying the same argument along every open radius gives
$B_7\subseteq H(B_8)$. For any open neighbourhood $U$ of zero, removing
$H(\overline B_8\setminus U)$ from $B_7$ leaves a neighbourhood of zero
in $H(U)$. This proves openness at zero. $\blacksquare$
