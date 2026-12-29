/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.TwoTracks
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Detour around a sparse planar obstruction

Refine the wall to separate the contacts, then clear the first track.
Apply the inverse slide to the track so the obstruction stays put.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

variable {J : Pt ≃ₜ Pt}

/-- A rational track can be moved off a sparse set provided another compact track
misses all of the first track's contacts. The underlying plane may be in any chart. -/
theorem Sphere.clear_sparse (hs : Sphere id S) (hd : Sparse D)
    (hp : Track S a b P) (hq : Track S a b Q) (hab : a 0 ≠ b 0)
    (hx : Disjoint (P ∩ Q) (J '' D)) (ho : IsOpen O)
    (hu : ∀ x ∈ S, x ≠ a → x ≠ b → x ∈ O) (ha : RationalPoint a)
    (hb : RationalPoint b) (hl : OnRails P) :
    ∃ g : Pt ≃ₜ Pt, Adjustment O g ∧ g a = a ∧ g b = b ∧ Disjoint (g '' P) (J '' D) := by
  obtain ⟨T, ht, hs', ht', hw⟩ := hs.two_tracks hd hp hq hab hx ho hu
  obtain ⟨g, hg, ha', hb', hh⟩ := ht.clear_bypasses (hd.compact.image J.continuous)
    ha hb hw ho (fun x hx he he' ↦ (ht' hx).elim (fun h ↦ hu _ h he he') id) hs' hl
  refine ⟨g.symm, hg.toAdjustment.symm, g.symm_apply_eq.mpr ha'.symm,
    g.symm_apply_eq.mpr hb'.symm, disjoint_left.mpr ?_⟩
  rintro _ ⟨y, hy, rfl⟩ hx
  exact disjoint_left.mp hh ⟨_, hx, g.apply_symm_apply _⟩ hy

assert_standard_axioms Sphere.clear_sparse

end TopologyByExample.FixedPointIndex.Cubical
