/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JacksonMauldin.Kernel
public import TopologyByExample.Theorems.JacksonMauldin.Level
public import TopologyByExample.Theorems.NormalDimension
public import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# Infinite branches exclude Cantor manifolds at the tip

Connectedness confines a Cantor manifold to one planar section.
Dimension forces it to reach positive height. An infinite branch
then provides a countable closed level cut between the tip and that
height, contradicting connectedness after deletion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.JacksonMauldin

open DescriptiveSetTheory
open PolishSpaces
open Cardinal
open scoped unitInterval

/-- Vertical coordinate of a point of the compact family. -/
def height (p : carrier) := p.val.2.2

theorem continuous_height : Continuous height := continuous_subtypeVal.snd.snd

variable {z : Cantor} {C : Set carrier}

theorem fixed_code (hc : IsPreconnected C) (hm : marker z ∈ C) {p : carrier}
    (hp : p ∈ C) : p.val.1 = z := by
  let f (q : carrier) := q.val.1
  have hf : Continuous f := continuous_subtypeVal.fst
  exact (hc.image f hf.continuousOn).subsingleton
    (mem_image_of_mem f hp) (mem_image_of_mem f hm)

theorem positive_height (hc : Manifold C) (hm : marker z ∈ C) :
    ∃ p ∈ C, 0 < height p := by
  by_contra! hn
  have hv (p : C) : height p.val = 0 :=
    (hn _ p.property).antisymm p.val.property.1.2.1
  let f (p : C) : I := ⟨p.val.val.2.1, p.val.property.1.1⟩
  have hf : Continuous f :=
    (continuous_subtypeVal.comp continuous_subtypeVal).snd.fst.subtype_mk _
  have hi : Injective f := by
    intro p q he
    have hg (r : C) := fixed_code hc.connected.isPreconnected hm r.property
    exact Subtype.ext (Subtype.ext (Prod.ext ((hg p).trans (hg q).symm)
      (Prod.ext (congrArg Subtype.val he) ((hv p).trans (hv q).symm))))
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc.compact
  exact hc.lower (coveringDimLe_of_isClosedEmbedding
    (hf.isClosedEmbedding hi) unitInterval_dimAtMostOne.out)

theorem cut_small (hc : Manifold C) (hm : marker z ∈ C) {q : ℝ}
    (hs : ∀ x, (x, q) ∈ fibre z → x ∈ seams) :
    CoveringDimLe (C ∩ height ⁻¹' {q} : Set carrier) 0 := by
  let S := C ∩ height ⁻¹' {q}
  have hz (p : S) := fixed_code hc.connected.isPreconnected hm p.property.1
  have hy (p : S) : height p.val = q := p.property.2
  have hv (p : S) : p.val.val.2.1 ∈ seams := by
    apply hs
    have h := p.val.property
    change p.val.val.2 ∈ fibre p.val.val.1 at h
    rw [← hy p, ← hz p]
    exact h
  let f (p : S) : seams := ⟨p.val.val.2.1, hv p⟩
  have hi : Injective f := by
    intro p r he
    exact Subtype.ext (Subtype.ext (Prod.ext ((hz p).trans (hz r).symm)
      (Prod.ext (congrArg Subtype.val he) ((hy p).trans (hy r).symm))))
  exact coveringDimLe_zero_of_normal_small
    ((mk_le_of_injective hi).trans_lt (seams_countable.le_aleph0.trans_lt aleph0_lt_continuum))

/-- A Cantor manifold through the tip forces a well-founded tree. -/
theorem good_of_marker (h : marker z ∈ kernel carrier) : z ∈ good := by
  obtain ⟨C, hc, hm⟩ := h
  by_contra hn
  obtain ⟨p, hp, he⟩ := positive_height hc hm
  obtain ⟨q, hq, hs⟩ := low_cut hn he
  let S := C ∩ height ⁻¹' {q}
  have hS : IsClosed S := hc.compact.isClosed.inter (isClosed_singleton.preimage continuous_height)
  have hcon := hc.uncut S hS inter_subset_left (cut_small hc hm hs)
  have ha : marker z ∈ C \ S := ⟨hm, fun h ↦ hq.1.ne h.2⟩
  have hb : p ∈ C \ S := ⟨hp, fun h ↦ hq.2.ne' h.2⟩
  obtain ⟨r, hr, heq⟩ := hcon.isPreconnected.intermediate_value ha hb
    continuous_height.continuousOn (show q ∈ Icc _ _ from ⟨hq.1.le, hq.2.le⟩)
  exact hr.2 ⟨hr.1, heq⟩

end TopologyByExample.JacksonMauldin
