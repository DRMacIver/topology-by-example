/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathDevelopment
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import TopologyByExample.Theorems.PathDevelopmentTrans
import all TopologyByExample.Theorems.FundamentalGroupLifts
import Mathlib.Topology.Subpath
import Mathlib.Tactic.TypeStar

/-!
# Primitives of group-valued path increments

On a simply connected space local prescriptions for increments can be
realised by a single labelling of points. Develop paths starting at a
common basepoint and use simple connectivity for independence of path.
On a path connected space, local agreement suffices for two labellings
to give the same increments between arbitrary points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.FreeCharts

variable {X G ι : Type*} [TopologicalSpace X] [Group G] {U : ι → Set X}

/-- Agreeing local increments on a simply connected space have a global primitive. -/
theorem exists_primitive [SimplyConnectedSpace X] (ho : ∀ i, IsOpen (U i))
    (hc : ∀ z, ∃ i, z ∈ U i) (k : ι → X → G)
    (ha : ∀ p : I → X, Continuous p → Agree U k p) :
    ∃ g : X → G, ∀ i {x y : X} (p : Path x y), (∀ t, p t ∈ U i) →
      (g y)⁻¹ * g x = (k i y)⁻¹ * k i x := by
  choose D hz hd using fun x y (p : Path x y) ↦
    exists_development ho p.continuous (fun _ ↦ hc _) (ha _ p.continuous)
  obtain ⟨c⟩ := (inferInstance : Nonempty X)
  let r (x : X) := (PathConnectedSpace.joined c x).somePath
  refine ⟨fun x ↦ (D c x (r x) 1)⁻¹, ?_⟩
  intro i x y p hp
  obtain ⟨H⟩ := SimplyConnectedSpace.paths_homotopic (r y) ((r x).trans p)
  have he := same_endpoint ho ha H (fun _ ↦ hc _) (hd _ _ _) (hd _ _ _) (hz _ _ _) (hz _ _ _)
  have ht := develops_trans (r x) p (hd _ _ _) (hd _ _ _) (hd _ _ _)
    (hz _ _ _) (hz _ _ _) (hz _ _ _) ho (fun _ ↦ hc _) (fun _ ↦ hc _)
  have hv := hd _ _ p i 0 1 bot_le (fun t _ ↦ hp t)
  rw [p.source, p.target, hz, mul_one] at hv
  rw [inv_inv, he, ht, mul_inv_cancel_right, hv]

/-- Increments of labellings that agree on all paths of a cover agree everywhere. -/
theorem increment_eq [PathConnectedSpace X] (ho : ∀ i, IsOpen (U i))
    (hc : ∀ z, ∃ i, z ∈ U i) {g k : X → G}
    (ha : ∀ i {x y : X} (p : Path x y), (∀ t, p t ∈ U i) →
      (g y)⁻¹ * g x = (k y)⁻¹ * k x) (x y : X) : (g y)⁻¹ * g x = (k y)⁻¹ * k x := by
  let p := (PathConnectedSpace.joined x y).somePath
  let D (f : X → G) (t : I) := (f (p t))⁻¹ * f x
  have hd (f : X → G) : Develops U (fun _ ↦ f) p (D f) := by
    intro i a b _ _
    simp only [D, mul_assoc, mul_inv_cancel_left]
  have hk : Develops U (fun _ ↦ g) p (D k) := by
    intro i a b hab h
    rw [ha i _ (subpath_mem p hab h)]
    exact hd k i a b hab h
  have he := endpoint ho p.continuous (fun _ ↦ hc _) (hd g) hk (by simp [D])
  simpa [D] using he

end TopologyByExample.FreeCharts
