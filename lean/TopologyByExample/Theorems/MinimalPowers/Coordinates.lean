/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Approximate

/-!
# Primary approximation on direct sums of rational lines

Every vector has finite support, so simultaneous approximation on all lines gives pointwise
convergence of the resulting sequence of homomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {p : ℕ}
variable {J : Type}

/-- Projection onto the coordinates belonging to a set. -/
def project (S : Set J) : (J →₀ ℚ) →+ J →₀ ℚ := by
  classical
  exact Finsupp.filterAddHom (· ∈ S)

theorem project_apply (S : Set J) (v : J →₀ ℚ) (j : J) [Decidable (j ∈ S)] :
    project S v j = if j ∈ S then v j else 0 := by
  classical
  unfold project Finsupp.filterAddHom
  simp [Finsupp.filter_apply]

theorem project_mono {S T : Set J} (h : S ⊆ T) (v : J →₀ ℚ) :
    project S (project T v) = project S v := by
  classical
  ext i
  simp only [project_apply]
  split_ifs with hs ht
  all_goals first | rfl | exact (ht (h hs)).elim

theorem project_union (S T : Set J) (v : J →₀ ℚ) :
    project (S ∪ T) v = project S v + project Sᶜ (project T v) := by
  classical
  ext i
  by_cases h : i ∈ S <;> simp [project_apply, h]

theorem eventually_project_zero {S : ℕ → Set J}
    (h : ∀ j, ∀ᶠ n in atTop, j ∉ S n) (v : J →₀ ℚ) :
    ∀ᶠ n in atTop, project (S n) v = 0 := by
  classical
  filter_upwards [(eventually_all_finset v.support).mpr (fun i _ ↦ h i)] with n hn
  ext i
  by_cases hi : v i = 0
  · simp [project_apply, hi]
  simp [project_apply, hn i (Finsupp.mem_support_iff.mpr hi)]

theorem sum_approximation (hp : p.Prime) (f : (J →₀ ℚ) →+ Angles) :
    ∃ g : ℕ → (J →₀ ℚ) →+ roots p, ∀ v, Tendsto (fun n ↦ (g n v).val) atTop (𝓝 (f v)) := by
  choose φ hφ using fun i : J ↦ rational_approximation hp (f.comp (Finsupp.singleAddHom i))
  let g (n : ℕ) := Finsupp.liftAddHom (fun i ↦ φ i n)
  refine ⟨g, fun v ↦ ?_⟩
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simpa only [map_add, AddSubgroup.coe_add] using hx.add hy
  | single i a =>
    simp only [g, Finsupp.liftAddHom_apply_single]
    exact hφ i a

/-- Precomposing with rational division gives a prescribed root. -/
theorem root_hom {D : Type} [AddCommGroup D] {n : ℕ} (hn : n ≠ 0)
    (f : (J →₀ ℚ) →+ D) :
    ∃ g : (J →₀ ℚ) →+ D, ∀ v, n • g v = f v := by
  let d : (J →₀ ℚ) →+ J →₀ ℚ :=
    { toFun := fun v ↦ (n : ℚ)⁻¹ • v
      map_zero' := smul_zero _
      map_add' := smul_add _ }
  refine ⟨f.comp d, fun v ↦ ?_⟩
  rw [AddMonoidHom.comp_apply, ← map_nsmul, ← Nat.cast_smul_eq_nsmul ℚ]
  exact congrArg f (smul_inv_smul₀ (Nat.cast_ne_zero.mpr hn) v)

end TopologyByExample.MinimalPowers
