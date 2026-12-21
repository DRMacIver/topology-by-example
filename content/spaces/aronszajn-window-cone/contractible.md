---
value: true
status: lean
lean: TopologyByExample.WindowCone.Concrete.contractible
---
## Proof

Contract $X$ to $v$ by reducing every height by the same factor.
On the full cone $C_u(L)$ define
$$
H(s,v)=v,\qquad
H(s,(x,t))=
\begin{cases}
(x,(1-s)t) & s<1,\\
v & s=1
\end{cases}
\qquad (s\in I=[0,1]).
$$
Let $q:L\times I\to C_u(L)$ collapse $L\times\{0\}$ to $v$ and keep
positive heights unchanged. It is continuous by the strip neighbourhoods
at $v$. The map $(s,x,t)\mapsto(s,q(x,t))$ is a continuous surjection
from a compact space onto a [Hausdorff space](../../theorems/uniform-cone-t2.md),
so it is a quotient map. Composing $H$ with it gives the continuous
map $(s,x,t)\mapsto q(x,(1-s)t)$. Thus $H$ is continuous.

At $s=0$ this is the identity. For every $s>0$ the image lies below
height $1$, so the homotopy restricts to $X$. At $s=1$ it is constant
at $v$. $\blacksquare$
