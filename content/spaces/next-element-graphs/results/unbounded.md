---
name: Unbounded next-element functions
order: 2
status: lean
lean: TopologyByExample.NextGraphs.next_unbounded
axioms: [bounding-number-aleph-one]
---
## Statement

Under [$\mathfrak b=\aleph_1$](../../../axioms/bounding-number-aleph-one.md)
no function $g:\mathbb N\to\mathbb N$ eventually dominates all the
next-element functions $q_\xi$.

## Proof

Suppose $g$ eventually dominates every $q_\xi$. Put $a_0=0$ and
$a_{j+1}=\max\{a_j,g(a_j)\}+1$. Fix $\xi$. For all sufficiently
large $j$ we have
$$
a_j\le q_\xi(a_j)\le g(a_j)<a_{j+1}.
$$
Thus $T_\xi$ meets every sufficiently late interval $[a_j,a_{j+1})$.
For large $n$, the $n+1$ intervals with $n\le j\le 2n$ supply
$n+1$ distinct members of $T_\xi$ below $a_{2n+1}$. Its increasing
enumeration, starting at index $0$, therefore satisfies
$f_\xi(n)<a_{2n+1}$. The same function $n\mapsto a_{2n+1}$
eventually dominates every $f_\xi$, contradicting the choice of the
family. $\blacksquare$
