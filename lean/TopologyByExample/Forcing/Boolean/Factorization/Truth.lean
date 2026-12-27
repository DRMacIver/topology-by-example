/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Dense
public import TopologyByExample.Forcing.Boolean.Factorization.Parameters
public import TopologyByExample.Forcing.Boolean.Factorization.Values

/-!
# Forcing with parameters carried through the factorization

Truth is computed in the final extension on both sides. Arbitrary formulas
are allowed. At a two-step condition, forcing a formula with prefix parameters
amounts to comparing its event with the corresponding truth value in `Q`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding.PresentsQuotient

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {i : CompleteEmbedding P Q}
  {D : ForcedPosetData M P} (h : i.PresentsQuotient D)

theorem internalIso_unit (a : (twoStepPoset M P D).completion) :
    Q.booleanEmbedding.internalHom (h.internalIso a) = h.embedding.internalHom a :=
  Q.booleanEmbedding_dense.internalIso.apply_symm_apply _

variable (φ : ZFFormula) {ρ σ τ : ℕ → ZFSet.{u}}

private theorem congr_env (R : ForcingPoset M.carrier) (hs : ∀ n, σ n ∈ M.carrier)
    (ht : ∀ n, τ n ∈ M.carrier) (he : ∀ n, σ n = τ n) :
    R.truthValue φ hs = R.truthValue φ ht := by
  obtain rfl := funext he
  rfl

/-- Matched environments have the same truth values after factorization. -/
theorem internalIso_truthValue (hs : ∀ n, σ n ∈ M.carrier)
    (hsn : ∀ n, IsName (twoStepPoset M P D).P (σ n))
    (ht : ∀ n, τ n ∈ M.carrier) (htn : ∀ n, IsName Q.P (τ n))
    (he : ∀ n, h.embedding.mapName (σ n) = Q.booleanEmbedding.mapName (τ n)) :
    h.internalIso ((twoStepPoset M P D).truthValue φ hs) = Q.truthValue φ ht := by
  apply Q.booleanEmbedding.internalHom_injective
  rw [h.internalIso_unit, h.embedding_dense.regularDense.internalHom_truthValue φ hs hsn,
    Q.booleanEmbedding_dense.regularDense.internalHom_truthValue φ ht htn]
  exact congr_env φ Q.booleanPoset _ _ he

variable (hm : ∀ n, ρ n ∈ M.carrier) (hn : ∀ n, IsName P.P (ρ n))

include hn

theorem internalIso_truthValue_first :
    h.internalIso ((twoStepPoset M P D).truthValue φ (ρ := (twoStepFstEmbedding M P D).mapName ∘ ρ)
      (fun n ↦ (twoStepFstEmbedding M P D).mapName_mem (hm n))) =
      Q.truthValue φ (ρ := i.mapName ∘ ρ) (fun n ↦ i.mapName_mem (hm n)) :=
  h.internalIso_truthValue φ _ (fun n ↦ (twoStepFstEmbedding M P D).isName_mapName (hn n))
    _ (fun n ↦ i.isName_mapName (hn n)) (fun _ ↦ h.mapName_first _)

include h in
theorem forces_iff {s : ZFSet.{u}} (hs : s ∈ (twoStepPoset M P D).P) :
    Forces (twoStepPoset M P D) φ s ((twoStepFstEmbedding M P D).mapName ∘ ρ) ↔
      i.factorValue s ≤ Q.truthValue φ (ρ := i.mapName ∘ ρ) (fun n ↦ i.mapName_mem (hm n)) := by
  rw [← (twoStepPoset M P D).atCondition_le_truthValue φ
    (ρ := (twoStepFstEmbedding M P D).mapName ∘ ρ)
    (fun n ↦ (twoStepFstEmbedding M P D).mapName_mem (hm n)) hs, ← h.internalIso.le_iff_le,
    h.internalIso_atCondition hs, h.internalIso_truthValue_first φ hm hn]

include h hm in
theorem forces_first_iff {p : ZFSet.{u}} (hp : p ∈ P.P) :
    Forces (twoStepPoset M P D) φ (ZFSet.pair p D.qOne)
        ((twoStepFstEmbedding M P D).mapName ∘ ρ) ↔
      Forces Q φ (apply i.fn p) (i.mapName ∘ ρ) := by
  rw [h.forces_iff φ hm hn (pair_one_mem_twoStepP hp), h.factorValue_first hp,
    Q.atCondition_le_truthValue]

end TopologyByExample.Forcing.CompleteEmbedding.PresentsQuotient
