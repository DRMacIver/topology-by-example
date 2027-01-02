---
name: 'One increasing function exceeds the bounds on $\aleph_2$ lists infinitely often'
kind: general
axioms: [bounding-number-aleph-one]
status: lean
lean: TopologyByExample.Forcing.RowBounds.Lists.escapes
---
## Statement

Let $b:\mathbb N\to\omega_2$ and $e_s:\mathbb N\to\omega_2$
for $s<\omega_2$ satisfy the [list conditions](alpha-scheduled-bounds.md).
Assume [$\mathfrak b=\aleph_1$](../axioms/bounding-number-aleph-one.md).
Given arbitrary $g_s:\mathbb N\to\mathbb N$ for $s<\omega_2$,
there are $S\subseteq\omega_2$ of size $\aleph_2$, functions
$j_s:\mathbb N\to\mathbb N$ for $s\in S$ and one strictly
increasing $r:\mathbb N\to\mathbb N$ such that for every $s\in S$
$$
 e_s(j_s(k))=b(k)\quad\text{for all }k,\qquad
 g_s(j_s(k))<r(k)\quad\text{for infinitely many }k.
$$

## Proof

Apply the second list condition to the sequence $b$ itself.
The set $A$ of labels whose lists contain every base label is
[cofinal](../glossary/ordinal-and-cofinality.md) in $\omega_2$.
It has size $\aleph_2$, since the union of at most $\aleph_1$
initial segments of $\omega_2$ of size at most $\aleph_1$ has
size at most $\aleph_1$. For $s\in A$ choose $j_s(k)$ witnessing
the occurrence of $b(k)$.

Take an [unbounded family](bounding-dominating-splitting-numbers.md)
$(u_\xi)_{\xi<\omega_1}$ and set
$$
 r_\xi(k)=k+\max_{i\le k}u_\xi(i).
$$
These functions are strictly increasing and dominate the
corresponding $u_\xi$ pointwise. For each $s\in A$ some $r_\xi$
exceeds $k\mapsto g_s(j_s(k))$ infinitely often, since otherwise
this last function would bound all the $u_\xi$ eventually.
If each $\xi$ worked for at most $\aleph_1$ labels, their union
would have size at most $\aleph_1$. Thus one $\xi$ works for a
set $S$ of size $\aleph_2$. Take $r=r_\xi$. $\blacksquare$

The [tower construction](alpha-interval-tower.md) uses the same
$r$ for all these labels.
