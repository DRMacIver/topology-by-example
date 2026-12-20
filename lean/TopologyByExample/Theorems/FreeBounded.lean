/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkovFree
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
import Mathlib.Analysis.Normed.Operator.BanachSteinhaus

/-!
# Bounded continuous functions as tests on free topological groups

A word in the free abelian group gives a continuous linear functional on
bounded continuous functions. Its operator norm is bounded on each compact
set by uniform boundedness. The free group uses the same tests by composing
with the abelianisation map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Multiplicative
open scoped BoundedContinuousFunction

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace FreeAbelianTopGroup

/-- Send the letters to evaluation functionals on bounded continuous functions. -/
def evaluation (g : FreeAbelianTopGroup X) : (X →ᵇ ℝ) →L[ℝ] ℝ :=
  (lift (fun x ↦ ofAdd (BoundedContinuousFunction.evalCLM ℝ x)) g).toAdd

/-- A generator acts by evaluation at its index. -/
theorem evaluation_ι (x : X) :
    evaluation (ι x) = (BoundedContinuousFunction.evalCLM ℝ x : (X →ᵇ ℝ) →L[ℝ] ℝ) := by
  rw [evaluation, lift_ι]
  rfl

/-- The functional of the identity is zero. -/
theorem evaluation_one : evaluation (1 : FreeAbelianTopGroup X) = 0 := by
  rw [evaluation, map_one]
  rfl

/-- Multiplication adds the functionals. -/
theorem evaluation_mul (g h : FreeAbelianTopGroup X) :
    evaluation (g * h) = evaluation g + evaluation h := by
  rw [evaluation, map_mul, toAdd_mul]
  rfl

/-- Inversion negates the functional. -/
theorem evaluation_inv (g : FreeAbelianTopGroup X) :
    evaluation g⁻¹ = -evaluation g := by
  rw [evaluation, map_inv, toAdd_inv]
  rfl

/-- For each fixed bounded continuous function we get a continuous real homomorphism. -/
theorem continuous_evaluation (f : X →ᵇ ℝ) :
    Continuous (fun g : FreeAbelianTopGroup X ↦ evaluation g f) := by
  let φ : FreeAbelianTopGroup X →* Multiplicative ℝ :=
    { toFun := fun g ↦ ofAdd (evaluation g f)
      map_one' := by rw [evaluation_one]; rfl
      map_mul' := fun g h ↦ by rw [evaluation_mul]; rfl }
  have hc : Continuous φ := by
    apply continuous_of_continuous_comp_ι
    exact (continuous_ofAdd.comp f.continuous).congr fun x ↦ by
      change ofAdd (f x) = ofAdd (evaluation (ι x) f)
      rw [evaluation_ι]
      rfl
  exact continuous_toAdd.comp hc

/-- The sublevel sets of the operator norm are closed. -/
theorem isClosed_norm_evaluation_le {r : ℝ} (hr : 0 ≤ r) :
    IsClosed {g : FreeAbelianTopGroup X | ‖evaluation g‖ ≤ r} := by
  simp only [ContinuousLinearMap.opNorm_le_iff hr, ofPred_forall]
  exact isClosed_iInter fun f ↦ isClosed_le (continuous_evaluation f).norm continuous_const

/-- On a compact subset of the free abelian group the operator norms are bounded. -/
theorem exists_bound_of_isCompact {K : Set (FreeAbelianTopGroup X)} (h : IsCompact K) :
    ∃ C : ℝ, ∀ g ∈ K, ‖evaluation g‖ ≤ C := by
  obtain ⟨C, hC⟩ := banach_steinhaus (g := fun g : K ↦ evaluation g.val) fun f ↦ by
    obtain ⟨M, hM⟩ := h.exists_bound_of_continuousOn (continuous_evaluation f).continuousOn
    exact ⟨M, fun g ↦ hM g g.property⟩
  exact ⟨C, fun g hg ↦ hC ⟨g, hg⟩⟩

end FreeAbelianTopGroup

namespace FreeTopGroup

/-- The canonical homomorphism forgetting the order of the letters. -/
def abelianization : FreeTopGroup X →* FreeAbelianTopGroup X :=
  lift FreeAbelianTopGroup.ι

omit [TopologicalSpace X] in
/-- Abelianisation respects the generators. -/
theorem abelianization_ι (x : X) : abelianization (ι x) = FreeAbelianTopGroup.ι x :=
  lift_ι _ x

/-- Abelianisation is continuous for the free group topologies. -/
theorem continuous_abelianization :
    Continuous (abelianization : FreeTopGroup X → FreeAbelianTopGroup X) :=
  continuous_lift FreeAbelianTopGroup.continuous_ι

/-- On a compact subset of the free group the operator norms are bounded. -/
theorem exists_bound_of_isCompact {K : Set (FreeTopGroup X)} (h : IsCompact K) :
    ∃ C : ℝ, ∀ g ∈ K, ‖FreeAbelianTopGroup.evaluation (abelianization g)‖ ≤ C := by
  obtain ⟨C, hc⟩ := FreeAbelianTopGroup.exists_bound_of_isCompact
    (h.image continuous_abelianization)
  exact ⟨C, fun g hg ↦ hc _ (mem_image_of_mem _ hg)⟩

end FreeTopGroup

end TopologyByExample
