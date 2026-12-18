---
name: 'Attaching lines reflects trivial first homology'
kind: transfer
operator: attached-lines
clauses:
  - [~result.trivial-first-homology, arg1.trivial-first-homology]
status: lean
lean: TopologyByExample.AttachedLines.trivialFirst
---
## Statement

If the space with [attached lines](../operators/attached-lines.md) $L(X)$
has [trivial first homology](../properties/trivial-first-homology.md), then so does $X$.

## Proof

The [homotopy equivalence](attached-lines-homotopy-equivalence.md)
induces isomorphisms of integral homology groups in every degree. $\blacksquare$
