/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphSubgroup

/-!
# Lifting horizontal coordinate changes to a linear graph

The section of the first projection need not be continuous.
Nevertheless it transports rational-affine changes of the first
coordinate to continuous transformations of the graph.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

noncomputable section

namespace Example

variable (A : Example)

/-- Transport a change in the first coordinate along the bijective axis. -/
def lift (f : ℝ → ℝ) (p : A.graph) : A.graph := A.axis.symm (f (A.axis p))

/-- A prescribed action of a homeomorphism on the axis. -/
def Acts (f : ℝ → ℝ) : Prop := ∃ e : A.graph ≃ₜ A.graph, ∀ p, A.axis (e p) = f (A.axis p)

theorem axis_lift (f : ℝ → ℝ) (p) : A.axis (A.lift f p) = f (A.axis p) :=
  A.axis.apply_symm_apply _

variable {A} {f g : ℝ → ℝ}

theorem acts_of_inverse (hf : Continuous (A.lift f)) (hg : Continuous (A.lift g))
    (hl : LeftInverse g f) (hr : LeftInverse f g) : A.Acts f := by
  have h₁ : LeftInverse (A.lift g) (A.lift f) := fun p ↦ A.axis.injective (by
    rw [A.axis_lift, A.axis_lift, hl _])
  have h₂ : LeftInverse (A.lift f) (A.lift g) := fun p ↦ A.axis.injective (by
    rw [A.axis_lift, A.axis_lift, hr _])
  exact ⟨⟨⟨_, _, h₁, h₂⟩, hf, hg⟩, A.axis_lift f⟩

theorem continuous_affine (h : Linear A.graph) (a : ℝ) (r : ℚ) :
    Continuous (A.lift fun t ↦ a + r * t) := by
  rw [IsInducing.subtypeVal.continuous_iff]
  have he : Subtype.val ∘ (A.lift fun t ↦ a + r * t) =
      fun p : A.graph ↦ A.point a + r • p.val := by
    funext p
    change A.point (a + r * A.axis p) = _
    rw [point_affine h, A.point_axis]
  rw [he]
  exact continuous_const.add (continuous_subtypeVal.const_smul r)

theorem translate (h : Linear A.graph) (a : ℝ) : A.Acts (fun t ↦ a + t) := by
  have hc (b : ℝ) : Continuous (A.lift fun t ↦ b + t) := by
    simpa using continuous_affine h b 1
  exact acts_of_inverse (hc a) (hc (-a)) (by intro t; simp) (by intro t; simp)

theorem negate (h : Linear A.graph) : A.Acts (fun t ↦ -t) := by
  have hc : Continuous (A.lift fun t ↦ -t) := by simpa using continuous_affine h 0 (-1)
  exact acts_of_inverse hc hc neg_neg neg_neg

end Example

end

end TopologyByExample.JonesGraph
