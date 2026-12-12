/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0587.Base

/-!
# Finite witnesses to failure of openness

A quotient of three points identifies two distinct compact sets but leaves their
intersection too small to lift nearby marks. For a single compact set the analogous
obstruction arises for the projections of a four-point square, where restricting to
the diagonal forces the two sequences of marks to agree.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0587

open TopologicalSpace Topology Set Function
open TopologyByExample.OpenProblems.Opit2Ch57To70

private def marked (D : Type) (x : ℕ → Bool) : Obj D Bool :=
  ⟨(fun _ ↦ ⊤, x), fun _ _ ↦ mem_univ _⟩

private theorem continuous_marked (D : Type) : Continuous (marked D) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

private theorem exists_change {U : Set (ℕ → Bool)} (hu : IsOpen U)
    (hzero : (fun _ ↦ false) ∈ U) : ∃ x ∈ U, ∃ n, x n = true := by
  obtain ⟨_, ⟨G, F, _, rfl⟩, hz, hs⟩ := (isTopologicalBasis_pi (X := fun _ : ℕ ↦ Bool)
    fun _ ↦ isTopologicalBasis_opens).exists_subset_of_mem_open hzero hu
  obtain ⟨n, hn⟩ := F.exists_notMem
  refine ⟨fun k ↦ decide (k = n), hs ?_, n, by simp⟩
  intro i hi
  have hne : i ≠ n := fun he ↦ hn (he ▸ hi)
  simpa only [hne, decide_false] using hz i hi

private theorem open_fixed {D X : Type} [Finite D] [TopologicalSpace X] [DiscreteTopology X]
    (A : D → NonemptyCompacts X) : IsOpen {z : Obj D X | z.val.1 = A} :=
  (isOpen_discrete {A}).preimage continuous_subtypeVal.fst

private def collapse (n : Fin 3) := decide (n ≠ 0)

private def pair (b : Bool) : NonemptyCompacts (Fin 3) :=
  ⟨⟨{0, if b then 1 else 2}, (Set.toFinite _).isCompact⟩, ⟨0, Or.inl rfl⟩⟩

private def shared : Obj Bool (Fin 3) :=
  ⟨(pair, fun _ ↦ 0), fun _ _ ↦ Or.inl rfl⟩

private theorem image_shared : act Bool collapse shared = marked Bool (fun _ ↦ false) := by
  have hc : Continuous collapse := continuous_of_discreteTopology
  refine Subtype.ext (Prod.ext (funext fun i ↦ ?_) (funext fun n ↦ ?_))
  · rw [act_sets hc]
    apply NonemptyCompacts.ext
    change collapse '' (pair i : Set (Fin 3)) = univ
    apply eq_univ_of_forall
    rintro (_ | _)
    · exact ⟨0, Or.inl rfl, rfl⟩
    · exact ⟨if i then 1 else 2, Or.inr rfl, by cases i <;> rfl⟩
  · exact act_marks hc shared n

private theorem common_mark {z : Obj Bool (Fin 3)} (hz : z.val.1 = pair) (n : ℕ) :
    z.val.2 n = 0 := by
  have h₁ := z.property true n
  have h₂ := z.property false n
  rw [hz] at h₁ h₂
  change z.val.2 n = 0 ∨ z.val.2 n = 1 at h₁
  change z.val.2 n = 0 ∨ z.val.2 n = 2 at h₂
  rcases h₁ with he | he
  · exact he
  exact h₂.resolve_right fun h ↦ (by decide : (1 : Fin 3) ≠ 2) (he.symm.trans h)

