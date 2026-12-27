/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedGluing.Seed
public import TopologyByExample.Theorems.ConnectedGluing.Crossing
public import TopologyByExample.Theorems.ConnectedGluing.Conj5BridgeSeed

/-!
# Binary reflection of the thin seed after deleting arbitrary ports

The split Cantor reflection of the thin seed uses a left-hand
neighbourhood at each boundary coordinate. The crossing argument after
countable deletions still gives a saturated monochrome neighbourhood
there. This supplies the stronger reflection required when different
connected subspaces retain different sets of reference points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.ConnectedGluing

open Conj5ThinSeed Conj5Bridge.Split

namespace Thin

variable {F : Set Ambient}

/-- Removing boundary points leaves all the internal midpoint families intact. -/
theorem boundary_survives {a : StripData} (hF : F ⊆ a.ports 0) : Survives a F := by
  intro n hn U hu hnU
  obtain ⟨k, hk⟩ := (a.dense_coordinate n).exists_mem_open hu hnU
  refine ⟨k, hk, fun h ↦ ?_⟩
  obtain ⟨l, hl⟩ := hF h
  exact hn (congrArg Prod.fst (a.coordinate_injective (congrArg Prod.fst hl)).symm)

private def view (x : ↥(d.thin \ F)) : d.Space := ⟨x.val, x.property.1⟩

private theorem left_window (hF : F.Countable) (hs : Survives d F)
    {f : ↥(d.thin \ F) → Bool} (hf : Continuous f) (x : ↥(d.thin \ F))
    {k : ℕ} (hx : x.val = d.port (0, k)) :
    ∃ W : Set Horizontal, IsOpen W ∧ b k ∈ W ∧ ∀ y : ↥(d.thin \ F),
      y.val.1 ∈ W → y.val.1 ≤ b k → f y = f x := by
  obtain ⟨U, V, hu, hv, hxU, hxV, hrect⟩ := StripData.exists_monochrome_rectangle hf x
  rw [hx] at hxU hxV
  have hl : ∀ᶠ c in 𝓝[Iio (b k)] (b k), d.upper 0 c < d.midpoint (0, k) :=
    (d.left_limit (0, k)).snd_nhds.eventually (Iio_mem_nhds (d.lower_lt_midpoint (0, k)))
  obtain ⟨L, hl₀, hl₁⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hl
  obtain ⟨W, hw, hwo, hbw⟩ := mem_nhds_iff.mp (inter_mem (hu.mem_nhds hxU) hl₀)
  have hh := d.color_eq_of_rectangle hF d.genericPoints_subset sdiff_subset hf
    (ray_constant hF hs hf) (hwo.inter isOpen_Iio) hv
    (fun c hc ↦ ⟨d.midpoint (0, k), hxV, hl₁ ⟨(hw hc.1).2, hc.2⟩⟩)
    (fun y hy ↦ hrect y ⟨(hw hy.1.1).1, hy.2⟩)
  refine ⟨W, hwo, hbw, fun y hy he ↦ ?_⟩
  rcases he.lt_or_eq with h | h
  · exact hh y ⟨hy, h⟩
  · have heq := (d.projection_eq_iff (view y) k).mp h
    exact congrArg f (Subtype.ext ((congrArg Subtype.val heq).trans hx.symm))

private theorem split_window (hF : F ⊆ d.ports 0) {f : ↥(d.thin \ F) → Bool}
    (hf : Continuous f) (x : ↥(d.thin \ F)) :
    ∃ V : Set Reflection, IsOpen V ∧ reflect (view x) ∈ V ∧
      ∀ y : ↥(d.thin \ F), reflect (view y) ∈ V → f y = f x := by
  have hc : F.Countable := (countable_range (fun k ↦ d.port (0, k))).mono hF
  have hs := boundary_survives hF
  let t : Reflection → Horizontal := fun p ↦ p.val.1
  have ht : Continuous t := continuous_subtypeVal.fst
  rcases x.property.1 with ⟨k, hk⟩ | hx
  · obtain ⟨W, hw, hkw, hh⟩ := left_window hc hs hf x hk.symm
    let u : Reflection → Bool := fun p ↦ p.val.2 k
    have huc : Continuous u := (continuous_apply k).comp continuous_subtypeVal.snd
    have he : d.projection (view x) = b k := congrArg Prod.fst hk.symm
    refine ⟨t ⁻¹' W ∩ u ⁻¹' {true}, (hw.preimage ht).inter
      ((isOpen_discrete _).preimage huc), ⟨?_, ?_⟩, fun y hy ↦ hh y hy.1 ?_⟩
    · change d.projection (view x) ∈ W
      rwa [he]
    · change decide (d.projection (view x) ≤ b k) = true
      exact decide_eq_true he.le
    · exact of_decide_eq_true hy.2
  · obtain ⟨W, hw, hxw, hh⟩ := d.exists_monochrome_window hc d.genericPoints_subset
      sdiff_subset hf (ray_constant hc hs hf) x hx.1.2
    exact ⟨t ⁻¹' W, hw.preimage ht, hxw, fun y hy ↦ hh y hy⟩

