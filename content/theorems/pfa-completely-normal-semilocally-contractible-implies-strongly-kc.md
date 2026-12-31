---
name: 'Under $\mathsf{PFA}$, semilocally contractible completely normal Hausdorff spaces are strongly KC'
kind: implication
hypotheses: [t2, completely-normal, semilocally-contractible]
conclusion: strongly-kc
axioms: [pfa]
lean_proof: "TopologyByExample.OrdinalContraction.stronglyKC h3 (fun A hA s hs ↦ (@TopologyByExample.CompactHausdorff.closure_compact_tight_of_pfa_t5 A _ inferInstance inferInstance (isCountablyCompact_iff_countablyCompactSpace.mp hA) (TopologyByExample.SetTheory.PFAFor.base a1) s hs).1)"
status: lean
lean: TopologyByExample.OrdinalContraction.stronglyKC
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Every
[semilocally contractible](../properties/semilocally-contractible.md)
[completely normal](../properties/completely-normal.md)
[Hausdorff](../properties/t2.md) space is
[strongly KC](../properties/strongly-kc.md).

## Proof

Every [countably compact](../properties/countably-compact.md) subspace
inherits [complete normality](subspace-completely-normal.md) and is
Hausdorff. Under the Proper Forcing Axiom it is therefore
[$\omega$-bounded](pfa-countably-compact-completely-normal-implies-omega-bounded.md).
Every such subspace is
[closed](omega-bounded-subspaces-closed-semilocally-contractible.md).
$\blacksquare$

In the [contractible](../properties/contractible.md) case we can say
more. The inclusion of any countably compact subspace contracts in the
ambient space. The
[embedding criterion](nullhomotopic-omega-bounded-subspaces.md)
therefore makes the subspace compact and countably tight.
[Balogh's theorem](pfa-compact-countably-tight-sequential.md)
makes it sequential, so complete normality makes it
[Fréchet–Urysohn](compact-t2-completely-normal-sequential-implies-frechet-urysohn.md).
This applies in particular to the entire space when it is
[sequentially compact](sequentially-compact-implies-countably-compact.md).
