---
name: A closed extension is well-filtered iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: well-filtered
status: lean
lean: TopologyByExample.ClosedExtension.wellFilteredSpace_iff
---
## Statement

$X^+$ is [well-filtered](../properties/well-filtered.md) if and only if $X$ is well-filtered.

## Proof

Every nonempty compact saturated subset of $X^+$ has the form $K \cup \{p\}$ with $K \subseteq X$ compact and saturated, and every nonempty open subset has the form $U \cup \{p\}$ with $U \subseteq X$ open, reducing well-filteredness directly to $X$. $\blacksquare$
