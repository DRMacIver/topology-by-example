---
name: A noncompact countably compact space has a small subspace with the same properties
kind: general
status: lean
lean: TopologyByExample.CompactHausdorff.exists_small_noncompact
concerns:
  properties: [countably-compact, compact]
---
## Statement

Let $A$ be a [countably compact](../properties/countably-compact.md) subset
of a space $X$. If $A$ is [not compact](../properties/compact.md), it contains a countably compact noncompact subset of cardinality at most
$\mathfrak c=2^{\aleph_0}$.

## Proof

Fix an open cover of $A$ without a finite subcover and choose a member
$U_a$ containing $a$ for each $a\in A$. For each finite $F\subseteq A$,
choose $b(F)\in A\setminus\bigcup_{a\in F}U_a$. For each sequence $s$ in
$A$, choose a cluster point $c(s)\in A$.

Start with $\{b(\varnothing)\}$. At each successor stage adjoin $b(F)$ for
all finite sets of points already chosen and $c(s)$ for all sequences of
such points. Take unions at limit stages. The set $B$ obtained at stage
$\omega_1$ has size at most $\mathfrak c$, since
$\mathfrak c^{\aleph_0}=\mathfrak c$ and $\aleph_1\leq\mathfrak c$.

Every countable subset of $B$ occurs together at some countable stage, since
the supremum of countably many countable ordinals is countable. Thus every
sequence in $B$ has its chosen cluster point there, making $B$ countably
compact. The sets $U_a$ for $a\in B$ cover $B$, and each finite subfamily
indexed by $F$ misses $b(F)\in B$. $\blacksquare$
