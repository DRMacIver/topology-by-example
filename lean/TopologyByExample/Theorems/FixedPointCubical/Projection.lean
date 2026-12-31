/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Guard

/-!
# Injective projection of a wall between sheets

A continuous map preserving the coordinates is locally the change of
charts. If it is injective on the wall, all its local models descend
to the image and its intersection count is unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {Y : Type*} [MetricSpace Y] {ρ : Y → Pt} {f : X → Y} {u : Dir → Prop}
  {σ : Signs} {i : Axis}

/-- A map of sheets over the same coordinate space. -/
structure Over (π : X → Pt) (ρ : Y → Pt) (f : X → Y) : Prop where
  continuous : Continuous f
  coord (x : X) : ρ (f x) = π x

theorem Over.nhds (h : Over π ρ f) (hp : Sheet π) (hq : Sheet ρ) (x : X) :
    map f (𝓝 x) = 𝓝 (f x) := by
  obtain ⟨r, hr⟩ := hq (f x)
  have he : f =ᶠ[𝓝 x] pick ρ (f x) ∘ π := by
    filter_upwards [h.continuous.continuousAt.eventually (ball_mem_nhds _ hr.pos)]
      with y hy
    rw [Function.comp_apply, ← h.coord y, hr.pick_apply hy]
  rw [map_congr he, ← map_map, hp.map_nhds, ← h.coord x]
  exact hr.inverse_nhds hq (mem_ball_self hr.pos)

theorem Over.passage (h : Over π ρ f) (hp : Sheet π) (hq : Sheet ρ) (hi : InjOn f S) :
    Passage f S := by
  refine ⟨hi, fun x _ ↦ h.nhds hp hq x, fun x _ ↦ ?_⟩
  obtain ⟨r, hr⟩ := hp x
  refine ⟨_, ball_mem_nhds x hr.pos, fun y hy z hz he ↦ hr.inj hy hz ?_⟩
  rw [← h.coord y, ← h.coord z, he]

theorem Over.model (h : Over π ρ f) (hp : Sheet π) (hq : Sheet ρ) (hi : InjOn f S)
    (hc : IsCompact S) (hx : x ∈ S) (hm : Model π S x u) :
    Model ρ (f '' S) (f x) u := by
  apply (h.passage hp hq hi).model hc hx hm
  exact Eventually.of_forall fun y _ _ ↦ by rw [h.coord x, h.coord y]

theorem Over.figure (h : Over π ρ f) (hp : Sheet π) (hq : Sheet ρ) (hi : InjOn f S)
    (hs : Orthogonal π S) (hx : x ∈ S) :
    Cubical.figure ρ (f '' S) (f x) = Cubical.figure π S x :=
  (h.model hp hq hi hs.compact hx (hs.model x)).test hq

theorem Over.parity (h : Over π ρ f) (hi : InjOn f S) (a : Pt) :
    Cubical.parity ρ a (f '' S) = Cubical.parity π a S :=
  parity_image hi fun _ _ ↦ by rw [h.coord]

theorem Over.locus (h : Over π ρ f) (hp : Sheet π) (hq : Sheet ρ) (hi : InjOn f S)
    (hs : Orthogonal π S) (i : Axis) :
    Cubical.locus ρ (f '' S) i = f '' Cubical.locus π S i := by
  ext y
  constructor
  · intro hy
    obtain ⟨x, hx, rfl⟩ := locus_subset hq (hs.compact.image h.continuous).isClosed i hy
    rw [Cubical.locus, mem_ofPred_eq, h.figure hp hq hi hs hx] at hy
    exact ⟨_, hy, rfl⟩
  rintro ⟨x, hx, rfl⟩
  rw [Cubical.locus, mem_ofPred_eq, h.figure hp hq hi hs (locus_subset hp hs.compact.isClosed i hx)]
  exact hx

theorem Over.sphere (h : Over π ρ f) (hp : Sheet π) (hq : Sheet ρ)
    (hi : InjOn f S) (hs : Sphere π S) : Sphere ρ (f '' S) := by
  have hc := hs.compact.image h.continuous
  obtain ⟨σ, hd⟩ := hs.oriented
  refine ⟨?_, hs.connected.image _ h.continuous.continuousOn, ?_, ⟨σ, ?_⟩, fun i ↦ ?_⟩
  · apply Orthogonal.mk_of_mem hq hc
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨_, h.model hp hq hi hs.compact hx (hs.orthogonal.model x),
      fun i hv ↦ by rw [h.coord]; exact hs.orthogonal.level hv⟩
  · rw [value_image hp hq hs.compact.isClosed hc.isClosed hi
      (fun _ hx ↦ h.figure hp hq hi hs.orthogonal hx), hs.value]
  · rintro _ ⟨x, hx, rfl⟩
    obtain ⟨g, hg, hm⟩ := hd x hx
    rw [h.coord x]
    exact ⟨_, hg, h.model hp hq hi hs.compact hx hm⟩
  rw [h.locus hp hq hi hs.orthogonal]
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ he
  rw [h.coord, h.coord] at he
  exact congrArg _ (hs.injective i hx hy he)

end TopologyByExample.FixedPointIndex.Cubical
