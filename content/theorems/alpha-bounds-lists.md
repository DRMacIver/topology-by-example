---
name: 'Cofinal repetitions of countable lists under CH'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.exists_lists
---
## Statement

Let $M$ be a countable transitive model of ZFC and the
[continuum hypothesis](../axioms/ch.md). Put $\kappa=\omega_2^M$,
the least [ordinal](../glossary/ordinal-and-cofinality.md) of size
$\aleph_2$ in $M$. Transitivity means that every element of a set
in $M$ also belongs to $M$. Countability of $M$ is external,
while its cardinals are computed using the functions in $M$.

There are maps $b:\omega\to\kappa$ and $e:\kappa\times\omega\to\kappa$
in $M$ with $b(j)=j$ for all $j$ and the following properties.
Write $e_s(k)=e(s,k)$.

* If $s\notin b[\omega]$, then $e_s(k)<s$ for all $k$.
* For every $u:\omega\to\kappa$ in $M$ and every $a<\kappa$ there
  is an $s$ with $a<s<\kappa$ and $e_s=u$.

## Proof

Work in $M$. Every countable set of labels is bounded in $\kappa$.
Indeed, the union of countably many ordinals below $\kappa$, each
of size at most $\aleph_1$, still has size at most $\aleph_1$.
For each $\beta<\kappa$ there are at most
$$
 \aleph_1^{\aleph_0}
 = (2^{\aleph_0})^{\aleph_0}
 = 2^{\aleph_0}
 = \aleph_1
$$
sequences in $\beta$. Taking the union over $\beta$ gives at most
$\aleph_2$ sequences in $\kappa$, and the constant sequences give
as many.

Let $X$ be the set of all functions $\omega\to\kappa$. Choose a
bijection of $\kappa$ onto $X\times\kappa$ and let $u_s$ be the
first component of the image of $s$. Each sequence occurs on a
set of indices of size $\aleph_2$, hence
cofinally often. Take $b(j)=j$ and put
$$
 e_s(k)=
 \begin{cases}
 u_s(k) & \text{if }u_s(k)<s,\\
 0 & \text{otherwise}.
 \end{cases}
$$
If $s\ge\omega$ both choices are below $s$. Given $u$ and $a$,
choose an occurrence $s$ of $u$ above $a$ and above a bound for
its range. Every entry survives the replacement. $\blacksquare$

In particular these maps satisfy the
[list conditions](alpha-scheduled-bounds.md), which require only
inclusion of ranges in the second clause.
