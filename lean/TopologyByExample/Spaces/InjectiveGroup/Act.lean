/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Controls
import Mathlib.Tactic.Linarith

/-!
# The isometric action on the completion

For each fixed control, extend the isometry from simple events. Approximation
of a single argument by a cylinder then gives joint continuity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

open UniformSpace
noncomputable section

variable {B : Base}

theorem orbit_dist (b : Controls B) (e f : Event B.extend) :
    dist (orbit b e) (orbit b f) = dist e f := by
  refine dense_embed.induction_on b (isClosed_eq
    ((uc_orbit e).continuous.dist (uc_orbit f).continuous) continuous_const) ?_
  intro a
  rw [orbit_embed, orbit_embed, Completion.dist_eq, move_dist]

theorem orbit_add (b : Controls B) (e f : Event B.extend) :
    orbit b (e + f) = orbit b e + orbit b f := by
  refine dense_embed.induction_on b (isClosed_eq (uc_orbit _).continuous
    ((uc_orbit e).continuous.add (uc_orbit f).continuous)) ?_
  intro a
  rw [orbit_embed, orbit_embed, orbit_embed, move_sum, Completion.coe_add]

/-- The action of complete controls on the completed group. -/
def act (b : Controls B) : EventGroup B.extend → EventGroup B.extend :=
  Completion.extension (orbit b)

theorem act_coe (b : Controls B) (e : Event B.extend) : act b e = orbit b e :=
  Completion.extension_coe (Isometry.of_dist_eq (orbit_dist b)).uniformContinuous _

theorem act_embed (b : ℕ → Event B) (e : Event B.extend) :
    act (embed b) (e : EventGroup B.extend) = (move b e : EventGroup B.extend) :=
  (act_coe _ _).trans (orbit_embed b e)

theorem cont_fixed (b : Controls B) : Continuous (act b) := Completion.continuous_extension

theorem act_dist (b : Controls B) (x y : EventGroup B.extend) :
    dist (act b x) (act b y) = dist x y := by
  have h := cont_fixed b
  refine Completion.induction_on₂ x y (isClosed_eq
    ((h.comp continuous_fst).dist (h.comp continuous_snd)) continuous_dist) ?_
  intro e f
  rw [act_coe, act_coe, orbit_dist, Completion.dist_eq]

theorem act_sum (b : Controls B) (x y : EventGroup B.extend) :
    act b (x + y) = act b x + act b y := by
  have h := cont_fixed b
  refine Completion.induction_on₂ x y (isClosed_eq (h.comp continuous_add)
    ((h.comp continuous_fst).add (h.comp continuous_snd))) ?_
  intro e f
  rw [← Completion.coe_add, act_coe, act_coe, act_coe, orbit_add]

theorem continuous_act : Continuous (fun p : Controls B × EventGroup B.extend ↦ act p.1 p.2) := by
  refine continuous_iff_continuousAt.mpr ?_
  rintro ⟨b, x⟩
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  obtain ⟨e, he⟩ := Completion.denseRange_coe.exists_dist_lt x (show 0 < ε / 4 by positivity)
  have hx : ∀ᶠ p : Controls B × EventGroup B.extend in 𝓝 (b, x), dist p.2 x < ε / 4 :=
    Metric.tendsto_nhds.mp continuous_snd.continuousAt _ (by positivity)
  have hb : ∀ᶠ p : Controls B × EventGroup B.extend in 𝓝 (b, x),
      dist (orbit p.1 e) (orbit b e) < ε / 4 :=
    Metric.tendsto_nhds.mp ((uc_orbit e).continuous.comp continuous_fst).continuousAt
      _ (by positivity)
  filter_upwards [hx, hb] with p hp hq
  have ht := dist_triangle4 (act p.1 p.2) (act p.1 e) (act b e) (act b x)
  rw [act_dist, act_dist, act_coe, act_coe, dist_comm _ x] at ht
  change dist (act p.1 p.2) (act b x) < ε
  linarith only [ht, hp, hq, he, dist_triangle p.2 x (e : EventGroup B.extend)]

end
end TopologyByExample.InjectiveGroup
