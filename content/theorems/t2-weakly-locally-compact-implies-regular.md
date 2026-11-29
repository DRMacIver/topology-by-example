---
name: Weakly locally compact Hausdorff spaces are regular
kind: implication
hypotheses: [t2, weakly-locally-compact]
conclusion: regular
status: lean
lean: instance
cross_ids:
  pi-base: [T000196, T000610, T000115, T000146]
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
Hausdorff space is [regular](../properties/regular.md).

## Proof

Let $X$ be weakly locally compact and Hausdorff. We first prove a lemma.

*Claim: if $C \subseteq X$ is compact and $x \notin C$, then $x$ and $C$ have
disjoint open neighbourhoods.* For each $c \in C$ choose disjoint open sets
$U_c \ni x$ and $V_c \ni c$. Finitely many $V_{c_1}, \dots, V_{c_k}$ cover $C$,
and then $U = U_{c_1} \cap \dots \cap U_{c_k}$ and
$V = V_{c_1} \cup \dots \cup V_{c_k}$ are disjoint open sets containing $x$ and
$C$ respectively. (If $C$ is empty, take $U = X$ and $V = \emptyset$.)

Applying the claim to each point outside a compact set $C$ shows that $C$ is
closed.

Now let $F$ be closed and $x \notin F$. Choose a compact set $K$ and an open set
$W$ with $x \in W \subseteq K$. The set $C = K \cap F$ is a closed subset of the
compact set $K$, hence compact, and $x \notin C$. By the claim there are disjoint
open sets $U \ni x$ and $V \supseteq C$. Also $K$ is closed, being compact. Let
$U' = U \cap W$
and $V' = V \cup (X \setminus K)$. Then $U'$ is an open set containing $x$, and
$V'$ is open. It contains $F$: a point of $F$ in $K$ lies in $C \subseteq V$, and
a point of $F$ outside $K$ lies in $X \setminus K$. Finally
$U' \cap V' = \emptyset$, since $U \cap V = \emptyset$ and
$U' \subseteq W \subseteq K$. $\blacksquare$
