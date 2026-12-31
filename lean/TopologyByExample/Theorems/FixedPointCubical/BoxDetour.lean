/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.BendMove
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An affine detour between two parallel rays

Change only a neighbourhood of the unit block and leave the two outer
rays fixed. The image of the diagonal misses the entire obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

namespace Ramp

variable {u v w : ℝ}

/-- Move a sloping segment off a sparse planar obstruction in an arbitrary chart,
relative to both attached rays. -/
theorem detour {J : Pt ≃ₜ Pt} (hd : Sparse D) (ho : IsOpen O) (hs : block.region ⊆ O)
    (ha : start ∉ J '' D) (hb : finish ∉ J '' D) :
    ∃ g : Pt ≃ₜ Pt, Adjustment O g ∧ EqOn g id tails ∧
      ∀ t ∈ Icc (0 : ℝ) 1, g (diag t) ∉ J '' D := by
  obtain ⟨S, hS, hsub, hp, hq⟩ := wall
  have hx : Disjoint (low ∩ high) (J '' D) :=
    disjoint_left.mpr fun _ hx hh ↦ (common hx).elim
      (fun h ↦ ha (h ▸ hh)) (fun h ↦ hb (h ▸ hh))
  have hu (x) (h : x ∈ S) (h₁ : x ≠ start) (h₂ : x ≠ finish) : x ∈ O \ tails :=
    ⟨hs (hsub h), fun hn ↦ (tails_ends (hsub h) hn).elim h₁ h₂⟩
  have hr : RationalPoint start := all Level.zero Level.zero Level.zero
  have hr' : RationalPoint finish := all one_level one_level Level.zero
  obtain ⟨f, hf, -, -, hclear⟩ :=
    hS.clear_sparse hd hp hq (show start 0 ≠ finish 0 from zero_ne_one) hx
      (ho.sdiff tails_closed) hu hr hr' low_rails
  obtain ⟨g, hg, he, ht⟩ := bend ho hs
  refine ⟨g.trans f, hg.trans (hf.mono sdiff_subset), fun x hx ↦ ?_, fun t hh h ↦ ?_⟩
  · rw [Homeomorph.trans_apply, he hx]
    exact hf.support.fix (show x ∉ O \ tails from fun h ↦ h.2 hx)
  exact disjoint_left.mp hclear (mem_image_of_mem f
    (show g (diag t) ∈ low from ⟨t, hh, (ht _ hh).symm⟩)) h

assert_standard_axioms detour

end Ramp

end TopologyByExample.FixedPointIndex.Cubical
