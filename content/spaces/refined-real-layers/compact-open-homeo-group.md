---
value: false
status: lean
lean: TopologyByExample.Spaces.RealLayeredSpace.refined_not_cog
---
Let $f_n(k,t)=(k,t+n)$. Suppose a compact set $K$ is contained in an
open set $U$. The open cones $\uparrow x$ for $x\in K$ have a finite
subcover of $K$. In each of these finitely many cones only finitely
many points lie outside $U$.

Fix one such cone and an exceptional point $z$ in it. For all large
$n$ we have $f_n(x)\not\le z$, since on the level of $z$ the lower
endpoint of $\uparrow f_n(x)$ increases by $n$. Hence
$f_n[\uparrow x]$ misses $z$ and stays in $\uparrow x$. Taking a
common bound gives $f_n[K]\subseteq U$ eventually. This proves
compact-open convergence to the identity.

For $n>0$, however, $f_n^{-1}(x)$ lies outside $\uparrow x$.
The compact singleton $\{x\}$ therefore detects failure of convergence
of the inverses. $\blacksquare$
