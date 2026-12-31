/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartShrinking.Cover
public import TopologyByExample.Spaces.OmegaOne

/-!
# Shrinking over an ℵ₁-indexed Lindelöf cover

Give each open cover member an ordinal rank. On the piece with
index α use only members of rank at least α. The countably many
local choices on each piece then give at most countably many open
sets per member, as required by the σ-shrinking criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartShrinking

variable {X : Type*} [TopologicalSpace X] {U : Set (Set X)} {Z : Set X}

/-- If ℵ₁ Lindelöf subspaces cover the space, every open cover has a
subcover ranked by countable ordinals with countable initial segments. -/
theorem cover_rank (K : OmegaOne → Set X) (hk : ∀ a, IsLindelof (K a))
    (he : ∀ x, ∃ a, x ∈ K a) (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ) :
    ∃ V ⊆ U, ⋃₀ V = univ ∧
      ∃ r : Set X → OmegaOne, ∀ a, {v ∈ V | r v < a}.Countable := by
  have hs (a) : ∃ B ⊆ U, B.Countable ∧ K a ⊆ ⋃ b ∈ B, b := by
    refine (hk a).elim_countable_subcover_image ho ?_
    intro x _
    obtain ⟨u, hu, hxu⟩ := Refinements.member hc x
    exact mem_iUnion₂.mpr ⟨u, hu, hxu⟩
  choose B hb hn hB using hs
  let V := ⋃ a, B a
  choose! r hr using fun v (hv : v ∈ V) ↦ mem_iUnion.mp hv
  refine ⟨V, iUnion_subset hb, eq_univ_of_forall fun x ↦ ?_, r, fun a ↦ ?_⟩
  · obtain ⟨a, ha⟩ := he x
    obtain ⟨v, hv, hx⟩ := mem_iUnion₂.mp (hB a ha)
    exact mem_sUnion.mpr ⟨v, mem_iUnion.mpr ⟨a, hv⟩, hx⟩
  · refine ((OmegaOne.countable_Iio a).biUnion fun b _ ↦ hn b).mono ?_
    rintro v ⟨hv, ha⟩
    exact mem_iUnion₂.mpr ⟨r v, ha, hr v hv⟩

/-- Local shrinkings on a family of Lindelöf pieces give a regular
σ-shrinking when one may use only high ranks on each piece away from
the subset already covered. -/
theorem ranked_sigma [RegularSpace X] (K : OmegaOne → Set X)
    (hk : ∀ a, IsLindelof (K a)) (he : ∀ x, ∃ a, x ∈ K a)
    (ho : ∀ u ∈ U, IsOpen u) (r : Set X → OmegaOne) (hs : ShrinksOn U Z)
    (ht : ∀ a x, x ∈ K a → x ∉ Z → ∃ u ∈ U, a ≤ r u ∧ x ∈ u) :
    ∃ W : Set X → ℕ → Set X, (∀ u ∈ U, ∀ n, IsOpen (W u n) ∧ closure (W u n) ⊆ u) ∧
      ∀ x, ∃ u ∈ U, ∃ n, x ∈ W u n := by
  obtain ⟨V, hv, hz⟩ := hs
  let D := (⋃ u ∈ U, V u)ᶜ
  have hd : IsClosed D := (isOpen_biUnion fun u hu ↦ (hv u hu).1).isClosed_compl
  let B (a : OmegaOne) :=
    {v : Set X | IsOpen v ∧ ∃ u ∈ U, a ≤ r u ∧ closure v ⊆ u}
  have hB (a) : ∃ A ⊆ B a, A.Countable ∧ K a ∩ D ⊆ ⋃ v ∈ A, v := by
    refine ((hk a).inter_right hd).elim_countable_subcover_image (fun _ h ↦ h.1) ?_
    rintro x ⟨hx, hxd⟩
    have hxz : x ∉ Z := by
      intro h
      obtain ⟨u, hu, hxu⟩ := hz x h
      exact hxd (mem_iUnion₂.mpr ⟨u, hu, hxu⟩)
    obtain ⟨u, hu, hr, hxu⟩ := ht a x hx hxz
    obtain ⟨F, hf, hfc, hfu⟩ := exists_mem_nhds_isClosed_subset ((ho u hu).mem_nhds hxu)
    exact mem_iUnion₂.mpr ⟨interior F,
      ⟨isOpen_interior, u, hu, hr, (closure_minimal interior_subset hfc).trans hfu⟩,
      mem_interior_iff_mem_nhds.mpr hf⟩
  choose A ha hn hA using hB
  let C (u : Set X) := insert (V u)
    {v ∈ ⋃ a ∈ Iic (r u), A a | closure v ⊆ u}
  have hC (u) : ∃ f : ℕ → Set X, C u = range f :=
    ((((OmegaOne.countable_Iic (r u)).biUnion fun a _ ↦ hn a).mono
      (sep_subset _ _)).insert _).exists_eq_range (insert_nonempty _ _)
  choose W hw using hC
  refine ⟨W, fun u hu n ↦ ?_, fun x ↦ ?_⟩
  · have hh : W u n ∈ C u := (hw u).symm ▸ mem_range_self n
    rcases hh with h | ⟨h, hc⟩
    · rw [h]
      exact hv u hu
    obtain ⟨a, _, h⟩ := mem_iUnion₂.mp h
    exact ⟨(ha a h).1, hc⟩
  · suffices ∃ u ∈ U, ∃ v ∈ C u, x ∈ v by
      obtain ⟨u, hu, v, hv, hx⟩ := this
      obtain ⟨n, rfl⟩ := (hw u).subset hv
      exact ⟨u, hu, n, hx⟩
    by_cases hx : x ∈ D
    · obtain ⟨a, hax⟩ := he x
      obtain ⟨v, hav, hxv⟩ := mem_iUnion₂.mp (hA a ⟨hax, hx⟩)
      obtain ⟨_, u, hu, hau, hvu⟩ := ha a hav
      exact ⟨u, hu, v, Or.inr ⟨mem_iUnion₂.mpr ⟨a, hau, hav⟩, hvu⟩, hxv⟩
    obtain ⟨u, hu, hx⟩ := mem_iUnion₂.mp (notMem_compl_iff.mp hx)
    exact ⟨u, hu, V u, mem_insert _ _, hx⟩

end TopologyByExample.ChartShrinking
