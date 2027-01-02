---
name: 'Centred covers for the $\sigma$-finite chain condition under Martin’s axiom'
kind: general
axioms: [martins-axiom-aleph-one]
status: lean
lean: TopologyByExample.SetTheory.centred_cover_of_ma
concerns:
  properties: [scott, locally-compact]
---
## Statement

Assume [Martin’s axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md).
Let $P$ be a nonempty preorder and call two elements compatible if
they have a common upper bound. Suppose $P=\bigcup_{k\in\mathbb N} C_k$,
where every pairwise incompatible subset of each $C_k$ is finite.

Every family $(p_i)_{i\in I}$ in $P$ of size at most $\aleph_1$ is
covered by countably many centred sets. A set is centred if each
finite subset has an upper bound in $P$.

## Proof

Use conditions $s\subseteq\mathbb N\times I$ for which only finitely
many first coordinates occur and, for each $n$, the set
$\{p_i:(n,i)\in s\}$ has an upper bound $u_n(s)$ in $P$. Order
conditions by inclusion, with larger sets stronger.

Choose the bounds and group the conditions by a natural number $m$
strictly above all occupied coordinates and a list of $m$ indices
$k_n$ with $u_n(s)\in C_{k_n}$ for $n<m$. There are countably many
groups. In any infinite family in one group, apply the infinite
Ramsey theorem successively at the $m$ coordinates. At each step
one can retain an infinite family with pairwise compatible bounds
at that coordinate, since the incompatible alternative would give
an infinite pairwise incompatible subset of $C_{k_n}$. The union
of any two remaining conditions is a condition. Thus each antichain
meets each group in a finite set.

For each $i$ the requirement that $(n,i)$ occur for some $n$ is
open dense, since a fresh coordinate can be used. Apply Martin’s
axiom and take the union of the conditions in the resulting filter.
Each coordinate gives a centred family, since finitely many entries
occur together in one condition by directedness. The requirements
ensure that these families cover all the $p_i$. $\blacksquare$
