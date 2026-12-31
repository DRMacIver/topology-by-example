/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointArcSquare
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Relative avoidance of finitely many points by a square

Avoid a single point by translating it to zero and using relative
avoidance of a line. In a finite succession of such changes, take
each change small enough to stay in the original open set and to
preserve all previous avoidances.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ}
local notation "V" => (Fin m → ℝ)

/-- Move the image of A off any finite set without leaving the
permitted region, keeping the square unchanged on Q. -/
theorem relative_square_finite (hm : 4 ≤ m) {A Q : Set (I × I)}
    (ha : IsClosed A) (hq : IsClosed Q) {W : Set V} (hw : IsOpen W)
    {f : I × I → V} (hf : Continuous f) (hs : MapsTo f A W)
    {P : Set V} (hp : P.Finite) (h : ∀ x ∈ A ∩ Q, f x ∉ P) :
    ∃ g : I × I → V, Continuous g ∧ EqOn g f Q ∧ MapsTo g A W ∧ ∀ x ∈ A, g x ∉ P := by
  induction P, hp using Set.Finite.induction_on with
  | empty => exact ⟨f, hf, fun _ _ ↦ rfl, hs, fun _ _ ↦ notMem_empty _⟩
  | @insert p P _ hp ih =>
    obtain ⟨g, hg, heq, hgW, hgp⟩ := ih fun x hx h' ↦ h x hx (mem_insert_of_mem _ h')
    have hsub : g '' A ⊆ W ∩ Pᶜ := image_subset_iff.mpr fun x hx ↦ ⟨hgW hx, hgp x hx⟩
    obtain ⟨δ, hδ, hnear⟩ := (ha.isCompact.image hg).exists_cthickening_subset_open
      (hw.inter hp.isClosed.isOpen_compl) hsub
    have hmiss (x) (hx : x ∈ A ∩ Q) : g x - p ∉ ({0} : Set V) := by
      intro hz
      have he : f x = p := (heq hx.2).symm.trans (sub_eq_zero.mp hz)
      exact h x hx (he.symm ▸ mem_insert _ _)
    let i : Fin m := ⟨0, by omega⟩
    obtain ⟨u, hu, hu', huv, hud⟩ := relative_square_near hm (show (0 : V) i = 0 from rfl)
      isCompact_singleton (by simp) ha hq (hg.sub (continuous_const (y := p))) hmiss hδ
    have hall (x) (hx : x ∈ A) : u x + p ∈ W ∩ Pᶜ := by
      apply hnear
      refine mem_cthickening_of_dist_le _ _ _ _ (mem_image_of_mem g hx) ?_
      exact (by simpa [dist_eq_norm, sub_sub_eq_add_sub, add_sub_right_comm] using (hud x).le)
    refine ⟨fun x ↦ u x + p, hu.add continuous_const, fun x hx ↦ ?_,
      fun x hx ↦ (hall x hx).1, fun x hx hp' ↦ ?_⟩
    · change u x + p = f x
      rw [show u x = g x - p from hu' hx, sub_add_cancel, heq hx]
    rcases hp' with h' | h'
    · exact huv x hx (add_right_cancel (show u x + p = 0 + p by rwa [zero_add]))
    exact (hall x hx).2 h'

end TopologyByExample.FixedPointIndex
