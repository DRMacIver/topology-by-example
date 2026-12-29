/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.WideGroups.Bounded
import Mathlib.RingTheory.PrincipalIdealDomain

/-!
# A free image with bounded kernel

Well-order the coordinates of a free target. If the generators already
chosen do not span the domain, consider the first initial segment which
is not covered. One new generator suffices, since the possible last
coefficients form an ideal of the integers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.WideGroups

open Submodule

variable {G H I : Type} [AddCommGroup G] [AddCommGroup H]

theorem Direct.image {S : Set G} (h : Direct S) {f : G →ₗ[ℤ] H}
    (hf : Injective f) : Direct (f '' S) := by
  constructor
  · rintro ⟨x, hx, hz⟩
    exact h.nz (hf (hz.trans (map_zero f).symm) ▸ hx)
  rintro _ ⟨x, hx, rfl⟩ a ha
  rw [← map_smul] at ha ⊢
  suffices a • x = 0 by rw [this, map_zero]
  apply h.independent _ hx
  apply (Submodule.apply_mem_span_image_iff_mem_span hf).mp
  refine span_mono ?_ ha
  rintro t ⟨⟨y, hy, rfl⟩, hn⟩
  exact ⟨y, ⟨hy, fun h ↦ hn (by rw [mem_singleton_iff.mp h]; rfl)⟩, rfl⟩

theorem generators_of_submodule (K : Submodule ℤ G) {S : Set K} (hd : Direct S)
    (he : span ℤ S = ⊤) : ∃ T : Set G, Direct T ∧ span ℤ T = K := by
  refine ⟨_, hd.image K.injective_subtype, ?_⟩
  rw [← Submodule.map_span, he, map_subtype_top]

section Ordered

variable [LinearOrder I] (f : G →ₗ[ℤ] (I →₀ ℤ))

/-- Elements whose image has no nonzero coordinate beyond `i`. -/
def segment (i : I) : Submodule ℤ G where
  carrier := {x | ∀ j, (f x) j ≠ 0 → j ≤ i}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy j hj
    contrapose! hj
    rw [map_add, Finsupp.add_apply, not_ne_iff.mp (mt (hx j) hj.not_ge),
      not_ne_iff.mp (mt (hy j) hj.not_ge), zero_add]
  smul_mem' := by
    intro n x hx j hj
    contrapose! hj
    rw [map_smul, Finsupp.smul_apply, not_ne_iff.mp (mt (hx j) hj.not_ge), smul_zero]

theorem last_or_zero (x : G) :
    x ∈ LinearMap.ker f ∨ ∃ i, x ∈ segment f i ∧ f x i ≠ 0 := by
  by_cases hz : f x = 0
  · exact Or.inl hz
  have hn : (f x).support.Nonempty := Finsupp.support_nonempty_iff.mpr hz
  exact Or.inr ⟨_, fun j hj ↦ Finset.le_max' _ _ (Finsupp.mem_support_iff.mpr hj),
    Finsupp.mem_support_iff.mp (Finset.max'_mem _ hn)⟩

/-- The subgroup contains the kernel and every segment whose leading
coordinate occurs in one of its elements. -/
def Covered (K : Submodule ℤ G) : Prop :=
  LinearMap.ker f ≤ K ∧ ∀ x ∈ K, ∀ j, f x j ≠ 0 → segment f j ≤ K

theorem add_segment [WellFoundedLT I] {K : Submodule ℤ G}
    (hc : Covered f K) (hne : K ≠ ⊤) :
    ∃ z : G, z ∉ K ∧ (∀ a : ℤ, a • z ∈ K → a • z = 0) ∧ Covered f (K ⊔ ℤ ∙ z) := by
  classical
  let B := {i | ¬ segment f i ≤ K}
  have hB : B.Nonempty := by
    by_contra hn
    apply hne
    refine eq_top_iff.mpr fun x _ ↦ ?_
    rcases last_or_zero f x with hx | ⟨i, hi, -⟩
    · exact hc.1 hx
    exact (not_not.mp (show ¬ ¬segment f i ≤ K from fun h ↦ hn ⟨i, h⟩)) hi
  let i := wellFounded_lt.min B hB
  have hi : ¬ segment f i ≤ K := wellFounded_lt.min_mem B hB
  have hh {x : G} (hx : x ∈ segment f i) (hz : f x i = 0) : x ∈ K := by
    rcases last_or_zero f x with hx' | ⟨j, hj, hj'⟩
    · exact hc.1 hx'
    have hji : j < i := lt_of_le_of_ne (hx j hj') (fun e ↦ hj' (e.symm ▸ hz))
    exact (not_not.mp (show ¬ ¬segment f j ≤ K from
      fun h ↦ wellFounded_lt.not_lt_min B (x := j) h hji)) hj
  let L : G →ₗ[ℤ] ℤ := (Finsupp.lapply i).comp f
  let A : Ideal ℤ := (segment f i).map L
  obtain ⟨z, hz, he⟩ := (show Submodule.IsPrincipal.generator A ∈ (segment f i).map L from
    Submodule.IsPrincipal.generator_mem A)
  have hfull : segment f i ≤ K ⊔ ℤ ∙ z := by
    intro x hx
    have hl : L x ∈ A := Submodule.mem_map_of_mem hx
    obtain ⟨a, ha⟩ := (Submodule.IsPrincipal.mem_iff_eq_smul_generator A).mp hl
    have hz' : x - a • z ∈ K := by
      apply hh ((segment f i).sub_mem hx ((segment f i).smul_mem _ hz))
      change L (x - a • z) = 0
      rw [map_sub, map_smul, he, ha, sub_self]
    exact Submodule.mem_sup.mpr ⟨_, hz', _, mem_span_singleton.mpr ⟨a, rfl⟩, sub_add_cancel _ _⟩
  have hn : z ∉ K := fun h ↦ hi (hfull.trans
    (sup_le le_rfl (span_le.mpr (singleton_subset_iff.mpr h))))
  have hzi : f z i ≠ 0 := fun h ↦ hn (hh hz h)
  refine ⟨z, hn, fun a ha ↦ ?_, hc.1.trans le_sup_left, fun x hx j hj ↦ ?_⟩
  · by_cases ha' : a = 0
    · rw [ha', zero_smul]
    refine (hi (hc.2 _ ha i ?_)).elim
    rw [map_smul, Finsupp.smul_apply, smul_eq_mul]
    exact mul_ne_zero ha' hzi
  rcases le_or_gt j i with h | h
  · exact fun _ ht ↦ hfull fun k hk ↦ (ht k hk).trans h
  obtain ⟨w, hw, u, hu, rfl⟩ := Submodule.mem_sup.mp hx
  obtain ⟨a, rfl⟩ := mem_span_singleton.mp hu
  have hz' : f z j = 0 := not_ne_iff.mp (mt (hz j) h.not_ge)
  rw [map_add, map_smul, Finsupp.add_apply, Finsupp.smul_apply, hz', smul_zero, add_zero] at hj
  exact (hc.2 w hw j hj).trans le_sup_left

end Ordered

end TopologyByExample.OpenProblems.Resolved.WideGroups
