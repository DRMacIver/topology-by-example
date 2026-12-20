/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import Mathlib.SetTheory.Cardinal.Pigeonhole

/-!
# Infinite monochromatic boxes under GCH

For each value of the first coordinate, find a monochromatic box on a fixed
smaller alphabet. Countable sequences suffice to record the sides of this box.
Under GCH there are too few records for every fibre to be finite.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.FiniteColourBoxes

open PorterWoodsMonkSetTheory

private theorem label_bound (h : GCHProp) (n : ℕ) (J : Type)
    (hj : #J = aleph (n + 1 : ℕ)) :
    #((Fin n → ℕ → J) × ℕ) ≤ #J := by
  have hω : ℵ₀ ≤ #J := hj.symm ▸ aleph0_le_aleph _
  have hpow : #J ^ ℵ₀ = #J := by
    have he : #J = 2 ^ aleph n := by
      rw [h _ (aleph0_le_aleph _), succ_aleph, hj]
      simp
    rw [he, ← power_mul, mul_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_pos.ne']
  simp only [mk_prod, mk_arrow, lift_id, mk_nat, mk_fin, hpow]
  have hp : #J ^ (n : Cardinal) ≤ #J :=
    (power_le_power_left (aleph0_pos.trans_le hω).ne' natCast_le_aleph0).trans_eq hpow
  exact (mul_le_mul' hp hω).trans_eq (mul_eq_self hω)

private theorem boxes (h : GCHProp) (n : ℕ) (I : Type) (hi : #I = aleph (n + 1 : ℕ))
    (f : (Fin n → I) → ℕ) :
    ∃ (A : Fin n → Set I) (c : ℕ), (∀ i, (A i).Infinite) ∧
      ∀ x : Fin n → I, (∀ i, x i ∈ A i) → f x = c := by
  induction n generalizing I with
  | zero =>
    refine ⟨Fin.elim0, f Fin.elim0, fun i ↦ Fin.elim0 i, fun x _ ↦ ?_⟩
    exact congrArg f (funext fun i ↦ Fin.elim0 i)
  | succ n ih =>
    let J := (aleph (n + 1 : ℕ) : Cardinal.{0}).out
    have hj : #J = aleph (n + 1 : ℕ) := mk_out _
    have hlt : #J < #I := by
      rw [hi, hj, aleph_lt_aleph]
      simp
    obtain ⟨e⟩ := hlt.le
    have aux (a : I) : ∃ v : (Fin n → ℕ → J) × ℕ,
        (∀ i, Injective (v.1 i)) ∧
        ∀ x : Fin n → I, (∀ i, x i ∈ range (e ∘ v.1 i)) → f (Fin.cons a x) = v.2 := by
      obtain ⟨A, c, hA, hc⟩ := ih J hj (fun x ↦ f (Fin.cons a (e ∘ x)))
      let u (i : Fin n) := (hA i).natEmbedding
      let v (i : Fin n) (k : ℕ) := (u i k).val
      refine ⟨(v, c), fun i ↦ Subtype.val_injective.comp (u i).injective, ?_⟩
      intro x hx
      choose k hk using hx
      have he : x = e ∘ (fun i ↦ v i (k i)) := funext fun i ↦ (hk i).symm
      rw [he]
      exact hc _ fun i ↦ (u i (k i)).property
    choose v hv hc using aux
    have : Infinite I := infinite_iff.mpr (hi.symm ▸ aleph0_le_aleph _)
    obtain ⟨w, hw⟩ := exists_infinite_fiber v ((label_bound h n J hj).trans_lt hlt)
    obtain ⟨a, ha⟩ := (Set.infinite_coe_iff.mp hw).nonempty
    have he : v a = w := ha
    subst w
    refine ⟨Fin.cons (v ⁻¹' {v a}) (fun i ↦ range (e ∘ (v a).1 i)), (v a).2, ?_, ?_⟩
    · intro i
      cases i using Fin.cases with
      | zero => exact Set.infinite_coe_iff.mp hw
      | succ i => exact infinite_range_of_injective (e.injective.comp (hv a i))
    · intro x hx
      have h0 : v (x 0) = v a := hx 0
      have hs := hc (x 0) (Fin.tail x)
      rw [h0, Fin.cons_self_tail] at hs
      exact hs fun i ↦ hx i.succ

/-- GCH supplies the positive consistency direction of TBE-OP-1282. -/
public theorem op1282 (h : GCHProp) :
    MultipartiteInfiniteMonochromaticThresholdThetaNLeAlephNPlusOne :=
  fun n _ ↦ boxes h n

end TopologyByExample.OpenProblems.Resolved.FiniteColourBoxes
