---
name: 'Interval indicators obstruct $\Sigma$-product embeddings'
order: 9
status: lean
lean: TopologyByExample.OrdinalFunction.steps_obstruct
when: [after-first]
---
## Statement

Let $\alpha>1$ and fix $y\in G\setminus\{0\}$. Suppose
$S\subseteq H_\alpha(G)$ contains the zero function and, for every
$a<b<\kappa$, the function equal to $y$ on $(a,b]$ and zero
elsewhere. Then $S$ does not embed in any
[$\Sigma$-product](../../../theorems/sigma-product-local-intersections.md)
of first countable spaces.

## Proof

Suppose such an embedding exists. At zero take the neighbourhoods
$U_i=\{f\in S:f(i)\ne y\}$ for $i<\kappa$. Since
$\aleph_\alpha\ge\aleph_2$ and $\aleph_2$ is regular, the
[common neighbourhood theorem](../../../theorems/sigma-product-local-intersections.md)
gives $T\subseteq[0,\kappa)$ of size at least $\aleph_2$ and a
neighbourhood $V$ of zero in $S$ such that each $f\in V$ fails
only countably many of the tests indexed by $T$.

Take a finite $D\subseteq K$ such that vanishing on $D$ suffices
for membership in $V$ within $S$. Partition $T$ by the finite list
of truth values $d\le i$ for $d\in D$. One part has size at least
$\aleph_2$. Let $a$ be its least element and $b$ its element of
index $\omega_1$ in increasing order, counting from zero.
Then $(a,b]$ misses $D$ and contains uncountably many members of $T$.
This interval is clopen as the difference of two clopen cuts.
Its indicator with value $y$ belongs to $V$ and fails uncountably
many of the tests, a contradiction. $\blacksquare$
