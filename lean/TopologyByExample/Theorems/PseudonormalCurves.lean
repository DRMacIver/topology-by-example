/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointCurves
public import TopologyByExample.Theorems.MetaLindelofPoints

/-!
# Pseudonormal spaces of covering dimension at most one

Three covering hypotheses supply closed specialisations. Pseudonormality then
gives a retraction onto the closed points, to which the dimension-one theorems
apply.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.ClosedPointRetraction

variable {X : Type*} [TopologicalSpace X] [PseudonormalSpace X]

/-- Point closures are compact in a submetacompact space. -/
theorem of_submetacompact [T0Space X] [SubmetacompactSpace X] :
    Nonempty (ClosedPointRetraction X) :=
  of_pseudonormal fun x ↦ closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_submetacompact x)

/-- Point-countable refinements suffice when point closures are countably compact. -/
theorem of_meta [T0Space X] [MetaLindelofSpace X] [CountablyMetacompactSpace X] :
    Nonempty (ClosedPointRetraction X) :=
  of_pseudonormal fun x ↦ closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_meta_countablyMetacompact x)

variable [DimAtMostOneSpace X]

section Submetacompact

variable [T0Space X] [SubmetacompactSpace X]

/-- Submetacompact case of asphericity. -/
theorem submeta_aspherical : AsphericalSpace X :=
  (of_submetacompact (X := X)).elim fun h ↦ h.aspherical

/-- Submetacompact case of torsion-freeness of fundamental groups. -/
theorem submeta_torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X :=
  (of_submetacompact (X := X)).elim fun h ↦ h.torsionFreeFundamentalGroup

/-- Submetacompact case of torsion-freeness of homology. -/
theorem submeta_torsionFreeHomology : TorsionFreeHomologySpace X :=
  (of_submetacompact (X := X)).elim fun h ↦ h.torsionFreeHomology

/-- Trivial first homology forces finite fundamental groups. -/
theorem submeta_finite_of_trivial [TrivialFirstHomologySpace X] : FiniteFundamentalGroupSpace X :=
  (of_submetacompact (X := X)).elim fun h ↦ h.finite_of_trivial

/-- Finite generation of homology excludes arbitrarily small essential loops. -/
theorem submeta_semiSimple_of_fg_homology [FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  (of_submetacompact (X := X)).elim fun h ↦ h.semiSimple_of_fg_homology

/-- Euler characteristic zero excludes arbitrarily small essential loops. -/
theorem submeta_semiSimple_of_euler [EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X :=
  (of_submetacompact (X := X)).elim fun h ↦ h.semiSimple_of_euler

/-- The path connected case with finitely generated fundamental groups. -/
theorem submeta_semiSimple_of_fg_pi [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : LocalHomotopy.SemiSimple X :=
  (of_submetacompact (X := X)).elim fun h ↦ h.semiSimple_of_fg_pi

end Submetacompact

section MetaLindelof

variable [T0Space X] [MetaLindelofSpace X] [CountablyMetacompactSpace X]

/-- Meta-Lindelöf case of asphericity with countable metacompactness. -/
theorem meta_aspherical : AsphericalSpace X :=
  (of_meta (X := X)).elim fun h ↦ h.aspherical

/-- The fundamental groups are torsion-free. -/
theorem meta_torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X :=
  (of_meta (X := X)).elim fun h ↦ h.torsionFreeFundamentalGroup

/-- All integral homology groups are torsion-free. -/
theorem meta_torsionFreeHomology : TorsionFreeHomologySpace X :=
  (of_meta (X := X)).elim fun h ↦ h.torsionFreeHomology

/-- Trivial first homology forces finite fundamental groups. -/
theorem meta_finite_of_trivial [TrivialFirstHomologySpace X] : FiniteFundamentalGroupSpace X :=
  (of_meta (X := X)).elim fun h ↦ h.finite_of_trivial

/-- Finite generation of homology excludes arbitrarily small essential loops. -/
theorem meta_semiSimple_of_fg_homology [FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  (of_meta (X := X)).elim fun h ↦ h.semiSimple_of_fg_homology

/-- Euler characteristic zero excludes arbitrarily small essential loops. -/
theorem meta_semiSimple_of_euler [EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X :=
  (of_meta (X := X)).elim fun h ↦ h.semiSimple_of_euler

/-- The path connected case with finitely generated fundamental groups. -/
theorem meta_semiSimple_of_fg_pi [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : LocalHomotopy.SemiSimple X :=
  (of_meta (X := X)).elim fun h ↦ h.semiSimple_of_fg_pi

end MetaLindelof

section VanDouwen

/-- A pseudonormal D-space of dimension at most one is aspherical. -/
theorem dSpace_aspherical (hd : VanDouwenDSpace X) : AsphericalSpace X :=
  (of_dSpace_pseudonormal hd).elim fun h ↦ h.aspherical

/-- The fundamental groups are torsion-free. -/
theorem dSpace_torsionFreeFundamentalGroup (hd : VanDouwenDSpace X) :
    TorsionFreeFundamentalGroupSpace X :=
  (of_dSpace_pseudonormal hd).elim fun h ↦ h.torsionFreeFundamentalGroup

/-- All integral homology groups are torsion-free. -/
theorem dSpace_torsionFreeHomology (hd : VanDouwenDSpace X) : TorsionFreeHomologySpace X :=
  (of_dSpace_pseudonormal hd).elim fun h ↦ h.torsionFreeHomology

/-- Trivial first homology forces finite fundamental groups. -/
theorem dSpace_finite_of_trivial [TrivialFirstHomologySpace X] (hd : VanDouwenDSpace X) :
    FiniteFundamentalGroupSpace X :=
  (of_dSpace_pseudonormal hd).elim fun h ↦ h.finite_of_trivial

/-- Finite generation of homology excludes arbitrarily small essential loops. -/
theorem dSpace_semiSimple_of_fg_homology [FinitelyGeneratedHomologySpace X]
    (hd : VanDouwenDSpace X) : LocalHomotopy.SemiSimple X :=
  (of_dSpace_pseudonormal hd).elim fun h ↦ h.semiSimple_of_fg_homology

/-- Euler characteristic zero excludes arbitrarily small essential loops. -/
theorem dSpace_semiSimple_of_euler [EulerCharacteristicZeroSpace X] (hd : VanDouwenDSpace X) :
    LocalHomotopy.SemiSimple X :=
  (of_dSpace_pseudonormal hd).elim fun h ↦ h.semiSimple_of_euler

/-- The path connected case with finitely generated fundamental groups. -/
theorem dSpace_semiSimple_of_fg_pi [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] (hd : VanDouwenDSpace X) :
    LocalHomotopy.SemiSimple X :=
  (of_dSpace_pseudonormal hd).elim fun h ↦ h.semiSimple_of_fg_pi

end VanDouwen

end TopologyByExample.ClosedPointRetraction
