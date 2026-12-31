/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Label

/-!
# Normalising the potential on a connected seam

Potential and local tag have equal edge differences within the set
of roundings. Their sum gives a well-defined colour, and the
potential itself is constant on vertices of the seam.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Seam

open Metric Set Filter Grid
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {h : ℝ} {S T C V : Set X} {i j k : Axis}
  {v w u : Vertices π T h} {s : Steps (Vertices π T h)}

/-- The edge condition on a potential of the seam labels. -/
def Primitive (S C V : Set X) (s : Steps (Vertices π T h)) (p : Vertices π T h → Bit) : Prop :=
  ∀ i v, s.edges (Layout.marks (figures π T h S)) i v →
    cochain C V s i v = p v + p (s i v)

variable {p : Vertices π T h → Bit}

theorem agree (e : Seam π S C V h) (c : Carried π T h S) (hf : c.grid.mesh.Fits s)
    (hp : Primitive S C V s p) (hx : x ∈ S) (hv : dist v.val x < h) (hw : dist w.val x < h) :
    p v + tag C V x v.val = p w + tag C V x w.val := by
  refine c.grid.rounding (c.pad_small hx) (fun a ↦ p a + tag C V x a.val) ?_ hv hw
  intro i a b ha hb he
  have ht := hp _ _ (c.link hf hx ha hb he)
  rw [cochain, hf he, e.difference c hx ha hb] at ht
  apply Steps.bit_eq_of_add
  rw [add_add_add_comm, ht, bit_double]

theorem equal (e : Seam π S C V h) (c : Carried π T h S) (hf : c.grid.mesh.Fits s)
    (hp : Primitive S C V s p) (hc : IsPreconnected C)
    (hv : v.val ∈ C) (hw : w.val ∈ C) : p v = p w := by
  refine c.grid.round_constant hc (fun _ hx ↦ c.round (e.subset hx)) p ?_ hv hw
  intro x a b hx ha hb
  have he := e.agree c hf hp (e.subset hx) ha hb
  simp only [tag, e.rounded c.grid hx ha, e.rounded c.grid hx hb, ↓reduceIte,
    add_left_inj] at he
  exact he

theorem primitive (e : Seam π S C V h) (c : Carried π T h S) (hf : c.grid.mesh.Fits s)
    (hc : IsConnected C) (hs : s.Simple (Layout.marks (figures π T h S))) :
    ∃ p, Primitive S C V s p ∧ ∀ v : Vertices π T h, v.val ∈ C → p v = 0 := by
  obtain ⟨p, hp⟩ := hs (cochain C V s) (fun _ _ ↦ e.curl c hf)
  obtain ⟨x, hx⟩ := hc.nonempty
  obtain ⟨a, ha⟩ := c.round (e.subset hx)
  have ha' := e.rounded c.grid hx ha
  refine ⟨fun v ↦ p v + p a, ?_, fun v hv ↦ ?_⟩
  · intro i v hv
    rw [hp _ _ hv, add_add_add_comm, bit_double, add_zero]
    rfl
  dsimp only
  rw [e.equal c hf hp hc.isPreconnected hv ha', bit_double]

theorem assign (e : Seam π S C V h) (c : Carried π T h S) (hf : c.grid.mesh.Fits s)
    (hp : Primitive S C V s p) :
    ∃ q : X → Bit, ∀ x ∈ S, ∀ v : Vertices π T h, dist v.val x < h →
      q x = p v + tag C V x v.val := by
  refine Classical.axiomOfChoice (r := fun x t ↦ x ∈ S → ∀ v : Vertices π T h,
    dist v.val x < h → t = p v + tag C V x v.val) ?_
  intro x
  by_cases hx : x ∈ S
  · obtain ⟨v, hv⟩ := c.round hx
    exact ⟨_, fun _ w hw ↦ e.agree c hf hp hx hv hw⟩
  exact ⟨0, fun h' ↦ (hx h').elim⟩

end TopologyByExample.FixedPointIndex.Cubical.Seam
