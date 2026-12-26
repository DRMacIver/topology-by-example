---
name: Attaching lines preserves and reflects contractibility
kind: transfer
operator: attached-lines
rule: iff-all
property: contractible
status: lean
lean: TopologyByExample.AttachedLines.contractible_iff
---
## Statement

The space with [attached lines](../operators/attached-lines.md) $L(X)$
is [contractible](../properties/contractible.md) if and only if $X$ is.

## Proof

Simultaneously contracting the lines onto their origins gives a
[homotopy equivalence](attached-lines-homotopy-equivalence.md)
with $X$. Contractibility is invariant under homotopy equivalence.
$\blacksquare$
