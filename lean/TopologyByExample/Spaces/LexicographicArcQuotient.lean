/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LexicographicCubeAlmostP
public import TopologyByExample.Theorems.CantorCopies
import TopologyByExample.Theorems.ClosedEquivalence
import TopologyByExample.Theorems.TightAlmostP
import TopologyByExample.Theorems.ScatteredDyadic
import TopologyByExample.Theorems.SparseTwin007

/-!
# A sequentially compact connected almost P-space with an arc

A map of the connected lexicographic cube onto the interval is still
onto on a separable closed subset. Identifying its fibres on this
subset gives the desired quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.LexicographicArcQuotient

/-- The connected jump quotient of the lexicographic binary cube. -/
abbrev X := ConnectedLexicographicCubeKappa.Space

attribute [local instance] ConnectedLexicographicCubeKappa.compactSpace
  ConnectedLexicographicCubeKappa.preconnectedSpace ConnectedLexicographicCubeKappa.nontrivial

private theorem no_isolated (x : X) : ¬IsOpen ({x} : Set X) := by
  intro ho
  obtain ⟨y, hy⟩ := exists_ne x
  have hc : IsClopen ({x} : Set X) := ⟨isClosed_singleton, ho⟩
  exact hy ((hc.eq_univ (singleton_nonempty _)).symm.subset (mem_univ y))

/-- The connected lexicographic cube maps continuously onto the interval. -/
theorem exists_map : ∃ f : X → unitInterval, Continuous f ∧ Surjective f := by
  apply exists_surjective_unitInterval_of_not_scattered
  intro h
  obtain ⟨x, _, U, hu, hs⟩ :=
    scatteredSpace_iff_exists_isolated.mp h (univ : Set X) univ_nonempty
  apply no_isolated x
  apply isOpen_iff_mem_nhds.mpr
  rintro _ rfl
  exact Filter.mem_of_superset hu fun y hy ↦ hs ⟨hy, mem_univ y⟩

/-- Fix a continuous surjection onto the interval. -/
def f := exists_map.choose

theorem continuous_f : Continuous f := exists_map.choose_spec.1

/-- A lift of a dense sequence in the interval. -/
def liftSeq (n : ℕ) : X := (exists_map.choose_spec.2 (denseSeq unitInterval n)).choose

/-- The closed set on which to identify the fibres. -/
def F := closure (range liftSeq)

private theorem closed_F : IsClosed F := isClosed_closure

private theorem dense_complement : Dense Fᶜ := by
  intro x
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  by_contra hn
  have hs : U ⊆ F := fun y hy ↦ by_contra fun h ↦ hn ⟨y, hy, h⟩
  exact no_isolated x (ConnectedLexicographicCubeKappa.almostP.isolated_of_closure_countable
    hu.isGδ (countable_range liftSeq) hs hx)

private theorem restrict_quotient : IsQuotientMap (f ∘ (Subtype.val : F → X)) := by
  have : CompactSpace F := isCompact_iff_compactSpace.mp closed_F.isCompact
  have hc : Continuous (f ∘ (Subtype.val : F → X)) := continuous_f.comp continuous_subtypeVal
  apply IsQuotientMap.of_surjective_continuous _ hc
  intro t
  apply closure_minimal _ (isCompact_range hc).isClosed (denseRange_denseSeq unitInterval t)
  rintro _ ⟨n, rfl⟩
  exact ⟨⟨liftSeq n, subset_closure (mem_range_self n)⟩,
    (exists_map.choose_spec.2 (denseSeq unitInterval n)).choose_spec⟩

