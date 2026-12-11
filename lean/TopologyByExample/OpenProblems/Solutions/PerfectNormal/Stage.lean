/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Blocks

/-!
# Definability of a stage of the Ostaszewski construction

Finite tests can be checked using internal finite sets because the model is transitive.
The next block must decide its trace on each earlier block using finitely many coordinates.
It splits each guess that still escapes every finite family of earlier blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T A : ZFSet.{0}}

/-- Quantification over a graph value is bounded by the ambient model. -/
private theorem ball_val {P : (ℕ → ZFSet.{0}) → Prop} (r b : ℕ) (hp : DefinablePred M P) :
    DefinablePred M (fun ρ ↦ ∀ x ∈ apply (ρ r) (ρ b), P (envCons x ρ)) := by
  refine (DefinablePred.all ((mem_apply_def M 0 (r + 1) (b + 1)).imp hp)).of_iff
    fun ρ hρ ↦ ?_
  exact ⟨fun h x hx ↦ h x (trans (apply_mem (hρ r) (hρ b)) hx) hx,
    fun h x _ hx ↦ h x hx⟩

/-- The finite decision condition is definable in the old graph and new block. -/
theorem decided_def (M : Set ZFSet.{0}) [TransitiveModel M] : Definable3 M Decided := by
  have body : DefinablePred M (fun ρ ↦ ∀ b ∈ ρ 0, ∃ B ∈ M, IsFiniteIn M B ∧ B ⊆ ρ 0 ∧
      ∀ x ∈ apply (ρ 1) b, ∀ y ∈ apply (ρ 1) b,
        (∀ c ∈ B, x ∈ apply (ρ 1) c ↔ y ∈ apply (ρ 1) c) → (x ∈ ρ 2 ↔ y ∈ ρ 2)) :=
    DefinablePred.ball trans 0 (DefinablePred.ex (DefinablePred.and definable1_isFiniteIn
      ((Delta0Pred.subset trans nonempty 0 2).toDefinable.and
        (ball_val 3 1 (ball_val 4 2
          ((DefinablePred.ball trans 2 ((mem_apply_def M 2 6 0).iff
            (mem_apply_def M 1 6 0))).imp
              ((DefinablePred.mem nonempty 1 6).iff (DefinablePred.mem nonempty 0 6))))))))
  refine body.of_iff fun ρ hρ ↦ ?_
  constructor
  · intro h b hb
    obtain ⟨B, hm, hf, hs, hd⟩ := h b hb
    exact ⟨B.toSet, (finite_internal_iff hm).mp hf, hs, hd⟩
  · intro h b hb
    obtain ⟨B, hf, hs, hd⟩ := h b hb
    obtain ⟨C, hm, rfl, hcf⟩ := realize_finite_aux hf fun _ hc ↦ trans (hρ 0) (hs hc)
    exact ⟨C, hm, hcf, hs, hd⟩

/-- Definability of largeness for any family E with definable membership. -/
private theorem large_def (a r : ℕ) (E : (ℕ → ZFSet.{0}) → ZFSet.{0})
    (he : ∀ ρ, (∀ i, ρ i ∈ M) → E ρ ∈ M)
    (hd : DefinablePred M (fun ρ ↦ ρ 0 ∈ E (fun i ↦ ρ (i + 1)))) :
    DefinablePred M (fun ρ ↦ Large (ρ a) (ρ r) (E ρ)) := by
  have aux : DefinablePred M (fun ρ ↦ ∀ B ∈ M, IsFiniteIn M B → B ⊆ ρ a →
      ∃ x ∈ M, x ∈ E ρ ∧ ∀ b ∈ B, x ∉ apply (ρ r) b) :=
    DefinablePred.all (DefinablePred.imp definable1_isFiniteIn
      ((Delta0Pred.subset trans nonempty 0 (a + 1)).toDefinable.imp
        (DefinablePred.ex ((hd.reindex (fun | 0 => 0 | n + 1 => n + 2)).and
          (DefinablePred.ball trans 1 (mem_apply_def M 1 (r + 3) 0).not)))))
  refine aux.of_iff fun ρ hρ ↦ ?_
  constructor
  · intro h B hf hs
    obtain ⟨C, hm, rfl, hcf⟩ := realize_finite_aux hf fun _ hc ↦ trans (hρ a) (hs hc)
    obtain ⟨x, _, hx, hy⟩ := h C hm hcf hs
    exact ⟨x, hx, hy⟩
  · intro h B hm hf hs
    obtain ⟨x, hx, hy⟩ := h B.toSet ((finite_internal_iff hm).mp hf) hs
    exact ⟨x, trans (he ρ hρ) hx, hx, hy⟩

