---
name: 'Under $\mathsf{PFA}$, countably compact completely normal Hausdorff spaces are sequentially compact'
kind: general
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.seqCompact_of_pfa_countablyCompact_t5
concerns:
  properties: [countably-compact, completely-normal, t2, sequentially-compact]
references:
  - source: nyikos-soukup-velickovic-1995
    locator: Theorem 0.1, p. 10
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every
[countably compact](../properties/countably-compact.md)
[completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) space is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Given a sequence, the [closure of its range](pfa-compact-frechet-countable-closures.md)
is compact and Fréchet–Urysohn. This subspace is countably compact and
[sequential](frechet-urysohn-implies-sequential.md), hence
[sequentially compact](sequential-countably-compact-implies-sequentially-compact.md).
A subsequence converging in the closure also converges in the original
space. $\blacksquare$
