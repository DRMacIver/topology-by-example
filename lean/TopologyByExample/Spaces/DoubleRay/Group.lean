/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.DoubleRay.Compact

/-!
# Homeomorphisms of a space with two wings and paired poles

A homeomorphism acts on the base and permutes the two sides. These actions
determine the images of all wing points. The two poles on each side are
indistinguishable, so the actions also determine which compact-open tests
the homeomorphism passes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.DoubleRay

open Space

variable {X : Type} [TopologicalSpace X] [T2Space X] (e g : Space X ≃ₜ Space X)

private theorem base_image (x : X) : ∃ y, e (base x) = base y := by
  have hc : IsClosed ({base x} : Set (Space X)) := by
    simpa only [image_singleton] using base_emb.isClosedMap _ (isClosed_singleton (x := x))
  have he : IsClosed ({e (base x)} : Set (Space X)) := by
    simpa only [image_singleton] using e.isClosedMap _ hc
  cases h : e (base x) with
  | base y => exact ⟨y, rfl⟩
  | wing b y =>
    rw [h] at he
    have hf : base y = wing b y := (wing_base b y).mem_closed he rfl
    cases hf
  | pole b i =>
    rw [h] at he
    have hf : (pole b (!i) : Space X) = pole b i :=
      (spec_pole (pole_mem_cap.mpr rfl) (!i)).mem_closed he rfl
    cases i <;> cases hf

private def down (x : X) : X := (base_image e x).choose

private theorem down_base (x : X) : e (base x) = base (down e x) :=
  (base_image e x).choose_spec

private theorem down_inverse (x : X) : down e.symm (down e x) = x := by
  apply base.inj
  rw [← down_base, ← down_base, e.symm_apply_apply]

private theorem down_cont : Continuous (down e) := by
  apply base_emb.isInducing.continuous_iff.mpr
  convert e.continuous.comp base_cont using 1
  exact funext fun x ↦ (down_base e x).symm

private def onBase : X ≃ₜ X where
  toFun := down e
  invFun := down e.symm
  left_inv := down_inverse e
  right_inv := down_inverse e.symm
  continuous_toFun := down_cont e
  continuous_invFun := down_cont e.symm

private theorem map_base (x : X) : e (base x) = base (onBase e x) := down_base e x

private theorem base_trans : onBase (e.trans g) = (onBase e).trans (onBase g) := by
  ext x
  apply base.inj
  rw [Homeomorph.trans_apply, ← map_base, ← map_base, ← map_base]
  rfl

private theorem pole_image (b : Bool) : ∃ a i, e (pole b false) = pole a i := by
  have h (x : X) : ¬ e (pole b false) ⤳ base x := by
    intro hs
    have hf := hs.map e.symm.continuous
    rw [e.symm_apply_apply, map_base] at hf
    exact pole_notMem_band (hf.mem_open (band_open isOpen_univ) (base_mem_band.mpr trivial))
  cases he : e (pole b false) with
  | base x => exact (h x (by rw [he])).elim
  | wing c x => exact (h x (by rw [he]; exact wing_base c x)).elim
  | pole a i => exact ⟨a, i, rfl⟩

private def side (b : Bool) : Bool := (pole_image e b).choose

private theorem map_pole (b : Bool) : ∃ i, e (pole b false) = pole (side e b) i :=
  (pole_image e b).choose_spec

private theorem map_cap {z : Space X} {b : Bool} (hz : z ∈ cap b) : e z ∈ cap (side e b) := by
  obtain ⟨i, hi⟩ := map_pole e b
  have hs := (spec_pole hz false).map e.continuous
  rw [hi] at hs
  exact hs.mem_open (cap_open _) (pole_mem_cap.mpr rfl)

private theorem side_trans (b : Bool) : side (e.trans g) b = side g (side e b) := by
  have h : (e.trans g) (pole b false) ∈ cap (side g (side e b)) :=
    map_cap g (map_cap e (pole_mem_cap.mpr rfl))
  obtain ⟨i, hi⟩ := map_pole (e.trans g) b
  rwa [hi, pole_mem_cap] at h

