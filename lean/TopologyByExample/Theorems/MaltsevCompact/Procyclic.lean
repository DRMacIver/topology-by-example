/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Pair
public import TopologyByExample.Theorems.MaltsevCompact.Ternary
public import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# A compact Mal'tsev quotient by a procyclic subgroup

Use unit quaternions with the compatible cyclic actions of orders m,
m⁶, m³⁶, … . Each pairing on a later sphere transforms by the earlier
character. Together these pairings supply a Mal'tsev operation on the
coset space, although these scalar subgroups need not be normal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

open Quaternion

/-- A sequence of rapidly increasing cyclic orders. -/
def level (m : ℕ) : ℕ → ℕ
  | 0 => m
  | i + 1 => next (level m i)

theorem level_pos {m : ℕ} (hm : 0 < m) (i : ℕ) : 0 < level m i := by
  induction i with
  | zero => exact hm
  | succ i h =>
    change 0 < next (level m i)
    unfold next
    positivity

/-- Compatible scalar characters. -/
def coherent (m : ℕ) : Subgroup (ℕ → Circle) where
  carrier := {a | ∀ i, a i ^ level m i = 1 ∧ reduce (level m i) (a (i + 1)) = a i}
  one_mem' := by simp [reduce]
  inv_mem' := by
    intro a ha i
    simp only [Pi.inv_apply, inv_pow, (ha i).1, inv_one, true_and]
    unfold reduce
    rw [inv_pow, inv_pow, ← reduce.eq_def, (ha i).2]
  mul_mem' := by
    intro a b ha hb i
    simp only [Pi.mul_apply, mul_pow, (ha i).1, (hb i).1, one_mul, true_and]
    unfold reduce
    rw [mul_pow, mul_pow, ← reduce.eq_def, ← reduce.eq_def, (ha i).2, (hb i).2]

theorem closed_coherent (m : ℕ) : IsClosed (coherent m : Set (ℕ → Circle)) := by
  change IsClosed {a : ℕ → Circle | ∀ i, a i ^ level m i = 1 ∧
    reduce (level m i) (a (i + 1)) = a i}
  simp only [ofPred_forall, ofPred_and]
  exact isClosed_iInter fun i ↦ (isClosed_eq ((continuous_apply i).pow _) continuous_const).inter
    (isClosed_eq (((continuous_apply (i + 1)).pow _).pow _) (continuous_apply i))

private theorem reduce_surj {m : ℕ} (hm : 0 < m) : Surjective (reduce m) := by
  intro x
  obtain ⟨t, rfl⟩ := Circle.exp_surjective x
  let k := m * m * (m * m) * m
  have hk : (k : ℝ) ≠ 0 := by unfold k; positivity
  refine ⟨Circle.exp (t / k), ?_⟩
  unfold reduce
  rw [← pow_mul, ← Circle.exp_natCast_mul, mul_div_cancel₀ t hk]

theorem coherent_first {m : ℕ} (hm : 0 < m) {u : Circle} (hu : u ^ m = 1) :
    ∃ a ∈ coherent m, a 0 = u := by
  choose f hf using fun i ↦ reduce_surj (level_pos hm i)
  let a : ℕ → Circle := Nat.rec u f
  have he (i : ℕ) : reduce (level m i) (a (i + 1)) = a i := hf i (a i)
  refine ⟨a, fun i ↦ ⟨?_, he i⟩, rfl⟩
  induction i with
  | zero => exact hu
  | succ i h =>
    rw [← he i] at h
    unfold reduce at h
    change a (i + 1) ^ next (level m i) = 1
    unfold next
    rw [pow_mul, pow_mul _ (level m i) (level m i)]
    exact h

/-- Countable power of the unit quaternions. -/
abbrev Power := ℕ → Q

/-- Coordinatewise scalar embedding. -/
def scalars : (ℕ → Circle) →* Power where
  toFun a i := scalar (a i)
  map_one' := funext fun _ ↦ map_one scalar
  map_mul' _ _ := funext fun _ ↦ map_mul scalar _ _

theorem continuous_scalars : Continuous scalars :=
  continuous_pi fun i ↦ continuous_scalar.comp (continuous_apply i)

/-- The procyclic subgroup acting on the countable power. -/
def diagonal (m : ℕ) := (coherent m).map scalars

theorem closed_diagonal (m : ℕ) : IsClosed (diagonal m : Set Power) :=
  ((closed_coherent m).isCompact.image continuous_scalars).isClosed

/-- The coset space of this action. -/
abbrev Orbit (m : ℕ) := Power ⧸ diagonal m

theorem compact_orbit (m : ℕ) : CompactSpace (Orbit m) := by
  have := compact_Q
  infer_instance

theorem hausdorff_orbit (m : ℕ) : T2Space (Orbit m) := by
  have := closed_diagonal m
  infer_instance

/-- The unit quaternion j inverting the complex scalar action. -/
def turn : Q := ⟨⟨0, 0, 1, 0⟩, mem_sphere_zero_iff_norm.mpr <| by
  rw [norm_eq_sqrt_real_inner, inner_self, normSq_def']
  simp⟩

theorem turn_scalar (a : Circle) : turn * scalar a = (scalar a)⁻¹ * turn := by
  rw [← map_inv]
  apply Subtype.ext
  change (⟨0, 0, 1, 0⟩ : ℍ) * ((a : ℂ) : ℍ) = ((↑a⁻¹ : ℂ) : ℍ) * ⟨0, 0, 1, 0⟩
  rw [Circle.coe_inv_eq_conj]
  apply Quaternion.ext <;> simp

/-- Coordinatewise pairings transform by the product of the multipliers. -/
theorem power_pairing {m : ℕ} (hm : 0 < m) :
    ∃ F : Power → Power → Power, Continuous (uncurry F) ∧
      ∀ a ∈ diagonal m, ∀ b ∈ diagonal m, ∀ x y, F (a * x) (b * y) = a * b * F x y := by
  choose f hf using fun i ↦ pairing (level_pos hm i)
  refine ⟨fun x y i ↦ f i (x (i+1), y (i+1)), continuous_pi fun i ↦ (f i).continuous.comp
    (((continuous_apply _).comp continuous_fst).prodMk
      ((continuous_apply _).comp continuous_snd)), ?_⟩
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ x y
  funext i
  have h := hf i _ _ (ha (i + 1)).1 (hb (i + 1)).1 (x (i+1)) (y (i+1))
  rw [(ha i).2, (hb i).2, map_mul] at h
  exact h

/-- A continuous Mal'tsev operation on the compact orbit space. -/
theorem maltsev_orbit {m : ℕ} (hm : 0 < m) :
    ∃ T : Orbit m → Orbit m → Orbit m → Orbit m, (∀ x y, T x y y = x) ∧
      (∀ x y, T x x y = y) ∧
      Continuous fun p : Orbit m × Orbit m × Orbit m ↦ T p.1 p.2.1 p.2.2 := by
  obtain ⟨F, hf, he⟩ := power_pairing hm
  refine maltsev_cosets _ hf he (J := fun x ↦ (fun _ ↦ turn) * x)
    (continuous_const.mul continuous_id) ?_
  rintro _ ⟨a, _, rfl⟩ x
  funext i
  change turn * (scalar (a i) * x i) = (scalar (a i))⁻¹ * (turn * x i)
  rw [← mul_assoc, turn_scalar, mul_assoc]

end TopologyByExample.MaltsevCompact
