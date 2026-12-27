---
name: 'When two neighbourhoods meet'
order: 1
status: lean
lean: TopologyByExample.FiniteTests.Data.disjoint_iff
---
## Statement

The neighbourhoods $V(y,J,k)$ and $V(z,L,l)$ are disjoint if
and only if some $i\in J\cap L$ satisfies $p_i(y)\ne p_i(z)$.

## Proof

*Sufficiency.* A common record would have to give two different
answers at $i$. The tips differ, so neither is in both neighbourhoods.

*Necessity.* If the prescriptions agree on $J\cap L$, combine them
on $J\cup L$. The resulting record at height $\max(k,l)$ belongs
to both neighbourhoods. $\blacksquare$
