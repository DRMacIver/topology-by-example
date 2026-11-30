---
name: 'Homeomorphic to the half-line $[0, \infty)$'
status: lean
lean: TopologyByExample.HalfOpenInterval.nonempty_homeomorph_Ici
order: 1
---
## Statement

The interval $J = [0, 1)$ is homeomorphic to the closed half-line
$[0, \infty) = \{s \in \mathbb{R} : s \ge 0\}$, with the topology it inherits
from the real line.

## Proof

Define $\varphi : J \to [0, \infty)$ by $\varphi(t) = t / (1 - t)$ and
$\psi : [0, \infty) \to J$ by $\psi(s) = s / (1 + s)$. For $t \in J$ the
denominator $1 - t$ is positive, so $\varphi(t) \ge 0$; for $s \ge 0$,
$0 \le s/(1 + s) < 1$. Both maps are continuous, being quotients of continuous
functions with nonvanishing denominators. For $t \in J$,
$1 + \varphi(t) = 1/(1 - t)$, so $\psi(\varphi(t)) = t$; for $s \ge 0$,
$1 - \psi(s) = 1/(1 + s)$, so $\varphi(\psi(s)) = s$. So $\varphi$ is a
homeomorphism with inverse $\psi$. $\blacksquare$
