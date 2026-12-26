/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.Fubini

/-!
# Interleaving finitely many ℓᵖ sequences

For finite outer index, the ℓᵖ sum is homeomorphic to the product by
the identity on coordinates. Combining this with the Fubini isometry
permits folding any finite power into the index set while preserving
arbitrary coordinate restrictions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped lp ENNReal

namespace TopologyByExample.Banach

variable {ι κ ρ V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ∞)

/-- Finite-index ℓᵖ sums carry the usual product topology. -/
def lpFiniteEquiv [Finite κ] : ℓ^p(κ, V) ≃L[ℝ] (κ → V) where
  toFun x := x
  invFun y := ⟨y, (memℓp_zero (Set.toFinite _)).of_exponent_ge zero_le⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  continuous_toFun := lp.uniformContinuous_coe.continuous
  continuous_invFun := by
    let := Fintype.ofFinite κ
    have hp' := toReal_pos_of_ne_top hp
    refine (continuous_lp_iff hp).mpr ⟨fun i ↦ continuous_apply i, ?_⟩
    simp only [lp.norm_eq_tsum_rpow hp', tsum_fintype]
    apply Continuous.rpow_const _ fun _ ↦ Or.inr (by positivity)
    exact continuous_finsetSum _ fun i _ ↦ (continuous_apply i).norm.rpow_const fun _ ↦
      Or.inr hp'.le

/-- Separate a single sequence into a finite family of subsequences. -/
def lpInterleave [Finite κ] (e : κ × ι ≃ ρ) : ℓ^p(ρ, V) ≃L[ℝ] (κ → ℓ^p(ι, V)) :=
  ((lpReindexIsometry hp e).toContinuousLinearEquiv.trans
    (lpFubini hp).symm.toContinuousLinearEquiv).trans (lpFiniteEquiv hp)

@[simp]
theorem lpInterleave_apply [Finite κ] (e : κ × ι ≃ ρ) (x : ℓ^p(ρ, V)) (k : κ) (i : ι) :
    lpInterleave hp e x k i = x (e (k, i)) := rfl

/-- Coordinatewise restrictions can be put inside a product. -/
def forallSubtypePi {X : κ → Type*} [∀ k, TopologicalSpace (X k)]
    (P : ∀ k, X k → Prop) :
    {f : ∀ k, X k // ∀ k, P k (f k)} ≃ₜ ∀ k, {x : X k // P k x} where
  toFun f k := ⟨f.val k, f.property k⟩
  invFun g := ⟨fun k ↦ (g k).val, fun k ↦ (g k).property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun k ↦
    ((continuous_apply k).comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_pi fun k ↦
    continuous_subtypeVal.comp (continuous_apply k)).subtype_mk _

/-- Interleave restricted coordinate spaces without changing any coordinate values. -/
def lpInterleaveCoordinates [Finite κ] (e : κ × ι ≃ ρ) (s : ρ → Set V) :
    {x : ℓ^p(ρ, V) // ∀ i, x i ∈ s i} ≃ₜ
      ∀ k : κ, {y : ℓ^p(ι, V) // ∀ i, y i ∈ s (e (k, i))} := by
  let P := fun k (y : ℓ^p(ι, V)) ↦ ∀ i, y i ∈ s (e (k, i))
  refine Homeomorph.trans ?_ (forallSubtypePi P)
  apply (lpInterleave hp e).toHomeomorph.subtype
  intro x
  change (∀ i, x i ∈ s i) ↔ ∀ k i, x (e (k, i)) ∈ s (e (k, i))
  refine ⟨fun h k i ↦ h _, fun h i ↦ ?_⟩
  obtain ⟨⟨k, j⟩, rfl⟩ := e.surjective i
  exact h k j

/-- A fixed coordinate set gives a space homeomorphic to each finite power
for which a corresponding bijection of indices is given. -/
def lpCoordinatePower [Finite κ] (e : κ × ι ≃ ι) (s : Set V) :
    {x : ℓ^p(ι, V) // ∀ i, x i ∈ s} ≃ₜ (κ → {x : ℓ^p(ι, V) // ∀ i, x i ∈ s}) :=
  lpInterleaveCoordinates hp e (fun _ ↦ s)

end TopologyByExample.Banach
