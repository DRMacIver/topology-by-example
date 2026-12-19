---
name: Avoiding finite lists after adding a Laver real
kind: general
status: lean
lean: TopologyByExample.Forcing.AgreementSlalom.avoid
---
## Statement

Let $M$ be a countable transitive model of ZFC. In $M$ take a family
$X\subseteq\omega^\omega$ satisfying the bound and separation hypotheses
of the [sparse agreement principle](sparse-agreement-borel-conjecture.md).
There is no restriction here on the size of $X$.

Add a Laver real $f$. In the extension let $(A_n)_{n\in\omega}$ be a
sequence with $A_n\subseteq\{0,\ldots,f(n)\}$ and $|A_n|\le w(n)$ for
a function $w$ in $M$.
There is a set $C\subseteq X$ countable in $M$ such that
$x(f(n))\notin A_n$ for all sufficiently large $n$ whenever
$x\in X\setminus C$.

## Proof

A Laver condition is a tree of finite sequences with a stem, above
which each node has infinitely many immediate successors. Work below
a condition forcing the bounds on the lists. At a node $t$ of length
$n$ above or equal to the stem, a successor $t^\frown k$ fixes
$f(n)=k$. On its subtree, pure decision for a finite set of alternatives
allows us to decide $A_n=A(k)$ while keeping that successor as stem.

Thin the successors so that at most $w(n)$ members of $X$ have
$x(k)\in A(k)$ infinitely often along the retained successors.
Indeed, for each $m$ colour $k$ by the set of length-$m$ prefixes of
members $x$ for which $x(k)\in A(k)$. There are only finitely many
colours since $x(i)\le i$. Successive infinite homogeneous subsets
and a diagonal choice make each of these colours eventually constant.
If $w(n)+1$ members hit infinitely often, take $m$ beyond a separating
coordinate for each pair. For every sufficiently late retained $k$,
each of the chosen prefixes has an extension hitting $A(k)$.
Separation makes the corresponding values distinct, which is impossible.

Join the selected subtrees and repeat at all their nodes, proceeding
one level at a time. The union of the finite exceptional sets over
the nodes of the resulting tree is countable in $M$. For any fixed
$x$ outside this union, at each node only finitely many successors
give a hit. Below any stronger tree one can prune these successors
above its stem, leaving a Laver tree. Such refinements are dense,
so the generic branch eventually avoids the lists for this $x$.
$\blacksquare$
