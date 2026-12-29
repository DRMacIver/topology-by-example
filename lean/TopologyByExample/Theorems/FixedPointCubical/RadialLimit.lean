/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.RadialSteps
public import Mathlib.Order.Filter.Ultrafilter.Defs

/-!
# Taking a common limit of radial sums

A single ultrafilter refining the tails of the natural numbers
chooses a limiting value for every point at once. Equations on
all sufficiently fine subdivisions pass to these values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Radial

open Metric Set Filter
open scoped Topology

variable {x y z : Pt} {k n : ℕ} {r : ℝ} {d : Pt → Pt → Bit} {U : Set Pt}

theorem uniform_ball (hl : ∀ x, ∃ U ∈ 𝓝 x, Law d U) (x : Pt) :
    ∃ r > 0, ∀ z ∈ closedBall 0 ‖x‖, Law d (ball z r) := by
  choose U hu hh using hl
  obtain ⟨r, hr, hs⟩ := lebesgue_number_lemma_of_metric
    (isCompact_closedBall (0 : Pt) ‖x‖) (fun i ↦ isOpen_interior (s := U i))
    (fun z _ ↦ mem_iUnion.mpr ⟨z, mem_interior_iff_mem_nhds.mpr (hu z)⟩)
  refine ⟨r, hr, fun z hz ↦ ?_⟩
  obtain ⟨i, hi⟩ := hs z hz
  have ht := hi.trans interior_subset
  exact fun _ _ _ ha hb hc ↦ hh i (ht ha) (ht hb) (ht hc)

theorem bit_limit (u : Ultrafilter ℕ) (f : ℕ → Bit) :
    ∃ b, ∀ᶠ n in u, f n = b := by
  rcases u.em (fun n ↦ f n = 0) with h | h
  · exact ⟨_, h⟩
  exact ⟨1, h.mono fun _ hn ↦ (show ∀ a : Bit, a ≠ 0 → a = 1 by decide) _ hn⟩

theorem potential (hl : ∀ x, ∃ U ∈ 𝓝 x, Law d U) :
    ∃ F : Pt → Bit, ∀ x, ∀ᶠ y in 𝓝 x, F x + d x y = F y := by
  let u := Ultrafilter.of (atTop : Filter ℕ)
  choose F hf using fun x ↦ bit_limit u (fun n ↦ pathSum d n x n)
  refine ⟨F, fun x ↦ ?_⟩
  obtain ⟨r, hr, hs⟩ := uniform_ball hl x
  filter_upwards [ball_mem_nhds x (half_pos hr)] with y hy
  obtain ⟨N, hN⟩ := exists_nat_gt (‖x‖ / (r / 2))
  have he : ∀ᶠ n : ℕ in u, N < n :=
    (eventually_gt_atTop N).filter_mono (Ultrafilter.of_le _)
  obtain ⟨n, ⟨hx', hy'⟩, hn⟩ := (((hf x).and (hf y)).and he).exists
  have hp : 0 < n := (Nat.zero_le _).trans_lt hn
  have hh : ‖x‖ / n < r / 2 := by
    rw [div_lt_iff₀ (by positivity : 0 < (n : ℝ)), mul_comm]
    exact (div_lt_iff₀ (half_pos hr)).mp (hN.trans (by exact_mod_cast hn))
  have h := path_compare hp hh (mem_ball.mp hy) hs le_rfl
  rwa [knot_end hp, knot_end hp, hx', hy'] at h

end TopologyByExample.FixedPointIndex.Cubical.Radial
