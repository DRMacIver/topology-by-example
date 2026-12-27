/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Separation.Regular

/-!
# Growing a closed set inside a dense color

Use a countable base twice, for requests to approximate each point
of a closed set and for exclusions that prevent any new limit point
outside that set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CDHBernstein

variable {V : Type} [TopologicalSpace V] [T3Space V] [SecondCountableTopology V]
  {Y F : Set V}

/-- A sequence of points in the color that approaches all of a nonempty
closed set without introducing extraneous limit points. -/
theorem approximate (hy : Dense Y) (hx : Dense Yᶜ) (hf : IsClosed F) (hs : F ⊆ Y)
    (hn : F.Nonempty) :
    ∃ q : ℕ → V, closure (range q) ⊆ Y ∧ ∀ x ∈ F, AccPt x (𝓟 (range q)) := by
  classical
  obtain ⟨a, ha⟩ := hn
  have hc := isBasis_countableBasis V
  have hb : (countableBasis V).Nonempty := by
    obtain ⟨B, hB, _, _⟩ := hc.exists_subset_of_mem_open (mem_univ a) isOpen_univ
    exact ⟨B, hB⟩
  obtain ⟨B, he⟩ := (countable_countableBasis V).exists_eq_range hb
  have ho (i : ℕ) : IsOpen (B i) := hc.isOpen (he.symm ▸ mem_range_self _)
  let A (n : ℕ) := {j | j ≤ n ∧ closure (B j) ⊆ Fᶜ}
  let U (n : ℕ) := (⋃ j ∈ A n, closure (B j))ᶜ
  have hu (n : ℕ) : IsOpen (U n) :=
    (((finite_Iic n).subset (fun _ h ↦ h.1) : (A n).Finite).isClosed_biUnion
      (fun _ _ ↦ isClosed_closure)).isOpen_compl
  have hF (n : ℕ) : F ⊆ U n := by
    intro x hf h
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp h
    exact hi.2 hx hf
  have pick (n : ℕ) : ∃ y ∈ Y, y ∈ U n ∧ ((B n ∩ F).Nonempty → y ∈ B n ∧ y ∉ F) := by
    by_cases h : (B n ∩ F).Nonempty
    · obtain ⟨x, hxb, hxf⟩ := h
      have hop := (ho n).inter (hu n)
      obtain ⟨z, hz, hz'⟩ := hx.inter_open_nonempty _ hop ⟨x, hxb, hF n hxf⟩
      obtain ⟨y, ⟨⟨hyb, hyu⟩, hyf⟩, hyy⟩ := hy.inter_open_nonempty _
        (hop.inter hf.isOpen_compl) ⟨z, hz, fun h ↦ hz' (hs h)⟩
      exact ⟨y, hyy, hyu, fun _ ↦ ⟨hyb, hyf⟩⟩
    exact ⟨a, hs ha, hF n ha, fun h' ↦ (h h').elim⟩
  choose q hq using pick
  refine ⟨q, ?_, ?_⟩
  · intro x hx
    by_contra hxy
    obtain ⟨W, hw, hxw, hWF⟩ := hc.exists_closure_subset
      (hf.isOpen_compl.mem_nhds (show x ∉ F from fun h ↦ hxy (hs h)))
    obtain ⟨i, rfl⟩ := he ▸ hw
    have hne : x ∉ q '' Iio i := by
      rintro ⟨n, _, rfl⟩
      exact hxy (hq n).1
    obtain ⟨_, ⟨hb, hn⟩, j, rfl⟩ := mem_closure_iff.mp hx _
      ((ho i).sdiff ((finite_Iio i).image q).isClosed) ⟨hxw, hne⟩
    rcases lt_or_ge j i with h | h
    · exact hn (mem_image_of_mem q h)
    · exact (hq j).2.1 (mem_iUnion₂.mpr ⟨i, ⟨h, hWF⟩, subset_closure hb⟩)
  intro x hx
  rw [accPt_iff_nhds]
  intro W hw
  obtain ⟨O, hO, hxO, hos⟩ := hc.mem_nhds_iff.mp hw
  obtain ⟨n, rfl⟩ := he ▸ hO
  obtain ⟨hqn, hnf⟩ := (hq n).2.2 ⟨x, hxO, hx⟩
  exact ⟨q n, ⟨hos hqn, mem_range_self n⟩, fun he ↦ hnf (he.symm ▸ hx)⟩

end TopologyByExample.CDHBernstein