private theorem side_inverse (b : Bool) : side e.symm (side e b) = b := by
  have h := map_cap e.symm (map_cap e (show pole b false ∈ cap b from pole_mem_cap.mpr rfl))
  rw [e.symm_apply_apply, pole_mem_cap] at h
  exact h.symm

private theorem map_wing (b : Bool) (x : X) :
    e (wing b x) = wing (side e b) (onBase e x) := by
  have h := map_cap e (show wing b x ∈ cap b from wing_mem_cap.mpr rfl)
  have hs := (wing_base b x).map e.continuous
  rw [map_base] at hs
  cases he : e (wing b x) with
  | base y => exact (base_notMem_cap (he ▸ h)).elim
  | pole a i =>
    rw [he] at hs
    exact (pole_notMem_band (hs.mem_open (band_open isOpen_univ) (base_mem_band.mpr trivial))).elim
  | wing a y =>
    rw [he, wing_mem_cap] at h
    rw [he] at hs
    have hy : y ⤳ onBase e x := specializes_iff_forall_open.mpr fun _ hu hx ↦
      wing_mem_band.mp (hs.mem_open (band_open hu) (base_mem_band.mpr hx))
    rw [h, hy.eq]

/-- Use the compact-open topology on both homeomorphism groups. -/
local instance compactOpenTopology {Y : Type} [TopologicalSpace Y] :
    TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y

private theorem continuous_onBase : Continuous (onBase (X := X)) := by
  rw [continuous_induced_rng, continuous_iff_continuousAt]
  intro f
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hk U hu hm
  have h : MapsTo f.toContinuousMap (base '' K) (band U) := by
    rintro _ ⟨x, hx, rfl⟩
    change f (base x) ∈ band U
    rw [map_base, base_mem_band]
    exact hm hx
  have ht : Continuous (Homeomorph.toContinuousMap :
      (Space X ≃ₜ Space X) → C(Space X, Space X)) := continuous_induced_dom
  filter_upwards [ht.continuousAt.tendsto (ContinuousMap.eventually_mapsTo
    (hk.image base_cont) (band_open hu) h)] with g hg
  intro x hx
  have he : g (base x) ∈ band U := hg (mem_image_of_mem _ hx)
  rw [map_base, base_mem_band] at he
  exact he

private theorem side_local : ∀ᶠ g in 𝓝 e, side g = side e := by
  suffices h : ∀ᶠ g in 𝓝 e, ∀ b, side g b = side e b from h.mono fun _ he ↦ funext he
  apply Filter.eventually_all.mpr
  intro b
  have hev : Continuous (fun g : Space X ≃ₜ Space X ↦ g (pole b false)) :=
    (continuous_eval_const (F := C(Space X, Space X)) (pole b false)).comp
      (show Continuous (Homeomorph.toContinuousMap :
        (Space X ≃ₜ Space X) → C(Space X, Space X)) from continuous_induced_dom)
  have hm : e (pole b false) ∈ cap (side e b) := map_cap e (pole_mem_cap.mpr rfl)
  filter_upwards [hev.continuousAt.tendsto ((cap_open _).mem_nhds hm)] with g hg
  obtain ⟨i, hi⟩ := map_pole g b
  change g (pole b false) ∈ cap (side e b) at hg
  rwa [hi, pole_mem_cap] at hg

