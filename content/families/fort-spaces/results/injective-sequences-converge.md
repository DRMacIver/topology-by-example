---
name: 'Injective sequences converge to $\infty$'
status: lean
lean: TopologyByExample.FortSpaces.tendsto_infty_of_injective
order: 1
---
## Statement

In the Fort space on $X \cup \{\infty\}$, every injective sequence converges to
$\infty$.

## Proof

Let $(x_n)$ be an injective sequence and let $W$ be an open set containing $\infty$. Its
complement is finite, and since the sequence is injective, only finitely many $n$ have
$x_n$ in that complement. So $x_n \in W$ for all sufficiently large $n$.
$\blacksquare$
