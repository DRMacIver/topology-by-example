/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay
public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.Metacompactness
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.CountablyCompact
import TopologyByExample.Theorems.SparseTwin013
import TopologyByExample.Spaces.DoubleRay.Separation

/-!
# Dense unions and open covers in the space with two wings

The two wings together are dense when the base is nonempty. One can
cover them by choosing at most two members of any open cover. Point-finite
refinements lift from the base by expanding their members into bands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.DoubleRay

open Space

variable {X W : Type} [TopologicalSpace X] [TopologicalSpace W] {q : Link W X}

private theorem dense_of_wings [Nonempty X] {S : Set (Space q)}
    (hd : ∀ b, Dense (wing b ⁻¹' S)) : Dense S := by
  refine dense_iff_inter_open.mpr fun U ho hu ↦ ?_
  have hw : ∃ b, (wing b ⁻¹' U).Nonempty := by
    obtain ⟨(x | ⟨b, y⟩ | ⟨b, i⟩), hx⟩ := hu
    · obtain ⟨y, rfl⟩ := q.onto x
      exact ⟨false, y, (wing_base false y).mem_open ho hx⟩
    · exact ⟨b, y, hx⟩
    · obtain ⟨x₀⟩ := ‹Nonempty X›
      obtain ⟨y, _⟩ := q.onto x₀
      exact ⟨b, y, cap_sub ho hx (wing_mem_cap.mpr rfl)⟩
  obtain ⟨b, hb⟩ := hw
  obtain ⟨x, hx, hs⟩ := (hd b).inter_open_nonempty _ (ho.preimage (wing_cont b)) hb
  exact ⟨wing b x, hx, hs⟩

/-- Choosing one member containing a pole on each side gives dense union. -/
theorem weaklyLindelof [Nonempty X] : WeaklyLindelofSpace (Space q) := by
  constructor
  intro U ho hc
  have hp (b : Bool) : ∃ V ∈ U, pole b false ∈ V :=
    mem_sUnion.mp (by rw [hc]; trivial)
  choose V hv hm using hp
  refine ⟨range V, forall_mem_range.mpr hv, countable_range _, dense_of_wings fun b ↦ ?_⟩
  exact dense_univ.mono fun x _ ↦
    mem_sUnion.mpr ⟨V b, mem_range_self _, cap_sub (ho _ (hv b)) (hm b) (wing_mem_cap.mpr rfl)⟩

/-- Open dense sets restrict to open dense sets on each wing. -/
theorem baire [Nonempty X] [BaireSpace W] : BaireSpace (Space q) := by
  constructor
  intro U ho hd
  refine dense_of_wings fun b ↦ ?_
  rw [preimage_iInter]
  exact dense_iInter_of_isOpen_nat (fun n ↦ (ho n).preimage (wing_cont b))
    (fun n ↦ (hd n).preimage (wing_open b))

/-- A noncompact countably compact closed base precludes meta-Lindelöfness. -/
theorem not_metaLindelof [CountablyCompactSpace X] [NoncompactSpace X] :
    ¬MetaLindelofSpace (Space q) := by
  intro h
  apply NoncompactSpace.noncompact_univ (X := X)
  apply (base_emb (q := q)).isEmbedding.isCompact_iff.mpr
  exact compact_of_meta (by rw [image_univ]; exact base_emb.isClosed_range)
    (CountablyCompactSpace.isCountablyCompact_univ.image base_cont)

/-- Closed discrete sets lie in the closed base, so countable extent
is equivalent on the base and the whole space. -/
theorem extent_iff :
    (∀ s : Set (Space q), ¬s.Countable → ∃ z, AccPt z (𝓟 s)) ↔
      (∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s)) := by
  rw [countableExtent_iff, countableExtent_iff]
  constructor
  · intro h s hc hd
    have he := base_emb (q := q)
    have hs := h _ (he.isClosedMap s hc) (hd.image he.isEmbedding.isInducing)
    exact countable_of_injective_of_countable_image he.injective.injOn hs
  · intro h s hc hd
    have ht := h _ (hc.preimage base_cont) (hd.preimage base_cont.continuousOn base_emb.injective)
    rw [← image_preimage_eq_of_subset (closed_discrete_base hc hd)]
    exact ht.image _

/-- Expand a point-finite refinement of the base traces to bands, and
add the two caps to cover all the remaining points. -/
theorem metacompact [MetacompactSpace X] : MetacompactSpace (Space q) := by
  constructor
  intro U ho hc
  have cov (z : Space q) : ∃ u ∈ U, z ∈ u := mem_sUnion.mp (by rw [hc]; trivial)
  have htr : ⋃₀ (preimage base '' U) = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨u, hu, hx⟩ := cov (base x)
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hu, hx⟩
  obtain ⟨V, hv, hcv, hf, hr⟩ := MetacompactSpace.pointFinite_refinement
    (preimage base '' U) (forall_mem_image.mpr fun _ h ↦ (ho _ h).preimage base_cont) htr
  refine ⟨band q '' V ∪ range cap, ?_, ?_, ?_, ?_⟩
  · rintro _ (⟨v, h, rfl⟩ | ⟨b, rfl⟩)
    · exact band_open (hv v h)
    · exact cap_open b
  · apply eq_univ_of_forall
    rintro (x | ⟨b, y⟩ | ⟨b, i⟩)
    · obtain ⟨v, hv', hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ V by rw [hcv]; trivial)
      exact mem_sUnion.mpr ⟨_, Or.inl (mem_image_of_mem _ hv'), base_mem_band.mpr hx⟩
    · exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self b), wing_mem_cap.mpr rfl⟩
    · exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self b), pole_mem_cap.mpr rfl⟩
  · intro z
    have hb : {v : V | z ∈ band q v.val}.Finite := by
      cases z with
      | base x => simpa using hf x
      | wing b y => simpa using hf (q.map y)
      | pole b i => simp
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((hb.image (fun v : V ↦ band q v.val)).union (finite_range cap)).subset
    rintro _ ⟨⟨w, hw⟩, hz, rfl⟩
    rcases hw with ⟨v, hv', rfl⟩ | hw
    · exact Or.inl ⟨⟨v, hv'⟩, hz, rfl⟩
    · exact Or.inr hw
  · rintro _ (⟨v, hv', rfl⟩ | ⟨b, rfl⟩)
    · obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := hr v hv'
      refine ⟨u, hu, ?_⟩
      rintro _ (⟨x, hx, rfl⟩ | hz)
      · exact hs hx
      obtain ⟨b, y, hy, rfl⟩ := mem_iUnion.mp hz
      exact (wing_base b y).mem_open (ho u hu) (hs hy)
    · obtain ⟨u, hu, hz⟩ := cov (pole b false)
      exact ⟨u, hu, cap_sub (ho u hu) hz⟩

end TopologyByExample.DoubleRay
