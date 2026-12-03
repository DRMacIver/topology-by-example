---
name: No compatible complete metric
status: lean
lean: TopologyByExample.BernsteinPlane.not_completelyMetrizableSpace
---
## Statement

The space $A$ admits no compatible complete metric.

## Proof

Suppose for contradiction that $A$ admits a compatible complete metric. Since $A$ is [dense in $\mathbb{R}^2$](density.md), the theorem on [dense completely metrizable subspaces being $G_\delta$](../../../theorems/dense-completely-metrizable-gdelta.md) implies that $A = \bigcap_{n \in \mathbb{N}} U_n$ for a sequence of open sets $U_n \subseteq \mathbb{R}^2$. Taking complements gives $\mathbb{R}^2 \setminus A = \bigcup_{n \in \mathbb{N}} (\mathbb{R}^2 \setminus U_n)$, a countable union of closed subsets of $\mathbb{R}^2$.

Every closed subset $F \subseteq \mathbb{R}^2$ is σ-compact, since $F = \bigcup_{k \in \mathbb{N}} (F \cap \overline{B}(0, k + 1))$ is a countable union of closed bounded (hence compact) subsets of $\mathbb{R}^2$. Consequently $\mathbb{R}^2 \setminus A$ would be a countable union of σ-compact sets and hence σ-compact, contradicting that [$\mathbb{R}^2 \setminus A$ is not σ-compact](complement-not-sigma-compact.md). $\blacksquare$
