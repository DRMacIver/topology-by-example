---
name: Every subspace is paracompact
status: lean
lean: TopologyByExample.MichaelLine.paracompactSpace_subtype
order: 1
references:
  - {source: engelking, locator: "Example 5.1.22, p. 306", note: "the general modification of a topology, hereditarily paracompact for a metrizable space"}
  - {source: handbook-set-theoretic-topology, locator: "ch. 9 (Burke), Example 6.4(i), p. 391"}
---
## Statement

Every subspace of the Michael line $M$ is paracompact.

## Proof

Let $S \subseteq M$ and let $(U_a)_{a \in A}$ be a cover of $S$ by sets open in
$S$. We construct a locally finite cover of $S$ by sets open in $S$, each
contained in some $U_a$.

*A Euclidean open set around the rational points.* For $a \in A$ let $E_a$ be
the union of all Euclidean open sets $V \subseteq \mathbb{R}$ with
$V \cap S \subseteq U_a$; then $E_a$ is Euclidean open and $E_a \cap S \subseteq U_a$.
Let $G = \bigcup_a E_a$. Every rational $q \in S$ lies in $G$: $q$ lies in some
$U_a$, which is open in $S$, so $U_a \supseteq W \cap S$ for some neighbourhood
$W$ of $q$ in $M$, and $W$ contains an interval
$(q - \varepsilon, q + \varepsilon)$, whose trace on $S$ lies in $U_a$; so
$q \in E_a$. Hence every point of $S \setminus G$ is irrational.

*A refinement on $G$.* Give $G$ the Euclidean subspace topology. It is
metrizable, so it is paracompact (by the theorem that
[metrizable spaces are paracompact](../../../theorems/metrizable-implies-paracompact.md)).
The sets $E_a$ cover $G$, so there is a locally finite (in $G$) cover
$(W_a)_{a \in A}$ of $G$ by Euclidean open sets with $W_a \subseteq E_a$ (shrink
a locally finite open refinement, assigning each of its members to one $E_a$
containing it and taking unions). Each $W_a$ is open in $\mathbb{R}$, since $G$
is.

*The cover of $S$.* Take the sets $W_a \cap S$, $a \in A$, and the singletons
$\{x\}$, $x \in S \setminus G$. They are open in $S$: the $W_a$ are Euclidean
open, hence open in $M$, and each $x \in S \setminus G$ is irrational, hence
isolated. They cover $S$, since the $W_a$ cover $G$. Each lies in some $U_a$:
$W_a \cap S \subseteq E_a \cap S \subseteq U_a$, and $x \in S$ lies in some
$U_a$.

*Local finiteness.* Let $y \in S$. If $y \in G$, some Euclidean neighbourhood
$N \subseteq G$ of $y$ meets only finitely many $W_a$; then $N \cap S$ is a
neighbourhood of $y$ in $S$ meeting only finitely many $W_a \cap S$ and no
singleton $\{x\}$ with $x \notin G$. If $y \notin G$, then $y$ is irrational and
$\{y\}$ is a neighbourhood of $y$ in $S$; it meets no $W_a \cap S$, since
$W_a \subseteq G$, and only the singleton $\{y\}$ among the others.
$\blacksquare$
