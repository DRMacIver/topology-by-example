/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetMatching.Levels
public import TopologyByExample.Spaces.CarpetMatching.Squeeze
import Mathlib.Tactic.Linarith

/-!
# Adding one matched square on a specified side

First realize the prescribed square by straightening a germ and contracting its
native hole. Freeze the allocated disk, and reduce all remaining diameters by a
second change. The two displacements together cost at most twelve times the
current diameter budget.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMatching

open Metric CarpetPlane CarpetPolygon CarpetHoles

namespace Level

variable {M : Set P} {n : ℕ} (A : Level M n) {D : Square}

theorem allocate (hd : D ∈ A.todo) {g : P ≃ₜ P} (hg : Regular g) (hs : Supported A.region g)
    (hw : ∀ x, Walk A.todo x (g x))
    (hc : ∀ x, dist (A.H x) (A.H (g x)) ≤ 2 * OpenApproximation.scale n) :
    ∃ B : Level M (n + 1), A.Progress B D ∧ EqOn B.H (g.trans A.H) D.disk := by
  let L := A.toNative.add hd
  let ε := OpenApproximation.scale n
  have hε : 0 < ε := OpenApproximation.scale_pos n
  have hL : L.Small (g.trans A.H) (5 * ε) := by
    intro E he x hx y hy
    have h := A.small _ (A.add_todo hd he) _ hx _ hy
    change dist (A.H (g x)) (A.H (g y)) ≤ _
    unfold ε
    linarith [hc x, hc y, dist_comm (A.H x) (A.H (g x)),
      dist_triangle (A.H (g x)) (A.H x) (A.H (g y)), dist_triangle (A.H x) (A.H y) (A.H (g y))]
  obtain ⟨k, hk, hks, hkw, hkc, hksm⟩ := Native.squeeze hL
    (by linarith) (OpenApproximation.scale_pos (n + 1))
  let B : Level M (n + 1) := ⟨L, k.trans (g.trans A.H), hk.trans (hg.trans A.regular), hksm⟩
  refine ⟨B, ⟨hd, rfl, ?_, ?_, ?_⟩, ?_⟩
  · intro x hx
    change A.H (g (k x)) = _
    rw [hks x (fun h ↦ hx (A.add_region hd h)), hs x hx]
  · intro x
    exact (dist_triangle _ (A.H (g x)) _).trans
      ((add_le_add (hc x) (hkc x)).trans (by unfold ε; linarith))
  · intro x
    have h : Walk A.todo (B.H.symm x) (g (k (B.H.symm x))) :=
      ((hkw _).mono (A.add_todo hd)).trans (hw _)
    have he : g (k (B.H.symm x)) = A.H.symm x := A.H.eq_symm_apply.mpr
      (B.H.apply_symm_apply x)
    rw [he] at h
    exact h.symm
  · intro x hx
    exact congrArg (g.trans A.H) (hks x (disjoint_left.mp (A.add_fixed hd) hx))

/-- Realize the chosen native square as a tiny square after passing to the local
parameter coordinates. The subsequent reduction of diameters preserves the match. -/
theorem match_square (hd : D ∈ A.todo) {x : P} (hx : x ∈ D.hole)
    {F G : P → P} (hinv : ∀ z ∈ A.region, F (G (A.H z)) = A.H z)
    (hg : SimpleAt (G ∘ A.H) x) :
    ∃ η > 0, ∀ b : ℝ, 0 < b → b < η →
      ∃ B : Level M (n + 1), A.Progress B D ∧ B.H '' D.hole = F '' ball (G (A.H x)) b := by
  obtain ⟨d, hd₀, _, hd', hu, hv⟩ := Native.small_collar A.small
    (OpenApproximation.scale_pos n) hd zero_lt_one
  obtain ⟨η, hη, h⟩ := hg.normalize hx hd₀
  refine ⟨η, hη, ?_⟩
  intro b hb hb'
  obtain ⟨g, hr, hs, he⟩ := h b hb hb'
  have hs' : Supported (collar D d) g := hs
  have hc (z) : dist (A.H z) (A.H (g z)) ≤ 2 * OpenApproximation.scale n := by
    by_cases hz : z ∈ collar D d
    · exact hv _ hz _ (hs'.maps hz)
    rw [hs' z hz, dist_self]
    exact mul_nonneg (by norm_num) (OpenApproximation.scale_pos n).le
  obtain ⟨B, hB, heq⟩ := A.allocate hd hr (hs'.mono hu) (support_walk hd hd'.le hs') hc
  refine ⟨B, hB, ?_⟩
  have h₀ : EqOn B.H (F ∘ ((G ∘ A.H) ∘ g)) D.hole := by
    intro z hz
    exact (heq (D.hole_subset hz)).trans (hinv (g z)
      ((hs'.mono hu).maps (A.free hd (D.hole_subset hz)))).symm
  rw [h₀.image_eq, image_comp, Square.hole, he, comp_apply]

end Level

end TopologyByExample.CarpetMatching
