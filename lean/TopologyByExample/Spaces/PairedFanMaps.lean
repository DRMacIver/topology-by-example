/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairedFan
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Arm permutations and contraction of the paired fan

The endpoint of an arm absorbs its outer tips. The entire arm then
retracts to one inner tip, which specialises to a point of the hub.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Cardinal

namespace TopologyByExample.PairedFan

open Space SpecializationContractions

private theorem continuous_of_near (f : Space → Space)
    (h : ∀ z w, w ∈ near z → f w ∈ near (f z)) : Continuous f :=
  continuous_def.mpr fun _ hu z hz _ hw ↦ near_sub hu hz (h z _ hw)

private def permute (e : Equiv.Perm ℝ) : Space → Space
  | hub i => hub i
  | endpoint x => endpoint (e x)
  | tip x b i => tip (e x) b i

private theorem permute_cont (e : Equiv.Perm ℝ) : Continuous (permute e) := by
  apply continuous_of_near
  rintro (i | x | ⟨x, b, i⟩) (j | y | ⟨y, c, j⟩) <;> simp [permute]

private def relabel (e : Equiv.Perm ℝ) : Space ≃ₜ Space where
  toFun := permute e
  invFun := permute e.symm
  left_inv := by intro z; cases z <;> simp [permute]
  right_inv := by intro z; cases z <;> simp [permute]
  continuous_toFun := permute_cont _
  continuous_invFun := permute_cont _

private abbrev Tags := Bool ⊕ Unit ⊕ Bool × Bool

private def arm (x : ℝ) : Tags → Space :=
  Sum.elim hub (Sum.elim (fun _ ↦ endpoint x) (fun p ↦ tip x p.1 p.2))

private theorem arms_cover : Function.Surjective (Function.uncurry arm) := by
  rintro (i | x | ⟨x, b, i⟩)
  · exact ⟨(0, .inl i), rfl⟩
  · exact ⟨(x, .inr (.inl ())), rfl⟩
  · exact ⟨(x, .inr (.inr (b, i))), rfl⟩

/-- The hub together with one arm meets every orbit. -/
theorem orbits : FinitelyManyOrbitsSpace Space := by
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨range (arm 0), finite_range _, fun z ↦ ?_⟩
  obtain ⟨⟨x, t⟩, rfl⟩ := arms_cover z
  refine ⟨_, mem_range_self t, relabel (Equiv.swap 0 x), ?_⟩
  change permute (Equiv.swap 0 x) (arm 0 t) = arm x t
  rcases t with i | u | p <;> simp [permute, arm]

/-- A real label and one of finitely many tags determine the point. -/
theorem size : #Space ≤ 𝔠 := by
  refine (mk_le_of_surjective arms_cover).trans ?_
  rw [mk_prod, lift_id, lift_id, mk_real]
  exact (mul_le_mul' le_rfl (mk_le_aleph0.trans aleph0_le_continuum)).trans_eq continuum_mul_self

private def fold : Space → Space
  | tip x true _ => endpoint x
  | z => z

private def gather : Space → Space
  | hub i => hub i
  | endpoint x | tip x _ _ => tip x false false

private def first : C(Space, Space) := by
  refine ⟨fold, continuous_of_near _ ?_⟩
  rintro (i | x | ⟨x, _ | _, i⟩) (j | y | ⟨y, _ | _, j⟩) <;> simp [fold, eq_comm]

private def second : C(Space, Space) := by
  refine ⟨gather, continuous_of_near _ ?_⟩
  rintro (i | x | ⟨x, b, i⟩) (j | y | ⟨y, c, j⟩) <;> simp [gather] <;> grind

/-- Fold the outer tips inwards, gather each arm and contract to the hub. -/
theorem contractible : ContractibleSpace Space := by
  have h : (ContinuousMap.id Space).Homotopic first := by
    apply homotopic_of_specializes
    rintro (i | x | ⟨x, _ | _, i⟩) <;> simp [spec, first, fold]
  have k : second.Homotopic first := by
    apply homotopic_of_specializes
    rintro (i | x | ⟨x, _ | _, i⟩) <;> simp [spec, first, second, fold, gather]
  refine (contractible_iff_id_nullhomotopic Space).mpr
    ⟨hub false, h.trans (k.symm.trans (homotopic_of_specializes ?_))⟩
  rintro (i | x | ⟨x, b, i⟩) <;> simp [spec, second, gather]

end TopologyByExample.PairedFan