private theorem continuous_of_components {Y : Type} [TopologicalSpace Y]
    {f : Y → (Space X ≃ₜ Space X)} (hf : Continuous (onBase ∘ f))
    (hs : ∀ z, ∀ᶠ w in 𝓝 z, side (f w) = side (f z)) : Continuous f := by
  rw [continuous_induced_rng] at hf ⊢
  rw [continuous_iff_continuousAt]
  intro z
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hk U hu hm
  let S := saturation K
  have hS : IsCompact S := IsCompact.saturation hk
  have hsat : IsSaturated S := isSaturated_saturation _
  have hSU : MapsTo (f z) S U :=
    fun _ hx ↦ hx (f z ⁻¹' U) ⟨hu.preimage (f z).continuous, hm⟩
  have test {C D : Set X} (hc : IsCompact C) (hd : IsOpen D)
      (h : MapsTo (onBase (f z)) C D) : ∀ᶠ w in 𝓝 z, MapsTo (onBase (f w)) C D :=
    ContinuousMap.tendsto_nhds_compactOpen.mp (hf.continuousAt (x := z)).tendsto C hc D hd h
  have hb : ∀ᶠ w in 𝓝 z, MapsTo (onBase (f w)) (base ⁻¹' S) (base ⁻¹' U) := by
    apply test (base_trace hS) hu.1
    intro x hx
    change base (onBase (f z) x) ∈ U
    rw [← map_base]
    exact hSU hx
  have hw (b : Bool) : ∀ᶠ w in 𝓝 z, MapsTo (f w) (S ∩ cap b) U := by
    by_cases hp : pole b false ∈ S
    · obtain ⟨i, hi⟩ := map_pole (f z) b
      have hh := hSU hp
      rw [hi] at hh
      filter_upwards [hs z] with w h
      intro x hx
      apply cap_sub hu hh
      rw [← h]
      exact map_cap (f w) hx.2
    have ht : ∀ᶠ w in 𝓝 z,
        MapsTo (onBase (f w)) (wing b ⁻¹' S) (wing (side (f z) b) ⁻¹' U) := by
      apply test (wing_trace hS hsat b hp) (hu.2.1 _)
      intro x hx
      change wing (side (f z) b) (onBase (f z) x) ∈ U
      rw [← map_wing]
      exact hSU hx
    filter_upwards [hs z, ht] with w h ht'
    rintro (x | ⟨a, x⟩ | ⟨a, i⟩) ⟨hx, ha⟩
    · exact (base_notMem_cap ha).elim
    · obtain rfl := wing_mem_cap.mp ha
      rw [map_wing, h]
      exact ht' hx
    · obtain rfl := pole_mem_cap.mp ha
      exact (hp (cap_subset hsat hx (pole_mem_cap.mpr rfl))).elim
  filter_upwards [hb, Filter.eventually_all.mpr hw] with w h h'
  rintro (x | ⟨b, x⟩ | ⟨b, i⟩) hx
  · change f w (base x) ∈ U
    rw [map_base]
    exact h (subset_saturation K hx)
  · exact h' b ⟨subset_saturation K hx, wing_mem_cap.mpr rfl⟩
  · exact h' b ⟨subset_saturation K hx, pole_mem_cap.mpr rfl⟩

/-- The compact-open homeomorphism group is a topological group if the same
holds for the Hausdorff base. -/
theorem compactOpen [CompactOpenHomeoGroup X] : CompactOpenHomeoGroup (Space X) := by
  constructor
  · refine continuous_of_components ?_ ?_
    · have hc := continuous_onBase (X := X)
      convert CompactOpenHomeoGroup.continuous_comp.comp (hc.prodMap hc) using 1
      funext ⟨h, k⟩
      exact base_trans h k
    rintro ⟨h, k⟩
    filter_upwards [(continuous_fst.continuousAt (x := (h, k))).tendsto (side_local h),
      (continuous_snd.continuousAt (x := (h, k))).tendsto (side_local k)] with q hq hk
    funext b
    rw [side_trans, side_trans, show side q.1 = side h from hq, show side q.2 = side k from hk]
  · refine continuous_of_components ?_ ?_
    · exact CompactOpenHomeoGroup.continuous_symm.comp continuous_onBase
    intro h
    filter_upwards [side_local h] with k hk
    funext b
    have he : side h (side h.symm b) = b := side_inverse h.symm b
    have hf := side_inverse k (side h.symm b)
    rwa [hk, he] at hf

end TopologyByExample.DoubleRay
