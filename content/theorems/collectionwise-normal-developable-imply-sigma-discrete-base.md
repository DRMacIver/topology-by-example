---
name: 'A σ-discrete base from a development'
kind: implication
hypotheses: [collectionwise-normal, developable]
conclusion: sigma-discrete-base
status: lean
lean: TopologyByExample.SigmaDiscreteBase.of_developable
---
## Statement

Every [collectionwise normal](../properties/collectionwise-normal.md)
[developable](../properties/developable.md) space has a
[σ-discrete base](../properties/sigma-discrete-base.md).

## Proof

Take a development. By the
[discrete refinement argument](collectionwise-normal-development-sigma-discrete-base.md),
each of its covers has an open refinement covering the space
which is a countable union of discrete families. Take all these
families together. For $x\in U$ open there is a stage at which
every original member containing $x$ lies inside $U$. The same
holds for each refining member containing $x$, giving a base. $\blacksquare$
