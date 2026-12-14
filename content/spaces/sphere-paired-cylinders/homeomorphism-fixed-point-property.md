---
value: false
status: lean
lean: TopologyByExample.Wild.PSphere.hfpp
---
We construct a homeomorphism without fixed points. Suppose $g_s$
($s\in[0,1]$) is a family of homeomorphisms of $X$ such that
$(s,x)\mapsto g_s(x)$ and $(s,x)\mapsto g_s^{-1}(x)$ are continuous,
$g_0$ fixes $a$ and $g_1$ has no fixed point. On the prism put
$$
E(x,t)=\bigl(g_{1-|2t-1|}(x),\,1-t\bigr).
$$
This is a homeomorphism, with inverse
$(y,t)\mapsto\bigl(g_{1-|2t-1|}^{-1}(y),1-t\bigr)$. It exchanges the marked
points $(a,0)$ and $(a,1)$, since $g_0(a)=a$. A fixed point $(x,t)$ would
have $t=1/2$ and $g_1(x)=x$, so $E$ has none. Extend $E$ to the union by
carrying each attached cylinder onto the other by the identity of the
oscillating cylinder. This is a homeomorphism, and a point of a cylinder
other than its marked point goes to the other cylinder, so no fixed point
is introduced.

It remains to find $g_s$. For a unit vector $v$ let
$R_v(x)=x-2\langle x,v\rangle v$ be the reflection in the plane
perpendicular to $v$. Choose a path $\gamma$ in the sphere from a unit
vector perpendicular to $a$ to $a$, and put $g_s=-R_aR_{\gamma(s)}$, with
inverse $-R_{\gamma(s)}R_a$. Since $R_{\gamma(0)}$ fixes $a$ and $R_a(a)=-a$,
$g_0(a)=a$, and $g_1=-R_aR_a$ is the antipodal map, which has no fixed point. $\blacksquare$
