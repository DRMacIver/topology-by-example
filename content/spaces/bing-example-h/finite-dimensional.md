---
value: true
status: lean
lean: TopologyByExample.BingExampleH.finiteDimensional
---
Let $(U_i)_{i<m}$ be a finite open cover. Assign each point $x$ an
index $f(x)$ with $x\in U_{f(x)}$. For each $i$ put
$A_i=\{p:f(x_p)=i\}$ and let $H_i$ consist of those $y$ for which
$y(A_i)$ is odd. Each $H_i$ is clopen, since the spike at a distinguished
point can be required to fix parity at $A_i$.

The open sets
$$
W_i=(U_i\cap H_i)\setminus\bigcup_{j\ne i} H_j
$$
are disjoint and cover all distinguished points. Indeed, $x_p$ belongs
to precisely one $H_i$, for $i=f(x_p)$. Add each remaining point $x$
to $W_{f(x)}$. These points are isolated, so this gives a disjoint open
shrinking and the covering dimension is at most zero. $\blacksquare$
