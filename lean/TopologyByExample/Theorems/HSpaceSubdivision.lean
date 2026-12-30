/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.HSpaceSupport
import all TopologyByExample.Theorems.SingularHomologySubdivision
import Mathlib.Topology.ShrinkingLemma

/-!
# Subdivision over a finite family covering a cycle

For each singular simplex, pull the finite cover of its image back to
the standard simplex and shrink to a finite closed cover. Binary
subdivision for the original open sets paired with the complements
of the corresponding closed sets gives a simultaneous subdivision
small for the family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf.Split

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u


open Set Filter Convexity
open Lefschetz (Simplex)

variable {X : Type u} [TopologicalSpace X] {m n : ℕ} {A : Fin m → Set X}

private theorem eventually_small {U W : Set X} (ho : IsOpen U) (hw : IsOpen W)
    (hu : U ∪ W = univ) (c : ConcreteChain 𝕜 X n) :
    ∀ᶠ k : ℕ in atTop, ∀ t ∈ (((sdSingular 𝕜 X n) ^ k) c).support,
      IsSmallSimplex U W t := by
  obtain ⟨j, hj⟩ := exists_sdSingular_pow_small 𝕜 ho hw hu c
  filter_upwards [eventually_ge_atTop j] with k hk
  have he : (sdSingular 𝕜 X n ^ k) c =
      (sdSingular 𝕜 X n ^ (k - j)) ((sdSingular 𝕜 X n ^ j) c) := by
    rw [← mul_apply_eq_comp, ← pow_add, Nat.sub_add_cancel hk]
  rw [he]
  exact sdSingular_pow_preserves_small 𝕜 _ hj

private theorem eventually_chart (ho : ∀ i, IsOpen (A i)) (s : Simplex X n)
    (hs : ∀ y, ∃ i, s y ∈ A i) :
    ∀ᶠ k : ℕ in atTop, ∀ t ∈ (((sdSingular 𝕜 X n) ^ k) (e s)).support,
      ∃ i, range t ⊆ A i := by
  classical
  let D := StdSimplex ℝ (Fin (n + 1))
  let U (i : Fin m) := s ⁻¹' A i
  have hu (i) : IsOpen (U i) := (ho i).preimage s.continuous
  have hall : ⋃ i, U i = univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hs x)
  obtain ⟨B, hb, hc, hsub⟩ :=
    exists_iUnion_eq_closed_subset hu (fun _ ↦ Set.toFinite _) hall
  have hcov (i) : U i ∪ (B i)ᶜ = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ B i
    · exact Or.inl (hsub i hx)
    exact Or.inr hx
  let c : ConcreteChain 𝕜 D n := e (ContinuousMap.id D)
  have ht : ∀ᶠ k : ℕ in atTop, ∀ i, ∀ t ∈ (((sdSingular 𝕜 D n) ^ k) c).support,
      IsSmallSimplex (U i) (B i)ᶜ t :=
    eventually_all.mpr fun i ↦ eventually_small (hu i) (hc i).isOpen_compl (hcov i) c
  filter_upwards [ht] with k hk
  intro t h
  have he : ((sdSingular 𝕜 X n) ^ k) (e s) =
      concreteMapChain 𝕜 s n (((sdSingular 𝕜 D n) ^ k) c) := by
    unfold c e
    rw [sdSingular_pow_single, sdSingular_pow_single, concreteMapChain_id,
      LinearMap.id_apply]
  rw [he] at h
  obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support h)
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hb.ge (mem_univ (w (.single 0))))
  refine ⟨i, ?_⟩
  have hw' := (hk i w hw).resolve_right (fun hn ↦ hn ⟨_, rfl⟩ hi)
  rintro _ ⟨x, rfl⟩
  exact hw' ⟨x, rfl⟩

private theorem subdivide_chain (ho : ∀ i, IsOpen (A i)) (c : ConcreteChain 𝕜 X n)
    (hc : ∀ s ∈ c.support, ∀ y, ∃ i, s y ∈ A i) :
    ∃ k : ℕ, Layer A 1 (incl X n (((sdSingular 𝕜 X n) ^ k) c)) := by
  have h : ∀ᶠ k : ℕ in atTop, ∀ s ∈ c.support,
      ∀ t ∈ (((sdSingular 𝕜 X n) ^ k) (e s)).support, ∃ i, range t ⊆ A i :=
    c.support.eventually_all.mpr fun s hs ↦ eventually_chart ho s (hc s hs)
  obtain ⟨k, hk⟩ := h.exists
  refine ⟨k, fun t ht ↦ ?_⟩
  let z := ((sdSingular 𝕜 X n) ^ k) c
  have exp (x : ConcreteChain 𝕜 X n) : x = ∑ a ∈ x.support, x a • e a := by
    simp only [e, Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [← Finsupp.sum, Finsupp.sum_single]
  change t ∈ (incl X n z).support at ht
  rw [exp z, map_sum] at ht
  obtain ⟨w, hw, htw⟩ := mem_support_finset_sum ht
  rw [map_smul, incl_e] at htw
  have ht' := Finsupp.support_smul htw
  rw [e, Finsupp.support_single _ one_ne_zero, Finset.mem_singleton] at ht'
  subst t
  unfold z at hw
  rw [exp c, map_sum] at hw
  obtain ⟨s, hs, hws⟩ := mem_support_finset_sum hw
  rw [map_smul] at hws
  obtain ⟨i, hi⟩ := hk s hs w (Finsupp.support_smul hws)
  refine ⟨{i}, by simp, ?_⟩
  intro y hy j hj
  rw [Finset.mem_singleton.mp hj]
  exact hi hy

variable (s : Split X)

/-- Subdivision produces a small cycle representing the same class. -/
theorem small_representative (ho : ∀ i, IsOpen (A i)) (x : SingularHomology 𝕜 X n)
    (hc : ∀ t ∈ (s.i n x).support, ∀ y, ∃ i, t y ∈ A i) :
    ∃ y, Layer A 1 y ∧ (sing X).d y = 0 ∧ s.P y = incl X n (s.i n x) := by
  obtain ⟨k, hk⟩ := subdivide_chain ho _ hc
  refine ⟨_, hk, ?_, ?_⟩
  · cases n with
    | zero => exact (sing X).d_zero (incl_mem X 0 _)
    | succ n =>
      rw [d_incl, ← LinearMap.comp_apply (concreteBoundary 𝕜 X n),
        concreteBoundary_comp_sdSingular_pow,
        LinearMap.comp_apply, s.di, map_zero, map_zero]
  rw [s.P_incl]
  cases n with
  | zero =>
    rw [sdSingular_zero, ← Module.End.one_eq_id, one_pow, one_apply_eq_self, s.pi]
  | succ n =>
    have he := DFunLike.congr_fun (homotopySingularIter_identity 𝕜 X n k) (s.i (n + 1) x)
    simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.sub_apply, s.di,
      map_zero, add_zero, LinearMap.id_apply] at he
    have hp := congrArg (s.p (n + 1)) he
    rw [s.pd, map_sub, s.pi] at hp
    rw [← sub_eq_zero.mp hp.symm]

end TopologyByExample.CWComplexes.Hopf.Split
