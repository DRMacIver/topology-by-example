---
name: 'Rational parameters with finite critical orbit'
status: lean
lean: TopologyByExample.finite_quadraticPostcriticalSet_rat_iff
order: 11
---
## Statement

For $c\in\mathbb Q$, the orbit of $0$ is finite exactly when
$c\in\{-2,-1,0\}$.

## Proof

Such a parameter is an [algebraic integer](integral-parameters.md),
so a rational one is an integer. It lies in $M$, whose
[real trace](real-trace.md) is $[-2,1/4]$. This leaves only the three
claimed possibilities. At $-2$ the orbit runs from $0$ to $-2$ to $2$
and stays at $2$. At $-1$ it alternates between $0$ and $-1$.
At $0$ it is fixed. $\blacksquare$
