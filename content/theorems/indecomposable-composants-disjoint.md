---
name: Intersecting composants of an indecomposable continuum coincide
kind: general
status: lean
lean: TopologyByExample.IndecomposableSpace.composant_eq_of_inter_nonempty
references:
- source: nadler-continuum-theory
  locator: 11.17, p. 204
---
## Statement

Any two [composants](composants-dense.md) of an indecomposable space (a space
that cannot be written as the union of two proper compact connected subsets)
are equal or disjoint.

## Proof

The relation "$y \in C(x)$" (there exists a proper compact connected subset
containing $x$ and $y$) is symmetric. It is also transitive: if $A$ and $B$
are proper compact connected subsets containing $x, y$ and $y, z$ respectively,
then $A \cup B$ is compact and connected (since $y \in A \cap B$), and
indecomposability ensures $A \cup B \ne X$, so $z \in C(x)$.

If $w \in C(x) \cap C(y)$, then for every $u \in C(x)$, symmetry and
transitivity give $u \in C(x) \implies u \in C(w) \implies u \in C(y)$, so
$C(x) \subseteq C(y)$; exchanging the roles of $x$ and $y$ gives
$C(y) \subseteq C(x)$, hence $C(x) = C(y)$. $\blacksquare$