/-- Requirements at a stage for one prediction of the diamond sequence. -/
def SplitsGuess (D a r U i : ZFSet.{0}) : Prop :=
  Large a r (apply D i) → Large a r (apply D i ∩ U) ∧ Large a r (apply D i \ U)

private theorem splits_def {D : ZFSet.{0}} (hd : D ∈ M) (a r u i : ℕ) :
    DefinablePred M (fun ρ ↦ SplitsGuess D (ρ a) (ρ r) (ρ u) (ρ i)) := by
  have hm : DefinablePred M (fun ρ ↦ ρ 0 ∈ apply D (ρ (i + 1))) :=
    (mem_apply_def M 1 0 (i + 2)).spec hd
  have h₁ := large_def a r (fun ρ ↦ apply D (ρ i)) (fun _ h ↦ apply_mem hd (h i)) hm
  have h₂ := large_def a r (fun ρ ↦ apply D (ρ i) ∩ ρ u)
    (fun _ h ↦ inter_mem (apply_mem hd (h i)) (h u))
    ((hm.and (DefinablePred.mem nonempty 0 (u + 1))).of_iff fun _ _ ↦ ZFSet.mem_inter.symm)
  have h₃ := large_def a r (fun ρ ↦ apply D (ρ i) \ ρ u)
    (fun _ h ↦ sdiff_mem (apply_mem hd (h i)) (h u))
    ((hm.and (DefinablePred.mem nonempty 0 (u + 1)).not).of_iff fun _ _ ↦ ZFSet.mem_sdiff.symm)
  exact h₁.imp (h₂.and h₃)

/-- The new block contains its own index, contains no later points, and splits
every still-large prediction up to and including the present stage. -/
def Stage (D a r U : ZFSet.{0}) : Prop :=
  a ∈ U ∧ U ⊆ insert a a ∧ Decided a r U ∧ ∀ i ∈ insert a a, SplitsGuess D a r U i

theorem stage_def {D : ZFSet.{0}} (hd : D ∈ M) : Definable3 M (Stage D) := by
  have hsub : DefinablePred M (fun ρ ↦ ρ 2 ⊆ insert (ρ 0) (ρ 0)) :=
    (DefinablePred.ball trans 2 ((DefinablePred.eq nonempty 0 1).or
      (DefinablePred.mem nonempty 0 1))).of_iff fun _ _ ↦
        forall_congr' fun _ ↦ imp_congr_right fun _ ↦ ZFSet.mem_insert_iff.symm
  have hall : DefinablePred M (fun ρ ↦ ∀ i ∈ insert (ρ 0) (ρ 0),
      SplitsGuess D (ρ 0) (ρ 1) (ρ 2) i) := by
    refine ((splits_def hd 0 1 2 0).and
      (DefinablePred.ball trans 0 (splits_def hd 1 2 3 0))).of_iff fun ρ _ ↦ ?_
    exact ⟨fun ⟨h, h'⟩ i hi ↦ (ZFSet.mem_insert_iff.mp hi).elim (fun e ↦ e.symm ▸ h) (h' i),
      fun h ↦ ⟨h _ (ZFSet.mem_insert _ _), fun _ hi ↦ h _ (ZFSet.mem_insert_of_mem _ hi)⟩⟩
  exact (DefinablePred.mem nonempty 0 2).and (hsub.and (DefinablePred.and (decided_def M) hall))

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
