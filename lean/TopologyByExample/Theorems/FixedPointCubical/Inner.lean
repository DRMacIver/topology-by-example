/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Nest
public import Mathlib.Data.Set.Card
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An innermost seam

Minimise the number of intersection components met by a half.
A further meeting away from its own boundary would produce a
strictly smaller count by nesting.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {A B C D : Set X}

/-- The intersection components met by a chosen set. -/
def meetings (S T A : Set X) : Set (Set X) :=
  {K ∈ parts (S ∩ T) | (K ∩ A).Nonempty}

theorem Cut.decrease (h : Cut π S T C A B) (hp : Sheet π)
    (hd : D ⊆ A) (hn : Disjoint D C) :
    (meetings S T D).ncard < (meetings S T A).ncard := by
  have hc := h.crossing
  apply ncard_lt_ncard _
    (((hc.left.orthogonal.inter hc.right.orthogonal hp).parts_finite hp).subset
      (show meetings S T A ⊆ parts (S ∩ T) from fun _ hx ↦ hx.1))
  refine ⟨?_, fun he ↦ ?_⟩
  · rintro K ⟨hk, x, hx, hz⟩
    exact ⟨hk, x, hx, hd hz⟩
  obtain ⟨x, hx⟩ := hc.component.connected.nonempty
  obtain ⟨y, hy, hy'⟩ := (he (show C ∈ meetings S T A from
    ⟨hc.component, x, hx, h.split.into hx⟩)).2
  exact disjoint_left.mp hn hy' hy

theorem innermost (hp : Sheet π) (hs : Sphere π S) (ht : Sphere π T)
    (he : Transverse π S T) (hn : (S ∩ T).Nonempty) :
    ∃ C A B, Cut π S T C A B ∧ A ∩ T = C := by
  classical
  have hu : ∃ n : ℕ, ∃ C A B, Cut π S T C A B ∧ (meetings S T A).ncard = n := by
    obtain ⟨x, hx⟩ := hn
    have hc : Crossing π S T (connectedComponentIn (S ∩ T) x) := ⟨hs, ht, he, component_of hx⟩
    obtain ⟨A, B, h⟩ := hc.cut hp
    exact ⟨_, _, _, _, h, rfl⟩
  obtain ⟨C, A, B, h, ha⟩ := Nat.find_spec hu
  refine ⟨C, A, B, h, subset_antisymm ?_ (subset_inter h.split.into h.crossing.swap.subset)⟩
  rintro x ⟨hx, hx'⟩
  by_contra hn'
  obtain ⟨F, D, E, hj, hd, hd'⟩ := h.inner hp hx hx' hn'
  have lt := h.decrease hp hd hd'
  rw [ha] at lt
  exact Nat.find_min hu lt ⟨_, _, _, hj, rfl⟩

assert_standard_axioms innermost

end TopologyByExample.FixedPointIndex.Cubical
