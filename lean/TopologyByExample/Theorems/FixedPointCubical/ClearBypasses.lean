/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Witnesses
public import TopologyByExample.Theorems.FixedPointCubical.GridLines
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# Clear a prescribed union of rational coordinate segments

Choose a common fine grid separating two groups of contacts and
accommodating the anchors and prescribed segments. Two compact
connected witnesses suffice to begin the edge clearing process.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter Steps
open scoped Topology

variable {S O U V B : Set Pt} {a b x y : Pt} {h r t u : ℝ} {i j k : Axis}

variable {P : Set Pt}

/-- All coordinates are rational. -/
def RationalPoint (a : Pt) : Prop := ∀ i, Level (a i)

theorem RationalPoint.fine (ha : RationalPoint a) : ∀ᶠ h in Cubical.fine, Lattice h a :=
  eventually_all.mpr fun i ↦ eventually_line (ha i)

/-- The set lies on the one-skeleton for sufficiently fine meshes. -/
def OnRails (P : Set Pt) : Prop := ∀ᶠ h in fine, ∀ x ∈ P, OnRail h x

theorem clearance_fine (hb : IsCompact B) (hv : IsCompact V) (hd : Disjoint B V) :
    ∀ᶠ h in fine, Clearance h B V := by
  obtain ⟨r, hr, hh⟩ :=
    hv.exists_thickening_subset_open hb.isClosed.isOpen_compl hd.symm.subset_compl_right
  filter_upwards [eventually_small (show 0 < r / 4 by linarith)] with h h' x hx y hy
  by_contra! hn
  exact hh (mem_thickening_iff.mpr ⟨y, hy, by linarith [h'.2.2]⟩) hx

theorem Sphere.tilings (hs : Sphere id S) : ∀ᶠ h in fine, Nonempty (Tiling S h) := by
  obtain ⟨T, ht, hsub⟩ := exists_compact_superset hs.compact
  filter_upwards [Grid.carried id_sheet (hs.regular id_sheet) ht hsub] with h c
  have := c.grid.finite
  obtain ⟨s, hf⟩ := c.grid.mesh.exists_fits
  exact ⟨⟨T, hs, c, s, hf⟩⟩

/-- A finite affine ambient change clearing the prescribed segments while fixing the anchors. -/
theorem Sphere.clear_bypasses (hs : Sphere id S) (hb : IsCompact B)
    (ha : RationalPoint a) (hb' : RationalPoint b) (hw : TwoBypasses S B a b)
    (ho : IsOpen O) (hu : ∀ x ∈ S, x ≠ a → x ≠ b → x ∈ O)
    (hp : P ⊆ S) (hl : OnRails P) :
    ∃ g : Pt ≃ₜ Pt, Slide O S g ∧ g a = a ∧ g b = b ∧ Disjoint (g '' B) P := by
  obtain ⟨B₀, B₁, K, L, hc, hd, he, hi, hk, ht⟩ := hw
  obtain ⟨h, ⟨A⟩, h₀, h₁, h₂, h₃, h₄, h₅⟩ := (hs.tilings.and (ha.fine.and
    (hb'.fine.and (hl.and ((clearance_fine hc hd he).and
      ((clearance_fine hc hk.compact hk.avoids).and
        (clearance_fine hd ht.compact ht.avoids))))))).exists
  obtain ⟨p, rfl⟩ := A.at_vertex (hk.subset hk.left) h₀
  obtain ⟨q, rfl⟩ := A.at_vertex (hk.subset hk.right) h₁
  let U := O \ {A.pt p, A.pt q}
  have hr : A.Room U p q := by
    refine ⟨ho.sdiff ((finite_singleton _).insert _).isClosed, ?_, ?_, fun x hx hn hm ↦ ?_⟩
    · exact fun h ↦ h.2 (by simp)
    · exact fun h ↦ h.2 (by simp)
    exact ⟨hu _ hx hn hm, by simp [hn, hm]⟩
  obtain ⟨g, hg, hG⟩ := A.clear_two hr hb hi hk ht h₃ h₄ h₅
  exact ⟨g, hg.mono sdiff_subset, hg.support.fix hr.left, hg.support.fix hr.right,
    hG.mono_right fun x hx ↦ A.on_graph (hp hx) (h₂ _ hx)⟩

assert_standard_axioms Sphere.clear_bypasses

end TopologyByExample.FixedPointIndex.Cubical
