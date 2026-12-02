/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundingScale

/-!
# Cofinal finite tuples of countable ordinals

A countable cover of a cofinal family of tuples has a cofinal member, by
countable boundedness in omega one. Countable sets of finite tuples have a
common strict bound. These statements organize the uniform choices in the
strong S-space meeting lemma without repeating cardinal-characteristic theory.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.TodorcevicStrongS

/-- A family of tuples is cofinal when every coordinate can simultaneously exceed any ordinal. -/
def CofinalOn {J ι : Type*} (v : J → ι → OmegaOne) (S : Set J) : Prop :=
  ∀ a : OmegaOne, ∃ x ∈ S, ∀ i, a < v x i

/-- Enlarging the family preserves cofinality. -/
theorem CofinalOn.mono {J ι : Type*} {v : J → ι → OmegaOne} {S T : Set J}
    (hS : CofinalOn v S) (hST : S ⊆ T) : CofinalOn v T := by
  intro a
  obtain ⟨x, hx, ha⟩ := hS a
  exact ⟨x, hST hx, ha⟩

/-- A fixed tail of a cofinal family remains cofinal. -/
theorem CofinalOn.tail {J ι : Type*} {v : J → ι → OmegaOne} {S : Set J}
    (hS : CofinalOn v S) (a : OmegaOne) : CofinalOn v {x ∈ S | ∀ i, a < v x i} := by
  intro b
  obtain ⟨x, hx, h⟩ := hS (max a b)
  exact ⟨x, ⟨hx, fun i ↦ (le_max_left a b).trans_lt (h i)⟩,
    fun i ↦ (le_max_right a b).trans_lt (h i)⟩

/-- A countable cover of a cofinal family contains a cofinal piece. -/
theorem CofinalOn.exists_cofinal_piece {J ι κ : Type*} [Countable κ]
    {v : J → ι → OmegaOne} {S : Set J} (hS : CofinalOn v S) (T : κ → Set J)
    (hcover : S ⊆ ⋃ k, T k) : ∃ k, CofinalOn v (T k) := by
  classical
  by_contra! h
  have hb : ∀ k, ∃ a : OmegaOne, ∀ x ∈ T k, ∃ i, v x i ≤ a := by
    intro k
    simpa only [CofinalOn, not_forall, not_exists, not_and, not_lt] using h k
  choose bound hbound using hb
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (countable_range bound)
  obtain ⟨x, hx, hax⟩ := hS a
  obtain ⟨k, hk⟩ := mem_iUnion.1 (hcover hx)
  obtain ⟨i, hi⟩ := hbound k x hk
  exact (not_le_of_gt (hax i)) (hi.trans (ha (mem_range_self k)))

/-- A label with countable image is constant on a cofinal subfamily. -/
theorem CofinalOn.exists_cofinal_fiber {J ι K : Type*}
    {v : J → ι → OmegaOne} {S : Set J} (hS : CofinalOn v S) (label : J → K)
    (hlabel : (label '' S).Countable) :
    ∃ k, CofinalOn v {x ∈ S | label x = k} := by
  let := hlabel.to_subtype
  obtain ⟨k, hk⟩ := hS.exists_cofinal_piece
    (fun k : label '' S ↦ {x ∈ S | label x = k.val}) (by
      intro x hx
      exact mem_iUnion.2 ⟨⟨label x, mem_image_of_mem label hx⟩, hx, rfl⟩)
  exact ⟨k.val, hk⟩

/-- Countably many finite tuples have a common strict coordinate bound. -/
theorem exists_strict_bound_countable_tuples {ι : Type*} [Finite ι]
    {D : Set (ι → OmegaOne)} (hD : D.Countable) :
    ∃ c : OmegaOne, ∀ d ∈ D, ∀ i, d i < c := by
  let := hD.to_subtype
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable
    (countable_range (fun p : D × ι ↦ p.1.val p.2))
  obtain ⟨c, hac⟩ := exists_gt a
  exact ⟨c, fun d hd i ↦ (ha (mem_range_self (⟨d, hd⟩, i))).trans_lt hac⟩

/-- Each coordinate of cofinal tuples in an increasing unbounded scale remains unbounded. -/
theorem CofinalOn.unbounded_scale_coordinate {J ι : Type*}
    {v : J → ι → OmegaOne} {S : Set J} (hS : CofinalOn v S)
    (f : OmegaOne → ℕ → ℕ)
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hf : CardinalCharacteristics.IsUnbounded (range f)) (i : ι) :
    CardinalCharacteristics.IsUnbounded ((fun x ↦ f (v x i)) '' S) := by
  rintro ⟨g, hg⟩
  apply hf
  refine ⟨g, ?_⟩
  rintro z ⟨a, rfl⟩
  obtain ⟨x, hx, hax⟩ := hS a
  have haxf : f a ≤ᶠ[atTop] f (v x i) := (hinc a (v x i) (hax i)).mono fun _ h ↦ h.le
  exact haxf.trans (hg _ (mem_image_of_mem _ hx))

end TopologyByExample.TodorcevicStrongS
