---
value: true
status: lean
lean: TopologyByExample.LiphamCone.SorgenfreyPlaneCone.completelyRegularSpace
---
## Proof

$Z$ is a subspace of $M \times C_u(F)$, and $M$ is metrizable, so it suffices
that $C_u(F)$ is completely regular. Let $w \in C_u(F)$ lie outside a closed set
$E$.

*The apex, $w = v$.* Some $\varepsilon > 0$ has no point of $E$ at height below
$\varepsilon$. The function equal to $\max(0, 1 - t/\varepsilon)$ at height $t$,
and to $1$ at $v$, is continuous, is $1$ at $w$ and vanishes on $E$.

*A point $w = (a, t)$ with $t > 0$.* There are an open set $U \ni a$ in $F$ and
$r \in (0, t)$ with $E$ disjoint from
$U \times \bigl((t - r, t + r) \cap (0, 1]\bigr)$. The Sorgenfrey plane is
completely regular, so there is a continuous $f \colon F \to [0, 1]$ with
$f(a) = 1$ that vanishes outside $U$. The function
$(x, s) \mapsto f(x) \max(0, 1 - |s - t|/r)$, extended by $0$ at $v$, is
continuous, is $1$ at $w$ and vanishes on $E$. $\blacksquare$
