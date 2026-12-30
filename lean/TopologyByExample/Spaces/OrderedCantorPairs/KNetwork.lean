/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrderedCantorPairs.CompactBase
public import TopologyByExample.Theorems.KNetworkCompactOpenTraces
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.ZeroDimensionalUnions
public import TopologyByExample.Theorems.HomeomorphInvariance

/-!
# A compact open obstruction to σ-locally finite k-networks

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrderedCantorPairs.Extension

noncomputable section

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]

/-- The compact open patches have traces with two prescribed omissions.
A σ-locally finite k-network allows only countably many such traces. -/
theorem countable_of_knetwork [T1Space X] [SigmaLocallyFiniteKNetwork (Extension X)] :
    Countable X := by
  cases subsingleton_or_nontrivial X
  · infer_instance
  let T := Set.preimage (@base X) '' {U : Set (Extension X) | IsCompact U ∧ IsOpen U}
  have hc : T.Countable := CompactOpenTraces.countable embedding.continuous
  let S := {U ∈ T | Uᶜ.Finite}
  have hs : S.Countable := hc.mono (fun _ h ↦ h.1)
  have he : (⋃ U ∈ S, Uᶜ) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨y, hy⟩ := exists_ne x
    let e : Edge X := ⟨x, y, hy.symm⟩
    refine mem_biUnion (s := S) (x := ({x, y} : Set X)ᶜ) ?_ ?_
    · exact ⟨⟨patch e, ⟨patch_compact e, patch_open e⟩, base_preimage_patch e⟩,
        by simp⟩
    · simp
  exact countable_univ_iff.mp (he ▸ (hs.biUnion (fun _ h ↦ h.2.countable)))

omit [CompactSpace X] [TopologicalSpace X] in
/-- The diagonal codes the old points and the ordered off-diagonal
pairs code the new ones. -/
theorem encode : Nonempty (Extension X ↪ X × X) := by
  let f : Extension X → X × X
    | base x => (x, x)
    | tip e => (e.left, e.right)
  have hf : Function.Injective f := by
    rintro (x | ⟨a, b, hab⟩) (y | ⟨c, d, hcd⟩) h <;>
      simp only [f, Prod.mk.injEq] at h <;> obtain ⟨rfl, h⟩ := h
    · rfl
    · exact (hcd h).elim
    · exact (hab h.symm).elim
    · subst d
      rfl
  exact ⟨⟨f, hf⟩⟩

omit [CompactSpace X] [TopologicalSpace X] in
theorem countable [Countable X] : Countable (Extension X) := by
  obtain ⟨f⟩ := encode (X := X)
  exact f.injective.countable

open Cardinal

omit [CompactSpace X] [TopologicalSpace X] in
theorem cardinality [Infinite X] : #(Extension X) = #X := by
  obtain ⟨f⟩ := encode (X := X)
  refine le_antisymm ((mk_le_of_injective f.injective).trans ?_) (mk_le_of_injective base_injective)
  rw [mk_prod, lift_id, mul_eq_self (aleph0_le_mk X)]

omit [CompactSpace X] in
/-- The open old part and the closed discrete set of tips suffice. -/
theorem countable_dimension [ZeroDimensionalSpace X] :
    CountableDimensionalSpace (Extension X) := by
  have : DiscreteTopology (range (@tip X)) :=
    isDiscrete_iff_discreteTopology.mp discrete_tips
  refine PolishSpaces.countableDimensionalSpace_of_union (range base) (fun _ ↦ range tip) ?_
    ((Homeomorph.zeroDimensionalSpace_iff embedding.isEmbedding.toHomeomorph).mp
      inferInstance) fun _ ↦ inferInstance
  rw [iUnion_const]
  refine eq_univ_of_forall ?_
  rintro (x | e)
  · exact Or.inl (mem_range_self x)
  · exact Or.inr (mem_range_self e)

theorem second_of_countable [T2Space X] [ZeroDimensionalSpace X] [Countable X] :
    SecondCountableTopology (Extension X) := by
  have := countable (X := X)
  choose U ho hx hk ht using fun x : Extension X ↦ compact_open_charts x
  have hs (i : Extension X) : SecondCountableTopology (U i) := by
    have := ht i
    have := isCompact_iff_compactSpace.mp (hk i)
    exact secondCountableTopology_of_countable_of_locallyCompact_of_t2
  exact secondCountableTopology_of_countable_cover ho
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, hx x⟩)

theorem knetwork_iff [T2Space X] [ZeroDimensionalSpace X] :
    SigmaLocallyFiniteKNetwork (Extension X) ↔ Countable X := by
  refine ⟨fun _ ↦ countable_of_knetwork, fun _ ↦ ?_⟩
  have := second_of_countable (X := X)
  have := CountableKNetwork.of_secondCountable (X := Extension X)
  exact SigmaLocallyFiniteKNetwork.of_countable

end

end TopologyByExample.OrderedCantorPairs.Extension
