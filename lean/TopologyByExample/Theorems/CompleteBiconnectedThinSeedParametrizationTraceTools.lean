/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedParametrizationPorts
public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedGeneric

/-!
# Propagating generic fiber colors to the thin seed

Density of generic points lets a color prescribed on all generic fibers
over an open horizontal window extend to every surviving point over that
window. A monochromatic rectangle supplies the generic fiber colors whenever
generic fibers are monochromatic.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Conj5ThinSeed

/-- Monochromatic surviving generic fibers in an intermediate seed subset. -/
def RayConstant (d : StripData) (F S : Set Ambient) (f : S → Bool) : Prop :=
  ∀ x y : S, x.val.1 ∈ d.genericCoordinates F → x.val.1 = y.val.1 → f x = f y

namespace StripData

variable (d : StripData)

/-- Generic points are dense in every intermediate subspace containing them. -/
theorem dense_genericPoints_intermediate {F S : Set Ambient} (hF : F.Countable)
    (hGS : d.genericPoints F ⊆ S) (hS : S ⊆ d.thin) :
    Dense {p : S | p.val ∈ d.genericPoints F} := by
  apply IsInducing.subtypeVal.dense_iff.mpr
  have he : (Subtype.val : S → Ambient) '' {p : S | p.val ∈ d.genericPoints F} =
      d.genericPoints F := by
    ext p
    constructor
    · rintro ⟨q, hq, rfl⟩
      exact hq
    · intro hp
      exact ⟨⟨p, hGS hp⟩, hp, rfl⟩
  rw [he]
  exact fun p ↦ d.thin_subset_closure_genericPoints hF (hS p.property)

/-- A continuous binary coloring is constant on the seed part of a rectangle around any point. -/
theorem exists_monochrome_rectangle {S : Set Ambient} {f : S → Bool}
    (hf : Continuous f) (p : S) :
    ∃ (U : Set Horizontal) (V : Set ℝ), IsOpen U ∧ IsOpen V ∧
      p.val.1 ∈ U ∧ p.val.2 ∈ V ∧ ∀ q : S, q.val ∈ U ×ˢ V → f q = f p := by
  obtain ⟨O, hO, he⟩ := isOpen_induced_iff.mp
    (hf.isOpen_preimage {f p} (isOpen_discrete _))
  have hpO : p.val ∈ O := by
    change p ∈ (Subtype.val : S → Ambient) ⁻¹' O
    rw [he]
    rfl
  obtain ⟨U, V, hU, hV, hpU, hpV, hUV⟩ := isOpen_prod_iff.mp hO p.val.1 p.val.2 hpO
  refine ⟨U, V, hU, hV, hpU, hpV, ?_⟩
  intro q hq
  have hqO : q ∈ (Subtype.val : S → Ambient) ⁻¹' O := hUV hq
  rw [he] at hqO
  exact hqO

/-- A color fixed on generic fibers over an open window is fixed on all surviving points there. -/
theorem color_eq_on_window {F S : Set Ambient} (hF : F.Countable)
    (hGS : d.genericPoints F ⊆ S) (hS : S ⊆ d.thin) {f : S → Bool} (hf : Continuous f)
    {U : Set Horizontal} (hU : IsOpen U) {v : Bool}
    (hgen : ∀ p : S, p.val ∈ d.genericPoints F → p.val.1 ∈ U → f p = v) :
    ∀ p : S, p.val.1 ∈ U → f p = v := by
  let A : Set S := {p | p.val.1 ∉ U} ∪ {p | f p = v}
  have hAc : IsClosed A :=
    ((hU.isClosed_compl.preimage (continuous_fst.comp continuous_subtypeVal))).union
      (isClosed_singleton.preimage hf)
  have hGA : {p : S | p.val ∈ d.genericPoints F} ⊆ A := by
    intro p hp
    by_cases hpU : p.val.1 ∈ U
    · exact Or.inr (hgen p hp hpU)
    · exact Or.inl hpU
  have hAll := closure_minimal hGA hAc
  rw [(d.dense_genericPoints_intermediate hF hGS hS).closure_eq] at hAll
  intro p hp
  exact (hAll (mem_univ p)).resolve_left (fun h ↦ h hp)

/-- A monochrome rectangle meeting the upper ray over every base point colors all those fibers. -/
theorem color_eq_of_rectangle {F S : Set Ambient} (hF : F.Countable)
    (hGS : d.genericPoints F ⊆ S) (hS : S ⊆ d.thin) {f : S → Bool} (hf : Continuous f)
    (hRay : RayConstant d F S f) {U : Set Horizontal} {V : Set ℝ}
    (hU : IsOpen U) (hV : IsOpen V) (hVray : ∀ c ∈ U, (V ∩ Ioi (d.upper 0 c)).Nonempty)
    {v : Bool} (hrect : ∀ p : S, p.val ∈ U ×ˢ V → f p = v) :
    ∀ p : S, p.val.1 ∈ U → f p = v := by
  apply d.color_eq_on_window hF hGS hS hf hU
  intro p hp hpU
  obtain ⟨t, htS, htV⟩ := (d.dense_generic_fiber hp.2.2).exists_mem_open
    (hV.inter isOpen_Ioi) (hVray p.val.1 hpU)
  have htG : (p.val.1, t) ∈ d.genericPoints F := ⟨htS, htV.2, hp.2.2⟩
  let q : S := ⟨(p.val.1, t), hGS htG⟩
  exact (hRay p q hp.2.2 rfl).trans (hrect q ⟨hpU, htV.1⟩)

/-- A surviving point in the upper domain has a monochromatic horizontal window. -/
theorem exists_monochrome_window {F S : Set Ambient} (hF : F.Countable)
    (hGS : d.genericPoints F ⊆ S) (hS : S ⊆ d.thin) {f : S → Bool} (hf : Continuous f)
    (hRay : RayConstant d F S f) (p : S) (hp : p.val ∈ d.upperDomain) :
    ∃ U : Set Horizontal, IsOpen U ∧ p.val.1 ∈ U ∧
      ∀ q : S, q.val.1 ∈ U → f q = f p := by
  obtain ⟨U, V, hU, hV, hpU, hpV, hrect⟩ := exists_monochrome_rectangle hf p
  obtain ⟨U', V', hU', hV', hpU', hpV', hdom⟩ :=
    isOpen_prod_iff.mp d.isOpen_upperDomain p.val.1 p.val.2 hp
  refine ⟨U ∩ U', hU.inter hU', ⟨hpU, hpU'⟩, ?_⟩
  apply d.color_eq_of_rectangle hF hGS hS hf hRay (hU.inter hU') (hV.inter hV')
  · intro c hc
    exact ⟨p.val.2, ⟨hpV, hpV'⟩,
      hdom (show (c, p.val.2) ∈ U' ×ˢ V' from ⟨hc.2, hpV'⟩)⟩
  · intro q hq
    exact hrect q ⟨hq.1.1, hq.2.1⟩

end StripData

end TopologyByExample.Conj5ThinSeed
