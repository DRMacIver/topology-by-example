---
name: "Failure of σ-closed-discreteness in a private co-countable extension"
kind: transfer
operator: private-cocountable-extension
clauses:
  - [~result.sigma-closed-discrete]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.not_sigmaClosedDiscrete
---
## Statement

For nonempty $X,N$, the [private co-countable extension](../operators/private-cocountable-extension.md)
of $X$ by $N$ is not [σ-closed-discrete](../properties/sigma-closed-discrete.md).

## Proof

In a σ-closed-discrete space every subset is
[$G_\delta$](sigma-closed-discrete-all-subsets-gdelta.md).
The [original singletons](private-cocountable-extension-gdelta-points.md) violate this. $\blacksquare$
