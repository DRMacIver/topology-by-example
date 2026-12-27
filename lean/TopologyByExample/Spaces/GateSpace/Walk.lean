/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Segment
public import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# A small deformation to the central height

For a centre of positive radius and a prescribed open neighbourhood,
choose a strictly smaller radius close enough that the short radial
segment stays inside. By continuity and compactness of the time interval,
all nearby points then move inside this neighbourhood to the chosen
radius, the central height and the central labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.GateSpace.Motion

open Gate

variable {B : Type} [TopologicalSpace B] [MetrizableSpace B] [SecondCountableTopology B]
  [Nonempty B] {π : C(B, Parameters)} {x : X π} {u : I}

/-- Points eligible to move towards the centre. -/
abbrev Starts (x : X π) (u : I) := {y : X π // Eligible x u y}

/-- Simultaneously change the radius, height and labels. -/
def walk (z : Starts x u × I) : X π := place (z.1.property.segment z.2)

private theorem continuousAt_mix {Y : Type*} [TopologicalSpace Y]
    {f : Y → ℝ} {g : Y → I} {z : Y} {b : ℝ}
    (hf : ContinuousAt f z) (hg : ContinuousAt g z) :
    ContinuousAt (fun y ↦ mix (f y) b (g y)) z := by
  have hc := continuous_subtypeVal.continuousAt.comp hg
  exact ((continuousAt_const.sub hc).mul hf).add (hc.mul continuousAt_const)

theorem continuous_walk (x : X π) (u : I) :
    Continuous (walk : Starts x u × I → X π) := by
  refine continuous_iff_continuousAt.mpr fun z ↦ ?_
  have hy : ContinuousAt (fun w : Starts x u × I ↦ w.1.val) z :=
    continuous_subtypeVal.continuousAt.comp continuousAt_fst
  have e : Eligible x u z.1.val := z.1.property
  refine continuousAt_place (f := fun w : Starts x u × I ↦ w.1.property.segment w.2)
    (continuousAt_mix ((continuous_radius π).continuousAt.comp hy) continuousAt_snd)
    (fun _ ↦ continuousAt_mix ((continuousAt_height e.ne).comp
      (f := fun w : Starts x u × I ↦ w.1.val) hy) continuousAt_snd)
    (fun _ h ↦ (continuousAt_base e.ne (e.source_lt h)).comp
      (f := fun w : Starts x u × I ↦ w.1.val) hy) ?_
  intro _ h h' i
  have hw := (continuousAt_label i e.ne (e.source_pos h) (e.source_lt h')).comp
    (f := fun w : Starts x u × I ↦ w.1.val) hy
  change ContinuousAt (fun w : Starts x u × I ↦ labels x w.1.val w.2 i) z
  by_cases hx : 0 < height x ∧ height x < 1
  · simp only [labels, ite_eq_left hx]
    exact continuousAt_mix hw continuousAt_snd
  simp only [labels, ite_eq_right hx]
  exact hw

/-- The whole move gives a path in the prescribed set. -/
theorem joined_walk {U : Set (X π)} (y : Starts x u)
    (h : ∀ t, walk (y, t) ∈ U) : JoinedIn U y.val (walk (y, 1)) :=
  ⟨⟨⟨fun t ↦ walk (y, t), (continuous_walk x u).comp
    (continuous_const.prodMk continuous_id)⟩, y.property.segment_zero, rfl⟩, h⟩

private theorem choose_factor {U : Set (X π)} (hu : U ∈ 𝓝 x) :
    ∃ u : I, (u : ℝ) < 1 ∧ ∀ t : I, (u : ℝ) ≤ t → scale x t ∈ U := by
  have hc : Continuous (scale x) :=
    (continuous_scale π).comp (continuous_const.prodMk continuous_id)
  have hm : scale x ⁻¹' U ∈ 𝓝 (1 : I) :=
    hc.continuousAt.preimage_mem_nhds (by rw [scale_one]; exact hu)
  obtain ⟨a, ha, hv⟩ := exists_Ioc_subset_of_mem_nhds hm ⟨0, zero_lt_one⟩
  obtain ⟨u, hl, hr⟩ := exists_between ha
  exact ⟨u, hr, fun t ht ↦ hv ⟨hl.trans_le ht, t.property.2⟩⟩

/-- Some choice of final radius lets all sufficiently nearby points
move inside the specified open set. -/
theorem small_walk (hx : x ≠ apex π) {U : Set (X π)} (ho : IsOpen U) (hu : x ∈ U) :
    ∃ u : I, (u : ℝ) < 1 ∧ ∀ᶠ y in 𝓝 x, ∃ e : Eligible x u y,
      ∀ t, walk (⟨y, e⟩, t) ∈ U := by
  obtain ⟨u, h, hs⟩ := choose_factor (ho.mem_nhds hu)
  have he := eligible_mem hx h
  let c : Starts x u := ⟨x, mem_of_mem_nhds he⟩
  have hc : ({c} : Set (Starts x u)) ×ˢ (univ : Set I) ⊆ walk ⁻¹' U := by
    rintro ⟨y, t⟩ ⟨hy : y = c, -⟩
    subst y
    change place (c.property.segment t) ∈ U
    rw [Eligible.segment_self (x := x) c.property]
    apply hs
    change (u : ℝ) ≤ mix 1 u t
    calc
      (u : ℝ) = mix u u t := (mix_self _ _).symm
      _ ≤ _ := add_le_add_left
        (mul_le_mul_of_nonneg_left u.property.2 (sub_nonneg.mpr t.property.2)) _
  obtain ⟨A, T, ha, -, hA, hT, h'⟩ := generalized_tube_lemma isCompact_singleton isCompact_univ
    (ho.preimage (continuous_walk x u)) hc
  have hm := ha.mem_nhds (hA (mem_singleton c))
  have hi : IsInducing (fun z : Starts x u ↦ z.val) := IsEmbedding.subtypeVal.isInducing
  rw [hi.nhds_eq_comap c, mem_comap] at hm
  obtain ⟨V, hv, hV⟩ := hm
  refine ⟨u, h, ?_⟩
  filter_upwards [he, hv] with y e hy
  exact ⟨e, fun t ↦ h' (show ((⟨y, e⟩ : Starts x u), t) ∈ A ×ˢ T from
    ⟨hV hy, hT (mem_univ _)⟩)⟩

end TopologyByExample.GateSpace.Motion
