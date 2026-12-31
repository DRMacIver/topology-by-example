---
name: 'Under $\mathsf{PFA}$, countably compact completely normal Hausdorff spaces are $\omega$-bounded'
kind: implication
hypotheses: [t2, completely-normal, countably-compact]
conclusion: omega-bounded
axioms: [pfa]
lean_proof: "fun s hs ↦ (@TopologyByExample.CompactHausdorff.closure_compact_tight_of_pfa_t5 X t h1 h2 h3 (TopologyByExample.SetTheory.PFAFor.base a1) s hs).1"
status: lean
lean: TopologyByExample.CompactHausdorff.closure_compact_tight_of_pfa_t5
references:
  - source: nyikos-soukup-velickovic-1995
    locator: Corollary 1.4, p. 14
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every
[countably compact](../properties/countably-compact.md)
[completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) space is
[$\omega$-bounded](../properties/omega-bounded.md).

## Proof

For every countable set the
[countable closure theorem](pfa-compact-frechet-countable-closures.md)
gives compactness of its closure. This is exactly $\omega$-boundedness.
$\blacksquare$
