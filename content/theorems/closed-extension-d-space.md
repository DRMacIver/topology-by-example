---
name: 'A closed extension is $d$-space iff the space is'
kind: transfer
operator: closed-extension
rule: iff-all
property: d-space
status: lean
lean: TopologyByExample.ClosedExtension.dSpace_iff
---
## Statement

$X^+$ is [$d$-space](../properties/d-space.md) if and only if $X$ is $d$-space.

## Proof

The adjoined point $p$ is the greatest element of $X^+$ in the specialisation order and $\{p\}$ is open. Every directed subset containing $p$ has least upper bound $p \in \{p\}$, while a directed subset $D \subseteq X$ has a least upper bound in its closure in $X^+$ if and only if it has one in $X$ (if $D$ had no upper bound in $X$, its least upper bound in $X^+$ would be $p$, which is isolated from $D$ by $\{p\}$). $\blacksquare$
