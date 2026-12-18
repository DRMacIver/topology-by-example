/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Operators.RegularAttachments
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Spectral.Prespectral
import Mathlib.Tactic.TypeStar

/-!
# Games and compact open sets on closed-point wedges

A strong Choquet strategy on a closed retract can be followed as long as all
marks lie in the retract. At the first outside mark the reply excludes that
retract forever. For two closed retracts covering a space, at least one of the
two strategies therefore applies throughout the play.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Topology Set Filter Function

namespace TopologyByExample

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

namespace StronglyChoquetSpace

/-- Track a single closed retract, avoiding it after an outside mark. -/
private theorem track [h : StronglyChoquetSpace X] (i : X → Z) (r : Z → X)
    (hi : Continuous i) (hr : Continuous r) (he : LeftInverse r i) (hc : IsClosed (range i)) :
    ∃ W : (n : ℕ) → (Fin n → Z × Set Z) → Z × Set Z → Set Z,
      (∀ n t p, p.2 ∈ 𝓝 p.1 → W n t p ∈ 𝓝 p.1 ∧ W n t p ⊆ p.2) ∧
      (∀ n t p, p.1 ∉ range i → W n t p ⊆ (range i)ᶜ) ∧
      ∀ p : ℕ → Z × Set Z, (∀ n, (p n).2 ∈ 𝓝 (p n).1) →
        (∀ n, (p (n + 1)).2 ⊆ W n (past p n) (p n)) →
        (∀ n, (p n).1 ∈ range i) → ∃ z, ∀ n, z ∈ (p n).2 := by
  classical
  obtain ⟨V, hv, hw⟩ := h.out
  let f (p : Z × Set Z) := (r p.1, i ⁻¹' p.2)
  have hm (p : Z × Set Z) (hp : p.2 ∈ 𝓝 p.1) (hi' : p.1 ∈ range i) :
      (f p).2 ∈ 𝓝 (f p).1 := by
    change i ⁻¹' p.2 ∈ 𝓝 (r p.1)
    exact hi.continuousAt.preimage_mem_nhds (by rwa [he.rightInvOn_range hi'])
  refine ⟨fun n t p ↦ p.2 ∩ if p.1 ∈ range i then r ⁻¹' V n (f ∘ t) (f p)
    else (range i)ᶜ, ?_, ?_, ?_⟩
  · intro n t p hp
    refine ⟨inter_mem hp ?_, inter_subset_left⟩
    split
    · rename_i hmem
      exact hr.continuousAt.preimage_mem_nhds (hv _ _ _ (hm p hp hmem)).1
    · rename_i hmem
      exact hc.isOpen_compl.mem_nhds hmem
  · intro n t p hn
    simp only [ite_eq_right hn]
    exact inter_subset_right
  · intro p hp hs hmem
    obtain ⟨x, hx⟩ := hw (f ∘ p) (fun n ↦ hm _ (hp n) (hmem n)) (by
      intro n a ha
      have ha' := (hs n (show i a ∈ (p (n + 1)).2 from ha)).2
      rw [ite_eq_left (hmem n)] at ha'
      change r (i a) ∈ V n (f ∘ past p n) (f (p n)) at ha'
      rw [he a] at ha'
      exact ha'
      )
    exact ⟨i x, hx⟩

/-- Two closed strongly Choquet retracts covering the space suffice. -/
theorem of_closed_retracts [StronglyChoquetSpace X] [StronglyChoquetSpace Y]
    (i : X → Z) (r : Z → X) (hi : Continuous i) (hr : Continuous r)
    (he : LeftInverse r i) (hc : IsClosed (range i))
    (j : Y → Z) (s : Z → Y) (hj : Continuous j) (hs : Continuous s)
    (hf : LeftInverse s j) (hd : IsClosed (range j))
    (hcov : range i ∪ range j = univ) : StronglyChoquetSpace Z := by
  obtain ⟨V, hv, hvi, hV⟩ := track i r hi hr he hc
  obtain ⟨W, hw, hwj, hW⟩ := track j s hj hs hf hd
  constructor
  refine ⟨fun n t p ↦ V n t p ∩ W n t p, fun n t p hp ↦
    ⟨inter_mem (hv n t p hp).1 (hw n t p hp).1, inter_subset_left.trans (hv n t p hp).2⟩,
    fun p hp ha ↦ ?_⟩
  have hmono : Antitone (fun n ↦ (p n).2) :=
    antitone_nat_of_succ_le fun n ↦ (ha n).trans (inter_subset_left.trans (hv _ _ _ (hp n)).2)
  by_cases hx : ∀ n, (p n).1 ∈ range i
  · exact hV p hp (fun n ↦ (ha n).trans inter_subset_left) hx
  refine hW p hp (fun n ↦ (ha n).trans inter_subset_right) ?_
  push Not at hx
  obtain ⟨n, hn⟩ := hx
  intro m
  by_contra hm
  let z := (p (max (n + 1) (m + 1))).1
  have hz := mem_of_mem_nhds (hp (max (n + 1) (m + 1)))
  have hz' : z ∈ range i ∪ range j := hcov.symm ▸ mem_univ _
  exact hz'.elim (hvi _ _ _ hn (ha n (hmono (le_max_left _ _) hz)).1)
    (hwj _ _ _ hm (ha m (hmono (le_max_right _ _) hz)).2)

end StronglyChoquetSpace

namespace ClosedPointWedge

variable [hX : HasClosedPoint X] [hY : HasClosedPoint Y]

/-- Strong Choquet strategies on the two summands combine on a closed-point wedge. -/
theorem stronglyChoquet [StronglyChoquetSpace X] [StronglyChoquetSpace Y] :
    StronglyChoquetSpace (ClosedPointWedge X Y) := by
  apply (StronglyChoquetSpace.invariant equivWedgeAt).mpr
  exact StronglyChoquetSpace.of_closed_retracts WedgeAt.inl WedgeAt.retractLeft
    WedgeAt.continuous_inl WedgeAt.continuous_retractLeft WedgeAt.retractLeft_inl
    (WedgeAt.isClosedEmbedding_inl (isClosed_canonicalBasepoint hY)).isClosed_range
    WedgeAt.inr WedgeAt.retractRight WedgeAt.continuous_inr WedgeAt.continuous_retractRight
    WedgeAt.retractRight_inr
    (WedgeAt.isClosedEmbedding_inr (isClosed_canonicalBasepoint hX)).isClosed_range
    WedgeAt.range_inl_union_range_inr

open WedgeAt

/-- A compact open basis can be tested on the two closed summands. -/
theorem prespectralSpace_iff :
    PrespectralSpace (ClosedPointWedge X Y) ↔ PrespectralSpace X ∧ PrespectralSpace Y := by
  rw [Homeomorph.prespectralSpace_iff equivWedgeAt]
  let x := canonicalBasepoint hX
  let y := canonicalBasepoint hY
  let W := WedgeAt X Y x y
  let i : X → W := inl
  let j : Y → W := inr
  have hi : Continuous i := continuous_inl
  have hj : Continuous j := continuous_inr
  constructor
  · intro h
    exact ⟨.of_isClosedEmbedding i (isClosedEmbedding_inl (isClosed_canonicalBasepoint hY)),
      .of_isClosedEmbedding j (isClosedEmbedding_inr (isClosed_canonicalBasepoint hX))⟩
  rintro ⟨h, k⟩
  constructor
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ hu ↦ hu.1)
    fun z U hz hu ↦ ?_
  by_cases hg : z = glue
  · subst z
    have hg : glue ∈ U := hz
    have hxi : x ∈ i ⁻¹' U := by simpa [i] using hg
    have hyj : y ∈ j ⁻¹' U := by simpa [j] using hg
    obtain ⟨A, ⟨ha, hca⟩, hx, haU⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
      hxi (hu.preimage hi)
    obtain ⟨B, ⟨hb, hcb⟩, hy, hbU⟩ := k.isTopologicalBasis.exists_subset_of_mem_open
      hyj (hu.preimage hj)
    have base : glue ∈ i '' A ∪ j '' B := Or.inl ⟨x, hx, inl_base⟩
    have hbase : IsOpen (i '' A ∪ j '' B) ∧ IsCompact (i '' A ∪ j '' B) :=
      ⟨isOpen_union_image ha hb hx hy, (hca.image hi).union (hcb.image hj)⟩
    have hsub : i '' A ∪ j '' B ⊆ U :=
      union_subset (image_subset_iff.mpr haU) (image_subset_iff.mpr hbU)
    exact ⟨_, hbase, base, hsub⟩
  have hz' : z ∈ U \ {glue} := ⟨hz, hg⟩
  have hoU := hu.sdiff (isClosed_singleton_glue (isClosed_canonicalBasepoint hX)
    (isClosed_canonicalBasepoint hY))
  have hin : z ∈ range i ∪ range j := by
    rw [show range i ∪ range j = univ from range_inl_union_range_inr]
    trivial
  rcases hin with ⟨a, rfl⟩ | ⟨a, rfl⟩
  · obtain ⟨A, ⟨ho, hc⟩, ha, hAU⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
      (show a ∈ i ⁻¹' (U \ {glue}) from hz') (hoU.preimage hi)
    have hn : x ∉ A := fun hx ↦ (hAU hx).2 inl_base
    exact ⟨i '' A, ⟨isOpen_image_inl_of_notMem ho hn, hc.image hi⟩,
      mem_image_of_mem i ha, image_subset_iff.mpr (fun _ h' ↦ (hAU h').1)⟩
  · obtain ⟨B, ⟨ho, hc⟩, hb, hBU⟩ := k.isTopologicalBasis.exists_subset_of_mem_open
      (show a ∈ j ⁻¹' (U \ {glue}) from hz') (hoU.preimage hj)
    have hn : y ∉ B := fun hy ↦ (hBU hy).2 inr_base
    exact ⟨j '' B, ⟨isOpen_image_inr_of_notMem ho hn, hc.image hj⟩,
      mem_image_of_mem j hb, image_subset_iff.mpr (fun _ h' ↦ (hBU h').1)⟩

end ClosedPointWedge

/-- The real line wedged with the Sierpiński space is semiregular. -/
theorem reals_sierpinski_semiregular : SemiregularSpace (ClosedPointWedge ℝ Prop) := by
  let : HasClosedPoint ℝ := hasClosedPoint_of_t1Space
  let h : HasClosedPoint Prop := hasClosedPoint_of_compactSpace_t0Space
  apply (Homeomorph.semiregularSpace_iff ClosedPointWedge.equivWedgeAt).mpr
  have he : ClosedPointWedge.canonicalBasepoint h = False := by
    have hc := ClosedPointWedge.isClosed_canonicalBasepoint h
    apply eq_false
    intro ht
    rw [propext (iff_true_intro ht)] at hc
    have hu := hc.isOpen_compl.mem_nhds (show False ∈ ({True}ᶜ : Set Prop) by simp)
    rw [nhds_false, Filter.mem_top] at hu
    exact (show True ∈ ({True}ᶜ : Set Prop) by rw [hu]; trivial) rfl
  rw [he]
  exact WedgeAt.semiregular_sierpinski _ (not_isOpen_singleton _)

end TopologyByExample
