---
name: The Kolmogorov quotient of an Alexandrov nodec space is submaximal
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~arg1.alexandrov, ~arg1.nodec, result.submaximal]
status: lean
lean: TopologyByExample.NodecSpace.quotient_submaximal
lean_proof: "fun h ↦ @TopologyByExample.NodecSpace.quotient_submaximal _ _ h"
---
## Statement

If $X$ is [Alexandrov](../properties/alexandrov.md) and
[nodec](../properties/nodec.md), then its
[Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is [submaximal](../properties/submaximal.md).

## Proof

The quotient is [Alexandrov](kolmogorov-quotient-alexandrov.md),
[nodec](kolmogorov-quotient-nodec.md) and
[$T_0$](kolmogorov-quotient-t0.md).
It is therefore [$T_D$](alexandrov-t0-implies-t-d.md) and hence
[$T_{1/2}$](nodec-td-imply-t-half.md). In Alexandrov spaces this
[implies submaximality](alexandrov-t-half-imply-submaximal.md). $\blacksquare$
