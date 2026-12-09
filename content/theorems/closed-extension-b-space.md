---
name: 'A closed extension is $B$-space iff the space is'
kind: transfer
operator: closed-extension
rule: iff-all
property: b-space
status: lean
lean: TopologyByExample.ClosedExtension.bSpace_iff
---
## Statement

$X^+$ is [$B$-space](../properties/b-space.md) if and only if $X$ is $B$-space.

## Proof

The principal upper set $\uparrow p = \{p\}$ is open, and for $x \in X$ the principal upper set in $X^+$ is $(\uparrow_X x) \cup \{p\}$, which is open in $X^+$ if and only if $\uparrow_X x$ is open in $X$. $\blacksquare$
