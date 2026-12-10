/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Lp.lpSpace

/-!
# Coordinate permutations of `ℓ^p` spaces

For a normed space `E` over a normed field `𝕜`, an index type `α`, an exponent `p` with
`1 ≤ p`, and a permutation `σ` of `α`, the map `v ↦ v ∘ σ` is a linear isometric equivalence
of `lp (fun _ : α => E) p` (`lpPerm`). It sends `lp.single p i a` to `lp.single p (σ.symm i) a`.

For `p ≠ ∞`, the coordinate transpositions `Equiv.swap i j` converge pointwise to the identity
as `i` and `j` both tend to infinity (`tendsto_lpPerm_swap`): approximate a vector by a finitely
supported one, which is fixed by every transposition of coordinates outside its support.

We also record that distinct basis vectors `lp.single p i a`, `lp.single p j b` are at distance
at least `‖a‖`. These are standard facts.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.IsometryGroups

variable {𝕜 : Type*} [NormedField 𝕜] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  {α : Type*} {p : ENNReal}

/-- Precomposition with a permutation preserves membership in `ℓ^p`. -/
theorem memℓp_comp_perm {f : α → E} (hf : Memℓp f p) (σ : Equiv.Perm α) :
    Memℓp (fun i => f (σ i)) p := by
  rcases p.trichotomy with rfl | rfl | hp
  · rw [memℓp_zero_iff] at hf ⊢
    exact hf.preimage σ.injective.injOn
  · rw [memℓp_infty_iff] at hf ⊢
    rwa [show (Set.range fun i => ‖f (σ i)‖) = Set.range fun i => ‖f i‖ from
      σ.surjective.range_comp (fun i => ‖f i‖)]
  · rw [memℓp_gen_iff hp] at hf ⊢
    exact (σ.summable_iff (f := fun i => ‖f i‖ ^ p.toReal)).2 hf

variable [Fact (1 ≤ p)]

