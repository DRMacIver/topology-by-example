/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.PermTopology.Zariski

/-!
# Avoiding finite families of word equations

If an involution commutes with every coefficient in a word, evaluation at that
involution differs from evaluation at the identity by at most the involution
itself. A set with sufficiently many such involutions therefore has the
identity in its Zariski closure.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologyByExample.GroupTopologies
namespace TopologyByExample.OpenProblems.Solutions.MarkovWitness.Words

variable {G : Type} [Group G]

private noncomputable def coeffs (w : List (G ⊕ Bool)) : Finset G := by
  classical
  exact w.foldr (fun t s => match t with | .inl g => insert g s | .inr _ => s) ∅

private theorem eval_involution (w : List (G ⊕ Bool)) (a : G) (ha : a * a = 1)
    (hc : ∀ g ∈ coeffs w, Commute a g) :
    evalWord w a = evalWord w 1 ∨ evalWord w a = a * evalWord w 1 := by
  classical
  have hainv : a⁻¹ = a := inv_eq_of_mul_eq_one_right ha
  induction w with
  | nil => simp
  | cons t w ih =>
    cases t with
    | inl g =>
      have hg := hc g (by simp [coeffs])
      have hw := ih fun b hb => hc b (by
        simpa [coeffs] using (Or.inr hb : b = g ∨ b ∈ coeffs w))
      simp only [evalWord_cons, wordLetter_inl]
      rcases hw with h|h
      · exact Or.inl (congrArg (g * ·) h)
      · right; rw [h, ←mul_assoc, ←hg.eq, mul_assoc]
    | inr b =>
      have hw := ih (fun g h => hc g h)
      cases b <;> simp only [evalWord_cons, wordLetter_inr_false, wordLetter_inr_true,
        inv_one, one_mul, hainv] <;> rcases hw with h|h
      all_goals first
        | exact Or.inr (congrArg (a * ·) h)
        | exact Or.inl (by rw [h, ← mul_assoc, ha, one_mul])

/-- If an involution outside each finite test set centralizes that test set,
every Zariski neighborhood of the identity meets A. -/
theorem not_closed_of_fresh (A : Set G) (h1 : (1 : G) ∉ A)
    (fresh : ∀ F : Finset G, ∃ a ∈ A, a * a = 1 ∧ a ∉ F ∧ ∀ g ∈ F, Commute a g) :
    ¬ @IsClosed G (zariskiTopology G) A := by
  classical
  intro h
  obtain ⟨S, hS⟩ := isClosed_zariskiTopology_iff.mp h
  rw [hS] at h1
  simp only [mem_iInter, mem_iUnion] at h1
  push Not at h1
  obtain ⟨W, hw, hv⟩ := h1
  let F := W.biUnion (fun w => insert (evalWord w (1 : G))⁻¹ (coeffs w))
  obtain ⟨a, ha, hord, hout, hcomm⟩ := fresh F
  rw [hS] at ha
  obtain ⟨w, hm, he⟩ := mem_iUnion₂.mp (mem_iInter₂.mp ha W hw)
  have hmF {x : G} (hx : x ∈ insert (evalWord w 1)⁻¹ (coeffs w)) : x ∈ F :=
    Finset.mem_biUnion.mpr ⟨w, hm, hx⟩
  have heq : evalWord w a = 1 := he
  rcases eval_involution w a hord (fun g hg => hcomm g (hmF (Finset.mem_insert_of_mem hg))) with e|e
  · exact hv _ hm (show evalWord w 1 = 1 from e.symm.trans heq)
  · have hh : a = (evalWord w 1)⁻¹ := eq_inv_of_mul_eq_one_left (e ▸ heq)
    exact hout (hmF (by simp [hh]))

end TopologyByExample.OpenProblems.Solutions.MarkovWitness.Words