/-- Identify only points of the closed set with identical images. -/
def fibres : Setoid X where
  r x y := x = y ∨ x ∈ F ∧ y ∈ F ∧ f x = f y
  iseqv := {
    refl := fun _ ↦ Or.inl rfl
    symm := fun h ↦ h.elim (fun e ↦ .inl e.symm)
      (fun hh ↦ .inr ⟨hh.2.1, hh.1, hh.2.2.symm⟩)
    trans := by
      rintro x y z h h'
      rcases h with rfl | ⟨hx, hy, he⟩
      · exact h'
      rcases h' with rfl | ⟨_, hz, he'⟩
      · exact .inr ⟨hx, hy, he⟩
      exact .inr ⟨hx, hz, he.trans he'⟩ }

/-- The quotient with the quotient topology. -/
abbrev Space := Quotient fibres

/-- The natural projection. -/
def proj : X → Space := Quotient.mk fibres

/-- The quotient is compact. -/
theorem compact : CompactSpace Space := inferInstance

instance : T2Space Space := by
  apply t2Space_of_closed_relation fibres
  exact isClosed_diagonal.union ((closed_F.preimage continuous_fst).inter
    ((closed_F.preimage continuous_snd).inter (isClosed_eq
      (continuous_f.comp continuous_fst) (continuous_f.comp continuous_snd))))

/-- The quotient is connected. -/
theorem connected : PreconnectedSpace Space := by
  have hs : Surjective proj := fun x ↦ Quotient.exists_rep x
  have hi : IsPreconnected (proj '' univ) :=
    isPreconnected_univ.image proj continuous_quotient_mk'.continuousOn
  rw [image_univ, hs.range_eq] at hi
  exact ⟨hi⟩

/-- Sequential compactness of the compact ordered cube passes to this quotient. -/
theorem seqCompact : SeqCompactSpace Space := by
  have : SeqCompactSpace X :=
    seqCompactSpace_of_exists_linearOrder ConnectedLexicographicCubeKappa.linearlyOrderable
  have hs : Surjective proj := fun x ↦ Quotient.exists_rep x
  have hc : Continuous proj := continuous_quotient_mk'
  have hi : IsSeqCompact (proj '' univ) := isSeqCompact_univ.image hc.seqContinuous
  rw [image_univ, hs.range_eq] at hi
  exact ⟨hi⟩

/-- The image of the closed set is an embedded arc. -/
theorem arc : ∃ j : unitInterval → Space, IsEmbedding j := by
  choose pick hp using restrict_quotient.surjective
  let j := proj ∘ Subtype.val ∘ pick
  have he : j ∘ (f ∘ (Subtype.val : F → X)) = proj ∘ (Subtype.val : F → X) :=
    funext fun a ↦ Quotient.sound (.inr ⟨(pick _).property, a.property, hp _⟩)
  have hj : Continuous j := by
    rw [restrict_quotient.continuous_iff, he]
    exact continuous_quotient_mk'.comp continuous_subtypeVal
  refine ⟨j, (hj.isClosedEmbedding ?_).isEmbedding⟩
  intro a b h
  have hrel : fibres (pick a).val (pick b).val := Quotient.exact h
  have hh : (f ∘ Subtype.val) (pick a) = (f ∘ Subtype.val) (pick b) :=
    hrel.elim (congrArg f) fun e ↦ e.2.2
  exact (hp a).symm.trans (hh.trans (hp b))

instance : Nontrivial Space := by
  obtain ⟨j, hj⟩ := arc
  exact hj.injective.nontrivial

/-- The arc contains a Cantor set. -/
theorem cantor : ContainsCantorSet Space := by
  obtain ⟨j, hj⟩ := arc
  refine (ContainsCantorSet.of_compact_metrizable (X := unitInterval) ?_).embedding hj
  intro h
  exact Cardinal.aleph0_lt_continuum.not_ge (Cardinal.mk_unitInterval ▸
    Cardinal.mk_le_aleph0_iff.mpr h)

/-- A nonempty Gδ lifts to a set with nonempty interior off the identified fibres. -/
theorem almostP : AlmostPSpace Space := by
  rintro A hg ⟨z, hz⟩
  obtain ⟨x, rfl⟩ := Quotient.exists_rep z
  have hq : IsQuotientMap proj := isQuotientMap_quotient_mk'
  have hn := ConnectedLexicographicCubeKappa.almostP _ (hg.preimage hq.continuous) ⟨x, hz⟩
  let U := interior (proj ⁻¹' A) ∩ Fᶜ
  have ho : IsOpen U := isOpen_interior.inter closed_F.isOpen_compl
  have hm : U.Nonempty := dense_complement.inter_open_nonempty _ isOpen_interior hn
  have he : proj ⁻¹' (proj '' U) = U := by
    apply Subset.antisymm _ (subset_preimage_image _ _)
    rintro y ⟨w, hw, e⟩
    rcases Quotient.exact e with rfl | h
    · exact hw
    exact (hw.2 h.1).elim
  have hop : IsOpen (proj '' U) := hq.isOpen_preimage.mp (he.symm ▸ ho)
  exact (hm.image proj).mono (interior_maximal
    (image_subset_iff.mpr (inter_subset_left.trans interior_subset)) hop)

end TopologyByExample.LexicographicArcQuotient
