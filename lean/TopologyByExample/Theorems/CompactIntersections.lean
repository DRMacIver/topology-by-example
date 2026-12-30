/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPairs
public import TopologyByExample.Theorems.PfaSequenceBounds
public import TopologyByExample.Theorems.PseudoRelative

/-!
# Coherence in subparacompact spaces with unique sequential limits

The diagonal argument reduces the problem to sequential compactness of
compact subsets. Pseudoradiality gives convergent subsequences directly.
In bounded dimension we can instead use the proper forcing axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter Cardinal

universe u

namespace TopologyByExample.CompactGDelta

open SetTheory PfaPseudoradial

variable {X : Type u} [TopologicalSpace X]

variable [UniqueSequentialLimitsSpace X]

/-- A countably compact subset is sequentially compact in a pseudoradial
space with unique sequential limits. -/
theorem seqCompact_of_pseudoradial [RadialMore.Pseudo X] {A : Set X}
    (ha : IsCountablyCompact A) : IsSeqCompact A := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  intro u hu
  obtain ⟨x, _, hx⟩ := ha.seq_clusterPt u (Eventually.of_forall hu)
  obtain ⟨y, _, φ, hφ, ht⟩ := RadialMore.Pseudo.subsequence_in_open isOpen_univ
    (mem_univ x) hx
  refine ⟨y, ?_, φ, hφ, ht⟩
  obtain ⟨z, hz, hc⟩ := ha.seq_clusterPt (u ∘ φ) (Eventually.of_forall fun _ ↦ hu _)
  by_contra hny
  have hz' : z ∈ ({y} : Set X)ᶜ := fun h ↦ hny (mem_singleton_iff.mp h ▸ hz)
  obtain ⟨v, hv, ψ, hψ, hv'⟩ := RadialMore.Pseudo.subsequence_in_open
    isClosed_singleton.isOpen_compl hz' hc
  exact hv (UniqueSequentialLimitsSpace.eq_of_tendsto hv' (ht.comp hψ.tendsto_atTop))

variable [SubparacompactSpace X]

/-- A subparacompact pseudoradial space with unique sequential limits is coherent. -/
theorem coherent_of_pseudoradial [RadialMore.Pseudo X] : CoherentSpace X :=
  coherent_of_subparacompact fun _ hk ↦ seqCompact_of_pseudoradial hk.isCountablyCompact

variable [CountablyTightSpace X]

/-- Under PFA and the continuum bound, countable dimension gives coherence. -/
theorem coherent_dimensional [CountableDimensionalSpace X]
    (hPFA : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) : CoherentSpace X :=
  coherent_of_subparacompact (compact_subsequence_dimensional hPFA hc)

/-- Under PFA and the continuum bound, finite dimension gives coherence. -/
theorem coherent_finite [FiniteDimensionalSpace X]
    (hPFA : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) : CoherentSpace X := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  exact coherent_of_subparacompact (compact_subsequence_finite hPFA hc)

end TopologyByExample.CompactGDelta
