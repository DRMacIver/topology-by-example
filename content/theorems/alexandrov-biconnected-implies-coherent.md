---
name: "Alexandrov, Biconnected implies Coherent"
kind: implication
hypotheses: [alexandrov, biconnected]
conclusion: coherent
status: lean
lean: TopologyByExample.AlexandrovBiconnectedCoherent.coherentSpace
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) [biconnected](../properties/biconnected.md) space is [coherent](../properties/coherent.md).

## Proof

Let $X$ be an Alexandrov biconnected space. Every point $a \in X$ has a least
open neighbourhood $U_a$. It is compact, since a member of an open cover of $U_a$
that contains $a$ contains all of $U_a$. If $b \in U_a$, then every open set
containing $a$ contains $b$, so $\{a, b\}$ is connected.

*Reduction.* Let $K_1$ and $K_2$ be compact saturated sets. An intersection of open
sets is open here, so $K_1$ and $K_2$ are open, and $U_a \subseteq K_i$ for every
$a \in K_i$. By compactness each $K_i$ is a union of finitely many of these sets
$U_a$. So $K_1 \cap K_2$ is a union of finitely many sets $U_a \cap U_c$, and it is
enough to show that every set $W = U_a \cap U_c$ is compact.

*The sets $U_a \cap U_c$ are compact.* Suppose that $W$ is not compact. If $a \in U_c$,
then $U_a \subseteq U_c$ and $W = U_a$ is compact, so $a \notin U_c$; likewise
$c \notin U_a$. In particular $a \ne c$. The set $W$ is nonempty, so choose
$w_1 \in W$. As $W$ is open, $U_{w_1} \subseteq W$, and the two sets differ because
$U_{w_1}$ is compact. Choose $w_2 \in W \setminus U_{w_1}$; then $w_2 \ne w_1$. Neither
$a$ nor $c$ lies in $W$, so the four points $a, c, w_1, w_2$ are distinct. Since
$w_1 \in U_a$ and $w_2 \in U_c$, the sets $\{a, w_1\}$ and $\{c, w_2\}$ are connected.
They are disjoint and have two points each, which is impossible, since
[of two disjoint connected subsets of a biconnected space one has at most one point](disjoint-connected-subsets-of-biconnected.md).
So $W$ is compact. $\blacksquare$
