---
name: 'Extending maps to the ambient power'
status: lean
lean: TopologyByExample.HomogeneousSigma.extend
order: 17
when: [second-countable]
---
## Statement

If $X$ is second countable and $Y$ is a second countable $T_1$
space, every continuous map $S(X,I)\to Y$ extends continuously
to $X^A$.

## Proof

Use the [factorization](factorization.md) through $X^E$.
Restriction to $E$ is continuous on all of $X^A$, so composing
it with the map $X^E\to Y$ gives the required extension. $\blacksquare$
