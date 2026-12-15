---
name: "Walled two-ended quadrant"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.WalledQuadrant"
  module: TopologyByExample.Spaces.WalledTwoEndedQuadrant
---
## Definition

Let $A = [0, \infty)^2$ with its Euclidean topology. For each $m, n \in \mathbb{N}$, define the open
vertical strip $S_m = (m + 1/2, m + 1) \times [0, \infty)$ and the open horizontal strip
$T_n = [0, \infty) \times (n + 1/2, n + 1)$. Let the underlying set of the space $W$ be
$A \cup \{c, r\}$, where $c$ and $r$ are two additional points. A set $U \subseteq W$ is open if

- $U \cap A$ is open in $A$,
- whenever $c \in U$, there exists $N \in \mathbb{N}$ such that $\bigcup_{m \ge N} S_m \subseteq U$, and
- whenever $r \in U$, there exists $N \in \mathbb{N}$ such that $\bigcup_{n \ge N} T_n \subseteq U$.

These sets form a topology: the three conditions pass to unions, and to finite intersections by
taking the maximum of the indices $N$. The quadrant $A$ is open in $W$ with its Euclidean topology.
The open sets
$$U_N = \{c\} \cup \bigcup_{m \ge N} S_m, \qquad V_N = \{r\} \cup \bigcup_{n \ge N} T_n$$
form neighbourhood bases at $c$ and at $r$, avoiding the vertical walls
$\bigcup_{m \in \mathbb{N}} [m, m + 1/2] \times [0, \infty)$ and the horizontal walls
$\bigcup_{n \in \mathbb{N}} [0, \infty) \times [n, n + 1/2]$ respectively.

## Description

The space is [semiregular](semiregular.md) and has [closed retracts](closed-retracts.md), so it is
T₁ (since [spaces with closed retracts are T₁](../../theorems/closed-retracts-implies-t1.md)) and
semi-Hausdorff (since
[semiregular T₁ spaces are semi-Hausdorff](../../theorems/t1-semiregular-implies-semi-hausdorff.md)).
It fails to have [unique sequential limits](unique-sequential-limits.md), because the sequence
$(n + 3/4, n + 3/4)$ converges to both $c$ and $r$, so it is
[not KC](../../theorems/kc-implies-unique-sequential-limits.md),
[not $k_2$-Hausdorff](../../theorems/k2-hausdorff-implies-unique-sequential-limits.md),
[not $k_1$-Hausdorff](../../theorems/k1-hausdorff-implies-kc-space.md), and
[does not have KC square](../../theorems/kc-square-implies-kc.md). It is [not path connected](path-connected.md).
