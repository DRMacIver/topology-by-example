/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecLocalNetwork
public import TopologyByExample.Theorems.DiscreteCoversSize
public import TopologyByExample.Theorems.DimensionSmallClasses
import TopologyByExample.Theorems.SparseTwin083
import TopologyByExample.Theorems.LocalCountabilityMaps

/-!
# Locally countable nodec spaces

A maximal family of pairwise disjoint countable open sets has dense union.
The complement is discrete and the union splits into countably many
discrete sets. The same argument in the Kolmogorov quotient applies to
local countable k-networks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X]

/-- Every locally countable nodec space is σ-discrete. -/
theorem sigmaDiscrete_of_locallyCountable [hl : LocallyCountableSpace X]
    (h : NodecSpace X) : SigmaDiscreteSpace X := by
  obtain ⟨M, hm, hd, hmax⟩ := exists_maximal_disjoint_subfamily
    {V : Set X | IsOpen V ∧ V.Countable}
  have he : Dense (⋃₀ M) := by
    refine dense_iff_inter_open.mpr fun U hu ⟨x, hx⟩ ↦ ?_
    obtain ⟨S, hs, hc⟩ := hl.out x
    obtain ⟨V, hv, ho, hxv⟩ := mem_nhds_iff.mp (Filter.inter_mem (hu.mem_nhds hx) hs)
    by_contra hn
    have hmem : V ∈ M := hmax V ⟨ho, hc.mono (hv.trans inter_subset_right)⟩
      fun W hw ↦ disjoint_left.mpr fun y hy hyw ↦
        hn ⟨y, (hv hy).1, mem_sUnion_of_mem hyw hw⟩
    exact hn ⟨x, hx, mem_sUnion_of_mem hxv hmem⟩
  have ho : IsOpen (⋃₀ M) := isOpen_sUnion fun _ h ↦ (hm h).1
  have encode (P : M) : ∃ f : P.val → ℕ, Function.Injective f := by
    have := (hm P.property).2.to_subtype
    exact Countable.exists_injective_nat _
  choose f hf using encode
  let A : ℕ → Set X
    | 0 => (⋃₀ M)ᶜ
    | n + 1 => {x | ∃ P : M, ∃ hx : x ∈ P.val, f P ⟨x, hx⟩ = n}
  refine ⟨A, eq_univ_iff_forall.mpr fun x ↦ mem_iUnion.mpr ?_, ?_⟩
  · by_cases hx : x ∈ ⋃₀ M
    · obtain ⟨P, hP, hxP⟩ := hx
      exact ⟨f ⟨P, hP⟩ ⟨x, hxP⟩ + 1, ⟨P, hP⟩, hxP, rfl⟩
    exact ⟨0, hx⟩
  rintro (_ | n)
  · exact iff_discrete.mp h _ (isClosed_compl_and_isNowhereDense_compl.mpr ⟨ho, he⟩).2
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
  obtain ⟨P, hxP, he⟩ := hx
  refine ⟨P.val, (hm P.property).1, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨hxP, P, hxP, he⟩)⟩
  rintro y ⟨hyP, Q, hyQ, he'⟩
  have hpq : P = Q := Subtype.ext (by_contra fun hn ↦
    disjoint_left.mp (hd P.property Q.property hn) hyP hyQ)
  subst Q
  exact congrArg Subtype.val (hf P (he'.trans he.symm))

/-- A nodec space locally admitting countable k-networks is countable-dimensional. -/
theorem countableDimensional_of_locallyCountableKNetwork [LocallyCountableKNetwork X]
    (h : NodecSpace X) : CountableDimensionalSpace X := by
  have : LocallyCountableKNetwork (SeparationQuotient X) :=
    LocallyCountableKNetwork.of_embedding KolmogorovQuotient.isEmbedding_mkSection
  have := h.kolmogorov.locallyCountable_of_kNetwork
  have := h.kolmogorov.sigmaDiscrete_of_locallyCountable
  exact KolmogorovQuotient.countableDimensional_iff.mp SigmaDiscreteSpace.countableDimensional

end TopologyByExample.NodecSpace
