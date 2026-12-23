/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactSequenceClosure
public import TopologyByExample.Theorems.QSetExtent

/-!
# Countable tightness of separable completely normal compacta

Every separable completely normal compact Hausdorff space is countably tight if and only if no
increasing `ω₁`-tower `A` has a completely normal space `γ(A)`. The forward construction, from a
compactum which is not countably tight to a tower, is that of Nyikos, Soukup and Veličković, in
`Theorems/CompactHausdorffBatch13NSVOCA.lean` (written by Gemini). Conversely, the one-point
compactification of a completely normal `γ(A)` is a counterexample.

In a completely normal `γ(A)` the points of successor index are closed and discrete in an open
separable subspace, so they give an uncountable `Q`-set of reals. Hence tightness holds when there
is no such `Q`-set. It also holds under the open coloring axiom for sets of size `ℵ₁`; this is
`CompactHausdorff.tight_of_restricted_coloring`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set TopologicalSpace Topology
open scoped OnePoint

namespace TopologyByExample

open CompactHausdorff OrdinalCombinatorics GammaNSpace

/-- Every separable completely normal compact Hausdorff space is countably tight. -/
@[expose] def SeparableCompletelyNormalTightness : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [CompactSpace X] [T2Space X] [SeparableSpace X]
    [CompletelyNormalSpace X], CountablyTightSpace X

variable {A : OmegaOne → Set ℕ}

