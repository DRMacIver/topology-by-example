---
name: A closed extension is coherent iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: coherent
status: lean
lean: TopologyByExample.ClosedExtension.coherentSpace_iff
---
## Statement

$X^+$ is [coherent](../properties/coherent.md) if and only if $X$ is coherent.

## Proof

Every nonempty compact saturated subset of $X^+$ has the form $K \cup \{p\}$ with $K \subseteq X$ compact and saturated, and $(K_1 \cup \{p\}) \cap (K_2 \cup \{p\}) = (K_1 \cap K_2) \cup \{p\}$ is compact if and only if $K_1 \cap K_2$ is compact in $X$. $\blacksquare$
