/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Presentation.Walk

/-!
# Closing the last relation among walks

Walks act by permutations of the homotopy classes of paths out of a
fixed vertex, keeping track of the labels of the endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

namespace TopologyByExample.Presentation.Walk

open Path.Homotopic
local notation "Q" => Path.Homotopic.Quotient

variable {X L : Type} [TopologicalSpace X] {v : L → X}

private abbrev State (v : L → X) (s : L) := Σ j, Q (v s) (v j)

private def action (s : L) (w : Walk v) : Equiv.Perm (State v s) :=
  Equiv.sigmaCongr w.perm fun j ↦
    { toFun := fun p ↦ p.trans (Path.Homotopic.Quotient.mk (w.path j))
      invFun := fun p ↦ p.trans (Path.Homotopic.Quotient.mk (w.path j)).symm
      left_inv := fun p ↦ by
        simp only [Path.Homotopic.Quotient.trans_assoc, Path.Homotopic.Quotient.trans_symm,
          Path.Homotopic.Quotient.trans_refl]
      right_inv := fun p ↦ by
        simp only [Path.Homotopic.Quotient.trans_assoc, Path.Homotopic.Quotient.symm_trans,
          Path.Homotopic.Quotient.trans_refl] }

private theorem action_apply (s : L) (w : Walk v) (j : L) (p : Q (v s) (v j)) :
    action s w ⟨j, p⟩ = ⟨w.perm j, p.trans (Path.Homotopic.Quotient.mk (w.path j))⟩ := rfl

private theorem action_seq (s : L) (a b : Walk v) :
    action s (a.seq b) = action s b * action s a := by
  apply Equiv.ext
  rintro ⟨j, p⟩
  simp only [Equiv.Perm.mul_apply, action_apply, seq, Path.Homotopic.Quotient.mk_trans,
    Path.Homotopic.Quotient.trans_assoc]

private theorem action_rev (s : L) (w : Walk v) :
    action s w.rev = (action s w)⁻¹ := by
  apply Equiv.ext
  intro z
  obtain ⟨⟨j, p⟩, rfl⟩ := (action s w).surjective z
  change action s w.rev (action s w ⟨j, p⟩) = (action s w).symm (action s w ⟨j, p⟩)
  rw [(action s w).symm_apply_apply, action_apply, action_apply]
  have hj : w.rev.perm (w.perm j) = j := w.perm.symm_apply_apply _
  apply Sigma.ext hj
  induction p using Path.Homotopic.Quotient.ind with | mk p =>
  change Path.Homotopic.Quotient.mk ((p.trans (w.path j)).trans (w.rev.path (w.perm j))) ≍
    Path.Homotopic.Quotient.mk p
  have hp : Path.Homotopic.Quotient.mk ((p.trans (w.path j)).trans (w.rev.path (w.perm j))) ≍
      Path.Homotopic.Quotient.mk ((p.trans (w.path j)).trans (w.path j).symm) := by
    apply Path.Homotopic.hpath_hext
    intro t
    rw [Path.trans_apply (p.trans (w.path j)) (w.rev.path (w.perm j)) t,
      Path.trans_apply (p.trans (w.path j)) (w.path j).symm t]
    split
    · rfl
    · change (w.path (w.perm.symm (w.perm j))).symm _ = (w.path j).symm _
      exact congrArg (fun k ↦ (w.path k).symm _) (w.perm.symm_apply_apply j)
  exact hp.trans (heq_of_eq (by
    simp only [Path.Homotopic.Quotient.mk_trans, Path.Homotopic.Quotient.mk_symm,
      Path.Homotopic.Quotient.trans_assoc, Path.Homotopic.Quotient.trans_symm,
      Path.Homotopic.Quotient.trans_refl]))

