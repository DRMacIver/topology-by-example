/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Theorems.VolterraSpaces
public import TopologyByExample.Theorems.Pracompactness
import TopologyByExample.Spaces.SequenceSelectionExamples
import TopologyByExample.Theorems.ClosedEquivalence
import TopologyByExample.Theorems.CompactHausdorffExamples
import TopologyByExample.Theorems.SequentialFSpaces
import TopologyByExample.Theorems.SelectionRegularClosed

/-!
# A connected compact almost P-space containing a Cantor set

Replace a closed copy of βℕ in the half-line remainder by its continuous
image βℕ × 2^ℕ. The copy has empty interior, so the quotient preserves
the almost P property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.HalfLineCantorQuotient

/-- The half-line remainder. -/
abbrev H := BetaHalfLineRemainder.Space

/-- The space placed in the quotient. -/
abbrev Target := Ultrafilter ℕ × (ℕ → Bool)

/-- Fix a copy of βℕ in the remainder. -/
def copy : Ultrafilter ℕ → H := BetaHalfLineRemainder.containsBetaNat.out.choose

/-- The fixed map is an embedding. -/
theorem embedding : IsEmbedding copy := BetaHalfLineRemainder.containsBetaNat.out.choose_spec

/-- Fix a countable dense set in the target. -/
def sequence : ℕ → Target :=
  letI := StoneCechNaturals.separableSpace
  denseSeq Target

/-- Extend the dense sequence to βℕ. -/
def extend : Ultrafilter ℕ → Target := Ultrafilter.extend sequence

/-- The extension is a quotient map onto the target. -/
theorem quotient_extend : IsQuotientMap extend := by
  have hc : Continuous extend := continuous_ultrafilter_extend _
  refine .of_surjective_continuous ?_ hc
  have := StoneCechNaturals.separableSpace
  have hd : DenseRange sequence := denseRange_denseSeq _
  intro t
  apply closure_minimal _ (isCompact_range hc).isClosed (hd t)
  rintro _ ⟨n, rfl⟩
  exact ⟨pure n, congrFun (ultrafilter_extend_extends sequence) n⟩

/-- Only the fibres on the fixed copy are identified. -/
def fibres : Setoid H where
  r x y := x = y ∨ ∃ a b, copy a = x ∧ copy b = y ∧ extend a = extend b
  iseqv := {
    refl := fun _ ↦ Or.inl rfl
    symm := by
      rintro x y (rfl | ⟨a, b, rfl, rfl, h⟩)
      · exact Or.inl rfl
      exact Or.inr ⟨b, a, rfl, rfl, h.symm⟩
    trans := by
      rintro x y z h h'
      rcases h with rfl | ⟨a, b, rfl, rfl, hab⟩
      · exact h'
      rcases h' with rfl | ⟨c, d, he, rfl, hcd⟩
      · exact Or.inr ⟨a, b, rfl, rfl, hab⟩
      obtain rfl := embedding.injective he
      exact Or.inr ⟨a, d, rfl, rfl, hab.trans hcd⟩ }

/-- The quotient with its quotient topology. -/
abbrev Space := Quotient fibres

/-- The canonical projection. -/
def proj : H → Space := Quotient.mk fibres

/-- The quotient remains compact. -/
theorem compact : CompactSpace Space := inferInstance

/-- The equivalence relation is closed in the square of the remainder. -/
theorem closed_relation : IsClosed {p : H × H | fibres p.1 p.2} := by
  let E := {p : Ultrafilter ℕ × Ultrafilter ℕ | extend p.1 = extend p.2}
  have hc := quotient_extend.continuous
  have he : IsClosed E := isClosed_eq (hc.comp continuous_fst) (hc.comp continuous_snd)
  have hh : {p : H × H | fibres p.1 p.2} = diagonal H ∪ (Prod.map copy copy '' E) := by
    ext ⟨x, y⟩
    constructor
    · rintro (h | ⟨a, b, rfl, rfl, h⟩)
      · exact Or.inl h
      exact Or.inr ⟨(a, b), h, rfl⟩
    rintro (h | ⟨⟨a, b⟩, he, eq⟩)
    · exact Or.inl h
    exact Or.inr ⟨a, b, congrArg Prod.fst eq, congrArg Prod.snd eq, he⟩
  rw [hh]
  exact isClosed_diagonal.union (he.isCompact.image
    (embedding.continuous.prodMap embedding.continuous)).isClosed

