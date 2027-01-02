---
name: 'The five tests on triples of ideals pass to countable products'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Triple.supports_columns
---
## Statement

For a sequence of ideals $I_i$ on $\mathbb N$ write
$$
 \prod_i I_i=\{S\subseteq\mathbb N^2:\forall i,\ S_i\in I_i\},
 \qquad S_i=\{j:(i,j)\in S\}.
$$
Identify $\mathbb N^2$ with $\mathbb N$ by a fixed bijection.
Take a sequence of nested triples $B_i\subseteq H_i\subseteq T_i$
of ideals containing the finite sets, allowing full ideals.

If each triple passes the [test](alpha-triple-tests.md) for a
given $\alpha$-property then so does
$(\prod_i B_i,\prod_i H_i,\prod_i T_i)$.

## Proof

*Fullness and tallness.* Products of full ideals are full. In an
infinite set having some infinite section, thin that section using
tallness of the corresponding ideal. If every section is finite,
the whole set belongs to the product. This proves tallness for
products of tall ideals.

*Disjoint subunions.* Let $a_n$ be disjoint members of $\prod_i B_i$.
Start with $E_0=\mathbb N$. Given $E_i$ infinite, apply the
subunion hypothesis for $B_i$ to the sections $(a_n)_i$ with
$n\in E_i$. Choose an infinite $E_{i+1}\subseteq E_i$ for which
$$
 \bigcup_{n\in E_{i+1}}(a_n)_i\in B_i.
$$
Take distinct $n_i\in E_i$. At each column $i$ only finitely
many $n_j$ can lie outside $E_{i+1}$. The corresponding finitely
many extra sections belong to $B_i$, so
$\bigcup_j a_{n_j}\in\prod_i B_i$.

*Infinite intersections.* Let $b_n$ be infinite members of
$\prod_i T_i$. If for some $i$ the section $(b_n)_i$ is infinite
for infinitely many indices $n$, apply the hypothesis for $T_i$
to those sections.
A witness supported on that one column suffices.

Otherwise each column has an infinite section in only finitely many
rows. At stage $k$ choose a previously unused index $n_k$ such that
$b_{n_k}$ has finite sections at every $i<k$. Delete those sections.
The union of the remaining parts meets each $b_{n_k}$ infinitely, and at
column $i$ it uses only the finitely many sections from stages
$k\le i$. It therefore belongs to the product. These arguments
cover every entry of the table. $\blacksquare$
