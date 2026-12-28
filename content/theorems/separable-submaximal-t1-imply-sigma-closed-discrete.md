---
name: 'Separable submaximal $T_1$ spaces are σ-closed-discrete'
kind: implication
hypotheses: [separable, submaximal, t1]
conclusion: sigma-closed-discrete
status: lean
lean: TopologyByExample.SubmaximalSpace.sigmaClosedDiscrete
---
## Statement

Every [separable](../properties/separable.md)
[submaximal](../properties/submaximal.md) [$T_1$](../properties/t1.md)
space is [σ-closed-discrete](../properties/sigma-closed-discrete.md).

## Proof

In the [discrete cover](separable-submaximal-imply-sigma-discrete.md)
given by a countable dense set and its complement, the complement
is already closed. Each of the singletons covering the dense set
is closed by $T_1$. $\blacksquare$
