---
name: Locally compact non-compact crowded zero-dimensional second-countable T₁ spaces
kind: characterisation
hypotheses: [locally-compact, ~compact, zero-dimensional, second-countable, t1, ~has-isolated-point]
spaces: [cantor-set-times-naturals]
status: lean
lean: TopologyByExample.Characterisations.locallyCompact_noncompact_crowded_zeroDim
---
## Statement

Every [locally compact](../properties/locally-compact.md), [non-compact](../properties/compact.md), [zero-dimensional](../properties/zero-dimensional.md), [second-countable](../properties/second-countable.md) [$T_1$](../properties/t1.md) space with [no isolated points](../properties/has-isolated-point.md) is homeomorphic to the [product of the Cantor set and the natural numbers](../spaces/cantor-set-times-naturals/index.md).

## Proof

Because $X$ is locally compact, zero-dimensional, and second-countable $T_1$, it has a countable basis of compact open sets and hence an increasing exhaustion $K_0 \subseteq K_1 \subseteq \cdots$ by compact open subsets with $\bigcup_n K_n = X$. Since $X$ is not compact, passing to a subsequence ensures each difference $C_n = K_{n+1} \setminus K_n$ (with $C_0 = K_0$) is a nonempty compact open subset. Each $C_n$ is a nonempty compact zero-dimensional second-countable $T_1$ space without isolated points, hence homeomorphic to $2^{\mathbb{N}}$ by [Brouwer's characterisation](brouwer-cantor-characterisation.md). As $X$ is the topological disjoint union $\bigsqcup_{n \in \mathbb{N}} C_n$, combining these homeomorphisms gives $X \cong 2^{\mathbb{N}} \times \mathbb{N}$. $\blacksquare$
