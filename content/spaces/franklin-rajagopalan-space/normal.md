---
value: true
status: lean
lean: TopologyByExample.FranklinRajagopalan.instNormalSpace
---
## Proof

Let $A$ and $B$ be disjoint closed sets. By the result that
[of two disjoint closed sets, one has bounded indices](results/disjoint-closed-sets-one-bounded.md),
and exchanging the roles of $A$ and $B$ if necessary, every index in $A$ is at
most some index $\alpha$. Then $A$ is compact, since
[closed sets with bounded indices are compact](results/closed-sets-bounded-indices-compact.md).

The space is regular, since it is [Hausdorff](t2.md) and
[weakly locally compact](weakly-locally-compact.md) and
[weakly locally compact Hausdorff spaces are regular](../../theorems/t2-weakly-locally-compact-implies-regular.md).
So for each $a \in A$ there are disjoint open sets $U_a \ni a$ and
$V_a \supseteq B$. Finitely many of the $U_a$, say $U_{a_1}, \dots, U_{a_k}$,
cover $A$. Then $U = U_{a_1} \cup \dots \cup U_{a_k}$ and
$V = V_{a_1} \cap \dots \cap V_{a_k}$ are disjoint open sets with $A \subseteq U$
and $B \subseteq V$ (if $A$ is empty, take $U = \emptyset$ and $V = X$).
$\blacksquare$
