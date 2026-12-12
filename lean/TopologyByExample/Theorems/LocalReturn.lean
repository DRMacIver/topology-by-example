/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Delaying the return of a nonisolated point

Strong local homogeneity allows successive perturbations of a homeomorphism
away from the first finitely many points of an orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.HomeoGroups

/-- In any neighbourhood of a nonisolated point, a supported homeomorphism can
prevent that point from returning for any prescribed finite number of steps. -/
theorem exists_local_nonreturn {X : Type*} [TopologicalSpace X] [T1Space X]
    [StronglyLocallyHomogeneousSpace X] (p : X) (hp : ¬ IsOpen ({p} : Set X))
    (U : Set X) (hu : U ∈ 𝓝 p) (n : ℕ) :
    ∃ f : X ≃ₜ X, (∀ x, x ∉ U → f x = x) ∧ ∀ i : ℕ, 0 < i → i ≤ n → f^[i] p ≠ p := by
  induction n with
  | zero => exact ⟨Homeomorph.refl X, fun _ _ ↦ rfl, fun i hi hi' ↦ by omega⟩
  | succ n ih =>
    obtain ⟨f, hf, hn⟩ := ih
    by_cases hr : f^[n + 1] p = p
    · let A := (fun i : ℕ ↦ f^[i] p) '' Icc 1 n
      have hpA : p ∉ A := by
        rintro ⟨i, hi, he⟩
        exact hn i hi.1 hi.2 he
      have ho : IsOpen (interior U \ A) := isOpen_interior.sdiff
        ((finite_Icc _ _).image _).isClosed
      obtain ⟨V, hv, hpv, hsub, hm⟩ := StronglyLocallyHomogeneousSpace.out p _ ho
        ⟨mem_interior_iff_mem_nhds.mpr hu, hpA⟩
      obtain ⟨q, hq, hne⟩ : ∃ q ∈ V, q ≠ p := by
        by_contra! h
        exact hp ((Subset.antisymm (show V ⊆ {p} from fun x hx ↦ h x hx)
          (singleton_subset_iff.mpr hpv)) ▸ hv)
      obtain ⟨k, hk, hfix⟩ := hm p hpv q hq
      refine ⟨f.trans k, ?_, ?_⟩
      · intro x hx
        rw [Homeomorph.trans_apply, hf x hx]
        exact hfix x (fun he ↦ hx (interior_subset (hsub he).1))
      have same (i : ℕ) (hi : i ≤ n) : (f.trans k)^[i] p = f^[i] p := by
        induction i with
        | zero => rfl
        | succ i ih =>
          rw [Function.iterate_succ_apply', ih (by omega), Function.iterate_succ_apply',
            Homeomorph.trans_apply]
          apply hfix
          intro hv'
          exact (hsub hv').2 ⟨i + 1, ⟨by omega, hi⟩, Function.iterate_succ_apply' _ _ _⟩
      intro i hi hle
      rcases Nat.eq_or_lt_of_le hle with rfl | hlt
      · rw [Function.iterate_succ_apply', same n le_rfl, Homeomorph.trans_apply,
          ← Function.iterate_succ_apply' (f : X → X) n p, hr, hk]
        exact hne
      · rw [same i (by omega)]
        exact hn i hi (by omega)
    · refine ⟨f, hf, fun i hi hle ↦ ?_⟩
      rcases Nat.eq_or_lt_of_le hle with rfl | hlt
      · exact hr
      · exact hn i hi (by omega)

end TopologyByExample.HomeoGroups
