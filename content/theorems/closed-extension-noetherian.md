---
name: A closed extension is Noetherian iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: noetherian
status: lean
lean: TopologyByExample.ClosedExtension.noetherianSpace_iff
---
## Statement

$X^+$ is [Noetherian](../properties/noetherian.md) if and only if $X$ is Noetherian.

## Proof

The nonempty open subsets of $X^+$ are the sets $U \cup \{p\}$ for open $U \subseteq X$, and $U \cup \{p\}$ is compact in $X^+$ if and only if $U$ is compact in $X$. $\blacksquare$
