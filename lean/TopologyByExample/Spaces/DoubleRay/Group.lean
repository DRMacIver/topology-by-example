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

The poles are the only points with indistinguishable companions. Thus a
homeomorphism permutes the sides and restricts to homeomorphisms of the base
and of the wings. Together, the restrictions and the permutation determine
which compact-open tests the homeomorphism passes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.DoubleRay

open Space

variable {X W : Type} [TopologicalSpace X] [TopologicalSpace W] {q : Link W X}
  [T0Space X] [T0Space W] (e g : Space q ≃ₜ Space q)

private theorem pole_image (b i : Bool) : ∃ a j, e (pole b i) = pole a j := by
  have h : Inseparable (e (pole b i)) (e (pole b (!i))) :=
    ((spec_pole (pole_mem_cap.mpr rfl) (!i)).map e.continuous).antisymm
      ((spec_pole (pole_mem_cap.mpr rfl) i).map e.continuous)
  have hn : e (pole b i) ≠ e (pole b (!i)) := by
    intro he
    have hf := e.injective he
    cases i <;> cases hf
  cases he : e (pole b i) with
  | pole a j => exact ⟨a, j, rfl⟩
  | base x =>
    rw [he] at h hn
    obtain ⟨y, hy⟩ := h.specializes.mem_closed base_emb.isClosed_range (mem_range_self x)
    rw [← hy] at h hn
    exact (hn (congrArg base (base_emb.isInducing.inseparable_iff.mp h).eq)).elim
  | wing a x =>
    rw [he] at h hn
    obtain ⟨y, hy⟩ := h.specializes'.mem_open (wing_emb a).isOpen_range (mem_range_self x)
    rw [← hy] at h hn
    exact (hn (congrArg (wing a) ((wing_emb a).isInducing.inseparable_iff.mp h).eq)).elim

private def side (b : Bool) : Bool := (pole_image e b false).choose

private theorem map_pole (b : Bool) : ∃ i, e (pole b false) = pole (side e b) i :=
  (pole_image e b false).choose_spec

private theorem map_cap {z : Space q} {b : Bool} (hz : z ∈ cap b) : e z ∈ cap (side e b) := by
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

private theorem base_image (x : X) : ∃ y, e (base x) = base y := by
  have h (b : Bool) : e (base x) ∉ cap b := by
    intro hx
    have ht := map_cap e.symm hx
    rw [e.symm_apply_apply] at ht
    exact base_notMem_cap ht
  cases he : e (base x) with
  | base y => exact ⟨y, rfl⟩
  | wing b y => exact (h b (by simp [he])).elim
  | pole b i => exact (h b (by simp [he])).elim

private def down (x : X) : X := (base_image e x).choose

private theorem down_base (x : X) : e (base x) = base (down e x) :=
  (base_image e x).choose_spec

private theorem down_inverse (x : X) : down e.symm (down e x) = x := by
  apply base.inj (q := q)
  rw [← down_base, ← down_base, e.symm_apply_apply]

private theorem down_cont : Continuous (down e) := by
  apply (base_emb (q := q)).isInducing.continuous_iff.mpr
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
  apply base.inj (q := q)
  rw [Homeomorph.trans_apply, ← map_base, ← map_base, ← map_base]
  rfl

private theorem wing_image (b : Bool) (x : W) : ∃ y, e (wing b x) = wing (side e b) y := by
  have h := map_cap e (show wing b x ∈ cap b from wing_mem_cap.mpr rfl)
  cases he : e (wing b x) with
  | base y => exact (base_notMem_cap (he ▸ h)).elim
  | pole a i =>
    obtain ⟨c, j, hj⟩ := pole_image e.symm a i
    rw [← he, e.symm_apply_apply] at hj
    cases hj
  | wing a y =>
    rw [he, wing_mem_cap] at h
    exact ⟨y, by rw [h]⟩

private def coord (b : Bool) (x : W) : W := (wing_image e b x).choose

private theorem coord_wing (b : Bool) (x : W) :
    e (wing b x) = wing (side e b) (coord e b x) := (wing_image e b x).choose_spec

private theorem coord_inverse (b : Bool) (x : W) : coord e.symm (side e b) (coord e b x) = x := by
  have h := coord_wing e.symm (side e b) (coord e b x)
  rw [← coord_wing, e.symm_apply_apply] at h
  exact (wing.inj h.symm).2

