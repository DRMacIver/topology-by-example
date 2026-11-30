---
name: In a regular space, the union of a compact set and a clopen set can be separated from a disjoint closed set
kind: general
status: lean
lean: TopologyByExample.separatedNhds_union_of_isCompact_of_isClopen
concerns:
  properties: [regular, normal]
---
## Statement

Let $Z$ be a [regular](../properties/regular.md) space, let $K \subseteq Z$ be
compact, let $N \subseteq Z$ be open and closed, and let $B \subseteq Z$ be closed
with $K \cap B = \emptyset$ and $N \cap B = \emptyset$. Then there are disjoint
open sets $U \supseteq K \cup N$ and $V \supseteq B$.

## Proof

For each $k \in K$ regularity gives disjoint open sets $U_k \ni k$ and
$V_k \supseteq B$. Finitely many of the $U_k$, say $U_{k_1}, \dots, U_{k_m}$,
cover $K$. Then $U' = U_{k_1} \cup \dots \cup U_{k_m}$ and
$V' = V_{k_1} \cap \dots \cap V_{k_m}$ are disjoint open sets with
$K \subseteq U'$ and $B \subseteq V'$ (if $K$ is empty, take $U' = \emptyset$ and
$V' = Z$). Let $U = U' \cup N$ and $V = V' \setminus N$. Both are open, since $N$
is open and closed. They are disjoint, since $U' \cap V' = \emptyset$ and $V$
misses $N$. Finally $K \cup N \subseteq U$, and $B \subseteq V$ since $B$ misses
$N$. $\blacksquare$
