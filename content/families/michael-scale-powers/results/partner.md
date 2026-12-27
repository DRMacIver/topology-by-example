---
name: 'A Lindelöf modification times a Hurewicz space'
order: 19
status: lean
lean: TopologyByExample.MichaelScale.Family.partner
---
## Statement

If $M(A)$ is Lindelöf and $Y$ is Hurewicz, then $M(A)\times Y$
is Menger.

## Proof

Use $K_n$ from the [tail argument](tail.md) for cover $n$.
The Hurewicz selections give cutoffs $k(n)$ valid eventually
at each $y$. By the [Lindelöf test](bounds.md) only countably
many enumerations are eventually bounded by $k$. All others
exceed it infinitely often, so all their pairs are covered.
Treat the countably many remaining copies separately by
partitioning the rounds into infinite sets and adding the
corresponding finite selections. $\blacksquare$