private theorem coord_cont (b : Bool) : Continuous (coord e b) := by
  apply (wing_emb (q := q) (side e b)).isInducing.continuous_iff.mpr
  convert e.continuous.comp (wing_cont b) using 1
  exact funext fun x ↦ (coord_wing e b x).symm

private def onWing (b : Bool) : W ≃ₜ W where
  toFun := coord e b
  invFun := coord e.symm (side e b)
  left_inv := coord_inverse e b
  right_inv x := by
    have h := coord_inverse e.symm (side e b) x
    rwa [side_inverse] at h
  continuous_toFun := coord_cont e b
  continuous_invFun := coord_cont e.symm _

private theorem map_wing (b : Bool) (x : W) :
    e (wing b x) = wing (side e b) (onWing e b x) := coord_wing e b x

private theorem wing_trans (b : Bool) :
    onWing (e.trans g) b = (onWing e b).trans (onWing g (side e b)) := by
  ext x
  have h := map_wing (e.trans g) b x
  rw [Homeomorph.trans_apply, map_wing, map_wing] at h
  exact (wing.inj h.symm).2

private theorem wing_inverse (b : Bool) :
    onWing e.symm b = (onWing e (side e.symm b)).symm := by
  ext x
  change coord e.symm b x = coord e.symm (side e (side e.symm b)) x
  rw [show side e (side e.symm b) = b from side_inverse e.symm b]

/-- Use the compact-open topology on the three homeomorphism groups. -/
local instance compactOpenTopology {Y : Type} [TopologicalSpace Y] :
    TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y

private theorem continuous_onBase : Continuous (onBase (q := q)) := by
  rw [continuous_induced_rng, continuous_iff_continuousAt]
  intro f
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hk U hu hm
  have h : MapsTo f.toContinuousMap (base '' K) (band q U) := by
    rintro _ ⟨x, hx, rfl⟩
    change f (base x) ∈ band q U
    rw [map_base, base_mem_band]
    exact hm hx
  have ht : Continuous (Homeomorph.toContinuousMap :
      (Space q ≃ₜ Space q) → C(Space q, Space q)) := continuous_induced_dom
  filter_upwards [ht.continuousAt.tendsto (ContinuousMap.eventually_mapsTo
    (hk.image base_cont) (band_open hu) h)] with g hg
  intro x hx
  have he : g (base x) ∈ band q U := hg (mem_image_of_mem _ hx)
  rw [map_base, base_mem_band] at he
  exact he

