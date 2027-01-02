---
name: 'Local homotopy of parallel paths from finite torsion-free fundamental groups'
kind: implication
hypotheses: [finite-fundamental-group, torsion-free-fundamental-group]
conclusion: local-path-homotopy
status: lean
lean: TopologyByExample.CWComplexes.SemilocallySimple.of_finite_torsionFree
---
## Statement

If the fundamental groups of $X$ are
[finite](../properties/finite-fundamental-group.md) and
[torsion-free](../properties/torsion-free-fundamental-group.md), then
$X$ has [local homotopy of parallel paths](../properties/local-path-homotopy.md).

## Proof

Every element of a finite group has finite order, so all the
fundamental groups are trivial. Following a path by the reverse
of any parallel path gives a null loop. Thus those paths represent
the same morphism in the fundamental groupoid, and $X$ itself serves
as the required neighbourhood at every point. $\blacksquare$
