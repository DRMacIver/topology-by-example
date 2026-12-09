---
name: A closed extension is prespectral iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: compact-open-basis
status: lean
lean: TopologyByExample.ClosedExtension.prespectralSpace_iff
---
## Statement

$X^+$ is [prespectral](../properties/compact-open-basis.md) if and only if $X$ is prespectral.

## Proof

The nonempty compact open subsets of $X^+$ are precisely the sets $K \cup \{p\}$ with $K \subseteq X$ compact and open (together with $\{p\}$), so compact open bases correspond directly. $\blacksquare$
