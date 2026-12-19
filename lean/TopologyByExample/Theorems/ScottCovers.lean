/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.SparseTwin047
import Mathlib.Tactic.TypeStar

/-!
# Compact covers in Scott spaces

In a Scott space an increasing cover by saturated sets absorbs every
compact subset. In particular, saturating an increasing compact cover
of a σ-compact Scott space gives a witness to hemicompactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.ScottCovers

variable {X : Type*} [TopologicalSpace X]

private theorem avoid_finite {D : Set X} {s : X} (hd : DirectedOn SpecLE D)
    (hs : IsSpecLUB D s) {d : X} (hm : d ∈ D) {F : Set X} (hf : F.Finite)
    (ha : ∀ x ∈ F, ¬SpecLE s x) :
    ∃ z ∈ D, SpecLE d z ∧ ∀ x ∈ F, ¬SpecLE z x := by
  induction F, hf using Set.Finite.induction_on with
  | empty => exact ⟨d, hm, specLE_refl _, by simp⟩
  | @insert x F _ _ ih =>
    obtain ⟨u, hu, hdu, huf⟩ := ih (fun y hy ↦ ha y (mem_insert_of_mem x hy))
    have hn : ¬∀ y ∈ D, SpecLE y x := fun hh ↦ ha _ (mem_insert _ _) (hs.2 _ hh)
    push Not at hn
    obtain ⟨v, hv, hvx⟩ := hn
    obtain ⟨z, hz, huz, hvz⟩ := hd u hu v hv
    refine ⟨z, hz, hdu.trans huz, ?_⟩
    rintro _ (rfl | hy) hzy
    · exact hvx (hvz.trans hzy)
    exact huf _ hy (huz.trans hzy)

variable [h : ScottTopologySpace X]

/-- Each relatively compact subset of a Scott space lies in some member of any
increasing sequence of saturated sets covering the space. -/
theorem absorbs_relative {C : ℕ → Set X} (hs : ∀ n, IsSaturated (C n))
    (hm : Monotone C) (hc : ∀ y, ∃ n, y ∈ C n) {K : Set X} (hk : WayBelowOpen K univ) :
    ∃ n, K ⊆ C n := by
  by_contra! hn
  choose x hx he using fun n ↦ not_subset.mp (hn n)
  let V (m : ℕ) := {y : X | ∀ n ≥ m, ¬SpecLE y (x n)}
  have hcv (m : ℕ) : C m ⊆ V m := fun y hy n hmn hyx ↦
    he n (isSaturated_iff_forall_specLE.mp (hs n) y (hm hmn hy) _ hyx)
  have ho (m : ℕ) : IsOpen (V m) := by
    apply (h.isOpen_iff_isScottOpenSpec _).mpr
    refine ⟨isSaturated_iff_forall_specLE.mpr fun _ hy _ hyz n hmn hzx ↦
      hy n hmn (hyz.trans hzx), ?_⟩
    intro D hD hd s hl hv
    obtain ⟨d, hmem⟩ := hD
    obtain ⟨k, hk⟩ := hc d
    obtain ⟨z, hz, hdz, haz⟩ := avoid_finite hd hl hmem ((finite_Icc m k).image x)
      (by rintro _ ⟨n, hn, rfl⟩; exact hv n hn.1)
    refine ⟨z, hz, fun n hmn hzx ↦ ?_⟩
    rcases le_total n k with hnk | hkn
    · exact haz _ (mem_image_of_mem x ⟨hmn, hnk⟩) hzx
    exact hcv _ hk n hkn (hdz.trans hzx)
  have hvm : Monotone V := fun _ _ h _ hy n hn ↦ hy n (h.trans hn)
  have hvk : univ ⊆ ⋃ n, V n := by
    intro y _
    obtain ⟨n, hy⟩ := hc y
    exact mem_iUnion.mpr ⟨n, hcv n hy⟩
  obtain ⟨_, ⟨n, rfl⟩, hsub⟩ := hk.directed_cover (range_nonempty V)
    hvm.directed_le.directedOn_range (forall_mem_range.mpr ho) (by rwa [sUnion_range])
  exact hsub (hx n) n le_rfl (specLE_refl _)

/-- In particular each compact set is contained in a member of the cover. -/
theorem absorbs {C : ℕ → Set X} (hs : ∀ n, IsSaturated (C n))
    (hm : Monotone C) (hc : ∀ y, ∃ n, y ∈ C n) {K : Set X} (hk : IsCompact K) :
    ∃ n, K ⊆ C n := by
  refine absorbs_relative hs hm hc ⟨subset_univ _, fun U ho hu ↦ ?_⟩
  rw [sUnion_eq_biUnion] at hu
  obtain ⟨V, hv, hf, h⟩ := hk.elim_finite_subcover_image (c := id) ho ((subset_univ _).trans hu)
  exact ⟨V, hv, hf, by simpa only [id_eq, sUnion_eq_biUnion] using h⟩

/-- Every σ-compact Scott space is hemicompact. -/
theorem hemicompact [SigmaCompactSpace X] : CompactTests.Hemicompact X := by
  let L (n : ℕ) := ⋃ i ≤ n, compactCovering X i
  have hk (n : ℕ) : IsCompact (L n) :=
    (finite_le_nat n).isCompact_biUnion fun i _ ↦ isCompact_compactCovering X i
  refine ⟨fun n ↦ saturation (L n), fun n ↦ IsCompact.saturation (hk n),
    fun _ hK ↦ absorbs (fun _ ↦ isSaturated_saturation _) ?_ ?_ hK⟩
  · intro m n hmn y hy
    obtain ⟨x, hx, hxy⟩ := mem_saturation_iff.mp hy
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    exact mem_saturation_iff.mpr ⟨x, mem_iUnion₂.mpr ⟨i, hi.trans hmn, hxi⟩, hxy⟩
  intro y
  obtain ⟨i, hi⟩ := exists_mem_compactCovering y
  exact ⟨i, subset_saturation _ (mem_iUnion₂.mpr ⟨i, le_rfl, hi⟩)⟩

end TopologyByExample.ScottCovers
