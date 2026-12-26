/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.UniversalHI.Sheets
public import TopologyByExample.Spaces.UniversalHI.Components
import Mathlib.Tactic.Linarith

/-!
# A component of the three sheets projecting onto the base

From any clopen colouring form a colour at each point of the base. If two consecutive
sheets have the same colour, keep the remaining colour. This rule gives a continuous
colouring even at the two ends of the three-sheet strip. On a connected base the
colour is constant, which forces the component over a single-sheet point to project
onto the entire base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.UniversalHI

variable {X : Type*} [TopologicalSpace X]

theorem colour_separation [T2Space X] {Z G : Set X} {z : X}
    (hz : IsCompact Z) (hx : z ∈ Z) (hg : IsClosed G) (hd : Disjoint (connectedComponentIn Z z) G) :
    ∃ c : X → Bool, ContinuousOn c Z ∧ c z = true ∧ ∀ w ∈ G, c w = false := by
  have : CompactSpace Z := isCompact_iff_compactSpace.mp hz
  let x : Z := ⟨z, hx⟩
  have h : ∀ y ∈ ({x} : Set Z), ∀ w ∈ (Subtype.val : Z → X) ⁻¹' G,
      w ∉ connectedComponent y := by
    rintro y (rfl : y = x) w hw hw'
    exact disjoint_left.mp hd (by rw [connectedComponentIn_eq_image hx]; exact ⟨w, hw', rfl⟩) hw
  obtain ⟨C, hc, hx', hd'⟩ :=
    clopen_separation isClosed_singleton (hg.preimage continuous_subtypeVal) h
  refine ⟨(Subtype.val '' C).boolIndicator, ?_, ?_, ?_⟩
  · rwa [continuousOn_boolIndicator_iff_isClopen, preimage_image_eq _ Subtype.val_injective]
  · exact (mem_iff_boolIndicator _ _).mp ⟨x, hx' rfl, rfl⟩
  · intro w hw
    apply (notMem_iff_boolIndicator _ _).mp
    rintro ⟨y, hy, rfl⟩
    exact disjoint_left.mp hd' hy hw

/-- The graph of the three-sheet relation for a specified test. -/
def sheets (f : X → ℝ) : Set (X × unitInterval) := {p | Allowed (f p.1) p.2}

variable {f : X → ℝ} {c : X × unitInterval → Bool}

theorem closed_sheets (hf : Continuous f) : IsClosed (sheets f) :=
  isClosed_allowed (hf.comp continuous_fst) continuous_snd

private def vote (p : Bool × Bool × Bool) : Bool :=
  if p.1 = p.2.1 then p.2.2 else p.1

private def colour (f : X → ℝ) (c : X × unitInterval → Bool) (x : X) : Bool :=
  vote (c (x, 0), c (x, middle (f x)), c (x, 1))

omit [TopologicalSpace X] in
private theorem colour_left {x : X} (h : f x ≤ -3) : colour f c x = c (x, 0) := by
  simp only [colour, vote, middle_one (show f x ≤ -2 from by linarith)]
  split
  · exact Eq.symm (by assumption)
  · rfl

omit [TopologicalSpace X] in
private theorem colour_right {x : X} (h : 3 ≤ f x) : colour f c x = c (x, 1) := by
  simp [colour, vote, middle_zero (show 2 ≤ f x from by linarith)]

private theorem continuous_colour (hf : Continuous f) (hc : ContinuousOn c (sheets f)) :
    Continuous (colour f c) := by
  let A := {x | f x ≤ -3}
  let B := {x | 3 ≤ f x}
  let M := {x | f x ∈ Icc (-3) 3}
  have hA : IsClosed A := isClosed_le hf continuous_const
  have hB : IsClosed B := isClosed_le continuous_const hf
  have hM : IsClosed M := isClosed_Icc.preimage hf
  have hl : Continuous (fun x : X ↦ (x, (0 : unitInterval))) :=
    continuous_id.prodMk continuous_const
  have hr : Continuous (fun x : X ↦ (x, (1 : unitInterval))) :=
    continuous_id.prodMk continuous_const
  have hm : Continuous (fun x ↦ (x, middle (f x))) :=
    continuous_id.prodMk (continuous_middle.comp hf)
  have ha : ContinuousOn (colour f c) A := by
    have h : MapsTo (fun x ↦ (x, 0)) A (sheets f) :=
      fun _ hx ↦ .inl ⟨(show _ ≤ (-3 : ℝ) from hx).trans (by norm_num), rfl⟩
    exact (hc.comp hl.continuousOn h).congr fun _ hx ↦ colour_left hx
  have hb : ContinuousOn (colour f c) B := by
    have h : MapsTo (fun x ↦ (x, 1)) B (sheets f) :=
      fun _ hx ↦ .inr (.inr ⟨le_trans (by norm_num : (-3 : ℝ) ≤ 3) hx, rfl⟩)
    exact (hc.comp hr.continuousOn h).congr fun _ hx ↦ colour_right hx
  have hm' : ContinuousOn (colour f c) M := by
    have h₁ := hc.comp (hl.continuousOn (s := M)) (fun _ hx ↦ .inl ⟨hx.2, rfl⟩)
    have h₂ := hc.comp (hm.continuousOn (s := M)) (fun _ hx ↦ .inr (.inl ⟨hx, rfl⟩))
    have h₃ := hc.comp (hr.continuousOn (s := M)) (fun _ hx ↦ .inr (.inr ⟨hx.1, rfl⟩))
    have hv : Continuous vote := continuous_of_discreteTopology
    exact hv.comp_continuousOn (h₁.prodMk (h₂.prodMk h₃))
  have he : A ∪ B ∪ M = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases h : f x ≤ -3
    · exact .inl (.inl h)
    by_cases h' : 3 ≤ f x
    · exact .inl (.inr h')
    exact .inr ⟨le_of_not_ge h, le_of_not_ge h'⟩
  rw [← continuousOn_univ, ← he]
  exact (ha.union_of_isClosed hb hA hB).union_of_isClosed hm' (hA.union hB) hM

/-- The component attached at an extreme point projects onto the entire base. -/
theorem component_covers [T2Space X] [CompactSpace X] [PreconnectedSpace X]
    (hf : Continuous f) {x : X} (hx : f x < -3) (y : X) :
    ∃ t : unitInterval, (y, t) ∈ connectedComponentIn (sheets f) (x, 0) := by
  by_contra h
  have hd : Disjoint (connectedComponentIn (sheets f) (x, 0)) (Prod.fst ⁻¹' {y}) := by
    rw [disjoint_left]
    rintro ⟨z, t⟩ hz (rfl : z = y)
    exact h ⟨t, hz⟩
  have hx' : (x, 0) ∈ sheets f := .inl ⟨by dsimp; linarith, rfl⟩
  obtain ⟨c, hc, hc', hc''⟩ := colour_separation (closed_sheets hf).isCompact hx'
    (isClosed_singleton.preimage continuous_fst) hd
  have he := (continuous_colour hf hc).isConst_of_preconnectedSpace x y
  rw [colour_left hx.le, hc'] at he
  have hz (u : unitInterval) : c (y, u) = false := hc'' _ rfl
  simp [colour, vote, hz] at he

end TopologyByExample.UniversalHI
