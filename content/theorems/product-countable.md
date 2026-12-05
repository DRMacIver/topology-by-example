---
name: A product of two nonempty spaces is countable iff both factors are
kind: transfer
operator: product
rule: iff-all
property: countable
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
axioms: []
status: lean
lean: TopologyByExample.countable_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [countable](../properties/countable.md)
if and only if $X$ and $Y$ are both countable.

## Proof

*If $X$ and $Y$ are countable.* Choose injections $f : X \to \mathbb{N}$ and
$g : Y \to \mathbb{N}$. The map $(x, y) \mapsto (f(x), g(y))$ injects
$X \times Y$ into the countable set $\mathbb{N} \times \mathbb{N}$, so
$X \times Y$ is countable.

*If $X \times Y$ is countable.* Choose $y_0 \in Y$ and $x_0 \in X$. The maps
$x \mapsto (x, y_0)$ and $y \mapsto (x_0, y)$ inject $X$ and $Y$ into
$X \times Y$, so both $X$ and $Y$ are countable. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction
only: if $Y$ is empty, then $X \times Y$ is empty and hence countable for every
space $X$.
