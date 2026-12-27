---
name: 'When the α-topology is submaximal'
kind: general
concerns:
  operators: [nowhere-dense-refinement]
  properties: [submaximal]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.submaximal_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
of $X$ is [submaximal](../properties/submaximal.md) if and only if
every dense subset of $X$ has dense interior.

## Proof

The [dense sets](nowhere-dense-refinement-dense.md) are unchanged.
For a dense set $A$, the [criterion for α-openness](nowhere-dense-refinement-open.md)
says $A\subseteq\operatorname{int}\overline{\operatorname{int} A}$.
This condition implies that $\overline{\operatorname{int} A}$ contains
a dense set, so equals $X$. Conversely if $\overline{\operatorname{int} A}=X$
the inclusion follows immediately. $\blacksquare$
