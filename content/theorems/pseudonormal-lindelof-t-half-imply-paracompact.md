---
name: 'Pseudonormal Lindelöf $T_{1/2}$ spaces are paracompact'
kind: implication
hypotheses: [pseudonormal, lindelof, t-half]
conclusion: paracompact
status: lean
lean: TopologyByExample.MinimalCompact.para_half
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[Lindelöf](../properties/lindelof.md)
[$T_{1/2}$](../properties/t-half.md) space is
[paracompact](../properties/paracompact.md).

## Proof

Each point [specialises to a closed point](t-half-closed-specialisations.md).
Apply the [closed class criterion](pseudonormal-small-closed-classes-paracompact.md)
using these singletons. $\blacksquare$
