---
name: A one-point compactification is Hausdorff iff the space is Hausdorff and weakly locally compact
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.t2, arg1.t2]
  - [~result.t2, arg1.weakly-locally-compact]
  - [~arg1.t2, ~arg1.weakly-locally-compact, result.t2]
status: lean
lean: TopologyByExample.t2Space_onePoint_iff
lean_proof: "⟨fun h ↦ (TopologyByExample.t2Space_onePoint_iff.1 h).1, fun h ↦ (TopologyByExample.t2Space_onePoint_iff.1 h).2, fun h₁ h₂ ↦ TopologyByExample.t2Space_onePoint_iff.2 ⟨h₁, h₂⟩⟩"
---
## Statement

$X^*$ is Hausdorff if and only if $X$ is Hausdorff and
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

*If $X$ is Hausdorff and weakly locally compact.* Two points of $X$ have disjoint
open neighbourhoods in $X$, which are open in $X^*$. Let $x \in X$. Choose a
compact $K \subseteq X$ containing an open set $U$ of $X$ with $x \in U$. Since
$X$ is Hausdorff, $K$ is closed in $X$, so $\{\infty\} \cup (X \setminus K)$ is an
open neighbourhood of $\infty$, disjoint from $U$.

*If $X^*$ is Hausdorff.* Then so is its subspace $X$, since disjoint open
neighbourhoods of two points of $X$ meet $X$ in disjoint open neighbourhoods. Let
$x \in X$, and choose disjoint open sets $U \ni x$ and $V \ni \infty$ of $X^*$.
Then $U \cap X$ is open in $X$, $K = X \setminus V$ is compact, and $K$ contains
$U \cap X$, since $U$ and $V$ are disjoint. So $x$ has a compact neighbourhood in
$X$, and $X$ is weakly locally compact. $\blacksquare$
