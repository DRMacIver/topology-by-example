---
name: Bisequentiality of compact traces under PFA
kind: general
concerns:
  properties: [k-menger]
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.trace
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Let $X$ be
[$k$-Menger](../properties/k-menger.md). Suppose an
[ultrafilter](../glossary/filter-and-ultrafilter.md) $q$ on $X$
contains a countable set $B$ and the complement of every compact
set. There are decreasing sets $S_n\in q$, all contained in $B$,
such that each compact set is disjoint from some $S_n$.

In other words, the ideal on $B$ consisting of subsets contained
in compact sets is bisequential. At any ultrafilter disjoint from
the ideal, a decreasing sequence in that ultrafilter suffices to
avoid each member of the ideal eventually.

## Proof

For each $A\in q$ take $S_A=A\cap B$. This is in $q$, so it lies
in no compact set. By [selection for open covers](bisequential-open-tests.md)
these samples satisfy the second of the
[two incompatible tests](bisequential-compact-tests.md).
The space is [$k$-Lindelöf](k-menger-implies-k-lindelof.md),
so the first test must fail. Thus some countable family
$\mathcal F\subseteq q$ has no compact set meeting all its samples.

List this family with repetitions if necessary. Let $S_n$ be the
intersection of $B$ with the first $n+1$ terms. These sets belong
to $q$ and decrease. A compact set misses some sample and hence
every $S_n$ from that term onwards. $\blacksquare$
