/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.ReachShifts
public import TopologyByExample.Theorems.FixedPointCubical.LiftGraph
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# Move a straight compactum off the sparse part of a plane

The plane may be in arbitrary global coordinates. Prepare a graph with
local detours, realize that graph over the given compactum by two
transverse shears, and apply the detours. The result is a small ambient
homeomorphism given by finitely many affine formulas.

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

variable {β : ℝ} {B : Set Pt} {J : Pt ≃ₜ Pt} {p q d : Shift}

theorem bounds (hk : IsCompact K) :
    ∃ l r : ℝ, l < r ∧ ∀ t, axis t ∈ K → t ∈ Ioo l r := by
  have hc := hk.image (continuous_apply 0)
  obtain ⟨a, ha⟩ := hc.bddBelow
  obtain ⟨b, hb⟩ := hc.bddAbove
  refine ⟨min a 0 - 1, max b 0 + 1, by linarith [min_le_right a 0, le_max_right b 0],
    fun t ht ↦ ?_⟩
  have ha' : a ≤ t := ha (mem_image_of_mem _ ht)
  have hb' : t ≤ b := hb (mem_image_of_mem _ ht)
  exact ⟨by linarith [min_le_left a 0], by linarith [le_max_left b 0]⟩

theorem shift_away (hd : Sparse D) (hk : IsCompact K) (hl : ∀ x ∈ K, x 1 = 0 ∧ x 2 = 0)
    (ho : IsOpen O) (hs : Buffer K O β) (hβ : 0 < β) (J : Pt ≃ₜ Pt) :
    ∃ g : Pt ≃ₜ Pt, Adjustment O g ∧ (∀ x, dist (g x) x < 12 * β) ∧
      Disjoint (g '' K) (J '' D) := by
  obtain ⟨l, r, hr, hh⟩ := bounds hk
  obtain ⟨γ, g, hg⟩ := Link.between (J := J) hk hd ho hs hβ hr
    (Good.zero hβ (show axis l ∉ K from fun h ↦ lt_irrefl _ (hh l h).1))
    (Good.zero hβ (show axis r ∉ K from fun h ↦ lt_irrefl _ (hh r h).2))
  obtain ⟨f, hf, he, hf'⟩ := lift_graph hk ho hs hβ hg.continuous hg.rules hg.bounded
  refine ⟨f.trans g, hf.trans (hg.adjusts.mono inter_subset_left), fun x ↦ ?_,
    disjoint_left.mpr ?_⟩
  · rw [Homeomorph.trans_apply]
    linarith [dist_triangle (g (f x)) (f x) x, hg.small (f x), hf' x]
  rintro _ ⟨x, hx, rfl⟩ hy
  have hax : axis (x 0) = x := eq rfl (hl _ hx).1.symm (hl _ hx).2.symm
  have hx' : axis (x 0) ∈ K := hax.symm ▸ hx
  have hm := hh _ hx'
  have hz := hg.avoids _ ⟨hm.1.le, hm.2.le⟩ hx'
  rw [← he _ hx', hax] at hz
  exact hz hy

end Ramp

/-- A small compactly supported finite affine ambient change moves any compact
subset of the first axis off the image of a compact nowhere dense planar set. -/
theorem avoid_residual (J : Pt ≃ₜ Pt) {D K O : Set Pt} {ε : ℝ}
    (hd : IsCompact D) (hp : ∀ x ∈ D, x 2 = 0)
    (hr : ∀ x ∈ D, ∀ r > 0, ∃ y ∉ D, y 2 = 0 ∧ dist y x < r)
    (hk : IsCompact K) (hl : ∀ x ∈ K, x 1 = 0 ∧ x 2 = 0)
    (ho : IsOpen O) (hs : K ⊆ O) (he : 0 < ε) :
    ∃ g : Pt ≃ₜ Pt, (∃ L, IsCompact L ∧ L ⊆ O ∧ ∀ x ∉ L, g x = x) ∧
      (∀ x, dist (g x) x < ε) ∧
      (∃ A : Set ((Pt →L[ℝ] Pt) × Pt), A.Finite ∧ ∀ x, ∃ p ∈ A, g x = p.1 x + p.2) ∧
      Disjoint (g '' K) (J '' D) := by
  obtain ⟨r, h₀, hm⟩ := hk.exists_thickening_subset_open ho hs
  obtain ⟨β, hβ, hβ'⟩ := exists_between (lt_min (show 0 < r / 6 by positivity)
    (show 0 < ε / 12 by positivity))
  obtain ⟨ha, hb⟩ := lt_min_iff.mp hβ'
  have hbuf : Ramp.Buffer K O β :=
    (thickening_mono (show 6 * β ≤ r by linarith) K).trans hm
  obtain ⟨g, hg, hu, hv⟩ := Ramp.shift_away ⟨hd, hp, hr⟩ hk hl ho hbuf hβ J
  obtain ⟨L, hL, hL', he⟩ := hg.support
  exact ⟨g, ⟨L, hL', hL, he⟩, fun x ↦ (hu _).trans (by linarith), hg.formulas, hv⟩

assert_standard_axioms avoid_residual

end TopologyByExample.FixedPointIndex.Cubical
