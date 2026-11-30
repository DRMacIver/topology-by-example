---
name: Compact Hausdorff spaces are normal
kind: implication
hypotheses: [compact, t2]
conclusion: normal
status: lean
lean: instance
cross_ids:
  pi-base: [T000009, T000026, T000335]
  mathlib: NormalSpace.of_compactSpace_r1Space
---
## Statement

Every [compact](../properties/compact.md) Hausdorff space is
[normal](../properties/normal.md).

## Proof

Let $X$ be compact and Hausdorff.

*Claim: if $C \subseteq X$ is compact and $x \notin C$, then $x$ and $C$ have
disjoint open neighbourhoods.* For each $c \in C$ choose disjoint open sets
$U_c \ni x$ and $V_c \ni c$. Finitely many $V_{c_1}, \dots, V_{c_k}$ cover $C$;
then $U_{c_1} \cap \dots \cap U_{c_k}$ and $V_{c_1} \cup \dots \cup V_{c_k}$ are
disjoint open sets containing $x$ and $C$ (if $C$ is empty, take $X$ and
$\emptyset$).

Now let $A$ and $B$ be disjoint closed sets. They are compact, as closed subsets
of a compact space. For each $a \in A$ the claim gives disjoint open sets
$U_a \ni a$ and $V_a \supseteq B$. Finitely many $U_{a_1}, \dots, U_{a_m}$ cover
$A$. Then $U = U_{a_1} \cup \dots \cup U_{a_m}$ and
$V = V_{a_1} \cap \dots \cap V_{a_m}$ (with $V = X$ if $A$ is empty) are
disjoint open sets containing $A$ and $B$. $\blacksquare$
