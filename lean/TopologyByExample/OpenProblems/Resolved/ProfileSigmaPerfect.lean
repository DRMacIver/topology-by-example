/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileSigmaApprox
public import Mathlib.GroupTheory.Commutator.Basic
import Mathlib.Tactic

/-!
# Perfect finite factors and small images

For a homomorphism out of a Σ-product, uniform smallness of diagonal
elements away from countably many coordinates determines a subgroup of
the factor. This subgroup contains all commutators. When the factor is
perfect and finite, cutting a function into its value classes then gives
uniform smallness for all elements supported off a countable set.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SigmaRefinement

open SigmaProduct
open scoped commutatorElement

variable {X I F : Type} [Group X] [TopologicalSpace X] [IsTopologicalGroup X]
    [Group F] (f : sigmaProduct I F →* X)

def diagSmall : Subgroup F where
  carrier := {t | ∀ U ∈ 𝓝 (1 : X), ∃ S : Set I, S.Countable ∧
    ∀ (A : Set I) (ha : A.Countable), Disjoint S A → f (diagonalOn ha t) ∈ U}
  one_mem' := by
    intro U hu
    exact ⟨∅, countable_empty, fun _ _ _ => by simpa using mem_of_mem_nhds hu⟩
  mul_mem' := by
    intro a b ha hb U hu
    have hm : Tendsto (fun p : X × X => p.1 * p.2) (𝓝 1 ×ˢ 𝓝 1) (𝓝 1) := by
      rw [← nhds_prod_eq]
      simpa using continuous_mul.tendsto ((1, 1) : X × X)
    obtain ⟨V, hv, W, hw, hsub⟩ := Filter.mem_prod_iff.mp (hm hu)
    obtain ⟨S, hs, hS⟩ := ha V hv
    obtain ⟨T, ht, hT⟩ := hb W hw
    refine ⟨S ∪ T, hs.union ht, ?_⟩
    intro A h hdis
    rw [map_mul, map_mul]
    exact hsub (a := (f (diagonalOn h a), f (diagonalOn h b)))
      ⟨hS A h (hdis.mono_left subset_union_left), hT A h (hdis.mono_left subset_union_right)⟩
  inv_mem' := by
    intro a ha U hu
    have hi : Tendsto Inv.inv (𝓝 (1 : X)) (𝓝 1) := by
      simpa using continuous_inv.tendsto (1 : X)
    obtain ⟨S, hs, hS⟩ := ha _ (hi hu)
    refine ⟨S, hs, ?_⟩
    intro A h hdis
    rw [map_inv, map_inv]
    exact hS A h hdis

variable [PseudocompactSpace X]

theorem diag_full (hp : commutator F = ⊤) : diagSmall f = ⊤ := by
  suffices h : commutator F ≤ diagSmall f by exact top_unique (hp ▸ h)
  rw [commutator_eq_closure, Subgroup.closure_le]
  intro c hc
  obtain ⟨a, b, rfl⟩ := mem_commutatorSet_iff.mp hc
  intro U hu
  obtain ⟨S, hs, hS⟩ := comm_small f hu
  refine ⟨S, hs, ?_⟩
  intro A h hdis
  rw [map_commutatorElement]
  apply hS
  · exact fun i hi => mulIndicator_of_notMem (disjoint_left.mp hdis hi) (fun _ => a)
  exact fun i hi => mulIndicator_of_notMem (disjoint_left.mp hdis hi) (fun _ => b)

noncomputable def cut (T : Finset F) (x : sigmaProduct I F) : sigmaProduct I F :=
  ⟨{i | x.val i ∈ T}.mulIndicator x.val, (countable_support x).mono
    (by rw [mulSupport_mulIndicator]; exact inter_subset_right)⟩

theorem cut_empty (x : sigmaProduct I F) : cut ∅ x = 1 := by
  apply Subtype.ext
  funext i
  change {j | x.val j ∈ (∅ : Finset F)}.mulIndicator x.val i = 1
  exact mulIndicator_of_notMem (by simp) _

theorem cut_small (hp : commutator F = ⊤) (T : Finset F) :
    ∀ U ∈ 𝓝 (1 : X), ∃ S : Set I, S.Countable ∧ ∀ x : sigmaProduct I F,
      (∀ i ∈ S, x.val i = 1) → f (cut T x) ∈ U := by
  classical
  induction T using Finset.induction_on with
  | empty =>
    intro U hu
    exact ⟨∅, countable_empty, fun _ _ => by simpa [cut_empty] using mem_of_mem_nhds hu⟩
  | @insert a T ha ih =>
    intro U hu
    have hm : Tendsto (fun p : X × X => p.1 * p.2) (𝓝 1 ×ˢ 𝓝 1) (𝓝 1) := by
      rw [← nhds_prod_eq]
      simpa using continuous_mul.tendsto ((1, 1) : X × X)
    obtain ⟨V, hv, W, hw, hsub⟩ := Filter.mem_prod_iff.mp (hm hu)
    have hdiag : a ∈ diagSmall f := by rw [diag_full f hp]; exact Subgroup.mem_top _
    obtain ⟨S, hs, hS⟩ := hdiag V hv
    obtain ⟨R, hr, hR⟩ := ih W hw
    refine ⟨S ∪ R, hs.union hr, ?_⟩
    intro x hx
    let A := {i | x.val i = a ∧ x.val i ≠ 1}
    have hA : A.Countable := (countable_support x).mono fun _ h => h.2
    have hdis : Disjoint S A := disjoint_left.mpr fun i hi h => h.2 (hx i (Or.inl hi))
    have eq : cut (insert a T) x = diagonalOn hA a * cut T x := by
      apply Subtype.ext
      funext i
      change {i | x.val i ∈ insert a T}.mulIndicator x.val i =
        A.mulIndicator (fun _ => a) i * {i | x.val i ∈ T}.mulIndicator x.val i
      by_cases h : x.val i = 1
      · simp [A, h, mulIndicator_apply]
      by_cases ht : x.val i = a
      · simp [A, ht, ha, ht ▸ h]
      simp [A, ht, mulIndicator_apply]
    rw [eq, map_mul]
    exact hsub (a := (f (diagonalOn hA a), f (cut T x)))
      ⟨hS A hA hdis, hR x (fun i hi => hx i (Or.inr hi))⟩

/-- Images of all elements whose supports miss one countable set are uniformly small. -/
public theorem tail_small [Finite F] (hp : commutator F = ⊤) {U : Set X} (hu : U ∈ 𝓝 1) :
    ∃ S : Set I, S.Countable ∧ ∀ x : sigmaProduct I F, (∀ i ∈ S, x.val i = 1) → f x ∈ U := by
  let := Fintype.ofFinite F
  obtain ⟨S, hs, hS⟩ := cut_small f hp Finset.univ U hu
  refine ⟨S, hs, fun x hx => ?_⟩
  have eq : cut Finset.univ x = x := by
    apply Subtype.ext
    funext i
    change {j | x.val j ∈ Finset.univ}.mulIndicator x.val i = x.val i
    exact mulIndicator_of_mem (by simp) _
  exact eq ▸ hS x hx

end TopologyByExample.OpenProblems.Resolved.SigmaRefinement
