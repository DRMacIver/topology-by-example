/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.MeasureTheory.Measure.Regular
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.PathToArc
import Mathlib.MeasureTheory.Constructions.UnitInterval

/-!
# Rothberger selection in locally Hausdorff spaces

A continuous map with null fibres from a space carrying an inner regular
probability gives open covers with arbitrarily small inverse images. In
particular an arc in one Hausdorff chart obstructs Rothberger selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology MeasureTheory
open scoped ENNReal unitInterval

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X] [LocallyHausdorffSpace X]

/-- An inner regular probability cannot map continuously into a locally Hausdorff
Rothberger space with every fibre null. -/
theorem not_rothberger_null_fibres {A : Type*} [TopologicalSpace A] [T2Space A]
    [MeasurableSpace A] [OpensMeasurableSpace A] (μ : Measure A) [IsProbabilityMeasure μ]
    [Measure.InnerRegularCompactLTTop μ] {f : A → X} (hf : Continuous f)
    (hz : ∀ x, μ (f ⁻¹' {x}) = 0) : ¬Wins .point .one .sequence X := by
  classical
  have := LocallyHausdorffSpace.t1 (X := X)
  obtain ⟨ε, hε, hsum⟩ := ENNReal.exists_pos_sum_of_countable' one_ne_zero ℕ
  let U (n : ℕ) := {V : Set X | IsOpen V ∧ μ (f ⁻¹' V) < ε n}
  have small (n : ℕ) (x : X) : ∃ V ∈ U n, x ∈ V := by
    obtain ⟨W, hw, ht⟩ := LocallyHausdorffSpace.out x
    obtain ⟨H, hh, ho, hx⟩ := mem_nhds_iff.mp hw
    have : T2Space H := (IsEmbedding.inclusion hh).t2Space
    let B := f ⁻¹' (H \ {x})
    have hb : MeasurableSet B := ((ho.sdiff isClosed_singleton).preimage hf).measurableSet
    obtain ⟨K, hk, hc, hlt⟩ := hb.exists_isCompact_sdiff_lt (measure_ne_top μ B) (hε n).ne'
    have hi : f '' K ⊆ range (Subtype.val : H → X) := by
      rw [Subtype.range_coe]
      exact image_subset_iff.mpr fun y hy ↦ (hk hy).1
    have hclosed := (ho.isOpenEmbedding_subtypeVal.isInducing.isCompact_preimage'
      (hc.image hf) hi).isClosed
    have hopen : IsOpen (H \ f '' K) := by
      convert ho.isOpenEmbedding_subtypeVal.isOpenMap _ hclosed.isOpen_compl using 1
      ext y
      simp [and_comm]
    refine ⟨H \ f '' K, ⟨hopen, ?_⟩, hx, ?_⟩
    · have hsub : f ⁻¹' (H \ f '' K) ⊆ (B \ K) ∪ (f ⁻¹' {x}) := by
        intro y hy
        refine or_iff_not_imp_right.mpr fun h ↦ ⟨⟨hy.1, h⟩, ?_⟩
        exact fun hyK ↦ hy.2 (mem_image_of_mem f hyK)
      exact ((measure_mono hsub).trans (measure_union_le _ _)).trans_lt
        (by rw [hz, add_zero]; exact hlt)
    · rintro ⟨y, hy, he⟩
      exact (hk hy).2 he
  have legal (n : ℕ) : Legal .point (U n) := by
    obtain ⟨a⟩ := nonempty_of_isProbabilityMeasure μ
    obtain ⟨V, hv, -⟩ := small n (f a)
    refine ⟨⟨V, hv⟩, fun _ h ↦ h.1, fun he ↦ (he rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact (small n x).imp fun _ h ↦ ⟨h.1, singleton_subset_iff.mpr h.2⟩
  intro h
  obtain ⟨F, -, hw⟩ := h.out
  obtain ⟨hs, hc⟩ := hw U legal
  have hsel (n : ℕ) : ∃ V, F U n = {V} := (hs n).2
  choose V hv using hsel
  have hbound (n : ℕ) : μ (f ⁻¹' V n) ≤ ε n := by
    have hm : V n ∈ F U n := by rw [hv]; exact mem_singleton _
    exact ((hs n).1 hm).2.le
  have hcov : univ ⊆ ⋃ n, f ⁻¹' V n := by
    intro x _
    obtain ⟨W, hw, hW⟩ := hc {f x} ⟨f x, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hw
    rw [hv, mem_singleton_iff] at hn
    subst W
    exact mem_iUnion.mpr ⟨n, hW (mem_singleton _)⟩
  have hle := (measure_mono (μ := μ) hcov).trans (measure_iUnion_le _)
  rw [measure_univ] at hle
  exact hsum.not_ge (hle.trans (tsum_le_tsum hbound))

/-- A locally Hausdorff Rothberger space has no nonconstant paths. -/
theorem no_paths_locallyHausdorff (h : Wins .point .one .sequence X) :
    TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hloc : IsLocallyConstant p := by
    rw [IsLocallyConstant.iff_eventually_eq]
    intro t
    obtain ⟨W, hw, ht⟩ := LocallyHausdorffSpace.out (p t)
    obtain ⟨H, hh, ho, hx⟩ := mem_nhds_iff.mp hw
    filter_upwards [((ho.preimage p.continuous).pathComponentIn t).mem_nhds
      (mem_pathComponentIn_self hx)] with s hs
    by_contra hne
    have hj : JoinedIn W (p t) (p s) :=
      (JoinedIn.map hs p.continuous.continuousOn).mono
        ((image_preimage_subset p H).trans hh)
    obtain ⟨q⟩ := hj.joined_subtype
    obtain ⟨r, hr, -⟩ := PathLoopErasure.path_contains_injective q
      (fun e ↦ hne (congrArg Subtype.val e.symm))
    have hi : Function.Injective (Subtype.val ∘ r) := Subtype.val_injective.comp hr
    exact not_rothberger_null_fibres (volume : Measure I)
      (continuous_subtypeVal.comp r.continuous)
      (fun z ↦ ((subsingleton_singleton.preimage hi).countable).measure_zero _) h
  exact p.source.symm.trans ((hloc.apply_eq_of_isPreconnected isPreconnected_univ
    (mem_univ 0) (mem_univ 1)).trans p.target)

end TopologyByExample.CoverGames