instance : T2Space Space := t2Space_of_closed_relation fibres closed_relation

/-- The quotient is connected since the remainder is. -/
theorem connected : PreconnectedSpace Space := by
  have := BetaHalfLineRemainder.preconnectedSpace
  have hs : Surjective proj := fun x ↦ Quotient.exists_rep x
  have hi : IsPreconnected (proj '' univ) :=
    isPreconnected_univ.image proj continuous_quotient_mk'.continuousOn
  rw [image_univ, hs.range_eq] at hi
  exact ⟨hi⟩

private theorem proj_eq (a b : Ultrafilter ℕ) :
    proj (copy a) = proj (copy b) ↔ extend a = extend b := by
  refine ⟨fun h ↦ ?_, fun h ↦ Quotient.sound (.inr ⟨a, b, rfl, rfl, h⟩)⟩
  rcases Quotient.exact h with he | ⟨c, d, hc, hd, e⟩
  · exact congrArg extend (embedding.injective he)
  obtain rfl := embedding.injective hc
  obtain rfl := embedding.injective hd
  exact e

/-- The original map on the copy of βℕ descends to an embedding of the target. -/
theorem target_embeds : ∃ j : Target → Space, IsEmbedding j := by
  choose pick hp using quotient_extend.surjective
  let j := proj ∘ copy ∘ pick
  have he : j ∘ extend = proj ∘ copy := funext fun a ↦ (proj_eq _ a).mpr (hp _)
  have hj : Continuous j := by
    rw [quotient_extend.continuous_iff, he]
    exact continuous_quotient_mk'.comp embedding.continuous
  refine ⟨j, (hj.isClosedEmbedding ?_).isEmbedding⟩
  intro a b h
  simpa only [hp] using (proj_eq (pick a) (pick b)).mp h

/-- A vertical slice of the target is a Cantor set. -/
theorem cantor : ContainsCantorSet Space := by
  obtain ⟨j, hj⟩ := target_embeds
  exact ⟨_, hj.comp (isEmbedding_prodMkRight (pure 0))⟩

/-- A horizontal slice of the target is a copy of βℕ. -/
theorem betaNat : ContainsBetaNat Space := by
  obtain ⟨j, hj⟩ := target_embeds
  exact ⟨_, hj.comp (isEmbedding_prodMkLeft (fun _ ↦ false))⟩

instance : Nontrivial Space := by
  obtain ⟨j, hj⟩ := target_embeds
  exact hj.injective.nontrivial

