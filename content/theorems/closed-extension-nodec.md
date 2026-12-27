---
name: 'A closed extension is nodec iff the original space is discrete'
kind: transfer
operator: closed-extension
clauses:
  - [~result.nodec, arg1.discrete]
  - [~arg1.discrete, result.nodec]
status: lean
lean: TopologyByExample.ClosedExtension.nodec_iff
lean_proof: >-
  ⟨TopologyByExample.ClosedExtension.nodec_iff.mp,
  TopologyByExample.ClosedExtension.nodec_iff.mpr⟩
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+$ is
[nodec](../properties/nodec.md) if and only if $X$ is
[discrete](../properties/discrete.md).

## Proof

The copy of $X$ is closed and has empty interior since the new point
$p$ is dense. If $X^+$ is nodec, every subset of $X$ is therefore
closed, so $X$ is discrete.

Conversely a nowhere dense subset misses $p$, since $\{p\}$ is open.
If $X$ is discrete, this subset is closed in $X$, hence also in $X^+$. $\blacksquare$
