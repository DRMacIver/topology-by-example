---
name: "Completely normal, Noetherian implies Radial"
kind: implication
hypotheses: [completely-normal, noetherian]
conclusion: radial
status: lean
lean: TopologyByExample.CompletelyNormalNoetherianRadial.radialSpace_of_completelyNormal_of_noetherian
---
## Statement

Every [completely normal](../properties/completely-normal.md) [Noetherian](../properties/noetherian.md) space is [radial](../properties/radial.md).

## Proof

Let $X$ be completely normal and Noetherian. Every descending chain of closed sets
stabilises, so every nonempty family of closed sets has a minimal member. Let
$A \subseteq X$ and $x \in \overline{A}$.

*A small piece of $A$.* Among the closed sets $\overline{A \cap U}$, with $U$ an open
set containing $x$, choose a minimal one $\overline{A \cap U_0}$, and put
$B = A \cap U_0$. Let $U$ be any open set containing $x$. Then
$\overline{A \cap U \cap U_0} \subseteq \overline{B}$, and the two are equal by minimality,
so
$$B \subseteq \overline{A \cap U}.$$
Also $B \cap U = A \cap U_0 \cap U$ is nonempty, because $x \in \overline{A}$.

If $x \in \overline{\{b\}}$ for some $b \in B$, then every open set containing $x$
contains $b$, and the constant sequence with value $b$ converges to $x$. From now on
suppose that $x \notin \overline{\{b\}}$ for every $b \in B$.

*Every $b \in B$ lies in $\overline{\{x\}}$.* Otherwise $\{b\}$ and $\{x\}$ are separated,
so there are disjoint open sets $V \ni b$ and $U \ni x$. Then $V$ misses $A \cap U$, so
$b \notin \overline{A \cap U}$, contradicting $B \subseteq \overline{A \cap U}$.

*For $b, b' \in B$, one of $\overline{\{b\}}$ and $\overline{\{b'\}}$ contains the other.*
Otherwise $b \notin \overline{\{b'\}}$ and $b' \notin \overline{\{b\}}$, so $\{b\}$ and
$\{b'\}$ are separated and there are disjoint open sets $V \ni b$ and $V' \ni b'$. Since
$b, b' \in \overline{\{x\}}$, both $V$ and $V'$ contain $x$, a contradiction.

*The sequence.* So the closures $\overline{\{b\}}$, $b \in B$, form a chain, and every
nonempty subfamily has a least member, so inclusion well-orders them. Choose one point
of $B$ for each of these closures, and order the chosen points by inclusion of their
closures. This is a nonempty well-ordered set $S \subseteq A$. Let $U$ be an open set
containing $x$, and take $b \in B \cap U$. The chosen point $b_0$ with
$\overline{\{b_0\}} = \overline{\{b\}}$ lies in $U$, since $b \in \overline{\{b_0\}}$. If
$s \in S$ comes after $b_0$, then $b_0 \in \overline{\{s\}}$, so $s \in U$. So $S$, listed in
increasing order, is a transfinite sequence of points of $A$ converging to $x$.
$\blacksquare$
