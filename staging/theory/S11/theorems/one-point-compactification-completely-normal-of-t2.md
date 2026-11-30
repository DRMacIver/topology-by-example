---
name: The one-point compactification of a completely normal, Hausdorff, weakly locally compact space is completely normal
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.completely-normal, ~arg1.t2, ~arg1.weakly-locally-compact, result.completely-normal]
status: lean
lean: TopologyByExample.completelyNormalSpace_onePoint
lean_proof: "fun _ _ _ ↦ TopologyByExample.completelyNormalSpace_onePoint"
---
## Statement

If $X$ is [completely normal](../properties/completely-normal.md), Hausdorff and
[weakly locally compact](../properties/weakly-locally-compact.md), then $X^*$ is completely normal.

## Proof

The space $X^*$ is [Hausdorff](one-point-compactification-t2.md) and
[compact](one-point-compactification-compact.md), so it is [normal](compact-t2-implies-normal.md).
It is T₁, since [Hausdorff spaces are T₁](t2-implies-t1.md), hence [R₀](t1-implies-r0.md), so it is
[completely regular](normal-r0-implies-completely-regular.md) and hence
[regular](completely-regular-implies-regular.md).

Let $s, t \subseteq X^*$ be separated: $\overline{s} \cap t = \emptyset = s \cap \overline{t}$. We find
disjoint open sets $U \supseteq s$ and $V \supseteq t$.

*The parts in $X$.* Let $s_0 = s \setminus \{\infty\}$ and $t_0 = t \setminus \{\infty\}$. The
closure of $s_0$ in $X$ is contained in $\overline{s} \cap X$, which misses $t_0$, and likewise with
$s$ and $t$ exchanged, so $s_0$ and $t_0$ are separated in $X$. Since $X$ is completely normal they
have disjoint open neighbourhoods $U_0$ and $V_0$ in $X$, which are open in $X^*$.

*The point $\infty$.* Since $s \cap t \subseteq \overline{s} \cap t = \emptyset$, the point $\infty$
lies in at most one of $s$ and $t$. If it lies in neither, take $U = U_0$ and $V = V_0$. Suppose
$\infty \in s$; the case $\infty \in t$ is the same with the roles of $s$ and $t$ exchanged. Then
$\infty \notin \overline{t}$, and by regularity there are disjoint open sets $W \ni \infty$ and
$W' \supseteq \overline{t}$. Take $U = U_0 \cup W$ and $V = V_0 \cap W'$: these are open, $U$
contains $s_0 \cup \{\infty\} = s$, $V$ contains $t_0 = t$, and they are disjoint, since
$U_0 \cap V_0 = \emptyset$ and $W \cap W' = \emptyset$. $\blacksquare$

The argument uses only that $X^*$ is regular and that the complement $X$ of the point $\infty$ is
a completely normal open subspace: any regular space with a point whose complement is a completely
normal open subspace is completely normal.
