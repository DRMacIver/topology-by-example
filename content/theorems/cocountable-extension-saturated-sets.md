---
name: Compact saturated sets in co-countable extensions
kind: transfer
operator: cocountable-extension
clauses:
  - [~result.coherent, arg1.coherent]
  - [~result.coherent, arg2.coherent]
  - [~arg1.coherent, ~arg2.coherent, result.coherent]
  - [~result.well-filtered, arg1.well-filtered]
  - [~result.well-filtered, arg2.well-filtered]
  - [~arg1.well-filtered, ~arg2.well-filtered, result.well-filtered]
status: lean
lean: TopologyByExample.CocountableExtension.wellFilteredSpace_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.CocountableExtension.coherentSpace_iff.mp h).1,
  fun h ↦ (TopologyByExample.CocountableExtension.coherentSpace_iff.mp h).2,
  fun h k ↦ TopologyByExample.CocountableExtension.coherentSpace_iff.mpr ⟨h, k⟩,
  fun h ↦ (TopologyByExample.CocountableExtension.wellFilteredSpace_iff.mp h).1,
  fun h ↦ (TopologyByExample.CocountableExtension.wellFilteredSpace_iff.mp h).2,
  fun h k ↦ TopologyByExample.CocountableExtension.wellFilteredSpace_iff.mpr ⟨h, k⟩⟩
---
## Statement

The [co-countable extension](../operators/cocountable-extension.md) $C(X,N)$ is [coherent](../properties/coherent.md)
if and only if $X$ and $N$ are. It is [well-filtered](../properties/well-filtered.md) if and only if $X$ and $N$ are.

## Proof

A set is *saturated* if it is an intersection of open sets. The trace of a saturated set on a subspace is saturated.

*Saturated subsets of $X$ and of a copy are saturated in $C(X,N)$.* Let $S\subseteq X$ be saturated in $X$. Then $S$
is the intersection of the sets consisting of $W$ and all copies over $W$, for open $W\supseteq S$, and the
complements of single copies. For a saturated subset of a copy the claim holds because copies are open.

*From $C(X,N)$ to $X$ and $N$.* Let $Z$ be $X$ or a copy of $N$. By the claim, compact saturated subsets of $Z$ are
compact and saturated in $C(X,N)$, and each open subset of $Z$ is the trace of an open set. So both properties pass to
$Z$.

*Coherence.* Let $K$ and $L$ be compact and saturated in $C(X,N)$. Then $K\cap L$ [meets only finitely many
copies](../operators/cocountable-extension.md). Its trace on $X$ and on each copy is the intersection of two compact
saturated sets and hence compact. So $K\cap L$ is compact.

*Well-filteredness.* Let $\mathcal K$ be a filtered family of compact saturated sets, and let $U$ be an open set with
$\bigcap\mathcal K\subseteq U$. The traces of the members of $\mathcal K$ on $X$ form a filtered family of compact
saturated sets with intersection in $U\cap X$. So there is $K\in\mathcal K$ with $K\cap X\subseteq U$. The set $K$
meets only finitely many copies. For each of them some member of $\mathcal K$ has its trace on this copy contained in
$U$. Choose $L\in\mathcal K$ contained in $K$ and in these finitely many members. Then $L\subseteq U$. $\blacksquare$
