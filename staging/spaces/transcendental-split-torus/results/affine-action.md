---
name: Continuous maps act on the leaves by affine maps
order: 3
status: lean
lean: TopologyByExample.TranscendentalSplitTorus.affine_action
---
## Statement

Let $f\colon X\to X$ be continuous, and for $t\in\mathbb R$ let $h(t)\in T$ be the projection of $f(u(t),+)$. There are real numbers $l$ and $c$ with
$$
h(t)\in u(lt+c)+v(\mathbb R)\qquad(t\in\mathbb R).
$$
If $f(0,+)$ is an upper side, then $l\ge0$.

## Proof

We use the norm and the facts 1 and 2 in the [proof on leaves](leaves.md). Let $H=\mathbb Z+\alpha\mathbb Z$. This is a countable dense subgroup of $\mathbb R$, and $u(t)\in v(\mathbb R)$ holds if and only if $t\in H$. Let $g$ be the composition of $f$ with the projection.

*The vertical coordinate on a short interval.* By the theorem on the [two sides](two-sides.md) there is an open interval $I$ such that for every $t\in I$
$$
g(u(t),-)=h(t)+v(j_t),\qquad|j_t|\le\tfrac1{50}.
$$
For $x\downarrow0$ the points $(u(t+x),+)$ converge to $(u(t),+)$, and the points $(u(t-x),+)$ converge to $(u(t),-)$. So
$$
h(t+x)\to h(t),\qquad h(t-x)\to h(t)+v(j_t)\qquad(x\downarrow0). \tag{1}
$$
Fix $t_0\in I$. We have $\|v(s)\|\le|s|$. By (1) there is an open interval $I'\subseteq I$ with centre $t_0$ such that $\|h(t)-h(t_0)\|\le\frac3{100}$ for $t\in I'$. By fact 1 we can write
$$
h(t)-h(t_0)=v(s_t)+u(\tau(t)),\qquad|s_t|\le\tfrac3{100},\quad|\tau(t)|\le\tfrac6{100}\qquad(t\in I').
$$
If $t,t'\in I'$ and $h(t')-h(t)=v(x)+u(y)$ with $|x|+|y|<\frac12$, then fact 2 gives $\tau(t')-\tau(t)=y$.

*The function $\tau$ is continuous on $I'$.* By (1) and fact 1 we have $h(t')=h(t)+v(x)+u(y)$ for $t'$ near $t$, where $y$ is arbitrarily small and $|x|\le\frac3{100}$. So $\tau(t')-\tau(t)=y$.

*The sign.* Let $t\in I'$ and let $f(u(t),+)$ be an upper side. For small $x>0$ the point $f(u(t+x),+)$ belongs to $B_{1/100}(f(u(t),+))$. So $h(t+x)-h(t)=v(s)+u(y)$ with $|s|<\frac1{100}$ and $0\le y<\frac1{100}$, and hence $\tau(t+x)\ge\tau(t)$.

*The function $\tau$ is affine near $t_0$.* Let $y\in H$. Then $u(y)\in v(\mathbb R)$. By the theorem on [leaves](leaves.md) we have $h(t+y)\in h(t)+v(\mathbb R)$ for all $t$. If $t,t+y\in I'$, then $u(\tau(t+y)-\tau(t))\in v(\mathbb R)$, and so $\tau(t+y)-\tau(t)\in H$. As a function of $t$ this
difference is continuous with values in a countable set. So it is constant. Since $H$ is dense and $\tau$ is continuous, we get for all sufficiently small $x$ and $y$
$$
\tau(t_0+x+y)-\tau(t_0+x)=\tau(t_0+y)-\tau(t_0).
$$
So $x\mapsto\tau(t_0+x)-\tau(t_0)$ is continuous and additive near $0$, and therefore linear. There are $l\in\mathbb R$ and an open interval $I''\subseteq I'$ with centre $t_0$ such that $\tau(t)=\tau(t_0)+l(t-t_0)$ for $t\in I''$. Write $h(t_0)=v(r_0)+u(c_0)$ and put $c=c_0+\tau(t_0)-lt_0$. Then
$$
h(t)\in u(lt+c)+v(\mathbb R)\qquad(t\in I'').
$$
If $f(u(t),+)$ is an upper side for some $t\in I''$, then $l\ge0$ by the remark on the sign.

*All leaves.* For $y\in H$ consider the interval $y+I''$. For $t$ in this interval $h(t)\in h(t-y)+v(\mathbb R)$, and hence $h(t)-u(lt+c)\in-u(ly)+v(\mathbb R)$. So on $y+I''$ the class of $h(t)-u(lt+c)$ in the group $T/v(\mathbb R)$ is constant. These intervals cover $\mathbb R$, because $H$ is dense. So the class is locally constant, and
hence constant on $\mathbb R$. It is zero on $I''$. This proves the first claim.

Let $f(0,+)$ be an upper side. Choose $y\in H\cap I''$. The point $(u(y),+)$ lies on the same leaf and the same side as $(0,+)$. By the theorem on [leaves](leaves.md) its image is an upper side. So $l\ge0$. $\blacksquare$
