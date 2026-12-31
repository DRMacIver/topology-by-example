/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Setup
public import TopologyByExample.Theorems.FixedPointCancellation.SideCharge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The affine models give the endpoint estimates

For a specified local index the regular path ends at the corresponding
model. Its two plane coordinates give the required graph and shear.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

open ChartStrip Lefschetz

variable {n : ℕ} {X : Type} [MetricSpace X]
  {e : D n → X} {f : X ≃ₜ X} {d : Side} {S : Set (D n)}

/-- Horizontal coordinate of an endpoint. -/
def Side.coord : Side → ℝ
  | .left => 0
  | .right => 1

/-- Group the first two coordinates into a pair. -/
def pairAxes (n : ℕ) : Space n ≃ₜ D n :=
  (Homeomorph.prodAssoc ℝ ℝ (Sweep.V n)).symm

theorem Side.near (d : Side) :
    ∀ᶠ s in 𝓝 d.coord, d.rise * (s - d.coord) = tent s := by
  cases d with
  | left =>
    filter_upwards [gt_mem_nhds (show Side.left.coord < 1 / 2 by norm_num [coord])] with s hs
    rw [tent_left (le_of_lt hs), coord, rise]
    ring
  | right =>
    filter_upwards [lt_mem_nhds (show 1 / 2 < Side.right.coord by norm_num [coord])] with s hs
    rw [tent_right (le_of_lt hs), coord, rise]
    ring

theorem Germ.edge {a : ℝ} {T : Sweep.V n →ₗ[ℝ] Sweep.V n} (hc : Contracts T)
    (h : Germ f e ((d.coord, 0), 0) ((d.plane a).prodMap T)) :
    ∀ᶠ p in 𝓝 (d.coord, 0, 0), EdgeLaw f (e ∘ pairAxes n) p := by
  let q : Space n := (d.coord, 0, 0)
  have ht : Tendsto (pairAxes n) (𝓝 q) (𝓝 ((d.coord, 0), 0)) :=
    (pairAxes n).continuous.tendsto q
  filter_upwards [ht.eventually h, (continuous_fst.tendsto q).eventually d.near]
    with ⟨s, z, w⟩ hg hs
  change f (e ((s, z), w)) =
    e ((d.coord + (1 * (s - d.coord) + 1 / 4 * (z - 0)),
        0 + (d.rise * (s - d.coord) + a * (z - 0))), 0 + T (w - 0)) at hg
  change d.rise * (s - d.coord) = tent s at hs
  refine ⟨tent s + a * z, T w, ?_, fun he ↦ ?_, hc w⟩
  · change f (e ((s, z), w)) = e ((s + z / 4, tent s + a * z), T w)
    rw [hg, hs, zero_add, zero_add, sub_zero, sub_zero,
      show d.coord + (1 * (s - d.coord) + 1 / 4 * z) = s + z / 4 by ring]
  change z = 0 at he
  rw [he, mul_zero, add_zero]

theorem Side.charge_injective : Function.Injective Side.charge := by
  intro d d'
  cases d <;> cases d' <;> norm_num [charge]

/-- The local index determines which of the two models to install. -/
theorem FiniteAffine.endpoint_path [CompactSpace X] [CWComplexSpace X] (I : Index X)
    (h : FiniteAffine f e S) (hx : ((d.coord, 0), 0) ∈ S)
    (hj : I.eval {e ((d.coord, 0), 0)} ⟨f, f.continuous⟩ = d.charge) :
    ∃ (A : D n →ₗ[ℝ] D n) (a : ℝ) (T : Sweep.V n →ₗ[ℝ] Sweep.V n),
      Germ f e ((d.coord, 0), 0) A ∧ Connects A ((d.plane a).prodMap T) ∧ Contracts T := by
  obtain ⟨A, hg⟩ := h.affine _ hx
  obtain ⟨d', a, T, ha, ht, hc, hr⟩ := (h.regular hg).normal
  have he := Germ.side_charge (f := ⟨f, f.continuous⟩) I h.chart hg ha ht hc hr
  have hd := Side.charge_injective (he.symm.trans hj)
  subst d'
  exact ⟨A, a, T, hg, hr.trans ((d.strip_leg ha).connects.prod_left ht), hc⟩

end TopologyByExample.FixedPointIndex.Cancellation
