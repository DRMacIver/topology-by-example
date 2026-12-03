/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrueferCorridorGate
public import TopologyByExample.Theorems.BrownMonotoneEngulfing
public import TopologyByExample.Theorems.SeparatedRealSubsets

/-!
# Moving compact fibre envelopes into the strip

An open coordinate rectangle is a plane. A compact subset can therefore be
compressed into any nonempty open part of the rectangle by an ambient
homeomorphism supported inside it. Applied to a pair of nested fibre tubes, this
moves the smaller tube into the dense open strip. The larger tube has the same
origin trace, so every other origin remains fixed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

/-- An open Cartesian rectangle has an explicit plane coordinate. -/
def rectanglePlaneCoordinate {a b c d : ℝ} (hab : a < b) (hcd : c < d) :
    (Ioo a b ×ˢ Ioo c d) ≃ₜ (ℝ × ℝ) :=
  (Homeomorph.Set.prod _ _).trans
    ((SeparatedRealSubsets.intervalReal a b hab).prodCongr
      (SeparatedRealSubsets.intervalReal c d hcd))

variable {Y : Type*} [TopologicalSpace Y] [T2Space Y]

/-- A compact set in an open plane can be moved into any nonempty relatively open patch,
with every point outside the plane fixed. -/
theorem exists_compression_into_open {V B K : Set Y} (hV : IsOpen V)
    (e : V ≃ₜ ℝ × ℝ) (hK : IsCompact K) (hKV : K ⊆ V)
    (hB : IsOpen B) (hne : (V ∩ B).Nonempty) :
    ∃ h : Y ≃ₜ Y, EqOn h id Vᶜ ∧ h '' K ⊆ B := by
  obtain ⟨p, hpV, hpB⟩ := hne
  let q : V := ⟨p, hpV⟩
  let e' := e.trans (Homeomorph.addRight (-e q))
  have hcenter : (e'.symm 0 : Y) = p := by
    have : e' q = 0 := by simp [e']
    have heq : e'.symm 0 = q := e'.injective (by rw [e'.apply_symm_apply, this])
    exact congrArg Subtype.val heq
  apply BrownMonotone.exists_compression_of_open_chart hV e' hK hKV
  rw [hcenter]
  exact hB.mem_nhds hpB

/-- A transported open rectangle is a plane without any ambient straightening hypothesis. -/
def transportedRectangleCoordinate {f : ℝ × ℝ → Y} (hf : IsOpenEmbedding f)
    {a b c d : ℝ} (hab : a < b) (hcd : c < d) :
    (f '' (Ioo a b ×ˢ Ioo c d)) ≃ₜ (ℝ × ℝ) :=
  (hf.isEmbedding.homeomorphImage _).symm.trans (rectanglePlaneCoordinate hab hcd)

/-- A compact set in a transported coordinate rectangle can be moved into a dense open
set, while fixing the complement of that rectangle. -/
theorem exists_rectangle_compression {f : ℝ × ℝ → Y} (hf : IsOpenEmbedding f)
    {a b c d : ℝ} (hab : a < b) (hcd : c < d)
    {K M : Set Y} (hK : IsCompact K)
    (hKV : K ⊆ f '' (Ioo a b ×ˢ Ioo c d)) (hM : IsOpen M) (hdense : Dense M) :
    ∃ h : Y ≃ₜ Y, EqOn h id (f '' (Ioo a b ×ˢ Ioo c d))ᶜ ∧ h '' K ⊆ M := by
  have hV : IsOpen (f '' (Ioo a b ×ˢ Ioo c d)) :=
    hf.isOpenMap _ (isOpen_Ioo.prod isOpen_Ioo)
  have hne : (f '' (Ioo a b ×ˢ Ioo c d)).Nonempty :=
    ((nonempty_Ioo.mpr hab).prod (nonempty_Ioo.mpr hcd)).image f
  exact exists_compression_into_open hV (transportedRectangleCoordinate hf hab hcd)
    hK hKV hM (hdense.inter_open_nonempty _ hV hne)

variable {X : Type*} [TopologicalSpace X]

/-- A smaller closed fibre tube lies in the open rectangle of every larger width. -/
theorem fibreTube_subset_open_rectangle (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {ε η : ℝ} (hεη : ε < η) :
    fibreTube e t ε ⊆ planeCoordinate e ⁻¹'
      (Ioo (-(fibreHalfLine t : ℝ) - η) η ×ˢ Ioo (-η) η) := by
  intro p hp
  rcases hp with ⟨⟨hx, hx'⟩, hy, hy'⟩
  exact ⟨⟨by linarith, hx'.trans_lt hεη⟩, by linarith, hy'.trans_lt hεη⟩

/-- A compact fibre envelope can be moved wholly into the dense open strip by a motion
supported in any strictly larger tube. This constructs the motion from retained coordinates. -/
theorem exists_fibreTube_compression (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {j : Attached e → Y} (hj : IsOpenEmbedding j)
    {ε η : ℝ} (hε : 0 < ε) (hεη : ε < η)
    {M : Set Y} (hM : IsOpen M) (hdense : Dense M) :
    ∃ h : Y ≃ₜ Y, EqOn h id (j '' fibreTube e t η)ᶜ ∧
      h '' (j '' fibreTube e t ε) ⊆ M := by
  let f := j ∘ (planeCoordinate e).symm
  have hf : IsOpenEmbedding f := hj.comp (planeCoordinate e).symm.isOpenEmbedding
  have hη : 0 < η := hε.trans hεη
  have hu : (0 : ℝ) ≤ fibreHalfLine t := (fibreHalfLine t).property
  have hab : -(fibreHalfLine t : ℝ) - η < η := by
    linarith
  have hcd : -η < η := by linarith
  have hKV : j '' fibreTube e t ε ⊆
      f '' (Ioo (-(fibreHalfLine t : ℝ) - η) η ×ˢ Ioo (-η) η) := by
    rintro _ ⟨p, hp, rfl⟩
    exact ⟨planeCoordinate e p, fibreTube_subset_open_rectangle e t hεη hp, by simp [f]⟩
  obtain ⟨h, hfix, hinto⟩ := exists_rectangle_compression hf hab hcd
    ((isCompact_fibreTube e t ε).image hj.continuous) hKV hM hdense
  refine ⟨h, ?_, hinto⟩
  intro y hy
  apply hfix
  rintro ⟨p, hp, rfl⟩
  apply hy
  refine ⟨(planeCoordinate e).symm p, ?_, rfl⟩
  rw [fibreTube, mem_preimage, Homeomorph.apply_symm_apply]
  exact ⟨⟨hp.1.1.le, hp.1.2.le⟩, hp.2.1.le, hp.2.2.le⟩

variable {A : Type*} [TopologicalSpace A] [Countable A]

/-- Inside any prescribed neighborhood, a fibre envelope can be moved into the strip
while fixing all origins outside that envelope. The motion also fixes the complement of
a larger compact envelope contained in the prescribed neighborhood. -/
theorem exists_origin_preserving_compression (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {j : Attached e → Y} (hj : IsOpenEmbedding j)
    {o : A → Y} (ho : IsClosedEmbedding o)
    {U M : Set Y} (hU : IsOpen U) (hhead : (j ∘ fibre e) '' Iic t ⊆ U)
    (hM : IsOpen M) (hdense : Dense M) :
    ∃ ε η : ℝ, ∃ h : Y ≃ₜ Y, 0 < ε ∧ ε < η ∧
      j '' fibreTube e t η ⊆ U ∧
      o ⁻¹' (j '' fibreTube e t ε) = o ⁻¹' (j '' fibreTube e t η) ∧
      EqOn h id (j '' fibreTube e t η)ᶜ ∧
      h '' (j '' fibreTube e t ε) ⊆ M ∧
      (∀ a, o a ∉ j '' fibreTube e t ε → h (o a) = o a) := by
  have hpre : fibre e '' Iic t ⊆ j ⁻¹' U := by
    rintro _ ⟨s, hs, rfl⟩
    exact hhead ⟨s, hs, rfl⟩
  obtain ⟨δ, hδ, hδU⟩ := exists_fibreTube_subset e t (hU.preimage hj.continuous) hpre
  have hB : (fibreGauge e t '' (j ⁻¹' range o)).Countable :=
    ((countable_range o).preimage hj.injective).image _
  obtain ⟨ε, hε, havoid⟩ := exists_width_avoiding hB hδ
  obtain ⟨η, hεη, hηδ, htrace⟩ := exists_larger_width_same_trace e t hj ho hε.2 havoid
  obtain ⟨h, hfix, hinto⟩ := exists_fibreTube_compression e t hj hε.1 hεη hM hdense
  refine ⟨ε, η, h, hε.1, hεη, ?_, htrace, hfix, hinto, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    apply hδU
    rw [fibreTube_eq_sublevel] at hp ⊢
    exact hp.trans hηδ.le
  · intro a ha
    apply hfix
    intro hamem
    exact ha (show a ∈ o ⁻¹' (j '' fibreTube e t ε) from htrace.symm ▸ hamem)

end TopologyByExample.PrueferAttachment
