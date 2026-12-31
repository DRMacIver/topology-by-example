/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin017
import TopologyByExample.Theorems.RegularDiagonalSections
import Mathlib.Tactic

/-!
# Countable support and pseudocompact targets

A homomorphism of the countable-support subgroup of an arbitrary power
into any pseudocompact Hausdorff group sends all commutators supported
far enough out to a prescribed identity neighborhood. The excluded set
of coordinates is countable.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SigmaRefinement


open SigmaProduct
open scoped commutatorElement

variable {X I F : Type} [Group X] [TopologicalSpace X] [IsTopologicalGroup X]
    [PseudocompactSpace X]

/-- Any subset of a pseudocompact group has finite right approximations
with centers from the same subset. -/
theorem approx {A : Type} (f : A → X) (D : Set A) {U : Set X} (hu : U ∈ 𝓝 1) :
    ∃ E : Finset A, (∀ x ∈ E, x ∈ D) ∧ ∀ y ∈ D, ∃ x ∈ E, f y * (f x)⁻¹ ∈ U := by
  let : UniformSpace X := IsTopologicalGroup.rightUniformSpace X
  by_contra! h
  obtain ⟨s, _, hs⟩ := exists_seq_of_forall_finset_exists (· ∈ D)
    (fun x y => f y * (f x)⁻¹ ∉ U) h
  have ht : Tendsto (fun p : X × X × X => p.1⁻¹ * p.2.1 * p.2.2)
      (𝓝 1 ×ˢ (𝓝 1 ×ˢ 𝓝 1)) (𝓝 1) := by
    rw [← nhds_prod_eq, ← nhds_prod_eq]
    have hc : Continuous fun p : X × X × X => p.1⁻¹ * p.2.1 * p.2.2 := by fun_prop
    simpa using hc.tendsto (1, 1, 1)
  obtain ⟨A₁, h₁, T, ht, hsub⟩ := Filter.mem_prod_iff.mp (ht hu)
  obtain ⟨B, hb, A₂, h₂, hsub'⟩ := Filter.mem_prod_iff.mp ht
  obtain ⟨V, hv, ho, hV⟩ := mem_nhds_iff.mp (inter_mem h₁ h₂)
  let O (n : ℕ) := {x : X | x * (f (s n))⁻¹ ∈ V}
  have hop (n) : IsOpen (O n) := ho.preimage (continuous_mul_const _)
  have hne (n) : (O n).Nonempty := ⟨f (s n), by simpa [O] using hV⟩
  obtain ⟨z, hz⟩ := RegularDiagonals.feeble_of_pseudocompact O hop hne
  have ht' : Tendsto (fun p : X × X => p.1 * p.2⁻¹) (𝓝 z ×ˢ 𝓝 z) (𝓝 1) := by
    rw [← nhds_prod_eq]
    simpa using! (continuous_fst.mul continuous_snd.inv).tendsto (z, z)
  obtain ⟨L, hl, R, hr, h⟩ := Filter.mem_prod_iff.mp (ht' hb)
  obtain ⟨i, y, hy, hiy⟩ := (hz _ hr).exists
  obtain ⟨j, ⟨x, hx, hjx⟩, hij⟩ := ((hz _ hl).and_eventually (eventually_gt_atTop i)).exists
  have hm : (x * (f (s j))⁻¹)⁻¹ * (x * y⁻¹) * (y * (f (s i))⁻¹) ∈ U :=
    hsub (a := (x * (f (s j))⁻¹, x * y⁻¹, y * (f (s i))⁻¹))
      ⟨(hv hjx).1, hsub' (a := (x * y⁻¹, y * (f (s i))⁻¹))
        ⟨h (a := (x, y)) ⟨hx, hy⟩, (hv hiy).2⟩⟩
  exact hs i j hij (by simpa [mul_assoc] using hm)


variable [Group F]

/-- Vanishing on a countable set of coordinates makes commutator
images arbitrarily small. The homomorphism need not be continuous. -/
public theorem comm_small (f : sigmaProduct I F →* X) {U : Set X} (hu : U ∈ 𝓝 1) :
    ∃ S : Set I, S.Countable ∧ ∀ x y : sigmaProduct I F,
      (∀ i ∈ S, x.val i = 1) → (∀ i ∈ S, y.val i = 1) → f ⁅x, y⁆ ∈ U := by
  have hc : Tendsto (fun p : X × X => ⁅p.1, p.2⁆) (𝓝 1 ×ˢ 𝓝 1) (𝓝 1) := by
    rw [← nhds_prod_eq]
    have h : Continuous fun p : X × X => ⁅p.1, p.2⁆ := by
      simp only [commutatorElement_def]
      fun_prop
    simpa using h.tendsto (1, 1)
  obtain ⟨V, hv, W, hw, hsub⟩ := Filter.mem_prod_iff.mp (hc hu)
  obtain ⟨A, _, hA⟩ := approx f univ hv
  obtain ⟨J, hj, hs⟩ := common_support A.finite_toSet.countable
  let D := {x : sigmaProduct I F | ∀ i ∈ J, x.val i = 1}
  obtain ⟨B, hb, hB⟩ := approx f D hw
  obtain ⟨L, hl, hs'⟩ := common_support B.finite_toSet.countable
  refine ⟨J ∪ L, hj.union hl, ?_⟩
  intro x y hx hy
  obtain ⟨a, ha, hax⟩ := hA x (mem_univ _)
  obtain ⟨b, hb', hby⟩ := hB y (fun i hi => hy i (Or.inl hi))
  have eq : ⁅x, y⁆ = ⁅x * a⁻¹, y * b⁻¹⁆ := by
    apply Subtype.ext
    funext i
    change ⁅x.val i, y.val i⁆ = ⁅x.val i * (a.val i)⁻¹, y.val i * (b.val i)⁻¹⁆
    by_cases h : i ∈ J
    · simp [hx i (Or.inl h), hy i (Or.inl h), hb b hb' i h]
    have hi : a.val i = 1 := by_contra fun e => h (hs a ha e)
    by_cases h' : i ∈ L
    · simp [hi, hx i (Or.inr h'), hy i (Or.inr h')]
    have hi' : b.val i = 1 := by_contra fun e => h' (hs' b hb' e)
    simp [hi, hi']
  rw [eq, map_commutatorElement, map_mul, map_mul, map_inv, map_inv]
  exact hsub (a := (f x * (f a)⁻¹, f y * (f b)⁻¹)) ⟨hax, hby⟩

end TopologyByExample.OpenProblems.Resolved.SigmaRefinement
