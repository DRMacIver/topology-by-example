---
name: 'A countable cover preserving finite intersections with almost every row'
kind: general
concerns:
  properties: [countable, partial-transversal-dichotomy]
  spaces: [baire-space]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.Bipolar.row_cover
---
## Statement

Let $X$ be countable and let $\mathcal I\subseteq 2^X$ equal its
[double orthogonal](transversal-orthogonal-ideal.md). Suppose
$b\mapsto B_b$ maps [Baire space](../spaces/baire-space/index.md)
onto $\mathcal I$ and each $\{b\mid x\in B_b\}$ is clopen.
Let $S_n\in\mathcal I^\perp$ for $n\in\mathbb N$.

Suppose that for every $A\in\mathcal I^\perp$ the set
$$
 R(A)=\{n\mid A\cap S_n\text{ is infinite}\}
$$
is finite. Then there are increasing sets $E_j\subseteq X$ with
each $R(E_j)$ finite such that every $A\in\mathcal I^\perp$ lies
in some $E_j$.

## Proof

Take $\mathcal H=\{B\subseteq X\mid R(B)\text{ is finite}\}$.
This is an ideal containing the finite sets, since $R$ is monotone
and $R(B\cup C)=R(B)\cup R(C)$.

By the [diagonal union criterion](transversal-diagonal-unions.md)
it suffices to rule out diagonal unions for $\mathcal I^\perp$
along any [ultrafilter](../glossary/filter-and-ultrafilter.md)
disjoint from $\mathcal H$. Suppose $D_j$ witness such unions.
Each $R(D_j)$ is infinite, so choose $n_j>j$ in $R(D_j)$. Then
$D_j\cap S_{n_j}$ is infinite and belongs to $\mathcal I^\perp$,
being a subset of $S_{n_j}$. Diagonal unions give
$$
 A=\bigcup_j(D_j\cap S_{n_j})\in\mathcal I^\perp.
$$
Now $R(A)$ contains the unbounded set of indices $n_j$, contrary
to the hypothesis. $\blacksquare$

The sets $E_j$ give a [single finite deletion in each row](transversal-cofinite-thinning.md)
after which every member of $\mathcal I^\perp$ misses all but
finitely many rows.
