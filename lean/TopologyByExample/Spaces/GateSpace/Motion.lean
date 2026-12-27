/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateSpace.Tips
public import TopologyByExample.Spaces.GateSpace.Scale

/-!
# Label comparisons near positive radius

Near an intermediate height each active label of the centre stays
active, and each label of value one at a nearby point also has value
one at the centre. The second implication uses local finiteness to
exclude all labels of smaller value simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.GateSpace.Motion

open Gate

variable {B : Type} [TopologicalSpace B] [MetrizableSpace B] [SecondCountableTopology B]
  [Nonempty B] {π : C(B, Parameters)} {x : X π}

/-- Conditions allowing a straight move from a nearby point towards
the centre's height and labels, with fixed base and decreasing radius. -/
structure Eligible (x : X π) (u : I) (y : X π) : Prop where
  /-- The starting point has positive radius. -/
  ne : y ≠ apex π
  /-- The prescribed final radius is available. -/
  lower : radius x * u ≤ radius y
  /-- Positive centre height forces positive starting height. -/
  pos : 0 < height x → 0 < height y
  /-- If the centre is off the trunk, so is the starting point. -/
  below : height x < 1 → height y < 1
  /-- At intermediate centre height the central support persists. -/
  support : 0 < height x → height x < 1 → ∀ i, 0 < (raw x).w i → 0 < (raw y).w i
  /-- At intermediate centre height any maximal label was maximal at the centre. -/
  maximal : 0 < height x → height x < 1 → ∀ i, (raw y).w i = 1 → (raw x).w i = 1

private theorem near_support (hx : x ≠ apex π) (hh : 0 < height x) (hh' : height x < 1) :
    ∀ᶠ y in 𝓝 x, ∀ i, (0 < (raw x).w i → 0 < (raw y).w i) ∧
      ((raw y).w i = 1 → (raw x).w i = 1) := by
  obtain ⟨N, hN⟩ := locally_finite x hx
  have hp : ∀ᶠ y in 𝓝 x, ∀ i ∈ Iio N, (0 < (raw x).w i → 0 < (raw y).w i) ∧
      ((raw y).w i = 1 → (raw x).w i = 1) := by
    refine (eventually_all_finite (finite_lt_nat N)).mpr fun i _ ↦ ?_
    have hc := continuousAt_label i hx hh hh'
    apply Eventually.and
    · by_cases h : 0 < (raw x).w i
      · filter_upwards [hc.eventually (lt_mem_nhds h)] with _ h' _
        exact h'
      exact Eventually.of_forall fun _ h' ↦ (h h').elim
    · rcases ((raw x).wt i).2.lt_or_eq with h | h
      · filter_upwards [hc.eventually (gt_mem_nhds h)] with _ h' he
        exact (ne_of_lt h' he).elim
      exact Eventually.of_forall fun _ _ ↦ h
  have ha := amp_pos.mpr ⟨hh, hh'⟩
  have hc := continuous_amp.continuousAt.comp (continuousAt_height hx)
  filter_upwards [hp, hN, hc.eventually (lt_mem_nhds ha)] with y hy hn h i
  rcases lt_or_ge i N with hi | hi
  · exact hy i hi
  constructor
  · intro h'
    exact ((mul_pos ha h').ne' (hN.self_of_nhds i hi)).elim
  · intro h'
    exact ((mul_pos (show 0 < amp (height y) from h)
      (show 0 < (raw y).w i by rw [h']; exact zero_lt_one)).ne' (hn i hi)).elim

/-- All sufficiently nearby points can be moved to any prescribed
strictly smaller radius and the centre height. -/
theorem eligible_mem (hx : x ≠ apex π) {u : I} (hu : (u : ℝ) < 1) :
    {y | Eligible x u y} ∈ 𝓝 x := by
  have hr := (radius_pos_iff x).mpr hx
  have hs := (continuous_radius π).continuousAt.eventually
    (lt_mem_nhds (mul_lt_of_lt_one_right hr hu))
  have hp : ∀ᶠ y in 𝓝 x, 0 < height x → 0 < height y := by
    by_cases h : 0 < height x
    · filter_upwards [(continuousAt_height hx).eventually (lt_mem_nhds h)] with _ h' _
      exact h'
    exact Eventually.of_forall fun _ h' ↦ (h h').elim
  have hb : ∀ᶠ y in 𝓝 x, height x < 1 → height y < 1 := by
    by_cases h : height x < 1
    · filter_upwards [(continuousAt_height hx).eventually (gt_mem_nhds h)] with _ h' _
      exact h'
    exact Eventually.of_forall fun _ h' ↦ (h h').elim
  have hl : ∀ᶠ y in 𝓝 x, 0 < height x → height x < 1 → ∀ i,
      (0 < (raw x).w i → 0 < (raw y).w i) ∧ ((raw y).w i = 1 → (raw x).w i = 1) := by
    by_cases h : 0 < height x ∧ height x < 1
    · filter_upwards [near_support hx h.1 h.2] with _ h' _ _
      exact h'
    exact Eventually.of_forall fun _ h' h'' ↦ (h ⟨h', h''⟩).elim
  filter_upwards [hs, hp, hb, hl] with y hr' hp' hb' hl'
  exact ⟨(radius_pos_iff y).mp ((mul_nonneg hr.le u.property.1).trans_lt hr'),
    le_of_lt hr', hp', hb', fun h h' i ↦ (hl' h h' i).1, fun h h' i ↦ (hl' h h' i).2⟩

end TopologyByExample.GateSpace.Motion
