/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedPointCurves
public import TopologyByExample.Theorems.RelativeClosedPoints
import all TopologyByExample.Theorems.CollectionwisePairs

/-!
# Closed point retractions by compact tests

Around a closed point, separation from a closed set is only needed inside the
closure of the compact set being tested. Compactness of that closure allows
pairwise separation to suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria

variable {X : Type*} [TopologicalSpace X] [CollectionwiseHausdorffSpace X]
  [CompactlyCoherentSpace X]

/-- A choice of closed specialisations is continuous on each compact set, hence
on the whole space. -/
theorem retraction (h : ClosureCriteria X) : Nonempty (ClosedPointRetraction X) := by
  choose f hf hc using h.pts
  have hcont : Continuous f := by
    refine continuous_def.mpr fun U hu ↦ CompactlyCoherentSpace.isOpen_iff.mpr fun K hk ↦
      isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
    have hp : f x.val ∈ U := hx
    have hs : SeparatedNhds ({f x.val} : Set X) (closure K ∩ Uᶜ) := by
      rw [separatedNhds_iff_disjoint,
        ((h.compactClosure_of_compact hk).inter_right hu.isClosed_compl).disjoint_nhdsSet_right]
      intro y hy
      have hxy := separate_of_closedPoints h.pts (x := f x.val) (y := y) (by
        rw [(hc _).closure_eq]
        exact disjoint_singleton_left.mpr fun ha ↦ hy.2
          ((specializes_iff_mem_closure.mpr ha).mem_open hu hp))
      simpa only [nhdsSet_singleton] using hxy.disjoint_nhdsSet
    obtain ⟨V, W, hv, hw, hpv, hW, hd⟩ := hs
    refine ⟨Subtype.val ⁻¹' V, ?_, hv.preimage continuous_subtypeVal,
      (specializes_iff_mem_closure.mpr (hf x.val)).mem_open hv (hpv rfl)⟩
    intro y hy
    by_contra hn
    have hm : f y.val ∈ closure K ∩ Uᶜ :=
      ⟨closure_mono (singleton_subset_iff.mpr y.property) (hf y.val), hn⟩
    exact disjoint_left.mp hd hy
      ((specializes_iff_mem_closure.mpr (hf y.val)).mem_open hw (hW hm))
  refine ⟨⟨fun x ↦ ⟨f x, hc x⟩, hcont.subtype_mk hc,
    fun x ↦ specializes_iff_mem_closure.mpr (hf x), ⟨fun p q hpq ↦ ?_⟩⟩⟩
  obtain ⟨V, W, hv, hw, hpv, hqw, hd⟩ := CollectionwiseHausdorffSpace.separate
    p.property q.property (fun he ↦ hpq (Subtype.ext he))
  exact ⟨Subtype.val ⁻¹' V, Subtype.val ⁻¹' W, hv.preimage continuous_subtypeVal,
    hw.preimage continuous_subtypeVal, hpv, hqw, hd.preimage Subtype.val⟩

variable [DimAtMostOneSpace X]

section Submetacompact

variable [T0Space X] [SubmetacompactSpace X]

/-- Submetacompact case of asphericity. -/
theorem submeta_aspherical : AsphericalSpace X :=
  (submeta.retraction (X := X)).elim fun h ↦ h.aspherical

/-- Submetacompact case of torsion-freeness of fundamental groups. -/
theorem submeta_torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X :=
  (submeta.retraction (X := X)).elim fun h ↦ h.torsionFreeFundamentalGroup

/-- Submetacompact case of torsion-freeness of homology. -/
theorem submeta_torsionFreeHomology : TorsionFreeHomologySpace X :=
  (submeta.retraction (X := X)).elim fun h ↦ h.torsionFreeHomology

/-- Trivial first homology forces finite fundamental groups. -/
theorem submeta_finite_of_trivial [TrivialFirstHomologySpace X] : FiniteFundamentalGroupSpace X :=
  (submeta.retraction (X := X)).elim fun h ↦ h.finite_of_trivial

