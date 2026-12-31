/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Comparison
public import TopologyByExample.Theorems.FixedPointCubical.Additive

/-!
# Regular compact walls

Allow a boundary cut by a second mask on disjoint coordinates.
At a point outside the wall, all octants can be taken occupied,
giving an empty local boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {u v : Dir → Prop} {d e : Dir} {i j : Axis}

/-- A piece with an orthogonal local form everywhere. -/
structure Regular (π : X → Pt) (S : Set X) : Prop extends Orthogonal π S where
  form (x : X) : ∃ (f g : Mask) (p : Bits), f.Inc p ∧ g.Inc p ∧ f.apart g ∧
    figure π S x = f.piece g

/-- Every local model is a full wall. -/
def WithoutBoundary (π : X → Pt) (S : Set X) : Prop :=
  ∀ x ∈ S, ∃ (f : Mask) (p : Bits), f.Inc p ∧ figure π S x = f.wall

theorem Regular.mk_of_mem (h : Orthogonal π S) (hp : Sheet π)
    (hc : ∀ x ∈ S, ∃ (f g : Mask) (p : Bits), f.Inc p ∧ g.Inc p ∧
      f.apart g ∧ figure π S x = f.piece g) : Regular π S := by
  refine ⟨h, fun x ↦ ?_⟩
  by_cases hx : x ∈ S
  · exact hc x hx
  refine ⟨Mask.all, Mask.all, plus, Mask.inc_all _, Mask.inc_all _, Mask.apart_all _, ?_⟩
  rw [(Model.absent π h.compact.isClosed hx).test hp]
  ext d
  exact iff_false_intro (fun h ↦ by
    obtain ⟨_, -, ht⟩ := h.1.2
    exact ht trivial) |>.symm

theorem WithoutBoundary.regular (hc : WithoutBoundary π S) (h : Orthogonal π S) (hp : Sheet π) :
    Regular π S := by
  refine Regular.mk_of_mem h hp fun x hx ↦ ?_
  obtain ⟨f, p, hf, he⟩ := hc x hx
  exact ⟨f, Mask.all, p, hf, Mask.inc_all _, Mask.apart_all _, he.trans
    (funext fun _ ↦ propext Mask.piece_all.symm)⟩

theorem Regular.part (h : Regular π S) (he : figure π S x e) (hd : Part d e) :
    figure π S x d := by
  obtain ⟨_, _, _, -, -, -, ht⟩ := h.form x
  rw [ht] at he ⊢
  exact Mask.piece.part he hd

theorem Regular.here (h : Regular π S) (he : figure π S x e) : x ∈ S :=
  (h.model x).here.mpr (h.part he (center_part _))

theorem Regular.piece (h : Regular π S) (hp : Sheet π) (ht : IsCompact T)
    (he : ∀ x ∈ T, ∀ᶠ y in 𝓝 x, y ∈ S ↔ y ∈ T) : Regular π T := by
  refine mk_of_mem (h.toOrthogonal.part hp ht he) hp fun x hx ↦ ?_
  rw [((h.model x).congr (he x hx)).test hp]
  exact h.form x

end TopologyByExample.FixedPointIndex.Cubical
