/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedGeneric
public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedCrossing

/-!
# The generic closed interface of a thin-seed coloring

Ambient closures of the two generic color classes cover the upper domain
and avoid intersecting on surviving seed points. A change of color on one
generic vertical fiber produces a nonempty Polish interface, which Baire
category localizes to one internal completed row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5ThinSeed.StripData

variable (d : StripData) {F : Set Ambient}

/-- The generic actual points of one color in a surviving-seed coloring. -/
def genericColorClass (f : ↥(d.thin \ F) → Bool) (b : Bool) : Set Ambient :=
  (Subtype.val : ↥(d.thin \ F) → Ambient) ''
    {p | p.val ∈ d.genericPoints F ∧ f p = b}

/-- The ambient closed side belonging to one generic color. -/
def colorClosure (f : ↥(d.thin \ F) → Bool) (b : Bool) : Set Ambient :=
  closure (d.genericColorClass f b)

/-- A generic color class consists of generic actual points. -/
theorem genericColorClass_subset (f : ↥(d.thin \ F) → Bool) (b : Bool) :
    d.genericColorClass f b ⊆ d.genericPoints F := by
  rintro _ ⟨p, hp, rfl⟩
  exact hp.1

/-- Every generic actual point belongs to one of the two color classes. -/
theorem genericColorClass_union (f : ↥(d.thin \ F) → Bool) :
    d.genericColorClass f false ∪ d.genericColorClass f true = d.genericPoints F := by
  apply Subset.antisymm
  · exact union_subset (d.genericColorClass_subset f false) (d.genericColorClass_subset f true)
  · intro p hp
    let q : ↥(d.thin \ F) := ⟨p, d.genericPoints_subset hp⟩
    cases hq : f q
    · exact Or.inl ⟨q, ⟨hp, hq⟩, rfl⟩
    · exact Or.inr ⟨q, ⟨hp, hq⟩, rfl⟩

/-- The two closed color sides cover the upper domain. -/
theorem upperDomain_subset_colorClosure_union (hF : F.Countable)
    (f : ↥(d.thin \ F) → Bool) :
    d.upperDomain ⊆ d.colorClosure f false ∪ d.colorClosure f true := by
  rw [colorClosure, colorClosure, ← closure_union, d.genericColorClass_union f]
  exact d.upperDomain_subset_closure_genericPoints hF

