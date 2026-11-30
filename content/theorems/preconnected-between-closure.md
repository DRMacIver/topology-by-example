---
name: A set between a preconnected set and its closure is preconnected
kind: general
status: lean
lean: IsPreconnected.subset_closure
---
## Statement

Let $X$ be a space and $S \subseteq T \subseteq \overline{S}$ subsets of $X$. If $S$
is not the union of two disjoint nonempty sets open in $S$, then neither is $T$.

## Proof

Suppose that $T = A \cup B$ with $A$ and $B$ disjoint, nonempty and open in $T$.
The sets $S \cap A$ and $S \cap B$ are disjoint, open in $S$, and their union is
$S$, so one of them is empty; exchanging the roles of $A$ and $B$ if necessary,
$S \cap A = \emptyset$. Write $A = T \cap U$ with $U$ open in $X$, and choose
$a \in A$. Since $a \in T \subseteq \overline{S}$, the open set $U$ containing $a$
meets $S$, at a point which lies in $T \cap U = A$, since $S \subseteq T$. This
contradicts $S \cap A = \emptyset$. $\blacksquare$
