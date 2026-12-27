/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinParameters

/-!
# Continuous displacements by small shears

Successive small adjustments are normalized at their intermediate points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

namespace Shear

variable {A : Finset V} {x : V} {z : Bool} {p : V → V}

/-- A displacement that can be realized by motions converging to the identity.
When z is true, all first coordinates must be preserved. -/
def Local (A : Finset V) (x : V) (z : Bool) (p : V → V) : Prop :=
  ∃ g : V → Motion, Tendsto g (𝓝 x) (𝓝 1) ∧
    ∀ᶠ y in 𝓝 x, g y x = p y ∧
      (∀ v ∈ A, g y v = v) ∧ (z = true → ∀ v, (g y v).1 = v.1)

theorem start (A : Finset V) (x : V) (z : Bool) : Local A x z (fun _ ↦ x) :=
  ⟨fun _ ↦ 1, tendsto_const_nhds,
    Eventually.of_forall fun _ ↦ ⟨rfl, fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩⟩

theorem Local.tendsto (hp : Local A x z p) : Tendsto p (𝓝 x) (𝓝 x) := by
  obtain ⟨g, hg, he⟩ := hp
  have h : Continuous fun f : Motion ↦ f x := Motion.continuous_apply continuous_id continuous_const
  exact ((h.tendsto 1).comp hg).congr' (he.mono fun _ hh ↦ hh.1)

theorem Local.step (hp : Local A x z p) {c : V → ℂ} (hc : Tendsto c (𝓝 x) (𝓝 0))
    {t : ℂ} (ht : weight A t x ≠ 0) {d : V} (hd : form t d = 0) (hz : z = true → d.1 = 0) :
    Local A x z (fun y ↦ p y + c y • d) := by
  have hw := ((continuous_weight A t).tendsto x).comp hp.tendsto
  let u := fun y ↦ c y / weight A t (p y)
  have hu : Tendsto u (𝓝 x) (𝓝 0) := by simpa [u] using! hc.div hw ht
  have hs := ((continuous_shear A hd).tendsto 0).comp hu
  rw [zero] at hs
  obtain ⟨g, hg, he⟩ := hp
  refine ⟨fun y ↦ shear A hd (u y) * g y, ?_, ?_⟩
  · simpa only [one_mul, Function.comp_def] using hs.mul hg
  filter_upwards [he, hw.eventually_ne ht] with y hy hw'
  refine ⟨?_, ?_, ?_⟩
  · rw [Motion.mul_apply, hy.1]
    exact place hd hw' _
  · intro v hv
    rw [Motion.mul_apply, hy.2.1 v hv]
    exact fixed hd _ hv
  · intro h v
    rw [Motion.mul_apply]
    exact (vertical _ hd _ (hz h) _).trans (hy.2.2 h v)

end Shear

end TopologyByExample.VerticalBernstein
