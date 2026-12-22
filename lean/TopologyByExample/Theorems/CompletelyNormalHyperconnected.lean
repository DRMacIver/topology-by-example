/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.SeparationVariants
public import Mathlib.Topology.Compactness.LocallyCompact

/-!
# Completely normal hyperconnected spaces are locally compact

In any completely normal preirreducible space (without separation axioms), every open
neighbourhood `W` of a point `x` contains an open neighbourhood `U` and a compact set `K`
with `U ⊆ K ⊆ W`, so the space is locally compact.

Extracted from `TopologyByExample.OpenProblems.Solutions.AgyProfilesWave12` (written by
Antigravity / Gemini under the direction of Evgenii Pavlov) by Gemini (Google's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a completely normal preirreducible space, every open neighbourhood `W` of `x`
contains an open neighbourhood `U ⊆ W` of `x` and a compact set `K` with `U ⊆ K ⊆ W`. -/
theorem exists_open_subset_compact_of_completelyNormal_preirreducible
    [CompletelyNormalSpace X] [PreirreducibleSpace X]
    (x : X) (W : Set X) (hWo : IsOpen W) (hxW : x ∈ W) :
    ∃ U K : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ K ∧ K ⊆ W ∧ IsCompact K := by
  by_cases hprop : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ W ∧ ∃ m ∈ W, m ∉ U
  · rcases hprop with ⟨U, hUo, hxU, hUW, m, hmW, hmU⟩
    refine ⟨U, U ∪ {m}, hUo, hxU, subset_union_left,
      union_subset hUW (singleton_subset_iff.mpr hmW), ?_⟩
    rw [isCompact_iff_finite_subcover]
    intro ι V hVo hcov
    have hm_cov : m ∈ ⋃ i, V i := hcov (Or.inr rfl)
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp hm_cov
    refine ⟨{i₀}, ?_⟩
    rintro y hyK
    refine mem_iUnion₂.mpr ⟨i₀, Finset.mem_singleton_self i₀, ?_⟩
    rcases hyK with hyU | rfl
    · by_contra hyV
      have hsep1 : Disjoint (closure ({m} : Set X)) ({y} : Set X) := by
        rw [disjoint_singleton_right]
        intro hm_cl
        obtain ⟨z, hzU, hz_eq⟩ := mem_closure_iff.mp hm_cl U hUo hyU
        exact hmU (mem_singleton_iff.mp hz_eq ▸ hzU)
      have hsep2 : Disjoint ({m} : Set X) (closure ({y} : Set X)) := by
        rw [disjoint_singleton_left]
        intro hy_cl
        obtain ⟨z, hzV, hz_eq⟩ := mem_closure_iff.mp hy_cl (V i₀) (hVo i₀) hi₀
        exact hyV (mem_singleton_iff.mp hz_eq ▸ hzV)
      have hdisj : Disjoint (𝓝ˢ ({m} : Set X)) (𝓝ˢ ({y} : Set X)) :=
        CompletelyNormalSpace.completely_normal hsep1 hsep2
      rw [Filter.disjoint_iff] at hdisj
      rcases hdisj with ⟨s, hs, t, ht, hst⟩
      obtain ⟨G₁, hG₁o, hmG₁, hG₁s⟩ := mem_nhdsSet_iff_exists.mp hs
      obtain ⟨G₂, hG₂o, hyG₂, hG₂t⟩ := mem_nhdsSet_iff_exists.mp ht
      obtain ⟨z, _, hz₁, hz₂⟩ := PreirreducibleSpace.isPreirreducible_univ G₁ G₂ hG₁o hG₂o
        ⟨m, trivial, hmG₁ rfl⟩ ⟨y, trivial, hyG₂ rfl⟩
      exact Set.disjoint_left.mp hst (hG₁s hz₁) (hG₂t hz₂)
    · exact hi₀
  · refine ⟨W, W, hWo, hxW, Subset.rfl, Subset.rfl, ?_⟩
    rw [isCompact_iff_finite_subcover]
    intro ι V hVo hcov
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov hxW)
    refine ⟨{i₀}, ?_⟩
    intro y hyW
    refine mem_iUnion₂.mpr ⟨i₀, Finset.mem_singleton_self i₀, ?_⟩
    by_contra hyV
    exact hprop ⟨V i₀ ∩ W, (hVo i₀).inter hWo, ⟨hi₀, hxW⟩, inter_subset_right,
      y, hyW, fun h ↦ hyV h.1⟩

/-- Every completely normal preirreducible space is locally compact. -/
theorem locallyCompactSpace_of_completelyNormal_preirreducible
    [CompletelyNormalSpace X] [PreirreducibleSpace X] : LocallyCompactSpace X := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨W, hWs, hWo, hxW⟩ := mem_nhds_iff.mp hs
  obtain ⟨U, K, hUo, hxU, hUK, hKW, hKc⟩ :=
    exists_open_subset_compact_of_completelyNormal_preirreducible x W hWo hxW
  exact ⟨K, Filter.mem_of_superset (hUo.mem_nhds hxU) hUK, hKW.trans hWs, hKc⟩

end TopologyByExample