private theorem dense_complement : Dense (range copy)ᶜ := by
  intro p
  refine mem_closure_iff.mpr fun U hu hp ↦ ?_
  by_contra h
  have hs : U ⊆ range copy := fun x hx ↦ by_contra fun hn ↦ h ⟨x, hx, hn⟩
  obtain ⟨a, rfl⟩ := hs hp
  obtain ⟨b, hb, ho⟩ := StoneCechNaturals.denseIsolated.inter_open_nonempty
    (copy ⁻¹' U) (hu.preimage embedding.continuous) ⟨a, hp⟩
  obtain ⟨V, hv, he⟩ := embedding.isInducing.isOpen_iff.mp ho
  have hi : U ∩ V = {copy b} := by
    ext y
    constructor
    · rintro ⟨hy, hy'⟩
      obtain ⟨c, rfl⟩ := hs hy
      have hcb : c ∈ ({b} : Set (Ultrafilter ℕ)) := he ▸ show c ∈ copy ⁻¹' V from hy'
      exact congrArg copy (mem_singleton_iff.mp hcb)
    rintro rfl
    exact ⟨hb, show b ∈ copy ⁻¹' V by rw [he]; exact mem_singleton _⟩
  have := BetaHalfLineRemainder.preconnectedSpace
  have := BetaHalfLineRemainder.nontrivial
  have hcl : IsClopen ({copy b} : Set H) := ⟨isClosed_singleton, hi ▸ hu.inter hv⟩
  obtain ⟨y, hy⟩ := exists_ne (copy b)
  exact hy ((hcl.eq_univ (singleton_nonempty _)).symm.subset (mem_univ y))

private theorem unique_fibre {x y : H} (hx : x ∉ range copy) (he : proj x = proj y) : x = y := by
  rcases Quotient.exact he with h | ⟨a, _, ha, -⟩
  · exact h
  exact (hx ⟨a, ha⟩).elim

/-- A nonempty Gδ pulls back to one meeting the complement of the fixed copy in its interior. -/
theorem almostP_of (h : AlmostPSpace H) : AlmostPSpace Space := by
  rintro A ha ⟨z, hz⟩
  obtain ⟨x, rfl⟩ := Quotient.exists_rep z
  have hc : Continuous proj := continuous_quotient_mk'
  have hn := h _ (ha.preimage hc) ⟨x, hz⟩
  let O := interior (proj ⁻¹' A) ∩ (range copy)ᶜ
  have ho : IsOpen O :=
    isOpen_interior.inter (isCompact_range embedding.continuous).isClosed.isOpen_compl
  have hm : O.Nonempty := dense_complement.inter_open_nonempty _ isOpen_interior hn
  have he : proj ⁻¹' (proj '' O) = O := by
    apply Subset.antisymm _ (subset_preimage_image _ _)
    rintro y ⟨w, hw, e⟩
    exact unique_fibre hw.2 e ▸ hw
  have hq : IsQuotientMap proj := isQuotientMap_quotient_mk'
  have hop : IsOpen (proj '' O) := hq.isOpen_preimage.mp (he.symm ▸ ho)
  exact (hm.image proj).mono (interior_maximal
    (image_subset_iff.mpr (inter_subset_left.trans interior_subset)) hop)

private theorem closed_fSpace {F : Set Space} (hf : IsClosed F)
    (ha : ∀ x ∈ F, x ∉ range (proj ∘ copy)) : FSpace F := by
  have hc : Continuous proj := continuous_quotient_mk'
  have := BetaHalfLineRemainder.fSpace
  have : CompactSpace (proj ⁻¹' F) :=
    isCompact_iff_compactSpace.mp (hf.preimage hc).isCompact
  let f : ↥(proj ⁻¹' F) → F := fun x ↦ ⟨proj x.val, x.property⟩
  have hi : Bijective f := by
    constructor
    · intro x y hxy
      exact Subtype.ext (unique_fibre (fun ⟨a, ha'⟩ ↦ ha _ x.property
        ⟨a, congrArg proj ha'⟩) (congrArg Subtype.val hxy))
    rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := Quotient.exists_rep y
    exact ⟨⟨x, hy⟩, rfl⟩
  have hcont : Continuous f := (hc.comp continuous_subtypeVal).subtype_mk _
  let e := Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f hi) hcont
  exact (Homeomorph.fSpace_iff e).mp
    (CompactHausdorff.closed_fSpace_of_normal_fSpace (hf.preimage hc))

/-- A regular closed set away from the replaced copy is an infinite compact F-space. -/
theorem not_sequentiallyPseudocompact : ¬ SequentiallyPseudocompactSpace Space := by
  intro hs
  have := BetaHalfLineRemainder.nonempty_space
  obtain ⟨x, hx⟩ := dense_complement.nonempty
  have hy : proj x ∉ range (proj ∘ copy) :=
    fun ⟨a, he⟩ ↦ hx ⟨a, (unique_fibre hx he.symm).symm⟩
  have hcl := (isCompact_range (continuous_quotient_mk'.comp embedding.continuous :
    Continuous (proj ∘ copy))).isClosed
  obtain ⟨C, hn, hc, hC⟩ := exists_mem_nhds_isClosed_subset (hcl.isOpen_compl.mem_nhds hy)
  have hh := (closure_minimal (interior_subset (s := C)) hc).trans hC
  have : FSpace (closure (interior C)) :=
    closed_fSpace isClosed_closure (fun _ h ↦ hh h)
  have : CompactSpace (closure (interior C)) :=
    isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have hf := FSpace.finite_of_sequential (hs.closure_open (G := interior C) isOpen_interior)
  have hfi : (interior C).Finite := (finite_coe_iff.mp hf).subset subset_closure
  have := connected
  have ht : IsClopen (interior C) := ⟨hfi.isClosed, isOpen_interior⟩
  have he := ht.eq_univ ⟨proj x, mem_interior_iff_mem_nhds.mpr hn⟩
  obtain ⟨z, hz⟩ := range_nonempty (proj ∘ copy)
  exact hC (interior_subset (he.symm.subset (mem_univ z))) hz

end TopologyByExample.HalfLineCantorQuotient
