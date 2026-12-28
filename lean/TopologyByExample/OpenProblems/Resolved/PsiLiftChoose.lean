/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.PsiLocal
import TopologyByExample.Theorems.SparseTwin023
import Mathlib.Tactic.Choose

/-!
# Local approximants with prescribed labels

Fix a precision. Every local piece has a family large enough in every ball
to choose distinct representatives for pairs consisting of a center and a label.
We allow countably many copies of each representative. The copy number can be
stored in a real, so even a piece with a singleton family is allowed.

This file was written by Codex (OpenAI’s GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

public section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.PsiLift

variable {X A : Type} [TopologicalSpace X]

private theorem label {D : Type} [Nonempty D] (C : D → Set D)
    (hc : ∀ d, #(ℕ × D) ≤ #(ℕ × C d)) :
    ∃ L : ℕ × D → D, ∀ d e : D, ∃ z, L z = e ∧ z.2 ∈ C d := by
  classical
  let κ := #(ℕ × D)
  have hκ : ℵ₀ ≤ κ := aleph0_le_mk _
  have hd : #D ≤ κ := mk_le_of_injective
    (show Injective fun d : D ↦ ((0 : ℕ), d) from fun _ _ h ↦ congrArg Prod.snd h)
  have hdd : #(D × D) ≤ #(NovakRecursion.Index κ) := by
    rw [mk_prod, lift_id, mk_ord_toType]
    exact (mul_le_mul' hd hd).trans_eq (mul_eq_self hκ)
  obtain ⟨j⟩ := hdd
  obtain ⟨e, he⟩ := j.injective.hasLeftInverse
  let W (i : NovakRecursion.Index κ) := {z : ℕ × D | z.2 ∈ C (e i).1}
  have hw (i) : κ ≤ #(W i) := by
    refine (hc (e i).1).trans (mk_le_of_injective
      (f := fun z : ℕ × C (e i).1 ↦ (⟨(z.1, z.2.val), z.2.property⟩ : W i)) ?_)
    exact fun _ _ h ↦ Prod.ext (congrArg (fun z : W i ↦ z.val.1) h)
      (Subtype.ext (congrArg (fun z : W i ↦ z.val.2) h))
  let g := NovakRecursion.points κ hκ id W hw
  have hne : Nonempty (NovakRecursion.Index κ) := Nonempty.map j inferInstance
  obtain ⟨l, hl⟩ := (show Injective g from NovakRecursion.points_injective _ _ _ _ _).hasLeftInverse
  refine ⟨fun z ↦ (e (l z)).2, fun d t ↦ ⟨g (j (d, t)), ?_, ?_⟩⟩
  · change (e (l (g (j (d, t))))).2 = t
    rw [hl _, he _]
  · have h : (g (j (d, t))).2 ∈ C (e (j (d, t))).1 :=
      (NovakRecursion.points_spec κ hκ id W hw _).1
    rw [he _] at h
    exact h

/-- Every residual has a local approximant with any prescribed label. -/
theorem Local.labels {H K : Set X} (P : Local H K) :
    ∃ L : ℝ → ℕ × P.D → P.D, ∀ δ, 0 < δ → ∀ (r : CpSpace X),
      (∀ x ∈ H, r.val x = 0) → ∀ (d : P.D),
      ∃ z, L δ z = d ∧ ∀ x ∈ K, |r.val x - (P.eval z.2).val x| ≤ δ := by
  classical
  have aux (δ : ℝ) : ∃ L : ℕ × P.D → P.D, 0 < δ → ∀ (r : CpSpace X),
      (∀ x ∈ H, r.val x = 0) → ∀ (d : P.D),
      ∃ z, L z = d ∧ ∀ x ∈ K, |r.val x - (P.eval z.2).val x| ≤ δ := by
    by_cases hδ : 0 < δ
    · have hh : 0 < δ / 2 := half_pos hδ
      have : Nonempty P.D :=
        ⟨(P.approx ⟨fun _ ↦ 0, continuous_const⟩ (fun _ _ ↦ rfl) δ hδ).choose⟩
      let C (v : P.D) := {w | ∀ x ∈ K,
        |(P.eval v).val x - (P.eval w).val x| ≤ δ / 2}
      obtain ⟨L, hL⟩ := label C fun v ↦ P.packed v _ hh
      refine ⟨L, fun _ r hr d ↦ ?_⟩
      obtain ⟨v, hv⟩ := P.approx r hr _ hh
      obtain ⟨z, hz, hz'⟩ := hL v d
      refine ⟨z, hz, fun x hx ↦ (abs_sub_le _ ((P.eval v).val x) _).trans ?_⟩
      exact (add_le_add (hv x hx) (hz' x hx)).trans_eq (add_halves δ)
    exact ⟨Prod.snd, fun h ↦ (hδ h).elim⟩
  choose L hL using aux
  exact ⟨L, hL⟩

end TopologyByExample.OpenProblems.Resolved.PsiLift
