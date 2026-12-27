---
name: Shrinking the arcs along a map from a locally connected space
status: lean
lean: TopologyByExample.SpokedCircle.continuous_radial
order: 3
---
## Statement

For $t\in I$ define $R_t$ on $X$ by

$$
R_t(j(z))=j(z),\qquad R_t(\alpha_q(s))=\alpha_q(ts).
$$

The formulas agree at $o$. If $D'$ is a
[locally connected](../../../properties/locally-connected.md) space and
$f\colon D'\to X$ is continuous, then $(t,x)\mapsto R_t(f(x))$ is
continuous on $I\times D'$.

## Proof

*Away from the core.* Suppose $m_q(f(x))>0$. This persists on an
open neighbourhood of $x$. Throughout it the map has the continuous
formula $(t,y)\mapsto\alpha_q(t\,m_q(f(y)))$.

*On the core.* Suppose $f(x)$ is on the core and take a neighbourhood
$U$ of $f(x)$. By [metrizability](../metrizable.md) take a closed
neighbourhood $V$ of $f(x)$ in $U$. Choose a connected neighbourhood
$W$ of $x$ with $f(W)\subseteq V$.

For $y\in W$ with $f(y)$ on the core all the values $R_t(f(y))$ are
already in $V$. Otherwise $f(y)=\alpha_q(s)$ for some $s>0$. On $W$
the continuous function $m_q\circ f$ takes the values $0$ and $s$,
so it takes every value $ts$ with $0<t\le 1$. A positive value of
this coordinate specifies a unique point of $X$. Hence
$R_t(f(y))=\alpha_q(ts)\in f(W)$ for $0<t\le 1$. Closedness of $V$
gives the same inclusion in $V$ at $t=0$. Thus the image of
$I\times W$ lies in $U$, proving continuity at every $(t,x)$.
$\blacksquare$
