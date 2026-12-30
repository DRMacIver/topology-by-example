/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.CoverGames
public import Mathlib.Topology.UniformSpace.CompactConvergence
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import all TopologyByExample.Theorems.CoverGames

/-!
# The compact-open tightness upper bound

For maps into a pseudometric space, uniform approximation on
compact subsets at a fixed error gives a k-cover. Thinning
these covers at countably many scales thins a closure witness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open Cardinal Cardinals CoverGames

universe u

variable {X I Y : Type u} [TopologicalSpace X] [PseudoMetricSpace Y] {κ : Cardinal.{u}}
    (hκ : ℵ₀ ≤ κ)
    (hs : ∀ A : Set (Set X), Legal .compact A → ∃ B ⊆ A, #B ≤ κ ∧ Covers .compact B)

include hκ hs

private theorem thin_family (U : I → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ K, IsCompact K → ∃ i, K ⊆ U i) :
    ∃ D : Set I, #D ≤ κ ∧ ∀ K, IsCompact K → ∃ i ∈ D, K ⊆ U i := by
  by_cases he : Set.univ ∈ range U
  · obtain ⟨i, hi⟩ := he
    exact ⟨{i}, (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hκ,
      fun _ _ ↦ ⟨i, rfl, by rw [hi]; exact subset_univ _⟩⟩
  have hlegal : Legal .compact (range U) := by
    obtain ⟨i, _⟩ := hc _ isCompact_empty
    refine ⟨⟨_, mem_range_self i⟩, forall_mem_range.mpr ho, fun _ ↦ he, fun K hk ↦ ?_⟩
    obtain ⟨j, hj⟩ := hc K hk
    exact ⟨_, mem_range_self j, hj⟩
  obtain ⟨B, hb, hsize, hcov⟩ := hs _ hlegal
  choose f hf using fun b : B ↦ hb b.property
  refine ⟨range f, mk_range_le.trans hsize, fun K hk ↦ ?_⟩
  obtain ⟨V, hv, hm⟩ := hcov K hk
  refine ⟨_, mem_range_self (f := f) ⟨V, hv⟩, ?_⟩
  rwa [hf]

omit hκ hs in
private theorem uniform_closure {A : Set C(X, Y)} {f : C(X, Y)} :
    f ∈ closure A ↔ ∀ (n : ℕ) (K : Set X), IsCompact K →
      ∃ g ∈ A, ∀ x ∈ K, dist (g x) (f x) < 1 / (n + 1 : ℝ) := by
  rw [mem_closure_iff_frequently, (nhds_basis_uniformity
    (Metric.uniformity_basis_dist_inv_nat_succ.compactConvergenceUniformity
      (α := X) (β := Y))).frequently_iff]
  constructor
  · intro h n K hk
    obtain ⟨g, hg, hm⟩ := h (K, n) ⟨hk, trivial⟩
    exact ⟨g, hm, hg⟩
  rintro h ⟨K, n⟩ ⟨hk, -⟩
  obtain ⟨g, hg, hm⟩ := h n K hk
  exact ⟨g, hm, hg⟩

theorem tightness_of_small_subcovers : tightness C(X, Y) ≤ κ := by
  rw [tightness_le_iff hκ]
  intro A f hf
  let U (n : ℕ) (g : A) := {x | dist (g.val x) (f x) < 1 / (n + 1 : ℝ)}
  have ho (n g) : IsOpen (U n g) :=
    isOpen_lt (g.val.continuous.dist f.continuous) continuous_const
  have hc (n K) (hk : IsCompact K) : ∃ g, K ⊆ U n g := by
    obtain ⟨g, hg, hm⟩ := uniform_closure.mp hf n K hk
    exact ⟨⟨g, hg⟩, fun _ hx ↦ hm _ hx⟩
  choose D hd hm using fun n ↦ thin_family hκ hs (U n) (ho n) (hc n)
  let S := ⋃₀ range D
  have hsize : #S ≤ κ := by
    have hh : #(range D) ≤ κ := (le_aleph0_iff_set_countable.mpr (countable_range _)).trans hκ
    refine (mk_sUnion_le (range D)).trans ((mul_le_mul' hh ?_).trans_eq (mul_eq_self hκ))
    apply ciSup_le'
    rintro ⟨_, n, rfl⟩
    exact hd n
  refine ⟨Subtype.val '' S, image_subset_iff.mpr (fun g _ ↦ g.property),
    mk_image_le.trans hsize, uniform_closure.mpr ?_⟩
  intro n K hk
  obtain ⟨g, hg, hx⟩ := hm n K hk
  exact ⟨g.val, mem_image_of_mem _ (mem_sUnion_of_mem hg (mem_range_self n)),
    fun _ h ↦ hx h⟩

end TopologyByExample.BranchHedgehog
