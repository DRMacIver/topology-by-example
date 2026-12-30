/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Sequences
import Mathlib.Topology.UniformSpace.Cauchy
import Mathlib.Data.Fintype.Basic

/-!
# Sequences at infinity for Dieudonné complete spaces

A set without compact closure fails to be totally bounded in any
compatible complete uniformity. A sequence separated by one entourage
then eventually leaves every compact set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

open scoped Uniformity

namespace TopologyByExample.Alpha

variable {X : Type*}

/-- A uniformly separated sequence in a set which is not totally bounded
eventually leaves every compact set. -/
private theorem escapes_compacta [UniformSpace X] {A : Set X} (ha : ¬ _root_.TotallyBounded A) :
    ∃ u : ℕ → X, (∀ n, u n ∈ A) ∧ ∀ K : Set X, IsCompact K → (u ⁻¹' K).Finite := by
  unfold _root_.TotallyBounded at ha
  push Not at ha
  obtain ⟨D, hd, h⟩ := ha
  have hex (t : Finset X) (_ : ∀ x ∈ t, x ∈ A) : ∃ y ∈ A, ∀ x ∈ t, (y, x) ∉ D := by
    obtain ⟨y, hy, hn⟩ := not_subset.mp (h t t.finite_toSet)
    exact ⟨y, hy, fun x hx he ↦ hn (mem_iUnion₂.mpr ⟨x, hx, he⟩)⟩
  obtain ⟨u, hu, hsep⟩ := exists_seq_of_forall_finset_exists (· ∈ A) (fun x y ↦ (y, x) ∉ D) hex
  refine ⟨u, hu, fun K hk ↦ ?_⟩
  obtain ⟨R, hr, hsym, hsub⟩ := comp_symm_of_uniformity hd
  obtain ⟨T, ht, hcov⟩ := hk.totallyBounded R hr
  have hfin (x : X) : {n | (u n, x) ∈ R}.Finite := by
    suffices {n | (u n, x) ∈ R}.Subsingleton from this.finite
    intro i hi j hj
    rcases lt_trichotomy i j with hij | hij | hij
    · exact (hsep i j hij (hsub ⟨x, hj, hsym hi⟩)).elim
    · exact hij
    exact (hsep j i hij (hsub ⟨x, hi, hsym hj⟩)).elim
  refine (ht.biUnion fun x _ ↦ hfin x).subset ?_
  intro n hn
  obtain ⟨x, hx, hnx⟩ := mem_iUnion₂.mp (hcov hn)
  exact mem_iUnion₂.mpr ⟨x, hx, hnx⟩

/-- Completeness supplies Fréchet selection at infinity without any local
compactness or separation condition. -/
private theorem frechet_at_infty [UniformSpace X] [CompleteSpace X] {A : Set (OnePoint X)}
    (ha : ∞ ∈ closure A) :
    ∃ u : ℕ → OnePoint X, (∀ n, u n ∈ A) ∧ Tendsto u atTop (𝓝 ∞) := by
  by_cases h : ∞ ∈ A
  · exact ⟨fun _ ↦ ∞, fun _ ↦ h, tendsto_const_nhds⟩
  let B := ((↑) : X → OnePoint X) ⁻¹' A
  have hb : ¬ _root_.TotallyBounded B := by
    intro htb
    have hk := htb.closure.isCompact_of_isClosed isClosed_closure
    have ho := isOpen_compl_image_coe.mpr ⟨isClosed_closure, hk⟩
    obtain ⟨z, hz, hza⟩ := mem_closure_iff_nhds.mp ha _ (ho.mem_nhds infty_notMem_image_coe)
    cases z with
    | infty => exact h hza
    | coe x => exact hz ⟨x, subset_closure hza, rfl⟩
  obtain ⟨u, hu, he⟩ := escapes_compacta hb
  refine ⟨fun n ↦ u n, hu, hasBasis_nhds_infty.tendsto_right_iff.mpr fun K hk ↦ ?_⟩
  rw [← Nat.cofinite_eq_atTop]
  exact (he K hk.2).eventually_cofinite_notMem.mono fun n hn ↦ Or.inl ⟨u n, hn, rfl⟩

/-- The one-point compactification preserves Fréchet selection on Dieudonné
complete spaces. -/
theorem frechet_onePoint_dieudonne [t : TopologicalSpace X]
    [DieudonneCompleteSpace X] [FrechetUrysohnSpace X] : FrechetUrysohnSpace (OnePoint X) := by
  obtain ⟨u, rfl, hu⟩ := DieudonneCompleteSpace.out (X := X)
  constructor
  intro A y hy
  cases y with
  | infty => exact frechet_at_infty hy
  | coe x =>
    obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp
      (show x ∈ closure (((↑) : X → OnePoint X) ⁻¹' A) from
        isOpenMap_coe.preimage_closure_subset_closure_preimage hy)
    exact ⟨fun n ↦ v n, hv, (continuous_coe.tendsto x).comp ht⟩

end TopologyByExample.Alpha
