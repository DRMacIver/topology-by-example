/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.Spaces.CompactHausdorffOstaszewski
public import TopologyByExample.Spaces.CompactSuslinInterval
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.UniformConeCovering

/-!
# Twelve perfectly normal frontier problems under diamond

Twelve frontier problems ask for a perfectly normal space combining countable compactness (or
sequential compactness, compactness or σ-compactness) with the failure of a covering or
separability property. This file proves each of them under Jensen's diamond principle `◊`.

* TBE-OP-4862 to TBE-OP-4867: a perfectly normal space that is countably (or sequentially)
  compact but not Lindelöf (or not compact, or not σ-compact). Ostaszewski's space is perfectly
  normal, sequentially (hence countably) compact, and not compact. A countably compact Lindelöf
  space is compact, and a σ-compact space is Lindelöf, so it is neither Lindelöf nor σ-compact.
* TBE-OP-4871 and TBE-OP-4872: a perfectly normal, countably (or sequentially) compact space that
  is not weakly locally compact. The uniform-height cone over Ostaszewski's space is perfectly
  normal and sequentially compact, and it is weakly locally compact only when its base is
  compact.
* TBE-OP-4826 to TBE-OP-4829: a perfectly normal, non-separable space that is σ-compact (or
  countably compact, sequentially compact, or compact). Diamond gives a Suslin tree, and the
  compact Suslin interval built from it is perfectly normal and not separable; being perfectly
  normal and countably compact, it is first countable and hence sequentially compact.

These are conditional results. Under Martin's axiom for `ℵ₁` all twelve statements fail; see
`TopologyByExample.OpenProblems.Conditional.UnderMartinsAxiom`. For the first eight and for
TBE-OP-4827 and TBE-OP-4828 the reason is Weiss's theorem: if `ℵ₁ < 𝔭` (in particular under
`MA(ℵ₁)`), every countably compact regular space whose closed sets are `G_δ` is compact. For the
non-separable ones the reason is that under `MA(ℵ₁)` every compact perfectly normal space is
separable (Szentmiklóssy; Juhász). Mathlib's `PerfectlyNormalSpace` carries no separation axiom,
but this opens no loophole: a perfectly normal space is `R₀` and normal, hence regular, which is
all that Weiss's theorem uses.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Conditional

open TopologyByExample.OrdinalCombinatorics TopologyByExample.Ostaszewski
open TopologyByExample.OpenProblems.FrontierMined

/-! ### Ostaszewski's space -/

/-- Ostaszewski's space is not Lindelöf: a countably compact Lindelöf space is compact. -/
theorem not_lindelofSpace_ostaszewskiSpace (h : Diamond) :
    ¬ LindelofSpace (OstaszewskiSpace h) := fun _ =>
  not_compactSpace_ostaszewskiSpace h
    ⟨IsLindelof.isCompact CountablyCompactSpace.isCountablyCompact_univ isLindelof_univ⟩

/-- Ostaszewski's space is not σ-compact, since σ-compact spaces are Lindelöf. -/
theorem not_sigmaCompactSpace_ostaszewskiSpace (h : Diamond) :
    ¬ SigmaCompactSpace (OstaszewskiSpace h) := fun _ =>
  not_lindelofSpace_ostaszewskiSpace h inferInstance

/-- Ostaszewski's space is nonempty, since the empty space is compact. -/
theorem nonempty_ostaszewskiSpace (h : Diamond) : Nonempty (OstaszewskiSpace h) := by
  by_contra hne
  rw [not_nonempty_iff] at hne
  exact not_compactSpace_ostaszewskiSpace h inferInstance

/-- TBE-OP-4862 under diamond: Ostaszewski's space is perfectly normal, countably compact and not
Lindelöf. -/
theorem frontier08_of_diamond (h : Diamond) :
    OtherPropsFrontier08T6AndNotLindelofAndCountCompact :=
  ⟨OstaszewskiSpace h, inferInstance, inferInstance,
    not_lindelofSpace_ostaszewskiSpace h, inferInstance⟩

/-- TBE-OP-4863 under diamond: Ostaszewski's space is perfectly normal, sequentially compact and
not Lindelöf. -/
theorem frontier09_of_diamond (h : Diamond) :
    OtherPropsFrontier09T6AndNotLindelofAndSeqCompact :=
  ⟨OstaszewskiSpace h, inferInstance, inferInstance,
    not_lindelofSpace_ostaszewskiSpace h, inferInstance⟩

/-- TBE-OP-4864 under diamond: Ostaszewski's space is perfectly normal, countably compact and not
compact. -/
theorem frontier10_of_diamond (h : Diamond) :
    OtherPropsFrontier10T6AndNotCompactAndCountCompact :=
  ⟨OstaszewskiSpace h, inferInstance, inferInstance,
    not_compactSpace_ostaszewskiSpace h, inferInstance⟩

