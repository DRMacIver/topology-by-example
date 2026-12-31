/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Axis
public import TopologyByExample.Theorems.FixedPointCancellation.Collapse
public import TopologyByExample.Theorems.FixedPointCancellation.ChargePath
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Local Lefschetz contributions of isolated affine fixed points

Reduce along a chain of regular linear segments, then collapse
all contracting directions. The contribution is one for the
constant germ and minus one for the expanding axis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation

open Lefschetz

variable {n : ℕ} {X : Type} [MetricSpace X] [CompactSpace X] [CWComplexSpace X]
  {f : C(X, X)} {e : D n → X} {x : D n} {A : D n →ₗ[ℝ] D n}
  {d : Side} {a : ℝ} {T : Sweep.V n →ₗ[ℝ] Sweep.V n}

theorem Germ.reduced_charge (I : Index X) (he : IsOpenEmbedding e)
    (hg : Germ f e x (d.reduced n)) : I.eval {e x} f = d.charge := by
  let c := e ∘ Homeomorph.addLeft x
  have hc : IsOpenEmbedding c := he.comp (Homeomorph.addLeft x).isOpenEmbedding
  have hx : c 0 = e x := congrArg e (add_zero x)
  rw [← hx]
  cases d with
  | left =>
    apply axis_charge I hc
    filter_upwards [hg.centred] with y hy
    exact hy
  | right =>
    apply I.locally_constant
    rw [← hc.map_nhds_eq, Filter.eventually_map]
    filter_upwards [hg.centred] with y hy
    have hz : Side.right.reduced n y = 0 := by
      change (((0 : ℝ) * y.1.1, (0 : ℝ)), (0 : Sweep.V n)) = _
      rw [zero_mul]
      rfl
    rw [hz] at hy
    exact hy

theorem Germ.side_charge (I : Index X) (he : IsOpenEmbedding e) (hg : Germ f e x A)
    (ha : a = 1 / 2 ∨ a = -(1 / 2)) (_ht : Regular T) (hc : Contracts T)
    (hr : Connects A ((d.diagonal a).prodMap T)) : I.eval {e x} f = d.charge := by
  obtain ⟨_, h₁, h⟩ := hg.charge_path I he hr
  obtain ⟨_, h₂, hg'⟩ := h.charge_step I he (d.collapse ha hc)
  exact h₁.trans (h₂.trans (hg'.reduced_charge I he))

theorem FiniteAffine.charge {h : X ≃ₜ X} {S : Set (D n)} (I : Index X)
    (hf : FiniteAffine h e S) (hx : x ∈ S) :
    I.eval {e x} ⟨h, h.continuous⟩ = -1 ∨ I.eval {e x} ⟨h, h.continuous⟩ = 1 := by
  obtain ⟨A, hg⟩ := hf.affine _ hx
  obtain ⟨d, a, T, ha, ht, hc, hr⟩ := (hf.regular hg).normal
  have hq := Germ.side_charge (f := ⟨h, h.continuous⟩) I hf.chart hg ha ht hc hr
  rw [hq]
  cases d <;> simp [Side.charge]

assert_standard_axioms Germ.side_charge
assert_standard_axioms FiniteAffine.charge

end TopologyByExample.FixedPointIndex.Cancellation
