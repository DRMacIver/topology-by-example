/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Power.Matching

/-!
# Countable products with a repeated factor

Interleaving works in any countable power of a metrizable real
topological vector space. Thus a product of infinite-dimensional
Banach spaces absorbs its square by an arbitrarily small perturbation
of projection, even with no maximum among the factor densities.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals Frechet

universe u v w z

/-- Exchange a family of powers with a power of products. -/
def interchangeProducts {I : Type u} (Y : I → Type v) (J : Type w)
    [∀ i, TopologicalSpace (Y i)] :
    (∀ i, J → Y i) ≃ₜ (J → ∀ i, Y i) where
  toFun f j i := f i j
  invFun f i j := f j i
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun j ↦
    continuous_pi fun i ↦ (continuous_apply j).comp (continuous_apply i)
  continuous_invFun := continuous_pi fun i ↦
    continuous_pi fun j ↦ (continuous_apply i).comp (continuous_apply j)

/-- Projection to the first factor of the square of a sequence space
is a near-homeomorphism. -/
theorem near_fst_self_of_sequences {X E : Type*} [TopologicalSpace X]
    [TopologicalSpace E] [MetrizableSpace E] [AddCommGroup E] [Module ℝ E]
    [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] (e : X ≃ₜ (ℕ → E)) :
    IsNearHomeomorphism (@Prod.fst X X) := by
  let := metrizableSpaceMetric E
  let i := e.trans (Homeomorph.uniqueProd Unit (ℕ → E)).symm
  intro U ho hd
  let g := Prod.map i.symm i.symm
  have hc : Continuous g := i.symm.continuous.prodMap i.symm.continuous
  obtain ⟨h, hh⟩ := isNearHomeomorphism_fst_sequences Unit E _ (ho.preimage hc)
    (fun y ↦ hd (i.symm y))
  refine ⟨((i.prodCongr e).trans h).trans i.symm, fun x ↦ ?_⟩
  have hx : (i.symm (i x.1), i.symm (h (i x.1, e x.2))) ∈ U := hh (i x.1, e x.2)
  rw [Homeomorph.symm_apply_apply] at hx
  exact hx

variable {I : Type u} {Y : I → Type v} [∀ i, NormedAddCommGroup (Y i)]
  [∀ i, NormedSpace ℝ (Y i)] [∀ i, CompleteSpace (Y i)]

/-- Any positive countable power of a product of infinite-dimensional
Banach spaces is homeomorphic to the original product. -/
theorem homeomorph_pi_banach_power (hi : ∀ i, ¬ FiniteDimensional ℝ (Y i))
    (J : Type w) [Nonempty J] [Countable J] :
    Nonempty ((J → ∀ i, Y i) ≃ₜ (∀ i, Y i)) :=
  ⟨(interchangeProducts Y J).symm.trans
    (Homeomorph.piCongrRight fun i ↦ (banach_homeomorph_power (hi i) J).some)⟩

theorem near_fst_self_pi (hi : ∀ i, ¬ FiniteDimensional ℝ (Y i)) [Countable I] :
    IsNearHomeomorphism (@Prod.fst (∀ i, Y i) (∀ i, Y i)) :=
  near_fst_self_of_sequences (homeomorph_pi_banach_power hi ℕ).some.symm

end TopologyByExample.Banach
