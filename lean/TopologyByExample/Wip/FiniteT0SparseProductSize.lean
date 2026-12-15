/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.FiniteT0SparseProduct
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Counting points and maxima in sparse products

Each maximum of the second factor requires one leaf for every nonmaximal
point of the first. The extra leaves used to obtain rigidity are disjoint
from those leaves. All the original maxima survive.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.FinitePoset.SphereProduct

open Decoration Pi1Cert.Examples Set

/-- The number of maximal points in an enumerated order. -/
noncomputable def maximaCount (y : Model) : ℕ := {x : y.carrier | IsMax x}.ncard

variable {A Y : Type} [PartialOrder A] [PartialOrder Y] [Finite A] [Finite Y]

private theorem anchors_card {p : Y} (hp : ¬ IsMax p) (choose : A → Bool) :
    (anchors p choose).ncard =
      (Nat.card A - {x : A | IsMax x}.ncard) * {y : Y | IsMax y}.ncard +
        {x : A | choose x = true}.ncard := by
  let s := {x : A | IsMax x}ᶜ ×ˢ {y : Y | IsMax y}
  let t := {x : A | choose x = true} ×ˢ ({p} : Set Y)
  have dis : Disjoint s t := by
    rw [disjoint_left]
    rintro ⟨x, y⟩ ⟨_, hy⟩ ⟨_, h⟩
    exact hp ((show y = p from h) ▸ hy)
  have eq : anchors p choose = s ∪ t := by
    ext z
    exact or_congr Iff.rfl and_comm
  rw [eq, ncard_union_eq dis]
  simp only [s, t, ncard_prod, ncard_singleton, mul_one]
  rw [ncard_compl]

private theorem maxima_card {p : Y} (hp : ¬ IsMax p) (choose : A → Bool) :
    {z : Decoration (A × Y) (anchors p choose) | IsMax z}.ncard =
      {x : A | IsMax x}.ncard * {y : Y | IsMax y}.ncard + (anchors p choose).ncard := by
  let S := anchors p choose
  let s := {x : A | IsMax x} ×ˢ {y : Y | IsMax y}
  have eq : {z : Decoration (A × Y) S | IsMax z} = of '' s ∪ range top := by
    ext z
    cases z with
    | top t => exact iff_of_true (isMax_top t) (Or.inr ⟨t, rfl⟩)
    | of x =>
      constructor
      · intro h
        exact Or.inl ⟨x, Prod.isMax_iff.mp (fun _ he ↦ of_le_of.mp (h (of_le_of.mpr he))), rfl⟩
      · rintro (⟨y, hy, e⟩ | ⟨t, e⟩)
        · obtain rfl := of_injective e
          exact oldMax hp (Prod.isMax_iff.mpr hy)
        · cases e
  have dis : Disjoint ((of (S := S)) '' s) (range top) := by
    rw [disjoint_left]
    rintro _ ⟨x, _, rfl⟩ ⟨t, e⟩
    cases e
  rw [eq, ncard_union_eq dis, ncard_image_of_injective _ of_injective,
    ncard_range_of_injective (fun _ _ ↦ top.inj), Nat.card_coe_set_eq, ncard_prod]

private theorem counts (a y : Model) {p : y.carrier} (hp : ¬ IsMax p)
    (choose : a.carrier → Bool) {f k : ℕ} (ha : Nat.card a.carrier = f)
    (hm : maximaCount a = 2) (hk : {x | choose x = true}.ncard = k) (hf : 2 ≤ f) :
    (sparseProduct a y p choose).size = f * y.size + (f - 2) * maximaCount y + k ∧
      maximaCount (sparseProduct a y p choose) = f * maximaCount y + k := by
  unfold maximaCount at *
  constructor
  · rw [← Model.card]
    change Nat.card (Decoration (a.carrier × y.carrier) (anchors p choose)) = _
    rw [Nat.card_congr equivSum, Nat.card_sum, Nat.card_coe_set_eq, Nat.card_prod,
      anchors_card hp, ha, hm, hk, y.card, add_assoc]
  · change {z : Decoration (a.carrier × y.carrier) (anchors p choose) | IsMax z}.ncard = _
    rw [maxima_card hp, anchors_card hp, ha, hm, hk, ← add_assoc, ← add_mul,
      Nat.add_sub_of_le hf]

private theorem circleMax : maximaCount (.ofCode circle4Code) = 2 := by
  change {x : circle4Code.Space | IsMax x}.ncard = _
  rw [← Nat.card_coe_set_eq]
  unfold IsMax
  rw [Nat.card_eq_fintype_card]
  decide +kernel

private theorem sphereMax : maximaCount (.ofCode sphereCode) = 2 := by
  change {x : sphereCode.Space | IsMax x}.ncard = _
  rw [← Nat.card_coe_set_eq]
  unfold IsMax
  rw [Nat.card_eq_fintype_card]
  decide +kernel

/-- Point and maximum counts with one extra leaf per level. -/
theorem sparseSeparated_counts (circle : Bool) (y : Model) {p : y.carrier} (hp : ¬ IsMax p) :
    let f := if circle then 4 else 6
    (sparseSeparated circle y p).size = f * y.size + (f - 2) * maximaCount y + f / 2 ∧
      maximaCount (sparseSeparated circle y p) = f * maximaCount y + f / 2 := by
  cases circle
  · refine counts (.ofCode sphereCode) y hp (fun x ↦ !(x.val.testBit 0))
      (Model.card _) sphereMax ?_ (by decide)
    change {x : sphereCode.Space | (!x.val.testBit 0) = true}.ncard = 3
    rw [← Nat.card_coe_set_eq, Nat.card_eq_fintype_card]
    decide +kernel
  · refine counts (.ofCode circle4Code) y hp (fun x ↦ !(x.val.testBit 0))
      (Model.card _) circleMax ?_ (by decide)
    change {x : circle4Code.Space | (!x.val.testBit 0) = true}.ncard = 2
    rw [← Nat.card_coe_set_eq, Nat.card_eq_fintype_card]
    decide +kernel

/-- Point and maximum counts when retaining the level symmetries. -/
theorem sparseLayered_counts (circle : Bool) (y : Model) {p : y.carrier} (hp : ¬ IsMax p) :
    let f := if circle then 4 else 6
    (sparseLayered circle y p).size = f * y.size + (f - 2) * maximaCount y ∧
      maximaCount (sparseLayered circle y p) = f * maximaCount y := by
  cases circle
  · exact counts (.ofCode sphereCode) y hp (fun _ ↦ false) (k := 0)
      (Model.card _) sphereMax (by simp) (by decide)
  · exact counts (.ofCode circle4Code) y hp (fun _ ↦ false) (k := 0)
      (Model.card _) circleMax (by simp) (by decide)

assert_standard_axioms sparseSeparated_counts
assert_standard_axioms sparseLayered_counts

end TopologyByExample.FinitePoset.SphereProduct
