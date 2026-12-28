/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.PsiPack
import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Choose
import Mathlib.Tactic.Positivity

/-!
# Packing arbitrary labels into each uniform ball

Minimize the cardinality of the approximating family on each compact
piece, counting each label countably many times. If a ball had fewer
labels, translations and integral dilations of the labels in the ball
would still approximate every continuous function on the piece. Replace
these dilates by countably many approximants from the original family to
contradict minimality.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.PsiLift

variable {X A : Type} [TopologicalSpace X]

private def Enough (P : Family X A) (a : A) (S : Set (P.D a)) : Prop :=
  ∀ (r : CpSpace X) (δ : ℝ), 0 < δ → ∃ d ∈ S, ∀ x ∈ P.H a,
    |r.val x - (P.eval a d).val x| ≤ δ

private theorem least (P : Family X A) (a : A) :
    ∃ S, Enough P a S ∧ ∀ T, Enough P a T → #(ℕ × S) ≤ #(ℕ × T) := by
  let C := {κ : Cardinal.{0} | ∃ S, Enough P a S ∧ #(ℕ × S) = κ}
  have hn : C.Nonempty := by
    refine ⟨_, Set.univ, ?_, rfl⟩
    intro r δ hδ
    obtain ⟨v, hv⟩ := P.approx a r δ hδ
    exact ⟨v, mem_univ _, hv⟩
  obtain ⟨S, hs, he⟩ := csInf_mem hn
  exact ⟨S, hs, fun T ht ↦ he.trans_le (csInf_le' (show #(ℕ × T) ∈ C from ⟨T, ht, rfl⟩))⟩

private theorem local_bound (P : Family X A) (a : A) (hc : IsCompact (P.H a))
    (S : Set (P.D a)) (hs : Enough P a S)
    (hmin : ∀ T, Enough P a T → #(ℕ × S) ≤ #(ℕ × T))
    (r : CpSpace X) (δ : ℝ) (hδ : 0 < δ) :
    #(ℕ × S) ≤ #(ℕ × {d : S // ∀ x ∈ P.H a, |r.val x - (P.eval a d.val).val x| ≤ δ}) := by
  classical
  let B := {d : S // ∀ x ∈ P.H a, |r.val x - (P.eval a d.val).val x| ≤ δ}
  let v (n : ℕ) (b : B) : CpSpace X :=
    ⟨fun x ↦ ((n : ℝ) + 1) * ((P.eval a b.val.val).val x - r.val x),
      continuous_const.mul ((P.eval a b.val.val).property.sub r.property)⟩
  choose g hg using fun j : ℕ × ℕ × B ↦ P.approx a (v j.2.1 j.2.2)
    (1 / ((j.1 : ℝ) + 1)) (by positivity)
  have hh : Enough P a (range g) := by
    intro f ε hε
    obtain ⟨M, hm⟩ := hc.exists_bound_of_continuousOn f.property.continuousOn
    obtain ⟨n, hn⟩ := exists_nat_gt (M / (δ / 2))
    let N : ℝ := (n : ℝ) + 1
    have hN : 0 < N := by unfold N; positivity
    have hM : M ≤ δ / 2 * N := by
      rw [div_lt_iff₀ (half_pos hδ)] at hn
      unfold N
      linarith
    let u : CpSpace X := ⟨fun x ↦ r.val x + f.val x / N,
      r.property.add (f.property.div_const N)⟩
    obtain ⟨d, hd, hd'⟩ := hs u (min (δ / 2) (ε / 2 / N)) (by positivity)
    have hb (x) (hx : x ∈ P.H a) : |r.val x - (P.eval a d).val x| ≤ δ := by
      have hf : |f.val x / N| ≤ δ / 2 := by
        rw [abs_div, abs_of_pos hN, div_le_iff₀ hN, ← Real.norm_eq_abs]
        exact (hm x hx).trans hM
      have ht := (hd' x hx).trans (min_le_left _ _)
      change |r.val x + f.val x / N - (P.eval a d).val x| ≤ δ / 2 at ht
      rw [abs_le] at hf ht ⊢
      constructor <;> linarith
    let b : B := ⟨⟨d, hd⟩, hb⟩
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt (half_pos hε)
    let j := (k, n, b)
    refine ⟨g j, mem_range_self _, fun x hx ↦ ?_⟩
    have h₁ : |f.val x - (v n b).val x| ≤ ε / 2 := by
      have ht := (hd' x hx).trans (min_le_right _ _)
      change |r.val x + f.val x / N - (P.eval a d).val x| ≤ ε / 2 / N at ht
      change |f.val x - N * ((P.eval a d).val x - r.val x)| ≤ ε / 2
      have he : f.val x - N * ((P.eval a d).val x - r.val x) =
          (r.val x + f.val x / N - (P.eval a d).val x) * N := by
        rw [sub_mul, add_mul (r.val x) (f.val x / N) N, div_mul_cancel₀ _ hN.ne']
        ring
      rw [he, abs_mul, abs_of_pos hN]
      exact (le_div_iff₀ hN).mp ht
    have h₂ : |(v n b).val x - (P.eval a (g j)).val x| ≤ ε / 2 :=
      (hg j x hx).trans hk.le
    exact (abs_sub_le _ ((v n b).val x) _).trans (by linarith)
  refine (hmin _ hh).trans ?_
  change #(ℕ × range g) ≤ #(ℕ × B)
  rw [mk_prod, lift_id, lift_id]
  refine (mul_le_mul' le_rfl (mk_range_le (f := g))).trans_eq ?_
  simp only [mk_prod, lift_id, mk_nat, ← mul_assoc, aleph0_mul_eq le_rfl]

/-- Thin the label sets, preserving both the pieces and their approximations. -/
public theorem makePacked (P : Family X A) (hc : ∀ a, IsCompact (P.H a)) :
    ∃ Q : Family X A, Q.H = P.H ∧ Packed Q := by
  choose S hs hm using least P
  let Q : Family X A := {
    H := P.H
    D := fun a ↦ S a
    eval := fun a d ↦ P.eval a d.val
    tests := fun a d ↦ P.tests a d.val
    tests_countable := fun a d ↦ P.tests_countable a d.val
    tests_sub := fun a d ↦ P.tests_sub a d.val
    detect := fun a d e h ↦ Subtype.ext (P.detect a d.val e.val h)
    approx := by
      intro a r δ hδ
      obtain ⟨d, hd, hed⟩ := hs a r δ hδ
      exact ⟨⟨d, hd⟩, hed⟩ }
  exact ⟨Q, rfl, fun a ↦ local_bound P a (hc a) (S a) (hs a) (hm a)⟩

end TopologyByExample.OpenProblems.Resolved.PsiLift
