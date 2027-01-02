/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Optimal.Cardinals

/-!
# Assigning requests to labels

Reserve a distinct label for every request and every prescribed countable
set of children. At each step all previously reserved labels and the
countable base lie in a bounded initial segment of ω₂.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.Forcing.RowBounds

variable {b : ℕ → Index} {e : Index → ℕ → Index}

private theorem fresh (he : Lists b e) (i : Index) (old : Iio i → Index) (u : ℕ → Index) :
    ∃ s ∉ range b, range u ⊆ range (e s) ∧ ∀ j, old j < s := by
  have h₁ : #(range b) < ℵ_ 2 :=
    (mk_range_le.trans_eq mk_nat).trans_lt
      (aleph0_lt_aleph_one.trans (aleph_lt_aleph.mpr one_lt_two))
  have h₂ : #(range old) < ℵ_ 2 := by
    apply mk_range_le.trans_lt
    exact (mk_Iio_lt i (by rw [mk_index, ord_aleph, Ordinal.type_toType])).trans_eq
      mk_index
  have hc : Order.cof Index = ℵ_ 2 :=
    (Ordinal.cof_toType _).trans regular_index.cof_omega_eq
  have hn : ¬ IsCofinal (range b ∪ range old) := by
    intro h
    exact ((mk_union_le _ _).trans_lt (add_lt_of_lt (aleph0_le_aleph _) h₁ h₂)).not_ge
      (hc.symm.trans_le (Order.cof_le h))
  obtain ⟨a, ha⟩ := not_isCofinal_iff.mp hn
  obtain ⟨s, hs, hw⟩ := he.2 u a
  exact ⟨s, fun h ↦ hs.not_ge (ha _ (.inl h)).le, range_subset_iff.mpr hw,
    fun j ↦ (ha _ (.inr (mem_range_self j))).trans hs⟩

private def reserve (he : Lists b e) (u : Index → ℕ → Index) : Index → Index :=
  wellFounded_lt.fix fun i old ↦ (fresh he i (fun j ↦ old j.val j.property) (u i)).choose

private theorem reserved (he : Lists b e) (u : Index → ℕ → Index) (i : Index) :
    reserve he u i ∉ range b ∧ range (u i) ⊆ range (e (reserve he u i)) ∧
      ∀ j < i, reserve he u j < reserve he u i := by
  have h := (fresh he i (fun j ↦ reserve he u j.val) (u i)).choose_spec
  have eq : reserve he u i = (fresh he i (fun j ↦ reserve he u j.val) (u i)).choose := by
    rw [reserve, WellFounded.fix_eq]
  rw [eq]
  exact ⟨h.1, h.2.1, fun j hj ↦ h.2.2 ⟨j, hj⟩⟩

/-- Each request is assigned to some nonbase label with any prescribed countable
list among its children. Other children are allowed as well. -/
theorem Lists.schedule (he : Lists b e) (hc : 𝔠 = (ℵ_ 2 : Cardinal.{0}))
    {R : Type} [Nonempty R] (hr : #R ≤ 𝔠) :
    ∃ f : Index → R, ∀ r : R, ∀ u : ℕ → Index, ∃ s ∉ range b,
      f s = r ∧ range u ⊆ range (e s) := by
  have hi : #(R × (ℕ → Index)) ≤ #Index := by
    rw [mk_prod, lift_id, lift_id, mk_arrow, lift_id, lift_id, mk_nat, mk_index, ← hc,
      continuum_power_aleph0]
    exact (mul_le_mul' hr le_rfl).trans_eq (mul_eq_self aleph0_le_continuum)
  obtain ⟨i⟩ := hi
  let : Nonempty (R × (ℕ → Index)) := ⟨(Classical.arbitrary R, b)⟩
  let t := invFun i
  let u (j : Index) := (t j).2
  let a := reserve he u
  have hm : StrictMono a := fun j k hj ↦ (reserved he u k).2.2 j hj
  refine ⟨extend a (fun j ↦ (t j).1) (fun _ ↦ Classical.arbitrary R), fun r v ↦ ?_⟩
  obtain ⟨j, hj⟩ := (leftInverse_invFun i.injective).surjective (r, v)
  have hs := reserved he u j
  refine ⟨a j, hs.1, ?_, ?_⟩
  · rw [hm.injective.extend_apply]
    exact congrArg Prod.fst hj
  rw [← show u j = v from congrArg Prod.snd hj]
  exact hs.2.1

end TopologyByExample.Forcing.RowBounds
