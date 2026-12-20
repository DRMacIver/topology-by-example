/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentLimitsSeparation
public import TopologyByExample.Theorems.FiniteLower
public import TopologyByExample.Spaces.CofiniteReal

/-!
# Applications and boundaries of the simultaneous limit criteria

Examples include the lower Vietoris topology on finite sets and the cofinite
topology on an uncountable set. The latter illustrates exactly why the limit set
of an ultrafilter may have to be excluded from the directedness argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Directed ultrafilter limits in the lower Vietoris topology on finite subsets. -/
theorem FiniteLower.directedUltrafilterLimits : DirectedUltrafilterLimits (FiniteLower X) := by
  classical
  refine directedUltrafilterLimits_of_continuous_upperBound cont_join ?_ ?_
  · intro x
    exact FiniteLower.ext (Finset.union_self _)
  · exact fun _ _ ↦ ⟨upward Finset.subset_union_left, upward Finset.subset_union_right⟩

/-- Products of spaces passing the compact test are coherent. -/
theorem coherentSpace_pi_of_compactlyGenerated_sq {ι : Type*} {A : ι → Type*}
    [∀ i, TopologicalSpace (A i)] [∀ i, CoherentSpace (A i)] [∀ i, WellFilteredSpace (A i)]
    [∀ i, CompactlyGeneratedSpace (A i × A i)] : CoherentSpace (∀ i, A i) :=
  (DirectedUltrafilterLimits.pi fun i ↦ directedUltrafilterLimits_iff.mpr
    ⟨inferInstance, keimelLawsonSpace_of_compactlyGenerated_sq (X := A i)⟩).coherentSpace

/-- The cofinite reals satisfy the diagonal hypothesis despite failure of first
countability. Their semiregularity fails, as does directedness for an
ultrafilter containing its limit set. -/
theorem CofiniteReal.simultaneous_limits :
    let Y := _root_.CofiniteTopology ℝ
    T1Space Y ∧ CoherentSpace Y ∧ WSpace Y ∧ FrechetUrysohnSpace ((Y × Y) × Y) ∧
      ¬ FirstCountableTopology Y ∧ ¬ SemiregularSpace Y ∧
      ∃ f : Ultrafilter Y, {x | ClusterPt x f.toFilter} = univ ∧
        ¬ DirectedOn SpecLE {x | ClusterPt x f.toFilter} := by
  let Y := _root_.CofiniteTopology ℝ
  have : HasCofiniteTopology Y := HasCofiniteTopology.canonical
  have hw : WSpace Y := WSpace.cofinite
  have hc : CoherentSpace Y := coherentSpace_of_noetherianSpace
  refine ⟨inferInstance, hc, hw, WSpace.frechet_cube, not_firstCountableTopology, ?_, ?_⟩
  · intro hs
    have : R1Space Y := r1Space_of_semiregular_coherent_wSpace
    exact not_t2Space inferInstance
  obtain ⟨f, hf⟩ := Filter.exists_ultrafilter_le (cofinite : Filter Y)
  have he : {x | ClusterPt x f.toFilter} = univ := by
    refine eq_univ_of_forall fun x ↦ Ultrafilter.clusterPt_iff.mpr (hf.trans ?_)
    intro U hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact mem_cofinite.mpr (((HasCofiniteTopology.out V).mp ho ⟨x, hx⟩).subset
      (compl_subset_compl.mpr hv))
  refine ⟨f, he, ?_⟩
  rw [he]
  intro hd
  obtain ⟨x, y, hxy⟩ := exists_pair_ne Y
  obtain ⟨z, _, hx, hy⟩ := hd x trivial y trivial
  rw [SpecLE, isClosed_singleton.closure_eq, mem_singleton_iff] at hx hy
  exact hxy (hx.trans hy.symm)

end TopologyByExample
