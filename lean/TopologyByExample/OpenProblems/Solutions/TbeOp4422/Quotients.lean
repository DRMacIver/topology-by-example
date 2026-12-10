/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.TbeOp4422.Sizes

/-!
# Two quotients supplying bounded-order perturbations

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4422

/-- Each element has an exponent compatible with arbitrarily prescribed prime-torsion roots. -/
def HasLayers (D : Type) [CommGroup D] (p : ℕ) : Prop :=
  ∀ y : D, ∃ k m : ℕ, ¬ p ∣ m ∧ y ^ (p ^ (k + 1) * m) = 1 ∧
    ∀ b : layer D p, ∃ v : D, v ^ p ^ k = b.val

private theorem layers_of_divisible {D : Type} [CommGroup D] {p : ℕ} (hp : p.Prime)
    (ht : ∀ x : D, IsOfFinOrder x) (hs : Surjective (fun x : D ↦ x ^ p)) : HasLayers D p := by
  have hpow (k : ℕ) : Surjective (fun x : D ↦ x ^ p ^ k) := by
    induction k with
    | zero => exact fun y ↦ ⟨y, by simp⟩
    | succ k ih =>
      intro y
      obtain ⟨a, ha⟩ := ih y
      obtain ⟨b, hb⟩ := hs a
      exact ⟨b, by simp only [pow_succ', pow_mul, hb, ha]⟩
  intro y
  obtain ⟨k, m, hm, he⟩ := Nat.exists_eq_pow_mul_and_not_dvd (ht y).orderOf_pos.ne' p hp.ne_one
  refine ⟨k, m, hm, orderOf_dvd_iff_pow_eq_one.mp ?_, fun b ↦ hpow k b.val⟩
  exact ⟨p, by rw [he, pow_succ]; ring⟩

/-- A large abelian torsion group has a quotient with a large prime layer and the root property. -/
theorem suitable_quotient {G : Type} [CommGroup G] {κ : Cardinal} (hκ : ℵ₀ < κ)
    (ht : ∀ x : G, IsOfFinOrder x) {p : ℕ} (hp : p.Prime) (hs : κ ≤ #(layer G p)) :
    ∃ B : Subgroup G, κ ≤ #(layer (G ⧸ B) p) ∧ HasLayers (G ⧸ B) p := by
  classical
  let P : Subgroup G := (powMonoidHom p).range
  by_cases hP : κ ≤ #(G ⧸ P)
  · have he (y : G ⧸ P) : y ^ p = 1 := by
      obtain ⟨g, rfl⟩ := QuotientGroup.mk'_surjective P y
      rw [← map_pow]
      exact (QuotientGroup.eq_one_iff _).mpr ⟨g, rfl⟩
    refine ⟨P, hP.trans (mk_le_of_injective (f := fun y : G ⧸ P ↦
      (⟨y, he y⟩ : layer (G ⧸ P) p)) (fun _ _ h ↦ congrArg Subtype.val h)), ?_⟩
    exact fun y ↦ ⟨0, 1, hp.not_dvd_one, by simpa using he y, fun b ↦ ⟨b.val, by simp⟩⟩
  · choose rep hrep using QuotientGroup.mk'_surjective P
    let B := Subgroup.closure (range rep)
    have hB : #B < κ := closure_small hκ ht (mk_range_le.trans_lt (lt_of_not_ge hP))
    let f := QuotientGroup.mk' B
    have tf (y : G ⧸ B) : IsOfFinOrder y := by
      obtain ⟨a, rfl⟩ := QuotientGroup.mk'_surjective B y
      obtain ⟨n, hn, ha⟩ := isOfFinOrder_iff_pow_eq_one.mp (ht a)
      exact isOfFinOrder_iff_pow_eq_one.mpr ⟨n, hn, by rw [← map_pow, ha, map_one]⟩
    have fs : Surjective (fun y : G ⧸ B ↦ y ^ p) := by
      intro y
      obtain ⟨a, rfl⟩ := QuotientGroup.mk'_surjective B y
      let u := rep ((QuotientGroup.mk' P) a)
      have heu : a / u ∈ P := QuotientGroup.eq_iff_div_mem.mp (hrep _).symm
      obtain ⟨z, hz⟩ := heu
      have hit : f u = 1 := (QuotientGroup.eq_one_iff _).mpr
        (Subgroup.subset_closure (mem_range_self _))
      refine ⟨f z, ?_⟩
      change z ^ p = a / u at hz
      change f z ^ p = f a
      rw [← map_pow, hz, map_div, hit, div_one]
    refine ⟨B, ?_, layers_of_divisible hp tf fs⟩
    let g (a : layer G p) : layer (G ⧸ B) p := ⟨f a.val, by
      change f a.val ^ p = 1
      rw [← map_pow, show a.val ^ p = 1 from a.property, map_one]⟩
    by_contra! hn
    have hh := fiber_bound (layer G p : Set G) g B fun _ _ eq ↦
      QuotientGroup.eq_iff_div_mem.mp (congrArg Subtype.val eq)
    exact (not_lt_of_ge hs) (hh.trans_lt (mul_lt_of_lt hκ.le hn hB))

end TopologyByExample.OpenProblems.Solutions.TbeOp4422
