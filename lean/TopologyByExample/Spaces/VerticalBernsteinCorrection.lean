/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinDisplacement

/-!
# Correcting the last two coordinates

Two independent directions in the hyperplane implement the prescribed vertical adjustment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

namespace Shear

variable {A : Finset V} {x : V} {z : Bool} {p : V → V}

theorem Local.verticalSteps (hp : Local A x z p) {s t : ℂ} (hne : t ≠ s)
    (ht : weight A t x ≠ 0) (hs : weight A s x ≠ 0) :
    Local A x z (fun y ↦ ((p y).1, y.2)) := by
  let m := fun y ↦ y.2.1 - (p y).2.1
  let n := fun y ↦ y.2.2 - (p y).2.2
  let a := fun y ↦ (n y + s * m y) / (s - t)
  have hi := (tendsto_id : Tendsto id (𝓝 x) (𝓝 x)).snd_nhds
  have hm : Tendsto m (𝓝 x) (𝓝 0) := by
    simpa [m] using! hi.fst_nhds.sub hp.tendsto.snd_nhds.fst_nhds
  have hn : Tendsto n (𝓝 x) (𝓝 0) := by
    simpa [n] using! hi.snd_nhds.sub hp.tendsto.snd_nhds.snd_nhds
  have ha : Tendsto a (𝓝 x) (𝓝 0) := by
    simpa [a] using! (hn.add (hm.const_mul s)).div_const (s - t)
  have hb : Tendsto (fun y ↦ m y - a y) (𝓝 x) (𝓝 0) := by simpa using! hm.sub ha
  have ht' := hp.step ha ht (d := (0, 1, -t)) (by simp [form]) (fun _ ↦ rfl)
  have hs' := ht'.step hb hs (d := (0, 1, -s)) (by simp [form]) (fun _ ↦ rfl)
  convert hs' using 1
  funext y
  apply Prod.ext
  · simp
  apply Prod.ext
  · simp [m]
  · have e : s - t ≠ 0 := sub_ne_zero.mpr (Ne.symm hne)
    simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul, a, m, n]
    field_simp
    ring

theorem full (h : x ∉ A) : Local A x false id := by
  obtain ⟨t, s, hne, ht, hs⟩ := parameters h
  have hc : Tendsto (fun y : V ↦ y.1 - x.1) (𝓝 x) (𝓝 0) := by
    simpa using! (continuous_fst.tendsto x).sub_const x.1
  have hi := (start A x false).step hc ht (d := (1, 0, -(t ^ 2)))
    (by simp [form]) (by simp)
  convert hi.verticalSteps hne ht hs using 1
  funext y
  simp

theorem fibre (h : x ∉ A) : Local A x true (fun y ↦ (x.1, y.2)) := by
  obtain ⟨_, _, hne, ht, hs⟩ := parameters h
  exact (start A x true).verticalSteps hne ht hs

end Shear

end TopologyByExample.VerticalBernstein
