---
value: true
status: lean
lean: TopologyByExample.EarringTorus.Example.semiContractible
---
We deform $X$ onto $K$ by first moving every copy of the earring through
the pinch. Throughout, fix $K$ and take angles on the collar modulo $1$.

*One turn.* At time $u\in I$ send $c(r,t)$ to $c(r,t+ur)$ and send
$$
d(t,z)\longmapsto
\begin{cases}
d(t+u,z) & t+u\le 1,\\
b(t+u-1) & t+u\ge 1.
\end{cases}
$$
The formulas agree at $t+u=1$ since $d(1,z)=b(0)$. They agree on the
rim since $d(t,o)=b(t)$. At time $1$ every $d(t,z)$ has reached $b(t)$.

*Collapse the collar.* Now decrease $v$ from $1$ to $0$, using
$$
c(r,t)\longmapsto c(vr,t+vr),\qquad
d(t,z)\longmapsto c(v,t+v).
$$
At $v=1$ these are the final maps of the first stage.
At $v=0$ both images equal $a(t)$. The formulas in each stage respect
the identifications and are continuous on the summands by pasting.
They give continuous homotopies on $X$ since taking the product of a
quotient map with the identity of the compact interval preserves quotient maps.

*Contract a neighbourhood.* For $x\in X$ take a contractible open
neighbourhood $U$ of $p(x)$ in $K$. Such a neighbourhood exists since
$K$ is a [CW complex](../higman-four-block-complex/cw-complex.md)
and [CW complexes are locally contractible](../../theorems/cw-complex-implies-locally-contractible.md).
The deformation restricted to $p^{-1}(U)$ ends in $U$. Following it
by a contraction of $U$ contracts this neighbourhood of $x$ in $X$.
$\blacksquare$
