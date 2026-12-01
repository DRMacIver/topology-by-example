---
value: true
status: lean
lean: instance
---
The space $E_d$ is closed in the complete space $H$. The map $F$ is continuous,
and every $F(x)=(u,t)$ satisfies
$$t>0,\qquad \lVert u\rVert=t-t^2,\qquad x=t^{-2}u.$$
The same norm equation holds at $p$.

Let a sequence in $X$ converge to $(u,t)\in H\times\mathbb R$. Its limit
satisfies $t\ge0$ and $\lVert u\rVert=t-t^2$. If $t=0$, then $u=0$, so the
limit is $p$. If $t>0$, the sequence eventually has positive second
coordinate. Applying the continuous map $(v,s)\mapsto s^{-2}v$ gives a
convergent sequence in $E_d$, with limit $t^{-2}u\in E_d$. The norm equation
implies $h(t^{-2}u)=t$, so $F(t^{-2}u)=(u,t)\in X$.
Thus $X$ is closed in $H\times\mathbb R$, and its inherited metric is complete.
$\blacksquare$
