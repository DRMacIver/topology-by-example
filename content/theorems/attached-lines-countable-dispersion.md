---
name: "Dispersion sets must meet every attached line"
kind: transfer
operator: attached-lines
clauses:
  - [~result.has-countable-dispersion-set, arg1.countable]
status: lean
lean: TopologyByExample.AttachedLines.not_dispersion
lean_proof: "fun h ↦ by_contra fun hn ↦ @TopologyByExample.AttachedLines.not_dispersion X _ ⟨hn⟩ h"
---
## Statement

If $L(X)$ with [attached lines](../operators/attached-lines.md)
has a [countable dispersion set](../properties/has-countable-dispersion-set.md),
then $X$ is [countable](../properties/countable.md).

## Proof

A line missed by a dispersion set would remain a nondegenerate
connected subset of its complement. Thus projection maps every
dispersion set onto $X$. $\blacksquare$
