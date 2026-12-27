---
name: 'Pseudocompact discrete tail extensions have finite rows'
kind: transfer
operator: discrete-tail-extension
clauses:
  - [~result.pseudocompact, arg1.finite]
status: lean
lean: TopologyByExample.DiscreteTailExtension.finite_of_pseudocompact
---
## Statement

If the [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [pseudocompact](../properties/pseudocompact.md),
then $X$ is [finite](../properties/finite.md).

## Proof

An infinite row admits an unbounded real function, by assigning
successive integers to countably many distinct points and zero
elsewhere. The row is clopen and discrete, so extending by zero off
it would give an unbounded continuous real function on $D_\omega(X)$. $\blacksquare$
