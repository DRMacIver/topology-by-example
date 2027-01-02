---
name: 'Assigning requests to lists of earlier labels'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.Lists.schedule
---
## Statement

On $S=\omega_2$ suppose $b,e$ satisfy the
[list conditions](alpha-scheduled-bounds.md).
Let $\mathfrak c=2^{\aleph_0}=\aleph_2$ and let $R$ be a nonempty
set with $|R|\le\mathfrak c$.

There is a function $f:S\to R$ such that for each $r\in R$ and
$u:\mathbb N\to S$, some $s$ outside the base satisfies
$$
 f(s)=r,\qquad u[\mathbb N]\subseteq e_s[\mathbb N].
$$

## Proof

There are at most $\aleph_2$ pairs $(r,u)$. Indeed,
$$
 |S^{\mathbb N}|=(2^{\aleph_0})^{\aleph_0}
 =2^{\aleph_0}=\aleph_2,\qquad
 |R|\cdot\aleph_2\le\aleph_2.
$$

Well-order the pairs in order type at most $\omega_2$.
At the step for $(r,u)$, the base and all labels chosen at
earlier steps form a set of size at most $\aleph_1$. By
[regularity of $\aleph_2$](../glossary/ordinal-and-cofinality.md)
they are bounded by some $a<\omega_2$. The second list condition
gives $s>a$ whose list contains every term of $u$. Choose such
an $s$ and set $f(s)=r$.

No label receives two assignments. Use a fixed element of $R$
at all unassigned labels, which is possible by nonemptiness.
$\blacksquare$
