---
name: Nonscattered Corson compact spaces contain Cantor sets
kind: implication
hypotheses: [corson-compact, ~scattered]
conclusion: contains-cantor-set
status: lean
lean: TopologyByExample.ContainsCantorSet.of_corsonCompact
---
## Statement

Every [Corson compact](../properties/corson-compact.md) space that is
not [scattered](../properties/scattered.md)
[contains a Cantor set](../properties/contains-cantor-set.md).

## Proof

Choose a nonempty subspace $S$ without isolated points. Each $x\in S$
lies in the closure of $S\setminus\{x\}$. Since a Corson compact space is
[Fréchet–Urysohn](corson-compact-implies-frechet-urysohn.md), choose for
each $x$ a sequence in $S\setminus\{x\}$ converging to $x$.

Start with one point of $S$. At each step adjoin all terms of the
sequences chosen for the points obtained so far. The union $T$ after
countably many steps is countable and has no isolated points. Its
closure $K$ also has no isolated points, since an isolated point of $K$
would belong to $T$ by density and would be isolated there.

The closed subspace $K$ is compact, and restricting the embedding into a
$\Sigma$-product of real lines shows that $K$ is Corson compact. It is
[metrizable by separability](corson-compact-separable-implies-metrizable.md).
It is uncountable, since every
[countable compact Hausdorff space is scattered](compact-t2-countable-implies-scattered.md)
and $K$ is nonempty with no isolated points. Thus $K$
[contains a Cantor set](uncountable-compact-metrizable-cantor.md).
$\blacksquare$
