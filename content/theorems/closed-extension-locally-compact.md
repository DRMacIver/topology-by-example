---
name: A closed extension is locally compact iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: locally-compact
status: lean
lean: TopologyByExample.ClosedExtension.locallyCompactSpace_iff
---
## Statement

$X^+$ is [locally compact](../properties/locally-compact.md) if and only if $X$ is locally compact.

## Proof

The singleton $\{p\}$ is a compact open neighbourhood of $p$, and compact neighbourhood bases at points $x \in X$ correspond via $K \mapsto K \cup \{p\}$ to compact neighbourhood bases in $X$. $\blacksquare$