/-- The quotient of three points onto two gives a non-open map for two labels. -/
theorem not_isOpenFunctor : ¬ IsOpenFunctor (Obj Bool) (fun _ _ ↦ inferInstance) (@act Bool) := by
  intro h
  have hc : Continuous collapse := continuous_of_discreteTopology
  have hs : Surjective collapse := by
    rintro (_ | _)
    · exact ⟨0, rfl⟩
    · exact ⟨1, rfl⟩
  have ho := h (Fin 3) Bool inferInstance inferInstance inferInstance inferInstance
    collapse hc (fun _ _ ↦ isOpen_discrete _) hs
  have hu := ho _ (open_fixed pair)
  obtain ⟨x, ⟨z, hz, he⟩, n, hx⟩ := exists_change (hu.preimage (continuous_marked Bool))
    ⟨shared, rfl, image_shared⟩
  have hm := congrArg (fun y : Obj Bool Bool ↦ y.val.2 n) he
  change (act Bool collapse z).val.2 n = x n at hm
  rw [act_marks hc, common_mark hz, hx] at hm
  exact Bool.false_ne_true hm

private def diag : NonemptyCompacts (Bool × Bool) :=
  ⟨⟨{p | p.1 = p.2}, (Set.toFinite _).isCompact⟩, ⟨(false, false), rfl⟩⟩

private def sharedDiag : Obj Unit (Bool × Bool) :=
  ⟨(fun _ ↦ diag, fun _ ↦ (false, false)), fun _ _ ↦ rfl⟩

private theorem image_diag (g : Bool × Bool → Bool) (hg : ∀ b, g (b, b) = b) :
    act Unit g sharedDiag = marked Unit (fun _ ↦ false) := by
  have hc : Continuous g := continuous_of_discreteTopology
  refine Subtype.ext (Prod.ext (funext fun i ↦ ?_) (funext fun n ↦ ?_))
  · rw [act_sets hc]
    apply NonemptyCompacts.ext
    change g '' (diag : Set (Bool × Bool)) = univ
    exact eq_univ_of_forall fun b ↦ ⟨(b, b), rfl, hg b⟩
  · exact (act_marks hc sharedDiag n).trans (hg false)

/-- Over a point the pullback of two copies of the two-point space is their product.
Preservation of openness of its characteristic map would allow varying one of the
two mark sequences on the image of the diagonal. -/
theorem not_isOpenBicommutativeFunctor :
    ¬ IsOpenBicommutativeFunctor (Obj Unit) (fun _ _ ↦ inferInstance) (@act Unit) := by
  intro h
  let c : Bool → Unit := fun _ ↦ ()
  have hsq := h (Bool × Bool) Bool Bool Unit inferInstance inferInstance inferInstance
    inferInstance inferInstance inferInstance inferInstance inferInstance Prod.fst Prod.snd
    c c continuous_fst continuous_snd continuous_const continuous_const (fun _ ↦ rfl)
    ⟨fun p ↦ ⟨p.val, rfl⟩, fun _ _ ↦ isOpen_discrete _⟩
  let FP := {p : Obj Unit Bool × Obj Unit Bool // act Unit c p.1 = act Unit c p.2}
  let q : (ℕ → Bool) → FP := fun x ↦
    ⟨(marked Unit (fun _ ↦ false), marked Unit x), Subsingleton.elim _ _⟩
  have hq : Continuous q :=
    (continuous_const.prodMk (continuous_marked Unit)).subtype_mk _
  have hu := hsq.2 _ (open_fixed (D := Unit) (fun _ ↦ diag))
  obtain ⟨x, ⟨z, hz, he₁, he₂⟩, n, hx⟩ := exists_change (hu.preimage hq)
    ⟨sharedDiag, rfl, image_diag Prod.fst (fun _ ↦ rfl), image_diag Prod.snd (fun _ ↦ rfl)⟩
  have hn := z.property () n
  rw [hz] at hn
  change (z.val.2 n).1 = (z.val.2 n).2 at hn
  have h₁ := congrArg (fun y : Obj Unit Bool ↦ y.val.2 n) he₁
  have h₂ := congrArg (fun y : Obj Unit Bool ↦ y.val.2 n) he₂
  change (act Unit Prod.fst z).val.2 n = false at h₁
  change (act Unit Prod.snd z).val.2 n = x n at h₂
  rw [act_marks continuous_fst] at h₁
  rw [act_marks continuous_snd, hx] at h₂
  exact Bool.false_ne_true (h₁.symm.trans (hn.trans h₂))

end TopologyByExample.OpenProblems.Solutions.TbeOp0587
