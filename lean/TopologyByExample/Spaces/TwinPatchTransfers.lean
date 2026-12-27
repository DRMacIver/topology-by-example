/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchCarrier
public import TopologyByExample.Spaces.TwinPatchCompression
public import TopologyByExample.Spaces.TwinPatchParacompact
public import TopologyByExample.Spaces.TwinPatchSeparation
public import TopologyByExample.Spaces.TwinPatchSlices
public import TopologyByExample.Theorems.TinyBundle026

/-!
# Inherited properties of closed carriers

The selection tests apply in the ambient system. The closed
embedding passes these covering and separation properties on to
the carrier.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches.Carrier

open Set Filter Topology TopologicalSpace Cardinal

variable (D : Carrier)

theorem extent (h : D.system.Rich) :
    ∀ A : Set D.Space, ¬A.Countable → ∃ x, AccPt x (𝓟 A) :=
  countableExtent_of_isClosedEmbedding D.embedding h.extent

theorem countably_paracompact (h : D.system.Rich) : CountablyParacompactSpace D.Space := by
  have := h.countably_paracompact
  exact D.embedding.countablyParacompactSpace

theorem ultranormal (h : D.system.ExactSelection) : UltranormalSpace D.Space := by
  have := h.refinement.ultranormal
  exact Subspaces.ultranormal D.embedding

theorem slice_extent (h : D.system.SliceSelection) :
    ∀ A : Set D.Space, ¬A.Countable → ∃ x, AccPt x (𝓟 A) :=
  countableExtent_of_isClosedEmbedding D.embedding h.extent

theorem split_paracompact (hs : D.system.Split) (h : D.system.SliceSelection) :
    CountablyParacompactSpace D.Space := by
  have := (h.refinement hs).countably_paracompact
  exact D.embedding.countablyParacompactSpace

theorem split_ultranormal (hs : D.system.Split) (h : D.system.SliceSelection) :
    UltranormalSpace D.Space := by
  have := (h.refinement hs).ultranormal
  exact Subspaces.ultranormal D.embedding

theorem compression (h : D.system.Split) : SeparableCompression D.Space := by
  have := h.compression
  exact Subspaces.separableCompression D.embedding.isEmbedding

theorem no_injection (h : D.system.Rich) {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    [SecondCountableTopology Y] {f : D.Space → Y} (hf : Continuous f) :
    ¬Function.Injective f := by
  classical
  intro hi
  have hn : D.region.Nonempty := ne_empty_iff_nonempty.mp fun e ↦
    D.uncountable (e.symm ▸ countable_empty)
  obtain ⟨p, hp⟩ := hn
  let g := fun x ↦ if hx : x ∈ D.region then f ⟨x, hx⟩ else f ⟨p, hp⟩
  have hg : ContinuousOn g D.region := by
    rw [continuousOn_iff_continuous_domRestrict]
    have he : D.region.domRestrict g = f := funext fun x ↦ dite_eq_left x.property
    exact he.symm ▸ hf
  obtain ⟨a, h₁, h₂, he⟩ := h.image_eq_on D.closed D.uncountable hg
  simp only [g, dite_eq_left h₁, dite_eq_left h₂] at he
  exact Bool.false_ne_true
    (congrArg Prod.snd (D.system.point.injective (congrArg Subtype.val (hi he))))

theorem not_compression (h : D.system.Rich) : ¬SeparableCompression D.Space := by
  intro hs
  obtain ⟨t, ht, hm, he⟩ := hs.exists_topology
  have hc := @System.second_countable D.Space t hm he
  have h₂ : @T2Space D.Space t := by
    let _ := t
    infer_instance
  exact @no_injection D h D.Space t h₂ hc id (continuous_id_of_le ht) Function.injective_id

theorem not_submetrizable (h : D.system.Rich) : ¬SubmetrizableSpace D.Space := by
  intro hs
  refine D.not_compression h (SeparableCompression.of_no_closed_discrete_continuum ?_)
  rintro ⟨A, hc, hd, he⟩
  exact aleph0_lt_continuum.not_ge
    (he.trans (countableExtent_iff.mp (D.extent h) A hc hd).le_aleph0)

end TopologyByExample.TwinPatches.Carrier
