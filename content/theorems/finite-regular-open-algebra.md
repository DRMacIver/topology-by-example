---
name: "When the regular open algebra is finite"
kind: general
concerns: {properties: [countably-many-regular-open-sets]}
status: lean
lean: TopologyByExample.finite_regularOpen_iffs
---
## Statement

For any topological space $X$ the following conditions are equivalent.

1. $X$ has [countably many regular open sets](../properties/countably-many-regular-open-sets.md).
2. Every pairwise disjoint family of nonempty open sets is finite.
3. $X$ has finitely many irreducible components.
4. $X$ has finitely many regular open sets.

An irreducible component is a maximal nonempty [hyperconnected](../properties/hyperconnected.md)
subspace. Every nonempty hyperconnected subspace lies in one, by Zorn's
lemma. The components are closed, since closure preserves hyperconnectedness.

## Proof

For $1\Rightarrow2$, suppose there are pairwise disjoint nonempty
open sets $U_n$, $n\in\mathbb N$. For each $A\subseteq\mathbb N$ let
$$V_A=\operatorname{int}\overline{\bigcup_{n\in A}U_n}.$$
These sets are regular open. The set $U_n$ lies in $V_A$ when $n\in A$
and misses $V_A$ otherwise, since then it is open and disjoint from the
union. This gives uncountably many regular open sets.

For $2\Rightarrow3$, consider an open set $U$ that no finite family of
components covers. It contains disjoint nonempty open sets $V$ and $W$,
since otherwise $U$ itself would lie in a component. Both $V$ and
$U\setminus\overline V$ are nonempty, the latter containing $W$. At
least one of these two open sets still has no finite cover by
components. Indeed a finite union of components covering $V$ also
covers $\overline V$. Keep a piece with no such cover and set the other
aside. Starting from $X$, if it has no such cover, this construction
gives an infinite sequence of pairwise disjoint nonempty open sets
by taking the pieces set aside. Hence finitely many components cover $X$.
Every component is contained in one of these, since a hyperconnected
space covered by finitely many closed sets is contained in one of them.
Maximality gives equality.

For $3\Rightarrow4$, let $U$ be open. Its intersection with each
component it meets is dense in that component, by hyperconnectedness.
The union of those components is closed and contains $U$, so it equals
$\overline U$. Only finitely many such unions are possible, and a
regular open set is the interior of its closure.

The implication $4\Rightarrow1$ is immediate. $\blacksquare$