/-- At a surviving point, membership in a closed color side forces that color. -/
theorem color_eq_of_mem_colorClosure (f : ↥(d.thin \ F) → Bool) (hf : Continuous f)
    (b : Bool) (p : ↥(d.thin \ F)) (hp : p.val ∈ d.colorClosure f b) : f p = b := by
  have hcl : IsClosed (f ⁻¹' {b}) := isClosed_singleton.preimage hf
  obtain ⟨C, hC, heq⟩ := isClosed_induced_iff.mp hcl
  have hsub : d.genericColorClass f b ⊆ C := by
    rintro _ ⟨q, hq, rfl⟩
    change q ∈ Subtype.val ⁻¹' C
    rw [heq]
    exact hq.2
  have hpC : p.val ∈ C := closure_minimal hsub hC hp
  have hp' : p ∈ f ⁻¹' {b} := by rw [← heq]; exact hpC
  exact hp'

/-- The interface avoids every surviving seed point. -/
theorem colorClosure_inter_avoids (f : ↥(d.thin \ F) → Bool) (hf : Continuous f) :
    Disjoint (d.colorClosure f false ∩ d.colorClosure f true) (d.thin \ F) := by
  apply disjoint_left.mpr
  intro p hp hps
  have h₀ := d.color_eq_of_mem_colorClosure f hf false ⟨p, hps⟩ hp.1
  have h₁ := d.color_eq_of_mem_colorClosure f hf true ⟨p, hps⟩ hp.2
  exact Bool.false_ne_true (h₀.symm.trans h₁)

/-- Each generic color point lies on its own closed side and outside the opposite side. -/
theorem genericColorClass_subset_difference (f : ↥(d.thin \ F) → Bool)
    (hf : Continuous f) (b : Bool) :
    d.genericColorClass f b ⊆ d.colorClosure f b \ d.colorClosure f (!b) := by
  intro p hp
  refine ⟨subset_closure hp, ?_⟩
  obtain ⟨q, hq, rfl⟩ := hp
  intro hqnot
  have h := d.color_eq_of_mem_colorClosure f hf (!b) q hqnot
  rw [hq.2] at h
  cases b <;> contradiction

/-- The actual closure interface restricted to generic upper fibers. -/
def genericInterface (f : ↥(d.thin \ F) → Bool) : Set Ambient :=
  (d.colorClosure f false ∩ d.colorClosure f true) ∩ d.genericDomain F

/-- The generic interface is a Polish space. -/
theorem polishSpace_genericInterface (hF : F.Countable)
    (f : ↥(d.thin \ F) → Bool) : PolishSpace (d.genericInterface f) := by
  have : PolishSpace Horizontal := isClosed_cantorSet.polishSpace
  exact ((isClosed_closure.inter isClosed_closure).isGδ.inter
    (d.isGδ_genericDomain hF)).polishSpace

/-- Every interface point lies on some completed row. -/
theorem genericInterface_subset_rows (f : ↥(d.thin \ F) → Bool) (hf : Continuous f) :
    d.genericInterface f ⊆ ⋃ n, d.row n := by
  intro p hp
  have hnot : p ∉ d.strip := by
    intro hps
    exact disjoint_left.mp (d.colorClosure_inter_avoids f hf) hp.1
      (d.genericPoints_subset ⟨hps, hp.2⟩)
  obtain ⟨n, hn, _⟩ := mem_iUnion.mp (not_not.mp hnot)
  exact mem_iUnion.mpr ⟨n, hn⟩

/-- No generic upper-domain point lies on the boundary row. -/
theorem genericDomain_not_mem_boundary {p : Ambient} (hp : p ∈ d.genericDomain F) :
    p ∉ d.row 0 := by
  intro hrow
  exact (not_lt_of_ge hrow.2) hp.1

/-- The inclusion of all generic vertical fibers in the ambient product. -/
def genericEmbedding (F : Set Ambient) : d.genericCoordinates F × ℝ → Ambient :=
  fun p ↦ (p.1.val, p.2)

/-- The generic-product inclusion is a topological embedding. -/
theorem isEmbedding_genericEmbedding (F : Set Ambient) : IsEmbedding (d.genericEmbedding F) :=
  IsEmbedding.subtypeVal.prodMap IsEmbedding.id

/-- Each closed color side is approached by its exclusive color in the generic product. -/
theorem generic_colorClosure_regular (f : ↥(d.thin \ F) → Bool) (hf : Continuous f)
    (b : Bool) :
    d.genericEmbedding F ⁻¹' d.colorClosure f b ⊆
      closure (d.genericEmbedding F ⁻¹' (d.colorClosure f b \ d.colorClosure f (!b))) := by
  have him : d.genericEmbedding F ''
      (d.genericEmbedding F ⁻¹' d.genericColorClass f b) = d.genericColorClass f b := by
    apply Subset.antisymm (image_preimage_subset _ _)
    intro p hp
    have hpg := d.genericColorClass_subset f b hp
    exact ⟨(⟨p.1, hpg.2.2⟩, p.2), hp, rfl⟩
  have he := (d.isEmbedding_genericEmbedding F).closure_eq_preimage_closure_image
    (d.genericEmbedding F ⁻¹' d.genericColorClass f b)
  rw [him] at he
  change d.genericEmbedding F ⁻¹' closure (d.genericColorClass f b) ⊆ _
  rw [← he]
  exact closure_mono (preimage_mono (d.genericColorClass_subset_difference f hf b))

/-- Distinct colors on a generic vertical fiber force a nonempty generic interface. -/
theorem genericInterface_nonempty_of_colors (hF : F.Countable)
    (f : ↥(d.thin \ F) → Bool) {p q : ↥(d.thin \ F)}
    (hp : p.val ∈ d.genericPoints F) (hq : q.val ∈ d.genericPoints F)
    (hcoord : p.val.1 = q.val.1) (hpf : f p = false) (hqf : f q = true) :
    (d.genericInterface f).Nonempty := by
  let line : ℝ → Ambient := fun t ↦ (p.val.1, t)
  have hline : Continuous line := continuous_const.prodMk continuous_id
  have hcover : Ioi (d.upper 0 p.val.1) ⊆
      line ⁻¹' d.colorClosure f false ∪ line ⁻¹' d.colorClosure f true := by
    intro t ht
    exact d.upperDomain_subset_colorClosure_union hF f ht
  have hpA : p.val.2 ∈ line ⁻¹' d.colorClosure f false :=
    subset_closure ⟨p, ⟨hp, hpf⟩, rfl⟩
  have hqB : q.val.2 ∈ line ⁻¹' d.colorClosure f true := by
    have hq' : q.val ∈ d.colorClosure f true := subset_closure ⟨q, ⟨hq, hqf⟩, rfl⟩
    simpa only [mem_preimage, line, hcoord] using hq'
  obtain ⟨t, ht, htA, htB⟩ := isPreconnected_closed_iff.mp isPreconnected_Ioi
    (line ⁻¹' d.colorClosure f false) (line ⁻¹' d.colorClosure f true)
    (isClosed_closure.preimage hline) (isClosed_closure.preimage hline) hcover
    ⟨p.val.2, hp.2.1, hpA⟩ ⟨q.val.2, by rw [hcoord]; exact hq.2.1, hqB⟩
  exact ⟨line t, ⟨htA, htB⟩, ht, hp.2.2⟩

/-- Unequal colors on one generic fiber produce a nonempty generic interface. -/
theorem genericInterface_nonempty_of_ne (hF : F.Countable)
    (f : ↥(d.thin \ F) → Bool) {p q : ↥(d.thin \ F)}
    (hp : p.val ∈ d.genericPoints F) (hq : q.val ∈ d.genericPoints F)
    (hcoord : p.val.1 = q.val.1) (hne : f p ≠ f q) :
    (d.genericInterface f).Nonempty := by
  cases hpf : f p <;> cases hqf : f q
  · exact False.elim (hne (hpf.trans hqf.symm))
  · exact d.genericInterface_nonempty_of_colors hF f hp hq hcoord hpf hqf
  · exact d.genericInterface_nonempty_of_colors hF f hq hp hcoord.symm hqf hpf
  · exact False.elim (hne (hpf.trans hqf.symm))

/-- Baire category localizes a nonempty generic interface to one internal row
inside an open ambient rectangle. -/
theorem exists_interface_rectangle (hF : F.Countable)
    (f : ↥(d.thin \ F) → Bool) (hf : Continuous f)
    (hH : (d.genericInterface f).Nonempty) :
    ∃ n ≠ 0, ∃ p ∈ d.genericInterface f, ∃ (U : Set Horizontal) (α β : ℝ),
      IsOpen U ∧ p.1 ∈ U ∧ p.2 ∈ Ioo α β ∧ U ×ˢ Ioo α β ⊆ d.upperDomain ∧
      ∀ q ∈ U ×ˢ Ioo α β, q.1 ∈ d.genericCoordinates F →
        q ∈ d.colorClosure f false ∩ d.colorClosure f true → q ∈ d.row n := by
  have : PolishSpace (d.genericInterface f) := d.polishSpace_genericInterface hF f
  obtain ⟨n, O, hO, ⟨p, hpH, hpO⟩, hlocal⟩ := exists_open_localization hH
    d.row (fun n ↦ (d.compact_band n).isClosed) (d.genericInterface_subset_rows f hf)
  have hpn : p ∈ d.row n := hlocal ⟨hpH, hpO⟩
  have hn : n ≠ 0 := by
    intro he
    exact d.genericDomain_not_mem_boundary hpH.2 (he ▸ hpn)
  obtain ⟨U, V, hU, hV, hpU, hpV, hUV⟩ :=
    isOpen_prod_iff.mp (hO.inter d.isOpen_upperDomain) p.1 p.2 ⟨hpO, hpH.2.1⟩
  obtain ⟨α, β, hpI, hIV⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hV.mem_nhds hpV)
  have hrect : U ×ˢ Ioo α β ⊆ O ∩ d.upperDomain :=
    fun q hq ↦ hUV ⟨hq.1, hIV hq.2⟩
  refine ⟨n, hn, p, hpH, U, α, β, hU, hpU, hpI,
    fun q hq ↦ (hrect hq).2, ?_⟩
  intro q hq hqG hqAB
  exact hlocal ⟨⟨hqAB, (hrect hq).2, hqG⟩, (hrect hq).1⟩

end TopologyByExample.Conj5ThinSeed.StripData
