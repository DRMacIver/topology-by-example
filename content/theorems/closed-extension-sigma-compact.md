---
name: A closed extension is σ-compact iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: sigma-compact
status: lean
lean: TopologyByExample.ClosedExtension.sigmaCompactSpace_iff
---
## Statement

$X^+$ is [σ-compact](../properties/sigma-compact.md) if and only if $X$ is
σ-compact.

## Proof

By the theorem that [a space is a closed subspace of its closed extension](closed-extension-closed-subspace.md), $X$ is a closed subset of $X^+$ carrying its
subspace topology. In particular the inclusion $X \to X^+$ is continuous, so a
compact subset of $X$ is compact in $X^+$; and if $L \subseteq X^+$ is compact,
then $L \cap X$ is a closed subset of $L$, hence compact, and so compact as a
subset of $X$.

*If $X$ is σ-compact.* If $X = \bigcup_n K_n$ with each $K_n$ compact in $X$, then
$X^+$ is the union of the compact sets $K_n$ and the compact set $\{p\}$.

*If $X^+$ is σ-compact.* If $X^+ = \bigcup_n L_n$ with each $L_n$ compact, then
$X = \bigcup_n (L_n \cap X)$, a countable union of compact subsets of $X$.
$\blacksquare$
