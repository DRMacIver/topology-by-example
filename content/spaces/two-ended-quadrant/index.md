---
name: "Two-ended quadrant"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.TwoEndedQuadrant"
  module: TopologyByExample.Spaces.General.Bundle25
---
## Definition

Let $A = [0, \infty)^2$ with its Euclidean topology, and let the underlying set of the space $Q$ be
$A \cup \{c, r\}$, where $c$ and $r$ are two additional points. A set $U \subseteq Q$ is open if

- $U \cap A$ is open in $A$,
- whenever $c \in U$, there exists $N \ge 0$ such that $\{(x, y) \in A : x > N\} \subseteq U$, and
- whenever $r \in U$, there exists $N \ge 0$ such that $\{(x, y) \in A : y > N\} \subseteq U$.

These sets form a topology: the three conditions are preserved by unions, and by finite
intersections upon taking the maximum of the thresholds $N$. The subspace $A$ is open in $Q$ with
its Euclidean topology. The open sets
$$U_N = \{c\} \cup \{(x, y) \in A : x > N\}, \qquad V_N = \{r\} \cup \{(x, y) \in A : y > N\}$$
form neighbourhood bases at $c$ and at $r$.

## Description

The space is [contractible](contractible.md), [embedded-arc connected](embedded-arc-connected.md),
[first countable](first-countable.md), [locally Hausdorff](locally-hausdorff.md),
[semiregular](semiregular.md), and [sober](sober.md). From contractibility it follows that $Q$ is
acyclic (since [contractible spaces are acyclic](../../theorems/contractible-implies-acyclic.md)),
rationally acyclic (since
[acyclic spaces are rationally acyclic](../../theorems/acyclic-implies-rationally-acyclic.md)),
has finitely generated homology (since
[acyclic spaces have finitely generated homology](../../theorems/acyclic-implies-finitely-generated-homology.md)),
is path connected (since
[contractible spaces are path connected](../../theorems/contractible-implies-path-connected.md)),
and is weakly locally contractible and weakly locally simply connected (since
[contractible spaces are weakly locally contractible](../../theorems/contractible-implies-weakly-locally-contractible.md)
and
[weakly locally contractible spaces are weakly locally simply connected](../../theorems/weakly-locally-contractible-implies-weakly-locally-simply-connected.md)).
Being locally Hausdorff, it is T₁ (since
[locally Hausdorff spaces are T₁](../../theorems/locally-hausdorff-implies-t1.md)) and therefore
semi-Hausdorff (since
[semiregular T₁ spaces are semi-Hausdorff](../../theorems/t1-semiregular-implies-semi-hausdorff.md)).

However, $Q$ fails to have [unique sequential limits](unique-sequential-limits.md), because the
diagonal sequence $(n, n)$ converges to both $c$ and $r$, and it fails to have
[closed retracts](closed-retracts.md). Consequently it is
[not KC](../../theorems/kc-implies-unique-sequential-limits.md),
[not $k_2$-Hausdorff](../../theorems/k2-hausdorff-implies-unique-sequential-limits.md),
[not $k_1$-Hausdorff](../../theorems/k1-hausdorff-implies-kc-space.md), and
[does not have KC square](../../theorems/kc-square-implies-kc.md).
