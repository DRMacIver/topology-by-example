/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphPerturb

/-!
# Fitting one pair without changing marked fibres

Adjust the horizontal coordinate and the vertical offset by two
multiples of a single bump. Both changes tend to zero as the pair
approaches the graph of the current skew map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Pulse

theorem away {P : Set ℝ} (hp : P.Finite) {x : ℝ} (hx : x ∉ P) :
    ∃ b : Pulse, (∀ t ∈ P, t ∉ tsupport b.f) ∧ ∀ᶠ y in 𝓝 x, b.f y = 1 := by
  obtain ⟨b, hb, hc⟩ := at_point (hp.isClosed.isOpen_compl.mem_nhds hx)
  exact ⟨b, fun _ ht hs ↦ hb hs ht, hc⟩

theorem zero {b : Pulse} {x : ℝ} (h : x ∉ tsupport b.f) : b.f x = 0 :=
  image_eq_zero_of_notMem_tsupport h

end Pulse

namespace Draft

variable {P : Set ℝ} {d : Draft} {U : Set Draft}

private noncomputable def corrections (d : Draft) (z : Plane × Plane) : Draft × ℝ × ℝ × ℝ :=
  (d, z.2.1 - d.axis z.1.1, 0, z.2.2 - (d.skew z.1).2)

private theorem corrections_continuous (d : Draft) : Continuous (corrections d) :=
  continuous_const.prodMk
    ((continuous_snd.fst.sub (d.axis.continuous.comp continuous_fst.fst)).prodMk
      (continuous_const.prodMk
        (continuous_snd.snd.sub (d.skew.continuous.comp continuous_fst).snd)))

private theorem corrections_self (d : Draft) (p : Plane) :
    corrections d (p, d.skew p) = (d, 0, 0, 0) := by
  change (d, d.axis p.1 - d.axis p.1, (0 : ℝ), (d.skew p).2 - (d.skew p).2) = _
  simp

private theorem fit {p q : Plane} {e : Draft} {b : Pulse} (hb : b.f p.1 = 1)
    (h : Perturbed d e b (q.1 - d.axis p.1) 0 (q.2 - (d.skew p).2)) : e.skew p = q := by
  refine Prod.ext ?_ ?_
  · change e.axis p.1 = q.1
    rw [h.axis, hb, mul_one, add_sub_cancel]
  rw [Skew.snd, Rise.apply, h.bias, h.scale, hb, zero_mul, add_zero, mul_one, ← add_assoc]
  exact add_sub_cancel _ _

theorem interpolate (hp : P.Finite) (hu : U ∈ 𝓝 d) {p : Plane} (hx : p.1 ∉ P) :
    ∀ᶠ z : Plane × Plane in 𝓝 (p, d.skew p),
      ∃ e ∈ U, Frozen P d e ∧ e.skew z.1 = z.2 := by
  obtain ⟨b, hb, hc⟩ := Pulse.away hp hx
  have ht := (corrections_continuous d).tendsto (p, d.skew p)
  rw [corrections_self] at ht
  have hv : Continuous (fun z : Plane × Plane ↦ z.1.1) := continuous_fst.fst
  filter_upwards [ht.eventually (perturb hu b), (hv.tendsto _).eventually hc] with z hz hw
  obtain ⟨e, he, ht'⟩ := hz
  exact ⟨e, he, ht'.frozen (fun t h ↦ Pulse.zero (hb t h)), fit hw ht'⟩

end Draft

end TopologyByExample.JonesGraph
