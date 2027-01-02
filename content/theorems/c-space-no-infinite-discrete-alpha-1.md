---
name: 'A $C$-space with no infinite discrete subspace has $\alpha_1$'
kind: implication
hypotheses: [c-space, no-infinite-discrete-subspace]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.one_of_cSpace_noInfiniteDiscreteSubspace
---
## Statement

Every [$C$-space](../properties/c-space.md) with
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
has [$\alpha_1$](../properties/alpha-1.md).

## Proof

By the [countable traces criterion](alpha-one-neighbourhood-traces.md)
it suffices to give a countable base for the traces of the neighbourhoods
of any point $x$ on any countable set $D$.
Write $\le$ for the [specialisation preorder](../glossary/specialisation-preorder.md)
and put $T_p=D\cap\uparrow p$ for each point $p$.

*Countable refinements.* Call a family $A$ of points *small* if some
countable $B\subseteq A$ satisfies
$$
\forall p\in A\quad\exists q\in B\quad T_q\subseteq T_p.
$$
A countable union of small families is small, by taking the union of
their countable refinements.

Any family whose traces are linearly ordered by inclusion is small.
A least trace suffices if there is one. Otherwise, for each $d\in D$
omitted by some trace, choose a point of the family whose trace omits $d$.
Given any $T_p$, take a strictly smaller trace and let $d$ lie in the
difference. The chosen trace omitting $d$ cannot contain $T_p$, so
it must lie inside $T_p$.

*Splitting a family.* Suppose $A$ is not small. For some $d,e\in D$
both families
$$
\{p\in A:d\in T_p,\ e\notin T_p\},
\qquad
\{p\in A:e\in T_p,\ d\notin T_p\}
$$
must fail to be small. Indeed, remove all the small families of these
forms over the countably many pairs. If the remaining traces were
linearly ordered, $A$ would be small. Two incomparable remaining traces
give the desired pair by taking one point of each difference.

*An infinite discrete subspace.* Repeat this splitting, at step $n$
using $d_n,e_n$. Take $p_n$ in the first family and continue inside
the second. Then $p_n\le d_n$ and $p_n\not\le e_n$, while every
later point lies below $e_n$ and fails to lie below $d_n$.
In particular the points are distinct.
The open set
$$
X\setminus\left(\overline{\{e_n\}}\ \cup\
          \bigcup_{i<n}\overline{\{d_i\}}\right)
$$
isolates $p_n$ among the chosen points, a contradiction.

Thus every family is small. Apply this to the points $p$ for which
$\uparrow p$ is a neighbourhood of $x$. These principal upper sets are
a neighbourhood base by the $C$-space property, so the countable
refinement gives the required base of traces. $\blacksquare$

In particular every Noetherian $C$-space has $\alpha_1$, since a
[Noetherian space has no infinite discrete subspace](noetherian-implies-no-infinite-discrete-subspace.md).
