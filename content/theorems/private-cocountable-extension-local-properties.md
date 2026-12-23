---
name: Properties of private co-countable extensions determined by the copies
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.semiregular, arg2.semiregular]
  - [~arg2.semiregular, result.semiregular]
  - [~result.nowhere-locally-compact, arg2.nowhere-locally-compact]
  - [~arg2.nowhere-locally-compact, result.nowhere-locally-compact]
  - [~result.baire, arg2.baire]
  - [~arg2.baire, result.baire]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.semiregularSpace_iff
lean_proof: >-
  ⟨TopologyByExample.PrivateCocountableExtension.semiregularSpace_iff.mp,
  TopologyByExample.PrivateCocountableExtension.semiregularSpace_iff.mpr,
  TopologyByExample.PrivateCocountableExtension.nowhereLocallyCompactSpace_iff.mp,
  TopologyByExample.PrivateCocountableExtension.nowhereLocallyCompactSpace_iff.mpr,
  TopologyByExample.PrivateCocountableExtension.baireSpace_iff.mp,
  TopologyByExample.PrivateCocountableExtension.baireSpace_iff.mpr⟩
---
## Statement

Let $X$ and $N$ be nonempty. The [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ is [semiregular](../properties/semiregular.md) if and only if $N$ is. The same holds for [nowhere locally
compact](../properties/nowhere-locally-compact.md) and [Baire](../properties/baire.md) spaces.

## Proof

*From $P(X,N)$ to $N$.* Each copy of $N$ is an open subspace, and all three properties pass to open subspaces.
Conversely, let $N$ have the property.

*Semiregular.* Copies are open and closed, so regular open sets of a copy are regular open in $P(X,N)$. Hence it
suffices to consider a point $x\in X$ and an open $U\ni x$. Let $W=U\cap X$, and let $M$ consist of $W$ and of the
copies over $W$ that are contained in $U$. Each $y\in W$ has a neighbourhood over which only countably many copies are
not contained in $M$. So $M$ is open. We show that $M$ is regular open. Copies not contained in $M$ are disjoint from
$M$ and so from $\overline M$. Let $y\in X$ be an interior point of $\overline M$. Then some copy that belongs to $y$
meets $\overline M$. This copy is contained in $M$, so $y\in W$. Hence $\operatorname{int}\overline M=M$.

*Nowhere locally compact.* Let $K$ be compact. An interior point of $K$ in $X$ would have a neighbourhood that
contains infinitely many copies. But $K$ [meets only finitely many](../operators/private-cocountable-extension.md). An
interior point of $K$ in a copy would be an interior point of the trace of $K$ in this copy, and this trace is
compact.

*Baire.* Every nonempty open set meets a copy of $N$. The trace of a dense open set on an open subspace is dense and
open. So a countable intersection of dense open sets is dense in every copy, and hence in $P(X,N)$. $\blacksquare$
