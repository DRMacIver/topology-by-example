---
name: Properties of co-countable extensions determined by the copies
kind: transfer
operator: cocountable-extension
conditions: [arg2.nonempty]
clauses:
  - [~result.semiregular, arg2.semiregular]
  - [~arg2.semiregular, result.semiregular]
  - [~result.strongly-choquet, arg2.strongly-choquet]
  - [~arg2.strongly-choquet, result.strongly-choquet]
  - [~result.nowhere-locally-compact, arg2.nowhere-locally-compact]
  - [~arg2.nowhere-locally-compact, result.nowhere-locally-compact]
  - [~result.baire, arg2.baire]
  - [~arg2.baire, result.baire]
status: lean
lean: TopologyByExample.CocountableExtension.stronglyChoquetSpace_iff
lean_proof: >-
  ⟨TopologyByExample.CocountableExtension.semiregularSpace_iff.mp,
  TopologyByExample.CocountableExtension.semiregularSpace_iff.mpr,
  TopologyByExample.CocountableExtension.stronglyChoquetSpace_iff.mp,
  TopologyByExample.CocountableExtension.stronglyChoquetSpace_iff.mpr,
  TopologyByExample.CocountableExtension.nowhereLocallyCompactSpace_iff.mp,
  TopologyByExample.CocountableExtension.nowhereLocallyCompactSpace_iff.mpr,
  fun h ↦ @TopologyByExample.CocountableExtension.baireSpace_reflect X Y _ _ h,
  fun h ↦ @TopologyByExample.CocountableExtension.baireSpace X Y _ _ _ h⟩
---
## Statement

Let $N$ be nonempty. The [co-countable extension](../operators/cocountable-extension.md) $C(X,N)$ is
[semiregular](../properties/semiregular.md) if and only if $N$ is. The same holds for [strongly
Choquet](../properties/strongly-choquet.md), [nowhere locally compact](../properties/nowhere-locally-compact.md) and
[Baire](../properties/baire.md) spaces.

## Proof

*From $C(X,N)$ to $N$.* Each copy of $N$ is an open subspace of $C(X,N)$. Semiregularity,
nowhere local compactness and the Baire property pass to open subspaces. So does the strong Choquet property, because
every play in an open subspace is also a play in the whole space. Conversely, let $N$ have the property.

*Semiregular.* Copies are open and closed, so regular open sets of a copy are regular open in $C(X,N)$. Hence it
suffices to consider a point $x\in X$ and an open $U\ni x$. Let $W=U\cap X$, and let $M$ consist of $W$ and of the
copies over $W$ that are contained in $U$. Each $y\in W$ has a neighbourhood over which only countably many copies are
not contained in $M$. So $M$ is open. We show that $M$ is regular open. Copies not contained in $M$ are disjoint from
$M$ and so from $\overline M$. Let $y\in X$ be an interior point of $\overline M$. Then some copy that belongs to $y$
meets $\overline M$. This copy is contained in $M$, so $y\in W$. Hence $\operatorname{int}\overline M=M$.

*Strongly Choquet.* As long as the first player marks points of $X$, the second player answers with the given
neighbourhood. When a point of a copy is marked for the first time, she continues with the winning strategy in this
copy. If this happens, then all later sets lie in the copy, and their intersection is nonempty. Otherwise each set
played by the first player contains all but countably many free copies. So the intersection of these sets contains a
copy, and it is nonempty.

*Nowhere locally compact.* Let $K$ be compact. An interior point of $K$ in $X$ would have a neighbourhood that
contains infinitely many copies. But $K$ [meets only finitely many](../operators/cocountable-extension.md). An
interior point of $K$ in a copy would be an interior point of the trace of $K$ in this copy, and this trace is
compact.

*Baire.* Every nonempty open set meets a copy of $N$. The trace of a dense open set on an open subspace is dense and
open. So a countable intersection of dense open sets is dense in every copy, and hence in $C(X,N)$. $\blacksquare$
