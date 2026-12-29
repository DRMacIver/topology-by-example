/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Directed

/-!
# Both sides of the wall

A side determines its opposite by adjoining the wall to its
complement. Near the wall, membership is locally constant off it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {σ : Signs} {V : Set X}

/-- Reverse every prescribed normal. -/
def reverse (σ : Signs) : Signs := fun i c ↦ !(σ i c)

theorem Side.directed (h : Side π S σ V) : Directed π S σ := by
  intro x hx
  obtain ⟨f, hf, he, -⟩ := h x hx
  exact ⟨f, hf, he⟩

theorem Side.mem (h : Side π S σ V) : S ⊆ V := by
  intro x hx
  obtain ⟨_, -, hs, hv⟩ := h _ hx
  exact hv.here.mpr (hs.here.mp hx).1

theorem Side.other (h : Side π S σ V) : Side π S (reverse σ) (S ∪ Vᶜ) := by
  intro x hx
  obtain ⟨f, hf, hs, hv⟩ := h _ hx
  refine ⟨f.opp, hf.opp, ?_, ?_⟩
  · rw [show f.opp.wall = f.wall from funext fun _ ↦ propext Mask.opp_wall]
    exact hs
  filter_upwards [hs.union hv.compl] with y hy
  exact hy.trans Mask.opp_character.symm

theorem Side.level (h : Side π S σ V) (hp : Sheet π) (hs : Orthogonal π S)
    (hx : x ∈ S) : ∃ u, Model π V x u ∧ ∀ i, Active u i → Level (π x i) := by
  obtain ⟨f, -, hu, hv⟩ := h _ hx
  refine ⟨_, hv, fun i hi ↦ hs.level ?_⟩
  rw [hu.test hp, Mask.active_wall]
  exact Mask.active_meets.mp hi

theorem Side.stable (h : Side π S σ V) (hp : Sheet π) (hx : x ∈ S) :
    ∀ᶠ y in 𝓝 x, y ∉ S → Model π V y (fun _ ↦ y ∈ V) := by
  obtain ⟨f, -, hu, hv⟩ := h _ hx
  filter_upwards [hu, hv, hv.restrict hp] with y hy hy' he hn
  have hf := mt hy.mpr hn
  filter_upwards [he] with z hz
  exact hz.trans ((Mask.meets_of_part (part_refine ..) hf).trans hy'.symm)

/-- The active coordinates of the two sets are disjoint at each point. -/
def Transverse (π : X → Pt) (S T : Set X) : Prop :=
  ∀ ⦃x i⦄, Active (figure π S x) i → ¬Active (figure π T x) i

theorem Transverse.symm (h : Transverse π S T) : Transverse π T S :=
  fun _ _ ht hs ↦ h hs ht

theorem Transverse.apart (h : Transverse π S T) (hp : Sheet π)
    {f g : Mask} (hf : Model π S x f.wall) (hg : Model π T x g.wall) : f.apart g := by
  intro i hi hj
  exact h (x := x) (i := i) (by rw [hf.test hp, Mask.active_wall]; exact hi)
    (by rw [hg.test hp, Mask.active_wall]; exact hj)

end TopologyByExample.FixedPointIndex.Cubical