private theorem continuous_onWing (b : Bool) :
    Continuous (fun f : Space q ≃ₜ Space q ↦ onWing f b) := by
  rw [continuous_induced_rng, continuous_iff_continuousAt]
  intro f
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hk U hu hm
  have h : MapsTo f.toContinuousMap (wing b '' K) (wing (side f b) '' U) := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨_, hm hx, (map_wing f b x).symm⟩
  have ht : Continuous (Homeomorph.toContinuousMap :
      (Space q ≃ₜ Space q) → C(Space q, Space q)) := continuous_induced_dom
  filter_upwards [ht.continuousAt.tendsto (ContinuousMap.eventually_mapsTo
    (hk.image (wing_cont b)) (wing_open _ U hu) h)] with g hg
  intro x hx
  obtain ⟨y, hy, he⟩ := hg (mem_image_of_mem _ hx)
  have he' := he.trans (map_wing g b x)
  exact (wing.inj he').2 ▸ hy

private theorem side_local : ∀ᶠ g in 𝓝 e, side g = side e := by
  suffices h : ∀ᶠ g in 𝓝 e, ∀ b, side g b = side e b from h.mono fun _ he ↦ funext he
  apply Filter.eventually_all.mpr
  intro b
  have hev : Continuous (fun g : Space q ≃ₜ Space q ↦ g (pole b false)) :=
    (continuous_eval_const (F := C(Space q, Space q)) (pole b false)).comp
      (show Continuous (Homeomorph.toContinuousMap :
        (Space q ≃ₜ Space q) → C(Space q, Space q)) from continuous_induced_dom)
  have hm : e (pole b false) ∈ cap (side e b) := map_cap e (pole_mem_cap.mpr rfl)
  filter_upwards [hev.continuousAt.tendsto ((cap_open _).mem_nhds hm)] with g hg
  obtain ⟨i, hi⟩ := map_pole g b
  change g (pole b false) ∈ cap (side e b) at hg
  rwa [hi, pole_mem_cap] at hg

private theorem continuous_of_components {Y : Type} [TopologicalSpace Y]
    {f : Y → (Space q ≃ₜ Space q)} (hf : Continuous (onBase ∘ f))
    (hW : ∀ b, Continuous (fun y ↦ onWing (f y) b))
    (hs : ∀ z, ∀ᶠ w in 𝓝 z, side (f w) = side (f z)) : Continuous f := by
  rw [continuous_induced_rng, continuous_iff_continuousAt]
  intro z
  apply ContinuousMap.tendsto_nhds_compactOpen.mpr
  intro K hk U hu hm
  let S := saturation K
  have hS : IsCompact S := IsCompact.saturation hk
  have hsat : IsSaturated S := isSaturated_saturation _
  have hSU : MapsTo (f z) S U :=
    fun _ hx ↦ hx (f z ⁻¹' U) ⟨hu.preimage (f z).continuous, hm⟩
  have test {Z : Type} [TopologicalSpace Z] {t : Y → (Z ≃ₜ Z)} (ht : Continuous t)
      {C D : Set Z} (hc : IsCompact C) (hd : IsOpen D) (h : MapsTo (t z) C D) :
      ∀ᶠ w in 𝓝 z, MapsTo (t w) C D := by
    rw [continuous_induced_rng] at ht
    exact ContinuousMap.tendsto_nhds_compactOpen.mp (ht.continuousAt (x := z)).tendsto C hc D hd h
  have hb : ∀ᶠ w in 𝓝 z, MapsTo (onBase (f w)) (base ⁻¹' S) (base ⁻¹' U) := by
    apply test hf (base_trace hS) hu.1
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
        MapsTo (onWing (f w) b) (wing b ⁻¹' S) (wing (side (f z) b) ⁻¹' U) := by
      apply test (hW b) (wing_trace hS hsat b hp) (hu.2.1 _)
      intro x hx
      change wing (side (f z) b) (onWing (f z) b x) ∈ U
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

private theorem side_symm_local : ∀ᶠ g in 𝓝 e, side g.symm = side e.symm := by
  filter_upwards [side_local e] with k hk
  funext b
  have he : side e (side e.symm b) = b := side_inverse e.symm b
  have hf := side_inverse k (side e.symm b)
  rwa [hk, he] at hf

/-- For a T₀ base and T₀ wings, continuity of the compact-open group operations
passes from these three spaces to the whole space. -/
theorem compactOpen [CompactOpenHomeoGroup X] [CompactOpenHomeoGroup W] :
    CompactOpenHomeoGroup (Space q) := by
  constructor
  · refine continuous_of_components ?_ ?_ ?_
    · have hc := continuous_onBase (q := q)
      convert CompactOpenHomeoGroup.continuous_comp.comp (hc.prodMap hc) using 1
      funext ⟨h, k⟩
      exact base_trans h k
    · intro b
      rw [continuous_iff_continuousAt]
      rintro ⟨h, k⟩
      have hc := CompactOpenHomeoGroup.continuous_comp.comp
        ((continuous_onWing (q := q) b).prodMap (continuous_onWing (q := q) (side h b)))
      apply hc.continuousAt.congr_of_eventuallyEq
      filter_upwards [(continuous_fst.continuousAt (x := (h, k))).tendsto (side_local h)]
        with p hp
      rw [wing_trans, show side p.1 = side h from hp]
      rfl
    rintro ⟨h, k⟩
    filter_upwards [(continuous_fst.continuousAt (x := (h, k))).tendsto (side_local h),
      (continuous_snd.continuousAt (x := (h, k))).tendsto (side_local k)] with p hp hk
    funext b
    rw [side_trans, side_trans, show side p.1 = side h from hp, show side p.2 = side k from hk]
  · refine continuous_of_components ?_ ?_ side_symm_local
    · exact CompactOpenHomeoGroup.continuous_symm.comp continuous_onBase
    intro b
    rw [continuous_iff_continuousAt]
    intro h
    have hc := CompactOpenHomeoGroup.continuous_symm.comp
      (continuous_onWing (q := q) (side h.symm b))
    apply hc.continuousAt.congr_of_eventuallyEq
    filter_upwards [side_symm_local h] with k hk
    rw [wing_inverse, hk]
    rfl

end TopologyByExample.DoubleRay
