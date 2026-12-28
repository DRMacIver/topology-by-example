/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Spaces.NiemytzkiOver
public import TopologyByExample.OpenProblems.Resolved.CorsonSouslinQ.Answers
import TopologyByExample.OpenProblems.Resolved.StrongQSets
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Q-sets of real numbers and Q-sets in Cantor space

A separable metrizable space all of whose subsets are `G_δ` sets has size less than the
continuum, so it is zero-dimensional and embeds in Cantor space. Hence the hypothesis of
`exists_corsonCompactum` can be stated with a `Q`-set in the real line, or with any uncountable
separable metrizable `Q`-set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver. The proof of `exists_isEmbedding` is adapted from `StrongQSets.real_code`,
written by Codex (OpenAI's GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Cardinal Set Topology TopologicalSpace

namespace TopologyByExample.CorsonSouslinQ

open OpenProblems OpenProblems.FrontierMined SuslinLine

/-- A second countable regular `T₀` space of size less than the continuum embeds in Cantor
space. -/
private theorem exists_isEmbedding {X : Type} [TopologicalSpace X] [SecondCountableTopology X]
    [T35Space X] [Nonempty X] (h : #X < 𝔠) : ∃ f : X → ℕ → Bool, IsEmbedding f := by
  have hb : IsTopologicalBasis {s : Set X | IsClopen s} :=
    zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
      (CompletelyRegularSpace.zeroDimensionalSpace_of_cardinalMk_lt_continuum h)
  obtain ⟨B, hB, hc, ht⟩ := hb.exists_countable
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨U, hu, _⟩ := ht.exists_subset_of_mem_open (mem_univ x) isOpen_univ
  obtain ⟨V, rfl⟩ := hc.exists_eq_range ⟨U, hu⟩
  let f (p : X) (n : ℕ) := (V n).boolIndicator p
  have hf : Continuous f := continuous_pi fun n ↦
    (continuous_boolIndicator_iff_isClopen _).mpr (hB (mem_range_self n))
  have hi : IsInducing f := by
    refine isInducing_iff_nhds.2 fun p ↦ (hf.tendsto p).le_comap.antisymm ?_
    intro W hW
    obtain ⟨_, ⟨n, rfl⟩, hp, hsub⟩ := ht.mem_nhds_iff.1 hW
    refine ⟨{z | z n = true}, ((isOpen_discrete ({true} : Set Bool)).preimage
      (continuous_apply (A := fun _ : ℕ ↦ Bool) n)).mem_nhds
        (((V n).mem_iff_boolIndicator p).1 hp), fun q hq ↦ hsub ?_⟩
    exact ((V n).mem_iff_boolIndicator q).2 hq
  exact ⟨f, hi.isEmbedding⟩

/-- Every uncountable separable metrizable `Q`-set is homeomorphic to a `Q`-set in Cantor
space. -/
theorem exists_isQSubset_of_isQSet {X : Type} [TopologicalSpace X] (h : IsQSet X) :
    ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q := by
  have hcard := Resolved.StrongQSets.small h
  obtain ⟨hunc, _, _, hg⟩ := h
  let _ := metrizableSpaceMetric X
  have : SecondCountableTopology X := UniformSpace.secondCountable_of_separable X
  have : Nonempty X := not_isEmpty_iff.1 fun _ ↦ hunc inferInstance
  obtain ⟨f, hf⟩ := exists_isEmbedding hcard
  refine ⟨range f, fun hc ↦ hunc ?_, fun S hS ↦ ?_⟩
  · exact countable_univ_iff.1 (countable_of_injective_of_countable_image hf.injective.injOn
      (image_univ ▸ hc))
  · obtain ⟨U, hU, he⟩ := (hg (f ⁻¹' S)ᶜ).eq_iInter_nat
    choose V hV hVU using fun n ↦ hf.isOpen_iff.1 (hU n)
    refine ⟨fun n ↦ (V n)ᶜ, fun n ↦ (hV n).isClosed_compl, ?_⟩
    ext z
    constructor
    · intro hz
      obtain ⟨x, rfl⟩ := hS hz
      have hx : x ∉ ⋂ n, U n := he ▸ not_not.2 hz
      obtain ⟨n, hn⟩ := not_forall.1 (mem_iInter.not.1 hx)
      exact mem_iUnion.2 ⟨n, fun hv ↦ hn (hVU n ▸ hv), mem_range_self x⟩
    · intro hz
      obtain ⟨n, hn, x, rfl⟩ := mem_iUnion.1 hz
      by_contra hx
      have hx' : x ∈ ⋂ n, U n := he ▸ (show x ∈ (f ⁻¹' S)ᶜ from hx)
      have hxn := mem_iInter.1 hx' n
      rw [← hVU n] at hxn
      exact hn hxn

/-- An uncountable set of real numbers which is a `Q`-set gives an uncountable `Q`-set in Cantor
space. -/
theorem exists_isQSubset_of_isRealQSet {A : Set ℝ} (hA : ¬ A.Countable) (hq : IsRealQSet A) :
    ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q := by
  refine exists_isQSubset_of_isQSet (X := A)
    ⟨fun h ↦ hA (countable_coe_iff.1 h), inferInstance, inferInstance, fun S ↦ ?_⟩
  obtain ⟨F, hF, he⟩ := hq (Subtype.val '' Sᶜ) (Subtype.coe_image_subset _ _)
  have hS : S = ⋂ n, (Subtype.val ⁻¹' F n : Set A)ᶜ := by
    rw [← compl_iUnion, eq_compl_comm, eq_comm]
    ext x
    have h := Set.ext_iff.1 he x.val
    simpa [Subtype.val_injective.mem_set_image] using h
  rw [hS]
  exact IsGδ.iInter_of_isOpen fun n ↦ ((hF n).preimage continuous_subtypeVal).isOpen_compl

/-- If there are a Souslin tree and an uncountable `Q`-set of real numbers, then there is a
completely normal Corson compactum which is not hereditarily paracompact. -/
theorem exists_corsonCompactum_of_isRealQSet (hT : ExistsBinarySouslinTree)
    (hQ : ∃ A : Set ℝ, ¬ A.Countable ∧ IsRealQSet A) : ChFrontier24NotHparAndT5AndCorson :=
  have ⟨_, hA, hq⟩ := hQ
  exists_corsonCompactum hT (exists_isQSubset_of_isRealQSet hA hq)

assert_standard_axioms exists_corsonCompactum_of_isRealQSet

end TopologyByExample.CorsonSouslinQ
