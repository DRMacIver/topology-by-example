---
name: "Biconnected, P-space implies Coherent"
kind: implication
hypotheses: [biconnected, p-space]
conclusion: coherent
status: lean
lean: TopologyByExample.BiconnectedPCoherent.coherentSpace
---
## Statement

Every [biconnected](../properties/biconnected.md) [P-space](../properties/p-space.md) is [coherent](../properties/coherent.md).

## Proof

Let $X$ be a biconnected P-space. Call a point $d$ a *partner* of a point $a$ if
$d \ne a$ and $a \in \overline{\{d\}}$, that is, if every open set containing $a$
contains $d$. In that case $\{a, d\}$ is connected.

*(a) At most one point of $X$ has infinitely many partners.* Suppose that $a \ne c$ both
have infinitely many. Choose a partner $d$ of $a$ with $d \ne c$, and then a partner $e$
of $c$ with $e \ne a$ and $e \ne d$. Then $\{a, d\}$ and $\{c, e\}$ are disjoint connected
sets with two points each. This is impossible, since
[of two disjoint connected subsets of a biconnected space one has at most one point](disjoint-connected-subsets-of-biconnected.md).

*(b) If $K$ is compact and $D \subseteq K$ is countably infinite, then some point of $K$
has infinitely many partners in $D$.* Suppose not. For $a \in K$ let $W_a$ be the
intersection of the sets $X \setminus \overline{\{d\}}$ over all $d \in D$ with
$a \notin \overline{\{d\}}$. It contains $a$, and it is open because $X$ is a P-space. If
$d \in D \cap W_a$, then $a \in \overline{\{d\}}$, so $d$ is $a$ or a partner of $a$. So
$D \cap W_a$ is finite. Finitely many of the sets $W_a$ cover $K$, so $D$ is finite, a
contradiction.

Now let $K_1$ and $K_2$ be compact sets. If $K_1 \cap K_2$ is finite, it is compact.
Otherwise let $D$ be a countably infinite subset of it. By (b) there are points
of $K_1$ and of $K_2$ with infinitely many partners in $D$, and by (a) they are the same
point $c$. So $c \in K_1 \cap K_2$, and $c$ is the only point of $X$ with infinitely many
partners.

Let $U$ be an open set containing $c$. Then $K_1 \setminus U$ is finite: otherwise it has
a countably infinite subset, and by (b) and (a) infinitely many points of that subset are
partners of $c$; but every partner of $c$ lies in $U$. Given an open cover of
$K_1 \cap K_2$, a member containing $c$ therefore contains all but finitely many points of
$K_1 \cap K_2$, and finitely many further members cover the rest. So $K_1 \cap K_2$ is
compact. In particular this holds when $K_1$ and $K_2$ are saturated. $\blacksquare$