/-- A binary function on the complement of any set of boundary ports has
saturated monochrome neighbourhoods in the split Cantor reflection. -/
theorem window {A : Set d.Space} (ha : A ⊆ range d.boundaryPort) {f : d.Space → Bool}
    (hf : ContinuousOn f Aᶜ) (x : d.Space) (hx : x ∉ A) :
    ∃ V : Set Reflection, IsOpen V ∧ reflect x ∈ V ∧
      ∀ y ∉ A, reflect y ∈ V → f y = f x := by
  let F := Subtype.val '' A
  have hF : F ⊆ d.ports 0 := by
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨k, rfl⟩ := ha hy
    exact ⟨k, rfl⟩
  have he (y : d.Space) (hy : y ∉ A) : y.val ∉ F := by
    rintro ⟨z, hz, he⟩
    exact hy (Subtype.ext he ▸ hz)
  have hv : Continuous (view (F := F)) := continuous_subtypeVal.subtype_mk _
  have hg : Continuous (f ∘ view (F := F)) :=
    hf.comp_continuous hv (fun y h ↦ y.property.2 ⟨view y, h, rfl⟩)
  obtain ⟨V, ho, hvx, hh⟩ := split_window hF hg ⟨x.val, x.property, he x hx⟩
  exact ⟨V, ho, hvx, fun y hy ↦ hh ⟨y.val, y.property, he y hy⟩⟩

/-- A concrete completely metrized seed with the required reflection
law after arbitrary port deletions. -/
theorem exists_seed : Nonempty Seed := by
  have : Nonempty Reflection := ⟨lift (b 0)⟩
  obtain ⟨e⟩ :=
    PolishSpaces.nonempty_homeomorph_baireSpace_of_nowhereLocallyCompact_zeroDimensional_polish
      (X := Reflection)
  let π := e ∘ reflect
  let D := e '' range (fun k ↦ lift (b k))
  have he (x : d.Space) (k : ℕ) : π x = π (d.boundaryPort k) → x = d.boundaryPort k := by
    intro h
    exact (d.projection_eq_iff x k).mp
      (congrArg (fun y : Reflection ↦ y.val.1) (e.injective h))
  have hD (u : D) : ∃ k, π (d.boundaryPort k) = u.val := by
    obtain ⟨w, ⟨k, rfl⟩, h⟩ := u.property
    exact ⟨k, h⟩
  choose idx hi using hD
  let p : D → d.Space := fun u ↦ d.boundaryPort (idx u)
  have hp : range p = range d.boundaryPort := by
    refine Subset.antisymm (fun _ ⟨u, hu⟩ ↦ ⟨idx u, hu⟩) ?_
    rintro _ ⟨k, rfl⟩
    let u : D := ⟨π (d.boundaryPort k), _, ⟨k, rfl⟩, rfl⟩
    exact ⟨u, he (p u) k (hi u)⟩
  let : MetricSpace d.Space := completelyMetrizableMetric d.Space
  refine ⟨{
    Z := d.Space
    complete := complete_completelyMetrizableMetric d.Space
    D := D
    countable := ((countable_range _).image e).to_subtype
    dense := e.surjective.denseRange.dense_image e.continuous dense_ports
    project := π
    continuous := e.continuous.comp continuous_reflect
    onto := e.surjective.comp reflect_surjective
    port := p
    project_port := hi
    unique := fun x u h ↦ he x (idx u) (h.trans (hi u).symm)
    closed := hp.symm ▸ d.isClosed_boundaryPorts
    discrete := hp.symm ▸ d.isDiscrete_boundaryPorts
    window := ?_ }⟩
  intro A ha f hf x hx
  have hsub : π ⁻¹' A ⊆ range d.boundaryPort := by
    intro y hy
    let u : D := ⟨π y, ha hy⟩
    exact ⟨idx u, (he y (idx u) (hi u).symm).symm⟩
  obtain ⟨V, hv, hxv, hh⟩ := window hsub hf x hx
  exact ⟨e '' V, e.isOpenMap V hv, mem_image_of_mem _ hxv,
    fun y hy h ↦ hh y hy (e.injective.mem_set_image.mp h)⟩

end Thin

end TopologyByExample.ConnectedGluing
