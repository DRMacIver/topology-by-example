/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionSwitchCW
public import TopologyByExample.Theorems.ProjectionSwitchFortissimo
public import TopologyByExample.Theorems.ProjectionSwitchOrders
public import TopologyByExample.Theorems.ProjectionSwitchScattered
public import TopologyByExample.Theorems.ProjectionUpper

/-!
# Seventeen independent coordinates

Use the singly varying examples to obtain every combination on sixteen
coordinates while avoiding a clopen copy of the interval. Add the interval to
force the fixed point property for homeomorphisms, or double to defeat it.
The other fifteen properties are left unrestricted.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Finset TopologicalSpace

namespace TopologyByExample.IndependentProjection

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private def Values (s : Finset ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ i : Fin 32, i.val + 1 ∈ free →
    (property X i ↔ if i.val + 1 = 16 then 16 ∈ s else i.val + 1 ∉ s)

private theorem Values.sum {s t : Finset ℕ} (hx : Values s X) (hy : Values t Y) :
    Values (s ∪ t) (X ⊕ Y) := by
  have valid : ∀ i : Fin 32, i.val + 1 ∈ free →
      i ∉ ({12,23,27,31} : Finset (Fin 32)) ∧
      (i ∈ ({13,15} : Finset (Fin 32)) ↔ i.val + 1 = 16) := by decide +kernel
  intro i hi
  obtain ⟨a, b⟩ := valid i hi
  simp only [sum_property X Y i a, b, hx i hi, hy i hi]
  split <;> simp

private theorem Values.switch {k : ℕ} (h : SwitchValues k X) : Values {k} X := by
  intro i hi
  simpa only [mem_singleton, ne_eq, eq_comm (a := k)] using h i hi

private theorem avoid_sum (hs : ∀ k ∈ free, Switch k) (s : Finset ℕ)
    (h : ∀ k ∈ s, k ∈ free) :
    ∃ (X : Type) (_ : TopologicalSpace X), MarkerAvoids unitInterval X ∧ Values s X := by
  induction s using Finset.induction_on with
  | empty =>
    let : TopologicalSpace Empty := ⊥
    refine ⟨Empty, inferInstance, ?_, ?_⟩
    · rintro S _ ⟨e⟩
      exact isEmptyElim (e 0).val
    · intro i hi
      have h' : ∀ j : Fin 32, j.val + 1 ∈ free →
          j ∉ ({10, 12, 17, 23, 27} : Finset (Fin 32)) ∧
          (j ∈ ({13, 15} : Finset (Fin 32)) ↔ j.val + 1 = 16) := by decide +kernel
      obtain ⟨a, b⟩ := h' i hi
      simp only [inputValues_empty Empty i a, b]
      simp
  | @insert k s _ ih =>
    obtain ⟨X, tx, ha, hx⟩ := hs k (h k (mem_insert_self _ _))
    obtain ⟨Y, ty, hb, hy⟩ := ih (fun i hi ↦ h i (mem_insert_of_mem hi))
    refine ⟨X ⊕ Y, inferInstance, ha.sum hb, ?_⟩
    simpa only [singleton_union] using (Values.switch hx).sum hy

private theorem fixed_sum (hs : ∀ k ∈ free, Switch k) (s : Finset ℕ)
    (h : ∀ k ∈ s, k ∈ free) (b : Bool) :
    ∃ (X : Type) (_ : TopologicalSpace X), Values s X ∧ (property X 27 ↔ b = true) := by
  obtain ⟨X, tx, ha, hx⟩ := avoid_sum hs s h
  cases b
  · exact ⟨X ⊕ X, inferInstance, by simpa using hx.sum hx,
      iff_of_false (not_hfpp_double X) (by decide)⟩
  · have hn : Values ∅ unitInterval := by
      intro i hi
      simpa [Nat.succ_ne_zero] using neutral i hi
    have := interval_hfpp
    exact ⟨unitInterval ⊕ X, inferInstance, by simpa using hn.sum hx,
      iff_of_true (HomeoGroups.sum_hfpp_of_left_of_inv ha.invariant) rfl⟩

/-- The 17 coordinates, in zero-based indexing. -/
@[expose] def axis : Fin 17 → Fin 32 :=
  ![1, 5, 7, 8, 9, 11, 14, 15, 18, 20, 21, 22, 24, 26, 27, 28, 30]

private theorem prescribe (hs : ∀ k ∈ free, Switch k) (q : Fin 32 → Bool) :
    ∃ (X : Type) (_ : TopologicalSpace X), ∀ j, property X (axis j) ↔ q (axis j) = true := by
  let change (i : Fin 32) := if i.val + 1 = 16 then q i = true else q i ≠ true
  let s := (univ.filter fun i : Fin 32 ↦ i.val + 1 ∈ free ∧ change i).image (fun i ↦ i.val + 1)
  have sub (k) (hk : k ∈ s) : k ∈ free := by
    obtain ⟨i, hi, rfl⟩ := mem_image.mp hk
    exact (mem_filter.mp hi).2.1
  have selected (i : Fin 32) (hi : i.val + 1 ∈ free) :
      i.val + 1 ∈ s ↔ change i := by
    constructor
    · intro h
      obtain ⟨a, ha, he⟩ := mem_image.mp h
      have : a = i := Fin.ext (Nat.add_right_cancel he)
      exact this ▸ (mem_filter.mp ha).2.2
    · intro h
      exact mem_image.mpr ⟨i, mem_filter.mpr ⟨mem_univ _, hi, h⟩, rfl⟩
  obtain ⟨X, tx, hx, hb⟩ := fixed_sum hs s sub (q 27)
  refine ⟨X, tx, fun j ↦ ?_⟩
  have cover : ∀ j, axis j = 27 ∨ (axis j).val + 1 ∈ free := by decide +kernel
  rcases cover j with hj | hj
  · rw [hj]
    exact hb
  rw [hx _ hj]
  have w := selected _ hj
  by_cases h : (axis j).val + 1 = 16
  · simp only [change, h, ↓reduceIte] at w ⊢
    exact w
  simp only [ite_eq_right h, w, change, ne_eq, not_not]

open Classical in
/-- Prescribing the seventeen answers is possible once the individual switches are supplied. -/
theorem extend_of_switches (hs : ∀ k ∈ free, Switch k) (p : Fin 17 → Bool) :
    ∃ q, Occurs q ∧ q ∘ axis = p := by
  have inj : Function.Injective axis := by
    have h : ∀ i j, axis i = axis j → i = j := by decide +kernel
    exact fun i j ↦ h i j
  obtain ⟨X, tx, hx⟩ := prescribe hs (Function.extend axis p (fun _ ↦ false))
  refine ⟨fun i ↦ decide (property X i), ⟨X, tx, fun _ ↦ decide_eq_true_iff⟩, ?_⟩
  funext i
  apply Bool.eq_iff_iff.mpr
  simpa only [Function.comp_apply, decide_eq_true_eq, inj.extend_apply] using
    (decide_eq_true_iff.trans (hx i) : decide (property X (axis i)) = true ↔ _)

open Classical in
/-- Every pattern gives a different realisable full profile. -/
theorem lower_of_switches (hs : ∀ k ∈ free, Switch k) :
    131072 ≤ #{p : Fin 32 → Bool | Occurs p} := by
  have surj : Function.Surjective (fun q : {q // Occurs q} ↦ q.val ∘ axis) := by
    intro p
    obtain ⟨q, h, e⟩ := extend_of_switches hs p
    exact ⟨⟨q, h⟩, e⟩
  rw [← Fintype.card_subtype (fun q : Fin 32 → Bool ↦ Occurs q)]
  simpa only [Fintype.card_fun, Fintype.card_fin, Fintype.card_bool,
    show (2 : ℕ) ^ 17 = 131072 by decide] using
    Fintype.card_le_of_surjective _ surj

/-- Each of the sixteen changes has an explicit witness. -/
theorem switches : ∀ k ∈ free, Switch k := by
  simp only [free, List.forall_mem_cons]
  exact ⟨switch_2, switch_6, switch_8, switch_9, switch_10, switch_12, switch_15, switch_16,
    switch_19, switch_21, switch_22, switch_23, switch_25, switch_27, switch_29, switch_31,
    List.forall_mem_nil _⟩

/-- Every one of the seventeen-bit assignments has a realisable completion. -/
theorem independent_seventeen (p : Fin 17 → Bool) : ∃ q, Occurs q ∧ q ∘ axis = p :=
  extend_of_switches switches p

open Classical in
/-- An unconditional lower bound on the number of realisable full profiles. -/
theorem le_card_occurs : 131072 ≤ #{p : Fin 32 → Bool | Occurs p} :=
  lower_of_switches switches

end TopologyByExample.IndependentProjection
