/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedParametrizationTraceTools
public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedCrossingRays

/-!
# Trace laws and port detection from generic fiber constancy

Monochromatic generic fibers imply the two trace laws used by the Cantor
parametrization. They also ensure that every color occurring after a finite
deletion occurs at a surviving boundary port.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Conj5ThinSeed.StripData

variable (d : StripData)

/-- The two boundary trace laws follow from generic fiber constancy. -/
theorem traceLaws_of_rayConstant
    (hRay : ∀ f : d.Space → Bool, Continuous f → RayConstant d ∅ d.thin f) : TraceLaws d := by
  have hGS : d.genericPoints ∅ ⊆ d.thin :=
    fun p hp ↦ (d.genericPoints_subset hp).1
  constructor
  · intro f hf c hc
    obtain ⟨t, ht, _⟩ := d.exists_thin_fiber_avoiding hc finite_empty
    let p : d.Space := ⟨(c, t), ht⟩
    have hp : p.val ∈ d.upperDomain := by
      rcases ht with ⟨k, hk⟩ | ht
      · exact False.elim (hc ⟨k, congrArg Prod.fst hk⟩)
      · exact ht.1.2
    obtain ⟨U, hU, hcU, hcol⟩ := d.exists_monochrome_window countable_empty hGS
      Subset.rfl hf (hRay f hf) p hp
    exact ⟨U, hU, hcU, f p, fun k hk ↦ hcol (d.boundaryPort k) hk⟩
  · intro f hf k
    obtain ⟨U, V, hU, hV, hcU, hmV, hrect⟩ := exists_monochrome_rectangle hf (d.boundaryPort k)
    have hlim : ∀ᶠ c in 𝓝[Iio (d.coordinate (0, k))] (d.coordinate (0, k)),
        d.upper 0 c < d.midpoint (0, k) :=
      (d.left_limit (0, k)).snd_nhds.eventually (Iio_mem_nhds (d.lower_lt_midpoint (0, k)))
    obtain ⟨R, hRn, hR⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hlim
    obtain ⟨W, hWsub, hW, hcW⟩ := mem_nhds_iff.mp (inter_mem (hU.mem_nhds hcU) hRn)
    have hcol := d.color_eq_of_rectangle countable_empty hGS Subset.rfl hf (hRay f hf)
      (hW.inter isOpen_Iio) hV
      (fun c hc ↦ ⟨d.midpoint (0, k), hmV, hR ⟨(hWsub hc.1).2, hc.2⟩⟩)
      (fun p hp ↦ hrect p ⟨(hWsub hp.1.1).1, hp.2⟩)
    exact ⟨W, hW, hcW, fun l hl hlt ↦ hcol (d.boundaryPort l) ⟨hl, hlt⟩⟩

/-- Every color in a finite ambient puncture occurs at one of its surviving boundary ports. -/
theorem exists_port_same_color {F : Set Ambient} (hF : F.Finite)
    {f : ↥(d.thin \ F) → Bool} (hf : Continuous f) (hRay : RayConstant d F (d.thin \ F) f)
    (p : ↥(d.thin \ F)) :
    ∃ (k : ℕ) (hk : d.port (0, k) ∉ F),
      f ⟨d.port (0, k), d.boundary_port_mem_thin k, hk⟩ = f p := by
  rcases p.property.1 with ⟨k, hk⟩ | hp
  · have hkF : d.port (0, k) ∉ F := fun h ↦ p.property.2 (hk ▸ h)
    exact ⟨k, hkF, congrArg f (Subtype.ext hk)⟩
  · obtain ⟨U, hU, hpU, hcol⟩ := d.exists_monochrome_window hF.countable
      d.genericPoints_subset sdiff_subset hf hRay p hp.1.2
    let : PerfectSpace Horizontal := Conj5CantorCenters.cantor_perfectSpace
    have hd := d.dense_boundaryCoordinates.sdiff_finite (hF.image Prod.fst)
    obtain ⟨c, ⟨⟨k, rfl⟩, hcF⟩, hcU⟩ := hd.exists_mem_open hU ⟨p.val.1, hpU⟩
    have hkF : d.port (0, k) ∉ F := fun h ↦ hcF ⟨d.port (0, k), h, rfl⟩
    exact ⟨k, hkF, hcol ⟨d.port (0, k), d.boundary_port_mem_thin k, hkF⟩ hcU⟩

/-- The actual thin seed satisfies the two boundary trace laws. -/
theorem traceLaws : TraceLaws d :=
  d.traceLaws_of_rayConstant (fun f hf ↦ d.generic_ray_constant_empty f hf)

/-- Every color after a finite deletion from the seed occurs at a surviving boundary port. -/
theorem detects_ports (F : Set d.Space) (hF : F.Finite)
    (f : ↥(Fᶜ) → Bool) (hf : Continuous f) (x : ↥(Fᶜ)) :
    ∃ (k : ℕ) (hk : d.boundaryPort k ∉ F), f ⟨d.boundaryPort k, hk⟩ = f x := by
  let F' : Set Ambient := (Subtype.val : d.Space → Ambient) '' F
  let into : ↥(d.thin \ F') → ↥(Fᶜ) := fun p ↦
    ⟨⟨p.val, p.property.1⟩, fun h ↦ p.property.2 ⟨⟨p.val, p.property.1⟩, h, rfl⟩⟩
  have hi : Continuous into :=
    (continuous_subtypeVal.subtype_mk (fun p : ↥(d.thin \ F') ↦ p.property.1)).subtype_mk _
  let x' : ↥(d.thin \ F') := ⟨x.val.val, x.val.property, by
    rintro ⟨p, hp, hpx⟩
    exact x.property (Subtype.ext hpx ▸ hp)⟩
  have hF' : F'.Finite := hF.image Subtype.val
  obtain ⟨k, hk, he⟩ := d.exists_port_same_color hF' (hf.comp hi)
    (d.generic_ray_constant hF' (f ∘ into) (hf.comp hi)) x'
  have hkF : d.boundaryPort k ∉ F := fun h ↦ hk ⟨d.boundaryPort k, h, rfl⟩
  exact ⟨k, hkF, he⟩

end TopologyByExample.Conj5ThinSeed.StripData
