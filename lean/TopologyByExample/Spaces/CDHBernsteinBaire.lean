/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinOpen
public import Mathlib.Topology.DenseEmbedding
import Mathlib.Topology.Separation.GDelta

/-!
# Complete Baireness of Bernstein subspaces

Inside the ambient closure of a relatively closed set, the missing
points all have the opposite color. Every Polish subspace of that
color is countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CDHBernstein

open Cardinal

variable {V : Type} [TopologicalSpace V] [PolishSpace V] {X : Set V}
  {Z : Type} [TopologicalSpace Z] [PolishSpace Z]

/-- An injective continuous image of a Polish space inside one color
is countable. -/
theorem Bernstein.countable_model (h : Bernstein X) {g : Z → V} (hg : Continuous g)
    (hi : Injective g) (hs : ∀ z, g z ∈ X) : Countable Z := by
  by_contra hn
  obtain ⟨f, _, hf, hj⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    (show ¬(univ : Set Z).Countable from fun hc ↦ hn (countable_univ_iff.mp hc))
  have hc := h.closed_countable (isCompact_range (hg.comp hf)).isClosed
    (range_subset_iff.mpr fun u ↦ hs _)
  have he := le_aleph0_iff_set_countable.mpr hc
  rw [mk_range_eq _ (hi.comp hj), card_bits] at he
  exact aleph0_lt_continuum.not_ge he

/-- A dense embedding in a Polish space is Baire if the remainder
contains no uncountable Polish subspace. -/
theorem baire_of_small_remainder {Y : Type} [TopologicalSpace Y] {f : Y → Z}
    (hf : IsDenseEmbedding f)
    (hs : ∀ S : Set Z, IsGδ S → S ⊆ (range f)ᶜ → S.Countable) : BaireSpace Y := by
  constructor
  intro U ho hd
  choose W hw he using fun n ↦ hf.isEmbedding.isInducing.isOpen_iff.mp (ho n)
  have hwd (n : ℕ) : Dense (W n) :=
    (hf.dense_image.mpr (hd n)).mono (image_subset_iff.mpr (he n).ge)
  let G := ⋂ n, W n
  have hg : Dense G := dense_iInter_of_isOpen hw hwd
  have hgd : IsGδ G := IsGδ.iInter_of_isOpen hw
  refine dense_iff_inter_open.mpr fun O hO hn ↦ ?_
  obtain ⟨B, hb, rfl⟩ := hf.isEmbedding.isInducing.isOpen_iff.mp hO
  obtain ⟨x, hx⟩ := hn
  by_contra he'
  have hsub : B ∩ G ⊆ (range f)ᶜ := by
    rintro _ ⟨hy, hy'⟩ ⟨y, rfl⟩
    exact he' ⟨y, hy, mem_iInter.mpr fun n ↦ (he n).symm ▸ mem_iInter.mp hy' n⟩
  have hc := hs _ (hb.isGδ.inter hgd) hsub
  have ht : Dense (B ∩ G)ᶜ := hf.dense.mono fun _ h h' ↦ hsub h' h
  obtain ⟨z, hz, hzg, hzn⟩ := (Dense.inter_of_Gδ hgd hc.isGδ_compl hg ht).inter_open_nonempty
    _ hb ⟨f x, hx⟩
  exact hzn ⟨hz, hzg⟩

/-- A dense subspace whose missing points map into the opposite color
under a continuous injection is Baire. -/
theorem Bernstein.baire_of_remainder (h : Bernstein X) {Y : Type} [TopologicalSpace Y]
    {f : Y → Z} (hf : IsDenseEmbedding f) {g : Z → V} (hg : Continuous g)
    (hi : Injective g) (hs : ∀ z, g z ∈ X → z ∈ range f) : BaireSpace Y := by
  apply baire_of_small_remainder hf
  intro S hS hsub
  have : PolishSpace S := hS.polishSpace
  exact countable_coe_iff.mp (h.compl.countable_model (hg.comp continuous_subtypeVal)
    (hi.comp Subtype.val_injective) fun s ↦ fun hw ↦ hsub s.property (hs _ hw))

variable [PerfectSpace V]

theorem Bernstein.baire (h : Bernstein X) : BaireSpace X :=
  h.baire_of_remainder h.dense.isDenseEmbedding_val continuous_id injective_id
    (fun z hz ↦ ⟨⟨z, hz⟩, rfl⟩)

/-- Every relatively closed subset of a Bernstein color is Baire. -/
theorem Bernstein.complete_baire (h : Bernstein X) {S : Set X} (hc : IsClosed S) :
    BaireSpace S := by
  have : PolishSpace (closure (Subtype.val '' S : Set V)) := isClosed_closure.polishSpace
  have hf := h.dense.isDenseEmbedding_val.subtype (· ∈ S)
  refine h.baire_of_remainder hf continuous_subtypeVal Subtype.val_injective ?_
  intro z hz
  have hm : (⟨z.val, hz⟩ : X) ∈ S := hc.closure_subset (closure_subtype.mpr z.property)
  exact ⟨⟨⟨z.val, hz⟩, hm⟩, rfl⟩

end TopologyByExample.CDHBernstein
