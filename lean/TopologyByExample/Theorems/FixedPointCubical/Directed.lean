/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Conjunction
public import TopologyByExample.Theorems.FixedPointCubical.Germs
public import TopologyByExample.Theorems.FixedPointCubical.Regular

/-!
# Orienting a regular closed wall

Choose the preferred sign for each plane level. Wherever the wall
has a compatible local solid, that solid is uniquely determined.
These local sides therefore define a common set near the wall.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

/-- Choice of a preferred sign at each plane level. -/
abbrev Signs := Axis → ℝ → Bool

/-- Take the three signs based at a point. -/
def polar (σ : Signs) (a : Pt) : Bits := fun i ↦ σ i (a i)

/-- The prescribed signs orient every local model of this wall. -/
def Directed (π : X → Pt) (S : Set X) (σ : Signs) : Prop :=
  ∀ x ∈ S, ∃ f : Mask, f.Inc (polar σ (π x)) ∧ Model π S x f.wall

/-- A set representing the positive closed side near the whole wall. -/
def Side (π : X → Pt) (S : Set X) (σ : Signs) (V : Set X) : Prop :=
  ∀ x ∈ S, ∃ f : Mask, f.Inc (polar σ (π x)) ∧ Model π S x f.wall ∧ Model π V x f.meets

variable {σ : Signs} {V : Set X} {f : Mask}

theorem Directed.without (h : Directed π S σ) (hp : Sheet π) : WithoutBoundary π S := by
  intro x hx
  obtain ⟨f, hf, he⟩ := h _ hx
  exact ⟨_, _, hf, he.test hp⟩

theorem polar_slice (hf : f.Inc (polar σ a)) (b : Pt) :
    (f.slice (dir a b)).Inc (polar σ b) := by
  apply (hf.slice _).change
  intro i hi
  rw [polar, polar, dir_eq.mp (hf.slice_active hi).2]

theorem Model.restrict_wall (hp : Sheet π) (hf : f.Inc (polar σ (π x)))
    (hm : Model π S x f.wall) :
    ∀ᶠ y in 𝓝 x, Model π S y (f.slice (dir (π x) (π y))).wall := by
  filter_upwards [hm.restrict hp] with y hy
  rw [show (f.slice (dir (π x) (π y))).wall = _ from funext fun _ ↦ propext hf.slice_wall]
  exact hy

theorem Directed.choose (h : Directed π S σ) :
    ∃ m : X → Mask, ∀ x ∈ S, (m x).Inc (polar σ (π x)) ∧ Model π S x (m x).wall := by
  refine Classical.axiomOfChoice (r := fun x (f : Mask) ↦ x ∈ S →
    f.Inc (polar σ (π x)) ∧ Model π S x f.wall) ?_
  intro x
  by_cases hx : x ∈ S
  · obtain ⟨f, hf⟩ := h x hx
    exact ⟨f, fun _ ↦ hf⟩
  exact ⟨Mask.all, fun h' ↦ (hx h').elim⟩

theorem Directed.side (h : Directed π S σ) (hp : Sheet π) (hs : IsCompact S) :
    ∃ V, Side π S σ V := by
  obtain ⟨m, hm⟩ := h.choose
  suffices ∃ V, ∀ x ∈ S, Model π V x (m x).meets by
    obtain ⟨V, hv⟩ := this
    exact ⟨V, fun x hx ↦ ⟨_, (hm x hx).1, (hm x hx).2, hv x hx⟩⟩
  apply glue_germs hs (fun x y ↦ (m x).meets (dir (π x) (π y)))
  intro x hx
  obtain ⟨hf, hu⟩ := hm x hx
  let V := {z | (m x).meets (dir (π x) (π z))}
  have hv : Model π V x (m x).meets := Eventually.of_forall fun _ ↦ Iff.rfl
  refine ⟨V, ?_⟩
  filter_upwards [hu.restrict_wall hp hf, hv.restrict hp] with y hy he hy'
  obtain ⟨hg, hw⟩ := hm y hy'
  have ht := hg.unique (polar_slice hf (π y)) (hw.unique hp hy) (hw.here.mp hy')
  filter_upwards [he] with z hz
  rw [ht]
  exact hz.trans hf.slice_meets.symm

end TopologyByExample.FixedPointIndex.Cubical
