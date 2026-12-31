/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.LowerBound
public import TopologyByExample.Forcing.LabelCovers.Build.FiniteUnion
public import TopologyByExample.Forcing.LabelCovers.Build.Clip

/-!
# Nearly maximal finite unions

If a finite union misses a substantial part of another, one can increase
its density on every sufficiently high level by a fixed amount. Since
the densities are bounded by one, finitely many increases suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {f J F G : ZFSet.{u}}

theorem finite_join (hJ : J ∈ V) (hf : ZFSet.IsFunc J (codes V) f)
    (hF : F ∈ finSubsetsIn V J) : Code V (join f F) :=
  code_join ((mem_finSubsetsIn hJ).mp hF).2.2 fun _ hi ↦
    mem_codes.mp (apply_mem_codomain hf (subset_of_mem_finSubsetsIn hJ hF hi))

theorem join_union (f F G : ZFSet.{u}) : join f (F ∪ G) = join f F ∪ join f G := by
  ext s
  simp only [join, ZFSet.mem_union, ZFSet.mem_sep]
  constructor
  · rintro ⟨hs, i, hi | hi, h⟩
    · exact .inl ⟨hs, i, hi, h⟩
    exact .inr ⟨hs, i, hi, h⟩
  rintro (⟨hs, i, hi, h⟩ | ⟨hs, i, hi, h⟩)
  · exact ⟨hs, i, .inl hi, h⟩
  exact ⟨hs, i, .inr hi, h⟩

theorem greedy (hJ : J ∈ V) (hf : ZFSet.IsFunc J (codes V) f) (k : ℕ) :
    ∃ F ∈ finSubsetsIn V J, ∀ G ∈ finSubsetsIn V J, Tiny (zfNat k) (join f G \ join f F) := by
  by_contra h
  push Not at h
  have grow (r : ℕ) : ∃ F ∈ finSubsetsIn V J, ∃ N : ℕ,
      ∀ n ≥ N, r * dyad (k + 1) ≤ rndDensity (join f F) n := by
    induction r with
    | zero =>
      refine ⟨_, empty_mem_finSubsetsIn hJ, 0, fun n _ ↦ ?_⟩
      rw [Nat.cast_zero, zero_mul]
      exact rndDensity_nonneg _ _
    | succ r ih =>
      obtain ⟨F, hF, N, hN⟩ := ih
      obtain ⟨G, hG, hg⟩ := h F hF
      obtain ⟨L, hL⟩ := ((finite_join hJ hf hG).diff (finite_join hJ hf hF)).lower_bound hg
      refine ⟨_, union_mem_finSubsetsIn hJ hG hF, max N L, fun n hn ↦ ?_⟩
      rw [join_union, density_union, Nat.cast_succ, add_mul, one_mul, add_comm]
      exact add_le_add (hL n (le_of_max_le_right hn)) (hN n (le_of_max_le_left hn))
  obtain ⟨r, hr⟩ := exists_nat_gt (1 / dyad (k + 1))
  obtain ⟨F, _, N, hN⟩ := grow r
  exact ((div_lt_iff₀ (dyad_pos _)).mp hr).not_ge ((hN N le_rfl).trans (rndDensity_le_one _ _))

theorem finite_approximations (hJ : J ∈ V) (hm : f ∈ V) (hf : ZFSet.IsFunc J (codes V) f) :
    ∃ g ∈ V, ZFSet.IsFunc ZFSet.omega (finSubsetsIn V J) g ∧ ∀ k ∈ ZFSet.omega,
      ∀ G ∈ finSubsetsIn V J, Tiny (fine k) (join f G \ join f (apply g k)) := by
  have hb : rndBinSeqs ∈ V := rndBinSeqs_mem
  have he := finSubsetsIn_mem hJ
  refine exists_selector_of_definable omega_mem he
    (P := fun k F ↦ ∀ G ∈ finSubsetsIn V J, Tiny (fine k) (join f G \ join f F)) ?_ fun k hk ↦ ?_
  · simp only [join, fine, diff_eq]
    zfdef [def_tiny]
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
  exact greedy hJ hf (i + 2)

end TopologyByExample.Forcing.LabelCovers.Build