/-- A completely normal `γ(A)` gives an uncountable `Q`-set of reals, coding the points of
successor index. -/
theorem exists_uncountable_isQSubset_of_completelyNormalSpace_gammaN
    (hA : IsIncreasingOmega1Tower A) [CompletelyNormalSpace (GammaN A)] :
    ∃ Q : Set (ℕ → Bool), ¬Q.Countable ∧ IsQSubset Q := by
  have : T2Space (GammaN A) := t2Space hA
  have : FirstCountableTopology (GammaN A) := firstCountableTopology hA
  let N : Set (GammaN A) := range nat
  let S : Set (GammaN A) := range fun α : OmegaOne ↦ idx (Order.succ α)
  have hN : IsOpen N := by
    simpa only [image_univ] using isOpen_image_nat hA univ
  have hNS (α : OmegaOne) : basic A α (Order.succ α) ∅ ⊆ N ∪ {idx (Order.succ α)} := by
    intro x hx
    cases x with
    | nat n => exact Or.inl ⟨n, rfl⟩
    | idx β =>
      rw [idx_mem_basic, WithBot.coe_lt_coe] at hx
      exact Or.inr (congrArg idx (hx.2.antisymm (Order.succ_le_of_lt hx.1)))
  have hmem (α : OmegaOne) : idx (Order.succ α) ∈ basic A α (Order.succ α) ∅ :=
    idx_mem_basic.mpr ⟨WithBot.coe_lt_coe.mpr (Order.lt_succ α), le_rfl⟩
  let U : Set (GammaN A) := N ∪ S
  have hU : IsOpen U := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    rcases hx with hx | ⟨α, rfl⟩
    · exact mem_of_superset (hN.mem_nhds hx) subset_union_left
    · refine mem_of_superset ((isOpen_basic hA α _ ∅).mem_nhds (hmem α)) ((hNS α).trans ?_)
      exact union_subset_union_right _ (singleton_subset_iff.mpr ⟨α, rfl⟩)
  have : SeparableSpace (GammaN A) := ⟨N, countable_range _, dense_range_nat hA⟩
  have : SeparableSpace U := hU.isOpenEmbedding_subtypeVal.separableSpace
  let D : Set U := Subtype.val ⁻¹' S
  have hD : IsClosed D := by
    have he : D = (Subtype.val ⁻¹' N)ᶜ := by
      ext x
      constructor
      · rintro ⟨α, ha⟩ ⟨n, hn⟩
        exact nat_ne_idx n _ (hn.trans ha.symm)
      · exact fun hx ↦ x.property.resolve_left hx
    rw [he]
    exact (hN.preimage continuous_subtypeVal).isClosed_compl
  have hd : IsDiscrete D := by
    rw [isDiscrete_iff_discreteTopology, discreteTopology_subtype_iff']
    rintro y ⟨α, hα⟩
    refine ⟨Subtype.val ⁻¹' basic A α (Order.succ α) ∅,
      (isOpen_basic hA _ _ _).preimage continuous_subtypeVal, ?_⟩
    ext z
    constructor
    · rintro ⟨hz, β, hβ⟩
      rcases hNS α hz with ⟨n, hn⟩ | hz
      · exact (nat_ne_idx n _ (hn.trans hβ.symm)).elim
      · exact Subtype.ext (Eq.trans hz hα)
    · rintro rfl
      exact ⟨by rw [mem_preimage, ← hα]; exact hmem α, α, hα⟩
  obtain ⟨Q, hcard, hQ⟩ := exists_isQSubset_of_closed_discrete hD hd
  refine ⟨Q, fun hc ↦ ?_, hQ⟩
  have hDc : D.Countable := by
    rw [← le_aleph0_iff_set_countable, ← hcard]
    exact le_aleph0_iff_set_countable.mpr hc
  let f (α : OmegaOne) : U := ⟨idx (Order.succ α), Or.inr ⟨α, rfl⟩⟩
  have hf : Function.Injective f := fun α β h ↦
    Order.succ_injective (idx_injective (congrArg Subtype.val h))
  exact not_countable_univ ((hDc.preimage hf).mono fun α _ ↦ show f α ∈ D from ⟨α, rfl⟩)

/-- The one-point compactification of a completely normal `γ(A)` is a separable completely normal
compact Hausdorff space which is not countably tight. -/
theorem onePoint_gammaN_not_tight (hA : IsIncreasingOmega1Tower A)
    [CompletelyNormalSpace (GammaN A)] :
    CompactSpace (OnePoint (GammaN A)) ∧ T2Space (OnePoint (GammaN A)) ∧
      SeparableSpace (OnePoint (GammaN A)) ∧ CompletelyNormalSpace (OnePoint (GammaN A)) ∧
      ¬CountablyTightSpace (OnePoint (GammaN A)) := by
  have : T2Space (GammaN A) := t2Space hA
  have : LocallyCompactSpace (GammaN A) := locallyCompactSpace hA
  have : SeparableSpace (GammaN A) := ⟨range nat, countable_range _, dense_range_nat hA⟩
  -- A neighbourhood of `∞` contains all points of large index.
  have hlarge {U : Set (OnePoint (GammaN A))} (hU : U ∈ 𝓝 ∞) :
      ∃ α : OmegaOne, ((idx α : GammaN A) : OnePoint (GammaN A)) ∈ U := by
    obtain ⟨K, ⟨_, hK⟩, hKU⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp hU
    obtain ⟨α, F, hKF⟩ := exists_compact_bound hA hK
    refine ⟨Order.succ α, hKU (Or.inl ⟨_, fun hmem ↦ ?_, rfl⟩)⟩
    rcases hKF hmem with h | ⟨n, _, hn⟩
    · exact (Order.lt_succ α).not_ge (idx_mem_basic.mp h).2
    · exact nat_ne_idx n _ hn
  have hinf : (∞ : OnePoint (GammaN A)) ∈ closure (range ((↑) : GammaN A → _)) :=
    mem_closure_iff_nhds.mpr fun U hU ↦ (hlarge hU).elim fun α hα ↦ ⟨_, hα, _, rfl⟩
  have hdense : DenseRange ((↑) : GammaN A → OnePoint (GammaN A)) := fun x ↦ by
    cases x with
    | infty => exact hinf
    | coe x => exact subset_closure ⟨x, rfl⟩
  refine ⟨inferInstance, inferInstance, hdense.separableSpace OnePoint.continuous_coe,
    MrowkaQSetConstruction.completelyNormalSpace_onePoint_of_locallyCompact_t2, fun ht ↦ ?_⟩
  let S : Set (OnePoint (GammaN A)) := range fun α : OmegaOne ↦ ((idx α : GammaN A) : OnePoint _)
  obtain ⟨C, hCS, hC, hcl⟩ := ht.out S ∞ <|
    mem_closure_iff_nhds.mpr fun U hU ↦ (hlarge hU).elim fun α hα ↦ ⟨_, hα, α, rfl⟩
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable
    (hC.preimage (OnePoint.coe_injective.comp (idx_injective (A := A))))
  have hK : IsCompact (downSet A β) := isCompact_downSet hA β
  obtain ⟨z, hz, hzC⟩ := mem_closure_iff_nhds.mp hcl _
    (OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hK.isClosed, hK⟩)
  obtain ⟨α, rfl⟩ := hCS hzC
  rcases hz with ⟨y, hy, he⟩ | he
  · obtain rfl := OnePoint.coe_injective he
    exact hy (idx_mem_basic.mpr ⟨WithBot.bot_lt_coe α, hβ hzC⟩)
  · exact OnePoint.coe_ne_infty _ he

/-- Tightness fails for some separable completely normal compactum if and only if some `γ(A)` is
completely normal. -/
theorem not_separableCompletelyNormalTightness_iff :
    ¬SeparableCompletelyNormalTightness ↔
      ∃ A : OmegaOne → Set ℕ, IsIncreasingOmega1Tower A ∧ CompletelyNormalSpace (GammaN A) := by
  constructor
  · intro h
    simp only [SeparableCompletelyNormalTightness, not_forall] at h
    obtain ⟨X, _, _, _, _, _, hX⟩ := h
    obtain ⟨Y, _, _, _, _, _, e, D, he, hc, hd, hj⟩ :=
      exists_compact_t2_separable_completelyNormal_with_onePointOmegaOne_of_not_countablyTight hX
    exact exists_completelyNormal_gammaN_of_compact_t2_separable_with_onePointOmegaOne he hc hd hj
  · rintro ⟨A, hA, _⟩ h
    obtain ⟨_, _, _, _, hn⟩ := onePoint_gammaN_not_tight hA
    exact hn (h _)

/-- If no uncountable set of reals is a `Q`-set, then every separable completely normal compact
Hausdorff space is countably tight. -/
theorem separableCompletelyNormalTightness_of_no_qSet
    (h : ¬∃ Q : Set (ℕ → Bool), ¬Q.Countable ∧ IsQSubset Q) :
    SeparableCompletelyNormalTightness := by
  by_contra hn
  obtain ⟨A, hA, _⟩ := not_separableCompletelyNormalTightness_iff.mp hn
  exact h (exists_uncountable_isQSubset_of_completelyNormalSpace_gammaN hA)

/-- The open coloring axiom for sets of size `ℵ₁` implies that every separable completely normal
compact Hausdorff space is countably tight. -/
theorem separableCompletelyNormalTightness_of_ocaAlephOne (h : SetTheory.OCAAleph1) :
    SeparableCompletelyNormalTightness :=
  fun _ ↦ tight_of_restricted_coloring h

end TopologyByExample
