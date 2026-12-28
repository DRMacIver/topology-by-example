/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CoordinateTests
public import TopologyByExample.Theorems.Refinements
import Mathlib.SetTheory.Cardinal.Pigeonhole

/-!
# Open covers of the coordinate test space

The trace table represents any prescribed countable coordinate assignments.
A single row then satisfies the neighbourhood requirements of uncountably
many feet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.CoordinateTests

open Space

/-- One isolated point belongs to patches at uncountably many feet. -/
theorem common_test (F : Label → Set Column) (hc : ∀ r, (F r).Countable) :
    ∃ t : Test, ¬ {r | test t ∈ patch r (F r)}.Countable := by
  classical
  have hr : #TraceQSpace.Point < #Label := by
    rw [Label, mk_set]
    exact cantor _
  have hr' : ℵ₀ ≤ #Label := aleph0_le_continuum.trans (TraceQSpace.large.trans hr).le
  let L := ⋃ r, F r
  have hL : #L ≤ #Label := (mk_iUnion_le F).trans
    (mul_le_of_le hr' le_rfl (ciSup_le' fun r ↦ (hc r).le_aleph0.trans hr'))
  obtain ⟨e⟩ : Nonempty (L ↪ Label) := lift_mk_le.{0}.mp (lift_le.mpr hL)
  have hhole : ∃ p : Column, p ∉ L := by
    by_contra! he
    rw [eq_univ_of_forall he, mk_univ, Column, mk_arrow, lift_id, lift_id, mk_nat] at hL
    exact (cantor (#Label)).not_ge
      ((power_le_power_right (show 2 ≤ ℵ₀ by simp)).trans hL)
  obtain ⟨p, hp⟩ := hhole
  obtain ⟨g, hg⟩ := TraceQSpace.exists_table
  have pattern (r : Label) :
      ∃ y : TraceQSpace.Point, ∀ f : L, f.val ∈ F r → g y (e f) = f.val r := by
    let P := (Subtype.val : L → Column) ⁻¹' F r
    have hc' : P.Countable := (hc r).preimage Subtype.val_injective
    obtain ⟨y, -, hy⟩ := hg _ (hc'.image e)
      (Function.extend e (fun f : L ↦ f.val r) (fun _ ↦ 0)) ∅ (by simp)
    exact ⟨y, fun f hf ↦ (hy _ (mem_image_of_mem e (show f ∈ P from hf))).trans
      (e.injective.extend_apply _ _ f)⟩
  choose a ha using pattern
  obtain ⟨y, hy⟩ := Cardinal.infinite_pigeonhole_card_lt a hr hr'
  let h := Function.extend (Subtype.val : L → Column) (fun f : L ↦ g y (e f)) (fun _ ↦ 0)
  refine ⟨(p, h), fun he ↦ ?_⟩
  have hs : a ⁻¹' {y} ⊆ {r | test (p, h) ∈ patch r (F r)} := by
    intro r hr
    refine ⟨fun ht ↦ hp (mem_iUnion.mpr ⟨r, ht⟩), fun f hf ↦ ?_⟩
    let d : L := ⟨f, mem_iUnion.mpr ⟨r, hf⟩⟩
    have he : h f = g y (e d) := Subtype.val_injective.extend_apply _ _ d
    exact he.trans ((show a r = y from hr) ▸ ha r d hf)
  exact hy.not_ge ((he.mono hs).le_aleph0.trans (aleph0_le_continuum.trans TraceQSpace.large.le))

private theorem no_refinement {P : (ℕ → Set (Set Space)) → Prop}
    (hp : ∀ V, P V → ∀ x, ∃ n, {U ∈ V n | x ∈ U}.Countable) :
    ¬CoverRefinable Space P := by
  classical
  intro h
  let U := fun r : Label ↦ patch r ∅
  have hc : ⋃₀ range U = univ := by
    apply eq_univ_of_forall
    rintro (r | t)
    · exact mem_sUnion.mpr ⟨U r, mem_range_self r, rfl⟩
    exact mem_sUnion.mpr ⟨U ∅, mem_range_self ∅, notMem_empty _, fun _ hf ↦ hf.elim⟩
  obtain ⟨V, hv, hf⟩ := h.refineCover (range U)
    (forall_mem_range.mpr fun r ↦ patch_open r countable_empty) hc
  choose W hw hm using fun n r ↦ Refinements.member (hv n).cover (foot r)
  have hi (n : ℕ) : Injective (W n) := by
    intro r s he
    obtain ⟨_, ⟨d, rfl⟩, hs⟩ := (hv n).refines _ (hw n s)
    exact (show r = d from hs (he ▸ hm n r)).trans (show s = d from hs (hm n s)).symm
  choose F hc' hs using fun n r ↦ isOpen_iff.mp ((hv n).isOpen _ (hw n r)) r (hm n r)
  obtain ⟨t, ht⟩ := common_test (fun r ↦ ⋃ n, F n r) (fun r ↦ countable_iUnion fun n ↦ hc' n r)
  obtain ⟨n, hn⟩ := hp V hf (test t)
  apply ht
  apply (hn.preimage (hi n)).mono
  intro r hr
  exact ⟨hw n r, hs n r (patch_anti r (subset_iUnion (fun k ↦ F k r) n) hr)⟩

/-- Each refining sequence has a point of uncountable order at every stage. -/
theorem not_submetacompact : ¬SubmetacompactSpace Space := by
  refine no_refinement fun _ h x ↦ ?_
  obtain ⟨n, hn⟩ := h x
  exact ⟨n, hn.countable⟩

/-- In particular there is no point-countable open refinement. -/
theorem not_metaLindelof : ¬MetaLindelofSpace Space :=
  no_refinement fun _ h x ↦ ⟨0, h x⟩

end TopologyByExample.CoordinateTests