/-- Finite generation of homology excludes arbitrarily small essential loops. -/
theorem submeta_semiSimple_of_fg_homology [FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  (submeta.retraction (X := X)).elim fun h ↦ h.semiSimple_of_fg_homology

/-- Euler characteristic zero excludes arbitrarily small essential loops. -/
theorem submeta_semiSimple_of_euler [EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X :=
  (submeta.retraction (X := X)).elim fun h ↦ h.semiSimple_of_euler

/-- The path connected case with finitely generated fundamental groups. -/
theorem submeta_semiSimple_of_fg_pi [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : LocalHomotopy.SemiSimple X :=
  (submeta.retraction (X := X)).elim fun h ↦ h.semiSimple_of_fg_pi

end Submetacompact

section MetaLindelof

variable [T0Space X] [MetaLindelofSpace X] [CountablyMetacompactSpace X]

/-- Meta-Lindelöf case of asphericity with countable metacompactness. -/
theorem meta_aspherical : AsphericalSpace X :=
  (metaLindelof.retraction (X := X)).elim fun h ↦ h.aspherical

/-- The fundamental groups are torsion-free. -/
theorem meta_torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X :=
  (metaLindelof.retraction (X := X)).elim fun h ↦ h.torsionFreeFundamentalGroup

/-- All integral homology groups are torsion-free. -/
theorem meta_torsionFreeHomology : TorsionFreeHomologySpace X :=
  (metaLindelof.retraction (X := X)).elim fun h ↦ h.torsionFreeHomology

/-- Trivial first homology forces finite fundamental groups. -/
theorem meta_finite_of_trivial [TrivialFirstHomologySpace X] : FiniteFundamentalGroupSpace X :=
  (metaLindelof.retraction (X := X)).elim fun h ↦ h.finite_of_trivial

/-- Finite generation of homology excludes arbitrarily small essential loops. -/
theorem meta_semiSimple_of_fg_homology [FinitelyGeneratedHomologySpace X] :
    LocalHomotopy.SemiSimple X :=
  (metaLindelof.retraction (X := X)).elim fun h ↦ h.semiSimple_of_fg_homology

/-- Euler characteristic zero excludes arbitrarily small essential loops. -/
theorem meta_semiSimple_of_euler [EulerCharacteristicZeroSpace X] :
    LocalHomotopy.SemiSimple X :=
  (metaLindelof.retraction (X := X)).elim fun h ↦ h.semiSimple_of_euler

/-- The path connected case with finitely generated fundamental groups. -/
theorem meta_semiSimple_of_fg_pi [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : LocalHomotopy.SemiSimple X :=
  (metaLindelof.retraction (X := X)).elim fun h ↦ h.semiSimple_of_fg_pi

end MetaLindelof

section VanDouwen

/-- A collectionwise Hausdorff compactly coherent D-space of dimension at most one is aspherical. -/
theorem dSpace_aspherical (hd : VanDouwenDSpace X) : AsphericalSpace X :=
  ((dSpace hd).retraction).elim fun h ↦ h.aspherical

/-- The fundamental groups are torsion-free. -/
theorem dSpace_torsionFreeFundamentalGroup (hd : VanDouwenDSpace X) :
    TorsionFreeFundamentalGroupSpace X :=
  ((dSpace hd).retraction).elim fun h ↦ h.torsionFreeFundamentalGroup

/-- All integral homology groups are torsion-free. -/
theorem dSpace_torsionFreeHomology (hd : VanDouwenDSpace X) : TorsionFreeHomologySpace X :=
  ((dSpace hd).retraction).elim fun h ↦ h.torsionFreeHomology

/-- Trivial first homology forces finite fundamental groups. -/
theorem dSpace_finite_of_trivial [TrivialFirstHomologySpace X] (hd : VanDouwenDSpace X) :
    FiniteFundamentalGroupSpace X :=
  ((dSpace hd).retraction).elim fun h ↦ h.finite_of_trivial

/-- Finite generation of homology excludes arbitrarily small essential loops. -/
theorem dSpace_semiSimple_of_fg_homology [FinitelyGeneratedHomologySpace X]
    (hd : VanDouwenDSpace X) : LocalHomotopy.SemiSimple X :=
  ((dSpace hd).retraction).elim fun h ↦ h.semiSimple_of_fg_homology

/-- Euler characteristic zero excludes arbitrarily small essential loops. -/
theorem dSpace_semiSimple_of_euler [EulerCharacteristicZeroSpace X] (hd : VanDouwenDSpace X) :
    LocalHomotopy.SemiSimple X :=
  ((dSpace hd).retraction).elim fun h ↦ h.semiSimple_of_euler

/-- The path connected case with finitely generated fundamental groups. -/
theorem dSpace_semiSimple_of_fg_pi [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] (hd : VanDouwenDSpace X) :
    LocalHomotopy.SemiSimple X :=
  ((dSpace hd).retraction).elim fun h ↦ h.semiSimple_of_fg_pi

end VanDouwen

end TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria
