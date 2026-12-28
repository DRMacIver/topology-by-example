/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5PolishRefinement
public import TopologyByExample.Theorems.ConnectedCuts.Conj5CounterexampleObstruction
public import TopologyByExample.OpenProblems.FrontierMined.Questions

/-!
# A closed discrete dispersion set in Lipham's existence question

The existence question is equivalent to the same question with a
countably infinite closed discrete dispersion set. This may change
the topology of the witness. It does not imply that every candidate already
contains such a set.

More generally, any prescribed countable family of countable dispersion
sets can be made closed discrete simultaneously, retaining all
intersections and disjointness relations by pulling back along a
bijection. The construction does not supply disjoint dispersion sets
when none are given.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Metric Filter

namespace TopologyByExample.Conj5Spikes

open OpenProblems.FrontierMined

universe u

/-- One refinement suffices for any family of dispersion sets with countable
union. It also reflects total disconnectedness after any countable deletion. -/
theorem refine_family {X : Type u} {ι : Type*} [TopologicalSpace X] [PolishSpace X]
    [BiconnectedSpace X] [Nontrivial X]
    (hnd : ¬HasDispersionPoint X) (D : ι → Set X) (hc : (⋃ i, D i).Countable)
    (ht : ∀ i, IsTotallyDisconnected (D i)ᶜ) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), PolishSpace Y ∧ Nontrivial Y ∧
      BiconnectedSpace Y ∧ ¬HasDispersionPoint Y ∧
      ∃ f : Y → X, Continuous f ∧ Function.Bijective f ∧
        IsClosed (f ⁻¹' ⋃ i, D i) ∧ IsDiscrete (f ⁻¹' ⋃ i, D i) ∧
        (∀ A : Set X, A.Countable →
          (IsTotallyDisconnected (f ⁻¹' A)ᶜ ↔ IsTotallyDisconnected Aᶜ)) ∧
        ∀ i, IsTotallyDisconnected (f ⁻¹' D i)ᶜ ∧ IsClosed (f ⁻¹' D i) ∧
          IsDiscrete (f ⁻¹' D i) := by
  let T := ⋃ i, D i
  have hsub (i) : D i ⊆ T := subset_iUnion D i
  obtain ⟨S, _, hs, htd⟩ := exists_nonempty_countable_dispersion_set (X := X)
  obtain ⟨Y, t, hy, f, hf, hb, hcl, hl, he⟩ := exists_refinement (hc.union hs)
  obtain ⟨hn, hbc, hd, _⟩ := discrete_transfer hnd htd f hf hb hl
    (fun _ ha ↦ hcl _ (ha.trans subset_union_right))
  have hclosed (A) (ha : A ⊆ T) := hcl _ (ha.trans subset_union_left)
  refine ⟨Y, t, hy, hn, hbc, hd, f, hf, hb, hclosed _ Subset.rfl, ?_, ?_, fun j ↦ ?_⟩
  · apply isDiscrete_iff_forall_mem_exists_isClosed.mpr
    intro B hB
    have hc' : IsClosed B := by
      rw [← preimage_image_eq B hb.injective]
      exact hclosed _ (image_subset_iff.mpr hB)
    exact ⟨B, hc', inter_eq_left.mpr hB⟩
  · intro A ha
    simpa only [preimage_compl] using he Aᶜ ha.isGδ_compl
  exact (discrete_transfer hnd (ht j) f hf hb hl
    (fun _ hs ↦ hclosed _ (hs.trans (hsub j)))).2.2.2

/-- TBE-OP-0169 is equivalent to existence with a countably infinite
closed discrete dispersion set. -/
theorem lipham_iff_closed_discrete :
    LiphamPolishBiconnectedNoDispersion ↔
      ∃ (X : Type) (_ : TopologicalSpace X), PolishSpace X ∧ Nontrivial X ∧
        BiconnectedSpace X ∧ ¬HasDispersionPoint X ∧
        ∃ D : Set X, D.Countable ∧ D.Infinite ∧ IsClosed D ∧ IsDiscrete D ∧
          IsTotallyDisconnected Dᶜ := by
  constructor
  · rintro ⟨X, t, hn, hs, hm, hb, hd⟩
    obtain ⟨T, _, hc, ht⟩ := exists_nonempty_countable_dispersion_set (X := X)
    obtain ⟨Y, u, hy, hny, hby, hdy, f, _, hf, htd, hct, hdt⟩ := refine_dispersion hd hc ht
    exact ⟨Y, u, hy, hny, hby, hdy, _, hc.preimage hf.injective,
      fun hfin ↦ not_isTotallyDisconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion
        hdy hfin htd, hct, hdt, htd⟩
  · rintro ⟨X, t, hp, hn, hb, hd, _⟩
    exact ⟨X, t, hn, inferInstance, inferInstance, hb, hd⟩

end TopologyByExample.Conj5Spikes
