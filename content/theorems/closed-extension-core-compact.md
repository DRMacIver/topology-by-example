---
name: A closed extension is core-compact iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: core-compact
status: lean
lean: TopologyByExample.ClosedExtension.coreCompactSpace_iff
---
## Statement

$X^+$ is [core-compact](../properties/core-compact.md) if and only if $X$ is core-compact.

## Proof

The singleton $\{p\}$ is compact open, and for open subsets $V, U \subseteq X$, $V \cup \{p\} \ll U \cup \{p\}$ in $X^+$ holds if and only if $V \ll U$ in $X$. $\blacksquare$
