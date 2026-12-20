---
name: The Δ-system lemma for finite sets
kind: general
status: lean
lean: TopologyByExample.Morita.exists_deltaSystem
---
## Statement

Let $\kappa$ be a regular uncountable cardinal, $S\subseteq A$
a set of size at least $\kappa$, and $(F_a)_{a\in A}$ a family
of finite subsets of a set $I$. There are a set $T\subseteq S$
of size at least $\kappa$ and a finite set $R$ contained in each
$F_a$ for $a\in T$ such that the sets $F_a\setminus R$ for
$a\in T$ are pairwise disjoint. Such a family is called a
*$\Delta$-system* with root $R$.

## Proof

By regularity, some size $n$ occurs on at least $\kappa$ indices
in $S$. Restrict to those indices and induct on $n$. For $n=0$
take $R=\varnothing$.

Suppose $n>0$. If some $i\in I$ occurs in at least $\kappa$ of the
sets, restrict to the corresponding indices and delete $i$ from each
set. Apply induction, then put $i$ back into the root.

Otherwise select $\kappa$ distinct indices in succession, keeping
the sets disjoint. At each stage fewer than $\kappa$ points of $I$
have been used and each rules out fewer than $\kappa$ indices.
Regularity leaves an index available. This gives the required family
with empty root. $\blacksquare$
