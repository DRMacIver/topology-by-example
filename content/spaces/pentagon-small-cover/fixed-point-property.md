---
value: false
status: lean
lean: TopologyByExample.OddCube.odd_noFixedPoint
---
For $x\in Z_\Gamma$ put $s=x_4x_6$ and $t=x_8$. The pair $(s,t)$
lies on the boundary of the square $[-1,1]^2$, since vertex $8$
is adjacent to neither $4$ nor $6$. Make a quarter turn
$(s,t)\mapsto(t,-s)$ and form $y$ by setting
$$
y_4=y_9=t,\qquad y_8=-s,\qquad y_i=1\quad(i\ne4,8,9).
$$
If $|t|<1$, then $|s|=1$ and $4,9$ are adjacent. Thus $y\in Z_\Gamma$
in every case.

The last two bits of the labels give $g_4g_6g_8=1$ for $g\in G$.
Thus changing $x$ by $g$ changes $(s,t)$ by a common sign.
The corresponding sign change of $y$ on $\{4,8,9\}$ lies in $G$
because $c_4+c_8+c_9=0$. This continuous construction therefore
descends to $V$.

A fixed orbit would require $(t,-s)=\pm(s,t)$, since
$(y_4y_6,y_8)=(t,-s)$. Both equations force $s=t=0$, which
is impossible on the square boundary. $\blacksquare$
