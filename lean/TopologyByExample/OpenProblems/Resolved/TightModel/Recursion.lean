/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Matrix

/-!
# Escaping a cover at a singular cardinal

If a relative closure cannot be covered at the original cardinal, choose
points in that closure escaping all earlier open sets. At a stage absorb
the closures scheduled by the covering matrix. Compact trace countability
then follows from countable tightness.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

variable {X J : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [CompletelyNormalSpace X] {Y Z : Set X} {κ : Cardinal.{0}}
  [LinearOrder J] [WellFoundedLT J] {M : J → Set (Set J)}

/-- The recursion at the successor cardinal, with a relative closure too large
to cover at the original cardinal. -/
theorem Capturing.marks {μ : Cardinal.{0}} (hm : Capturing κ M μ) (hκ : ℵ₁ < κ) (ih : Below Y κ)
    (hi : ∀ a : J, #(Iio a) ≤ κ) (hy : IsOpen Y) (hz : Covered Y κ Z)
    (hn : ¬ Covered Y κ (Y ∩ closure Z)) :
    ∃ (y : J → X) (U : J → Set X), (∀ a, IsOpen (U a) ∧ U a ⊆ Y ∧ y a ∈ U a ∧
      y a ∈ closure Z ∧ y a ∉ Z) ∧ (∀ a b, a < b → y b ∉ U a) ∧
      ∀ a, ∀ D ∈ M a, Y ∩ closure (y '' D) ⊆ U a := by
  classical
  have hk := (aleph0_lt_aleph_one.trans hκ).le
  let T := {p : X × Set X // p.1 ∈ Y ∧ IsOpen p.2 ∧ p.2 ⊆ Y ∧ Covered Y κ p.2}
  let L (a : J) (v : ∀ b, b < a → T) (D : M a) (b : D.val) :=
    (v b.val ((hm.prior a D D.property).1 b.property)).val.1
  let P (a : J) (v : ∀ b, b < a → T) (p : T) :=
    p.val.1 ∈ p.val.2 ∧ p.val.1 ∈ closure Z ∧ p.val.1 ∉ Z ∧
    (∀ b (h : b < a), p.val.1 ∉ (v b h).val.2) ∧
    ∀ D : M a, Y ∩ closure (range (L a v D)) ⊆ p.val.2
  have pick (a : J) (v : ∀ b, b < a → T) : ∃ p, P a v p := by
    let W (b : Iio a) := (v b b.property).val.2
    have hc : Covered Y κ (⋃ b, W b) :=
      covered_union hk (hi a) fun b ↦ (v b b.property).property.2.2.2
    obtain ⟨x, ⟨hx, hcl⟩, hx'⟩ := not_subset.mp (show ¬ Y ∩ closure Z ⊆ Z ∪ ⋃ b, W b from
      fun h ↦ hn ((hz.union hk hc).mono le_rfl h))
    let H (D : M a) := Y ∩ closure (range (L a v D))
    have hh : Covered Y κ (⋃ D, H D) :=
      covered_union hk (hm.size a) fun D ↦
        ih.close_points hκ (hm.prior a D D.property).2 (L a v D) fun b ↦
          (v _ _).property.1
    have hx'' : Covered Y κ {x} := covered_one hk isLindelof_singleton (singleton_subset_iff.mpr hx)
    obtain ⟨U, ho, hu, hU, -, hsub⟩ := (hh.union hk hx'').open_superset hy
    exact ⟨⟨(x, U), hx, ho, hu, hU⟩, hsub (.inr rfl), hcl,
      fun h ↦ hx' (.inl h), fun b h hb ↦ hx' (.inr (mem_iUnion.mpr ⟨⟨b, h⟩, hb⟩)),
      fun D ↦ (subset_iUnion H D).trans (subset_union_left.trans hsub)⟩
  choose step hstep using pick
  let r := WellFoundedLT.fix (motive := fun _ ↦ T) step
  have hr (a) : P a (fun b _ ↦ r b) (r a) := by
    have he : r a = step a (fun b _ ↦ r b) := WellFoundedLT.fix_eq (motive := fun _ ↦ T) step a
    rw [he]
    exact hstep _ _
  refine ⟨fun a ↦ (r a).val.1, fun a ↦ (r a).val.2,
    fun a ↦ ⟨(r a).property.2.1, (r a).property.2.2.1,
      (hr a).1, (hr a).2.1, (hr a).2.2.1⟩,
    fun a b h ↦ (hr b).2.2.2.1 a h, fun a D hd ↦ ?_⟩
  refine (inter_subset_inter_right _ (closure_mono ?_)).trans
    ((hr a).2.2.2.2 ⟨D, hd⟩)
  rintro _ ⟨b, hb, rfl⟩
  exact ⟨⟨b, hb⟩, rfl⟩

end TopologyByExample.TightReflection
