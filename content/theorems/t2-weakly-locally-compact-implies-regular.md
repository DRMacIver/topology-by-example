---
name: Weakly locally compact Hausdorff spaces are regular
kind: implication
hypotheses: [t2, weakly-locally-compact]
conclusion: regular
status: lean
lean: instance
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
Hausdorff space is [regular](../properties/regular.md).

## Proof

Let $X$ be weakly locally compact and Hausdorff, let $F$ be closed and
$x \notin F$. Choose a compact set $K$ and an open set $W$ with
$x \in W \subseteq K$. The set $C = K \cap F$ is a closed subset of the compact
set $K$, hence compact, and $x \notin C$.

In a Hausdorff space a point $x$ and a compact set $C$ not containing it have
disjoint open neighbourhoods: for each $c \in C$ choose disjoint open sets
$U_c \ni x$ and $V_c \ni c$; finitely many $V_{c_1}, \dots, V_{c_k}$ cover $C$,
and $U = U_{c_1} \cap \dots \cap U_{c_k}$ and $V = V_{c_1} \cup \dots \cup V_{c_k}$
are disjoint. (If $C$ is empty take $U = X$ and $V = \emptyset$.)

Also $K$ is closed, being compact in a Hausdorff space (by the same argument,
each point outside $K$ has a neighbourhood missing $K$). Now let
$U' = U \cap W$, an open set containing $x$, and
$V' = V \cup (X \setminus K)$, an open set. It contains $F$: a point of $F$ in
$K$ lies in $C \subseteq V$, and a point of $F$ outside $K$ lies in
$X \setminus K$. And $U' \cap V' = \emptyset$, since $U \cap V = \emptyset$ and
$U' \subseteq W \subseteq K$. $\blacksquare$
