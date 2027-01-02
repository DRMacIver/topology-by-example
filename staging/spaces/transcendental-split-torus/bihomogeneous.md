---
value: false
status: lean
lean: TopologyByExample.TranscendentalSplitTorus.not_bihomogeneous
---
Let $H=\mathbb Z+\alpha\mathbb Z$ and choose $\beta\in\mathbb R$ with $2\beta\notin H$. Suppose that a homeomorphism $f$ of $X$ exchanges the points $(0,+)$ and $(u(\beta),+)$. We have $u(t)\in v(\mathbb R)$ if and only if $t\in H$.

Apply the theorem on the [action on the leaves](results/affine-action.md) to $f$ and $f^{-1}$. It gives numbers $l,c$ for $f$ and $l',c'$ for $f^{-1}$. Since $f(0,+)$ is an upper side, $l\ge0$.

*We have $l'l=1$.* Let $t\in\mathbb R$. The point $f(u(t),+)$ lies over the leaf of $u(lt+c)$. By the theorems on [leaves](results/leaves.md) and on the [two sides](results/two-sides.md), $f^{-1}$ maps all points over this leaf to points over the leaf of $u(l'(lt+c)+c')$. So $t-l'(lt+c)-c'\in H$. The left side is
a continuous function of $t$ with values in a countable set, so it is constant. Hence $1-l'l=0$.

*The numbers $l$ and $l'$ are integers.* Let $x\in H$. Then $u(x)$ and $0$ lie on the same leaf, so the projections of $f(u(x),+)$ and $f(0,+)$ lie on the same leaf. Therefore $(lx+c)-c=lx\in H$. For $x=1$ and $x=\alpha$ we get integers with
$$
l=m\alpha+n,\qquad l\alpha=m'\alpha+n' .
$$
So $m\alpha^2+(n-m')\alpha-n'=0$. As $\alpha$ is transcendental, $m=0$, and $l$ is an integer. The same argument applies to $l'$.

It follows that $l=1$. Since $f$ maps $(0,+)$ to $(u(\beta),+)$ and $(u(\beta),+)$ to $(0,+)$, we have $\beta-c\in H$ and $\beta+c\in H$. So $2\beta\in H$, a contradiction. $\blacksquare$