private theorem action_fixed_iff (s : L) (w : Walk v) (z : State v s)
    (h : w.perm z.1 = z.1) :
    action s w z = z ↔ (w.loop z.1 h).Homotopic (Path.refl _) := by
  obtain ⟨j, p⟩ := z
  rw [action_apply]
  have hc : p.trans (Path.Homotopic.Quotient.mk (w.path j)) ≍
      p.trans (Path.Homotopic.Quotient.mk (w.loop j h)) := by
    induction p using Path.Homotopic.Quotient.ind with | mk p =>
    change Path.Homotopic.Quotient.mk (p.trans (w.path j)) ≍
      Path.Homotopic.Quotient.mk (p.trans (w.loop j h))
    apply Path.Homotopic.hpath_hext
    intro t
    rw [Path.trans_apply, Path.trans_apply]
    split <;> rfl
  constructor
  · intro he
    have he' := eq_of_heq (hc.symm.trans (Sigma.ext_iff.mp he).2)
    have hh := congrArg (Path.Homotopic.Quotient.trans p.symm) he'
    apply Path.Homotopic.Quotient.eq.mp
    simpa only [← Path.Homotopic.Quotient.trans_assoc, Path.Homotopic.Quotient.symm_trans,
      Path.Homotopic.Quotient.refl_trans, Path.Homotopic.Quotient.mk_refl] using hh
  · intro hl
    apply Sigma.ext h
    exact hc.trans (heq_of_eq (by
      rw [Path.Homotopic.Quotient.eq.mpr hl, Path.Homotopic.Quotient.mk_refl,
        Path.Homotopic.Quotient.trans_refl]))

/-- The last second-relation loop is null-homotopic when the first-relation loops
and every other second-relation loop are null-homotopic, and its label is moved
by the walk `b⁻¹ a`. -/
theorem last_relation (a b : Walk v) (i : L) (hmove : (b.rev.seq a).perm i ≠ i)
    (h1 : ∀ j, (a.first b).perm j = j) (h2 : ∀ j, (a.second b).perm j = j)
    (hf : ∀ j, ((a.first b).loop j (h1 j)).Homotopic (Path.refl _))
    (hs : ∀ j, j ≠ i → ((a.second b).loop j (h2 j)).Homotopic (Path.refl _)) :
    ((a.second b).loop i (h2 i)).Homotopic (Path.refl _) := by
  let A := action i a
  let B := action i b
  let C := action i (b.rev.seq a)
  let D := action i (a.second b)
  have hc : C = A * B⁻¹ := by simp only [C, A, B, action_seq, action_rev]
  have hfirst : action i (a.first b) = (B ^ 3)⁻¹ * A ^ 2 := by
    simp only [first, A, B, action_seq, action_rev, pow_succ, pow_zero, one_mul, mul_assoc]
  have hd : D = (C ^ 5)⁻¹ * A ^ 2 := by
    simp only [D, second, A, C, action_seq, action_rev, pow_succ, pow_zero, one_mul, mul_assoc]
  have hfix : action i (a.first b) = 1 :=
    Equiv.ext fun z ↦ (action_fixed_iff i _ z (h1 z.1)).mpr (hf z.1)
  have hab : A ^ 2 = B ^ 3 := by
    calc
      A ^ 2 = B ^ 3 * ((B ^ 3)⁻¹ * A ^ 2) := by rw [← mul_assoc, mul_inv_cancel, one_mul]
      _ = B ^ 3 := by rw [← hfirst, hfix, mul_one]
  have hca : Commute (A ^ 2) A := (Commute.refl A).pow_left _
  have hcb : Commute (A ^ 2) B := by rw [hab]; exact (Commute.refl B).pow_left _
  have hcc : Commute (A ^ 2) C := by rw [hc]; exact hca.mul_right hcb.inv_right
  have hdc : Commute D C := by
    rw [hd]
    exact ((Commute.refl C).pow_left 5).inv_left.mul_left hcc
  let z : State v i := ⟨i, Path.Homotopic.Quotient.refl _⟩
  have hz : (C z).1 ≠ i := hmove
  have hcz : D (C z) = C z :=
    (action_fixed_iff i _ (C z) (h2 (C z).1)).mpr (hs (C z).1 hz)
  have hcomm : C (D z) = D (C z) :=
    congrArg (fun e : Equiv.Perm (State v i) ↦ e z) hdc.eq.symm
  exact (action_fixed_iff i _ z (h2 i)).mp (C.injective (hcomm.trans hcz))

end TopologyByExample.Presentation.Walk
