---
name: 'A closed extension is $C$-space iff the space is'
kind: transfer
operator: closed-extension
rule: iff-all
property: c-space
status: lean
lean: TopologyByExample.ClosedExtension.cSpace_iff
---
## Statement

$X^+$ is [$C$-space](../properties/c-space.md) if and only if $X$ is $C$-space.

## Proof

The singleton $\{p\} = \uparrow p$ is open, and for $x \in X$ we have $\operatorname{int}_{X^+}((\uparrow_X y) \cup \{p\}) = \operatorname{int}_X(\uparrow_X y) \cup \{p\}$, matching the $C$-space condition on $X$. $\blacksquare$
