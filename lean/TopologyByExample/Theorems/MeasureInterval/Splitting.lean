/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic

/-!
# Many disjoint dense sets from a small π-base

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.MeasureInterval

open Cardinal hiding univ
open Cardinals

universe u

variable {I X : Type u}

/-- A family indexed by at most as many points as each member contains
has a system of distinct representatives. -/
theorem representatives (F : I → Set X) (h : ∀ i, #I ≤ #(F i)) :
    ∃ f : I → X, Injective f ∧ ∀ i, f i ∈ F i := by
  classical
  let J := (Cardinal.mk I).ord.ToType
  let e : J ≃ I := Classical.choice (Cardinal.eq.mp (mk_ord_toType _))
  have step (j : J) (rec : ∀ i : J, i < j → X) :
      ∃ x ∈ F (e j), x ∉ range (fun i : Iio j ↦ rec i i.property) := by
    by_contra! hn
    have hs : F (e j) ⊆ range (fun i : Iio j ↦ rec i i.property) := hn
    have hj := mk_Iio_lt j (by rw [mk_ord_toType, Ordinal.type_toType])
    exact hj.not_ge (((mk_ord_toType _).le.trans (h _)).trans
      ((mk_le_mk_of_subset hs).trans mk_range_le))
  choose g hg ha using step
  let f := WellFounded.fix (C := fun _ : J ↦ X) wellFounded_lt g
  have hf (j : J) : f j = g j fun i _ ↦ f i := WellFounded.fix_eq _ _ _
  have hn (i j : J) (hij : i < j) : f i ≠ f j := by
    intro he
    rw [hf j] at he
    exact ha j (fun i _ ↦ f i) ⟨⟨i, hij⟩, he⟩
  have hi : Injective f := by
    intro i j he
    exact le_antisymm (le_of_not_gt fun h ↦ hn _ _ h he.symm)
      (le_of_not_gt fun h ↦ hn _ _ h he)
  refine ⟨f ∘ e.symm, hi.comp e.symm.injective, fun i ↦ ?_⟩
  rw [comp_apply, hf]
  simpa only [e.apply_symm_apply] using
    hg (e.symm i) fun j _ ↦ f j

/-- If every nonempty open set has at least κ points and the space
has a π-base of size at most κ, then it has κ disjoint dense sets. -/
theorem disjoint_dense [TopologicalSpace X] {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ)
    (hb : piWeight X ≤ κ) (ho : ∀ U : Set X, IsOpen U → U.Nonempty → κ ≤ #U)
    (hi : #I ≤ κ) : ∃ D : I → Set X, (∀ i, Dense (D i)) ∧
      Pairwise (fun i j ↦ Disjoint (D i) (D j)) := by
  obtain ⟨B, hB, hc⟩ := (piWeight_le_iff hk).mp hb
  have hcard : #(I × B) ≤ κ := by
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le hk hi hc
  obtain ⟨f, hf, hm⟩ := representatives (fun t : I × B ↦ t.2.val)
    (fun t ↦ hcard.trans (ho _ (hB.1 _ t.2.property).1 (hB.1 _ t.2.property).2))
  refine ⟨fun i ↦ range (fun b : B ↦ f (i, b)), ?_, ?_⟩
  · intro i
    refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
    obtain ⟨b, h, hs⟩ := hB.2 U hu hn
    exact ⟨_, hs (hm (i, ⟨b, h⟩)), ⟨⟨b, h⟩, rfl⟩⟩
  intro i j hij
  refine Set.disjoint_left.mpr ?_
  rintro _ ⟨b, rfl⟩ ⟨c, he⟩
  exact hij (congrArg Prod.fst (hf he.symm))

end TopologyByExample.MeasureInterval
