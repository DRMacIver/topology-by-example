---
value: true
status: lean
lean: instance
---
## Proof

Every open set is a union of basic sets. Replacing each member of an open cover
by the basic sets of which it is the union gives a cover by basic sets, and a
finite subcover of that gives a finite subcover of the original cover: choose,
for each of its finitely many sets, a member of the original cover containing it.
So it suffices to show that every family of basic sets $\widehat{A_i}$,
$i \in I$, that covers $\beta\mathbb{N}$ has a finite subcover. Suppose that the sets $\widehat{A_i}$
cover $\beta\mathbb{N}$ but no finitely many of them do. We derive a
contradiction.

For all $i_1, \dots, i_k \in I$ the set
$\mathbb{N} \setminus (A_{i_1} \cup \dots \cup A_{i_k})$ is nonempty. Otherwise
every ultrafilter would contain $A_{i_1} \cup \dots \cup A_{i_k} = \mathbb{N}$
and hence one of $A_{i_1}, \dots, A_{i_k}$ (an ultrafilter containing none of
them would contain their complements, hence the intersection of the complements,
which is disjoint from their union), so that the finitely many sets
$\widehat{A_{i_1}}, \dots, \widehat{A_{i_k}}$ would cover $\beta\mathbb{N}$.

So the sets $\mathbb{N} \setminus A_i$, $i \in I$, have the finite intersection
property. By the ultrafilter lemma (every family of subsets of $\mathbb{N}$ with
the finite intersection property is contained in an ultrafilter), they are
contained in some ultrafilter $u$. Then $A_i \notin u$ for
every $i$, so $u$ lies in no $\widehat{A_i}$, which contradicts the assumption
that these sets cover $\beta\mathbb{N}$. $\blacksquare$
