---
name: A sum has countable π-character iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: countable-pi-character
status: lean
lean: TopologyByExample.CountablePiCharacter.sum
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ has [countable $\pi$-character](../properties/countable-pi-character.md) if and only if both summands do.

## Proof

*From the summands to the sum.* Each summand is open, so a local $\pi$-base
at $x$ in its summand consists of open sets in the sum. Every open
neighbourhood of $x$ in the sum meets that summand in a neighbourhood of
$x$, so the family still works.

*From the sum to the summands.* At $x\in X$ take a countable local
$\pi$-base in the sum and retain just the members contained in $X$.
Every open neighbourhood of $x$ in $X$ is open in the sum, so it contains
a retained member. The same argument applies to $Y$. $\blacksquare$