/-- TBE-OP-4865 under diamond: Ostaszewski's space is perfectly normal, sequentially compact and
not compact. -/
theorem frontier11_of_diamond (h : Diamond) :
    OtherPropsFrontier11T6AndNotCompactAndSeqCompact :=
  ⟨OstaszewskiSpace h, inferInstance, inferInstance,
    not_compactSpace_ostaszewskiSpace h, inferInstance⟩

/-- TBE-OP-4866 under diamond: Ostaszewski's space is perfectly normal, countably compact and not
σ-compact. -/
theorem frontier12_of_diamond (h : Diamond) :
    OtherPropsFrontier12T6AndNotSigmaCompactAndCountCompact :=
  ⟨OstaszewskiSpace h, inferInstance, inferInstance,
    not_sigmaCompactSpace_ostaszewskiSpace h, inferInstance⟩

/-- TBE-OP-4867 under diamond: Ostaszewski's space is perfectly normal, sequentially compact and
not σ-compact. -/
theorem frontier13_of_diamond (h : Diamond) :
    OtherPropsFrontier13T6AndNotSigmaCompactAndSeqCompact :=
  ⟨OstaszewskiSpace h, inferInstance, inferInstance,
    not_sigmaCompactSpace_ostaszewskiSpace h, inferInstance⟩

/-! ### The uniform-height cone over Ostaszewski's space -/

/-- TBE-OP-4871 under diamond: the uniform-height cone over Ostaszewski's space is perfectly
normal and countably compact, and it is not weakly locally compact because its base is not
compact. -/
theorem frontier20_of_diamond (h : Diamond) : OtherPropsFrontier20T6AndCountCompactAndNotWlc := by
  have := nonempty_ostaszewskiSpace h
  refine ⟨UniformCone (OstaszewskiSpace h), inferInstance,
    UniformCone.perfectlyNormalSpace_iff.2 inferInstance,
    UniformCone.countablyCompactSpace_iff.2 inferInstance, fun hW ↦ ?_⟩
  exact not_compactSpace_ostaszewskiSpace h (UniformCone.weaklyLocallyCompactSpace_iff.1 hW)

/-- TBE-OP-4872 under diamond: the uniform-height cone over Ostaszewski's space is perfectly
normal and sequentially compact, and it is not weakly locally compact because its base is not
compact. -/
theorem frontier21_of_diamond (h : Diamond) : OtherPropsFrontier21T6AndSeqCompactAndNotWlc := by
  have := nonempty_ostaszewskiSpace h
  refine ⟨UniformCone (OstaszewskiSpace h), inferInstance,
    UniformCone.perfectlyNormalSpace_iff.2 inferInstance,
    UniformCone.seqCompactSpace_iff.2 inferInstance, fun hW ↦ ?_⟩
  exact not_compactSpace_ostaszewskiSpace h (UniformCone.weaklyLocallyCompactSpace_iff.1 hW)

/-! ### The Suslin interval -/

/-- The compact Suslin interval built from the Suslin tree that diamond provides. -/
abbrev DiamondSuslinInterval (h : Diamond) : Type :=
  SuslinProductCone.Interval (SetTheory.existsBinarySouslinTree_of_diamond h)

/-- The Suslin interval of a diamond Suslin tree is first countable, being perfectly normal and
countably compact. -/
instance (h : Diamond) : FirstCountableTopology (DiamondSuslinInterval h) :=
  firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- TBE-OP-4826 under diamond: the Suslin interval is perfectly normal, σ-compact (being compact)
and not separable. -/
theorem frontier14_of_diamond (h : Diamond) :
    OtherPropsFrontier14T6AndNotSeparableAndSigmaCompact :=
  ⟨DiamondSuslinInterval h, inferInstance, inferInstance,
    SuslinProductCone.interval_not_separable _, inferInstance⟩

/-- TBE-OP-4827 under diamond: the Suslin interval is perfectly normal, countably compact and not
separable. -/
theorem frontier18_of_diamond (h : Diamond) :
    OtherPropsFrontier18T6AndNotSeparableAndCountCompact :=
  ⟨DiamondSuslinInterval h, inferInstance, inferInstance,
    SuslinProductCone.interval_not_separable _, inferInstance⟩

/-- TBE-OP-4828 under diamond: the Suslin interval is perfectly normal, sequentially compact
(being compact and first countable) and not separable. -/
theorem frontier19_of_diamond (h : Diamond) :
    OtherPropsFrontier19T6AndNotSeparableAndSeqCompact :=
  ⟨DiamondSuslinInterval h, inferInstance, inferInstance,
    SuslinProductCone.interval_not_separable _, inferInstance⟩

/-- TBE-OP-4829 under diamond: the Suslin interval is perfectly normal, compact and not
separable. -/
theorem frontier23_of_diamond (h : Diamond) :
    OtherPropsFrontier23T6AndNotSeparableAndCompact :=
  ⟨DiamondSuslinInterval h, inferInstance, inferInstance,
    SuslinProductCone.interval_not_separable _, inferInstance⟩

end TopologyByExample.OpenProblems.Conditional
