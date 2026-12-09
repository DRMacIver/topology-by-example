---
name: A closed extension is sober iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: sober
status: lean
lean: TopologyByExample.ClosedExtension.soberSpace_iff
---
## Statement

$X^+$ is [sober](../properties/sober.md) if and only if $X$ is sober.

## Proof

The closed subsets of $X^+$ are $X^+ = \overline{\{p\}}$ together with the closed subsets of $X$, so sobriety of $X^+$ is equivalent to sobriety of $X$. $\blacksquare$
