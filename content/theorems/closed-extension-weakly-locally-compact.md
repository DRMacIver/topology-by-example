---
name: A closed extension is weakly locally compact iff the space is
kind: transfer
operator: closed-extension
rule: iff-all
property: weakly-locally-compact
status: lean
lean: TopologyByExample.ClosedExtension.weaklyLocallyCompactSpace_iff
---
## Statement

$X^+$ is [weakly locally compact](../properties/weakly-locally-compact.md) if and
only if $X$ is weakly locally compact.

## Proof

By the theorem that [a space is a closed subspace of its closed extension](closed-extension-closed-subspace.md), $X$ is a closed subset of $X^+$ carrying its
subspace topology. In particular the inclusion $X \to X^+$ is continuous, so a
compact subset of $X$ is compact in $X^+$; and if $L \subseteq X^+$ is compact,
then $L \cap X$ is a closed subset of $L$, hence compact, and so compact as a
subset of $X$.

*If $X$ is weakly locally compact.* The set $\{p\}$ is compact and open, so it is
a compact neighbourhood of $p$. Let $x \in X$, and let $K \subseteq X$ be compact
and contain an open set $U$ of $X$ with $x \in U$. Then $K \cup \{p\}$ is compact
in $X^+$, as the union of two compact sets, and contains the open set
$U \cup \{p\}$, which contains $x$.

*If $X^+$ is weakly locally compact.* Let $x \in X$, and let $L \subseteq X^+$ be
compact and contain an open set of $X^+$ containing $x$, which has the form
$U \cup \{p\}$ with $U$ open in $X$ and $x \in U$. Then $L \cap X$ is a compact
subset of $X$ containing $U$. $\blacksquare$