/-- Precomposition with a permutation preserves the `ℓ^p` norm. -/
theorem norm_comp_perm (f : lp (fun _ : α => E) p) (σ : Equiv.Perm α)
    (g : lp (fun _ : α => E) p) (hg : ∀ i, g i = f (σ i)) : ‖g‖ = ‖f‖ := by
  have hg' : (g : α → E) = fun i => f (σ i) := funext hg
  rcases p.trichotomy with rfl | rfl | hp
  · exact absurd (Fact.out : (1 : ENNReal) ≤ 0) (by norm_num)
  · rw [lp.norm_eq_ciSup, lp.norm_eq_ciSup, hg']
    exact σ.iSup_comp (g := fun i => ‖f i‖)
  · rw [lp.norm_eq_tsum_rpow hp, lp.norm_eq_tsum_rpow hp, hg']
    congr 1
    exact σ.tsum_eq (fun i => ‖f i‖ ^ p.toReal)

/-- The map `v ↦ v ∘ σ` on `ℓ^p`, as a function. -/
def lpPermFun (σ : Equiv.Perm α) (v : lp (fun _ : α => E) p) : lp (fun _ : α => E) p :=
  ⟨fun i => v (σ i), memℓp_comp_perm (lp.memℓp v) σ⟩

/-- The coordinate permutation `v ↦ v ∘ σ` of `ℓ^p`, a linear isometric equivalence. -/
def lpPerm (σ : Equiv.Perm α) : lp (fun _ : α => E) p ≃ₗᵢ[𝕜] lp (fun _ : α => E) p where
  toFun := lpPermFun σ
  invFun := lpPermFun σ.symm
  map_add' _ _ := lp.ext rfl
  map_smul' _ _ := lp.ext rfl
  left_inv v := lp.ext <| funext fun i => by simp [lpPermFun]
  right_inv v := lp.ext <| funext fun i => by simp [lpPermFun]
  norm_map' v := norm_comp_perm v σ _ fun _ => rfl

/-- Evaluation of a coordinate permutation. -/
@[simp] theorem lpPerm_apply (σ : Equiv.Perm α) (v : lp (fun _ : α => E) p) (i : α) :
    (lpPerm (𝕜 := 𝕜) σ v) i = v (σ i) := rfl

/-- A coordinate permutation sends the basis vector at `i` to the basis vector at `σ⁻¹ i`. -/
theorem lpPerm_single [DecidableEq α] (σ : Equiv.Perm α) (i : α) (a : E) :
    lpPerm (𝕜 := 𝕜) σ (lp.single p i a) = lp.single p (σ.symm i) a := by
  ext k
  simp only [lpPerm_apply, lp.single_apply, Pi.single_apply]
  congr 1
  exact propext σ.eq_symm_apply.symm

/-- A transposition of two coordinates other than `k` fixes the basis vector at `k`. -/
theorem lpPerm_swap_single_of_ne [DecidableEq α] {i j k : α} (hi : k ≠ i) (hj : k ≠ j)
    (a : E) : lpPerm (𝕜 := 𝕜) (Equiv.swap i j) (lp.single p k a) = lp.single p k a := by
  rw [lpPerm_single, Equiv.symm_swap, Equiv.swap_apply_of_ne_of_ne hi hj]

/-- A transposition of coordinates `i` and `j` moves the basis vector at `j` to `i`. -/
theorem lpPerm_swap_single_right [DecidableEq α] (i j : α) (a : E) :
    lpPerm (𝕜 := 𝕜) (Equiv.swap i j) (lp.single p j a) = lp.single p i a := by
  rw [lpPerm_single, Equiv.symm_swap, Equiv.swap_apply_right]

/-- If a permutation fixes `u`, it moves `v` by at most `2 ‖v - u‖`. -/
theorem norm_lpPerm_sub_le (σ : Equiv.Perm α) {u : lp (fun _ : α => E) p}
    (hu : lpPerm (𝕜 := 𝕜) σ u = u) (v : lp (fun _ : α => E) p) :
    ‖lpPerm (𝕜 := 𝕜) σ v - v‖ ≤ 2 * ‖v - u‖ := by
  calc ‖lpPerm (𝕜 := 𝕜) σ v - v‖ = ‖lpPerm (𝕜 := 𝕜) σ (v - u) + (u - v)‖ := by
        rw [map_sub, hu]; congr 1; abel
    _ ≤ ‖lpPerm (𝕜 := 𝕜) σ (v - u)‖ + ‖u - v‖ := norm_add_le _ _
    _ = 2 * ‖v - u‖ := by rw [LinearIsometryEquiv.norm_map, norm_sub_rev u v]; ring

/-- For `p ≠ ∞`, the transpositions of coordinates `i ↔ j` converge pointwise to the identity
as `i, j → ∞`. -/
theorem tendsto_lpPerm_swap (hp : p ≠ ⊤) (v : lp (fun _ : ℕ => E) p) :
    Tendsto (fun ij : ℕ × ℕ => lpPerm (𝕜 := 𝕜) (Equiv.swap ij.1 ij.2) v)
      (atTop ×ˢ atTop) (𝓝 v) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  have hs := (lp.hasSum_single hp v).tendsto_sum_nat
  rw [Metric.tendsto_nhds] at hs
  obtain ⟨M, hM⟩ := (hs (ε / 3) (by positivity)).exists_forall_of_atTop
  set u : lp (fun _ : ℕ => E) p := ∑ k ∈ Finset.range M, lp.single p k (v k) with hu_def
  have hvu : ‖v - u‖ < ε / 3 := by
    rw [norm_sub_rev, ← dist_eq_norm]; exact hM M le_rfl
  refine ((eventually_ge_atTop M).prod_mk (eventually_ge_atTop M)).mono ?_
  rintro ⟨i, j⟩ ⟨hi, hj⟩
  dsimp only at hi hj ⊢
  have hfix : lpPerm (𝕜 := 𝕜) (Equiv.swap i j) u = u := by
    rw [hu_def, map_sum]
    refine Finset.sum_congr rfl fun k hk => ?_
    have hk' := Finset.mem_range.1 hk
    exact lpPerm_swap_single_of_ne (by omega) (by omega) _
  rw [dist_eq_norm]
  calc ‖lpPerm (𝕜 := 𝕜) (Equiv.swap i j) v - v‖ ≤ 2 * ‖v - u‖ := norm_lpPerm_sub_le _ hfix v
    _ < ε := by linarith

/-- Distinct basis vectors `lp.single p i a` and `lp.single p j b` are at distance at least
`‖a‖`. -/
theorem norm_le_dist_single [DecidableEq α] {i j : α} (hij : i ≠ j) (a b : E) :
    ‖a‖ ≤ dist (lp.single (E := fun _ : α => E) p i a)
      (lp.single (E := fun _ : α => E) p j b) := by
  have hp : p ≠ 0 := (zero_lt_one.trans_le (Fact.out : (1 : ENNReal) ≤ p)).ne'
  have := lp.norm_apply_le_norm hp
    (lp.single (E := fun _ : α => E) p i a - lp.single (E := fun _ : α => E) p j b) i
  rw [dist_eq_norm]
  simpa [lp.single_apply_self, lp.single_apply_ne (E := fun _ : α => E) p j b hij,
    Pi.single_apply, hij]
    using this

end TopologyByExample.OpenProblems.Solutions.IsometryGroups
