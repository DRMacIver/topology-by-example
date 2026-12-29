/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Patch
public import TopologyByExample.Theorems.FixedPointCancellation.Dim
import Mathlib.Tactic.Linarith

/-!
# Installing affine neighbourhoods along all source edges

Process one edge at a time. A positive gap protects the dimension
bound, and the images of the earlier edges are excluded from the
support of each new change.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Sweep.Grid

variable {m : ℕ} {P Q : Grid m}

open Cancellation

variable {H : E m ≃ₜ E m} {O : Set (E m)} {ε : ℝ}

/-- Affine neighbourhoods at the contacts between the indicated
edges and all top-dimensional target patches. -/
def AffineEdges (Q : Grid m) (H : E m → E m) (I : Set (Set (V m))) : Prop :=
  ∀ A ∈ I, ∀ x ∈ A, H (x, 0) ∈ base m '' carrier (Q.cell m) → AffineAt H (x, 0)

/-- Regularize a finite subfamily of edges of a grid. -/
theorem edge_family (hw : EdgePosition m) (hH : Inside H univ) (hd : P.Dim Q H)
    (ho : IsOpen O) (hO : ∀ x ∈ carrier (P.cell 1),
      H (x, 0) ∈ base m '' carrier (Q.cell m) → H (x, 0) ∈ O)
    {I : Set (Set (V m))} (hI : I.Finite) (hi : I ⊆ P.cell 1) (hε : 0 < ε) :
    ∃ L : E m ≃ₜ E m, Inside L O ∧ (∀ y, dist (L y) y < ε) ∧ Q.AffineEdges (H.trans L) I := by
  induction I, hI using Set.Finite.induction_on generalizing ε with
  | empty => exact ⟨_, Inside.refl _, fun y ↦ (dist_self y).trans_lt hε,
      fun _ h ↦ h.elim⟩
  | @insert A I hne hI ih =>
    have ha := hi (mem_insert A I)
    have hi' : I ⊆ P.cell 1 := (subset_insert A I).trans hi
    obtain ⟨δ, hδ, hstable⟩ := P.stable Q H
    obtain ⟨L, hl, hdist, hlocal⟩ := ih hi' (lt_min hδ (half_pos hε))
    let H' := H.trans L
    have hd' : P.Dim Q H' := fun ha hb h ↦ hd ha hb
      (hstable L (fun y ↦ (lt_min_iff.mp (hdist y)).1) ha hb h)
    let C := H' '' (base m '' carrier I)
    have hc : IsCompact C := ((compact_carrier hi').image
      (base m).continuous_of_finiteDimensional).image H'.continuous
    have hs (x) (hx : x ∈ A) (hy : H' (x, 0) ∈ base m '' carrier (Q.cell m)) :
        H' (x, 0) ∈ O \ C := by
      refine ⟨?_, hd'.off_others ha hi' hne hx hy⟩
      by_contra hn
      have he : H (x, 0) = H' (x, 0) := by
        simpa [H'] using hl.symm.fix hn
      exact hn (he ▸ hO x (mem_biUnion ha hx) (he.symm ▸ hy))
    obtain ⟨M, hm, hm', he⟩ := edge_patch hw (hH.trans hl.global) ha
      (compact_carrier (P := Q) (Subset.refl (Q.cell m))) (ho.sdiff hc.isClosed) hs
      (half_pos hε)
    refine ⟨_, hl.trans (hm.mono sdiff_subset), fun y ↦ ?_, fun A' ha' x hx h ↦ ?_⟩
    · rw [Homeomorph.trans_apply]
      exact (dist_triangle _ (L y) _).trans_lt
        (by linarith only [hm' (L y), (lt_min_iff.mp (hdist y)).2])
    rcases mem_insert_iff.mp ha' with rfl | ha'
    · exact he x hx h
    have hc' : H' (x, 0) ∈ C :=
      mem_image_of_mem _ (mem_image_of_mem (base m) (mem_biUnion ha' hx))
    have hg := hm.germ (show H' (x, 0) ∉ O \ C from fun h ↦ h.2 hc')
    change M (H' (x, 0)) ∈ _ at h
    rw [hg.self_of_nhds] at h
    apply (hlocal A' ha' x hx h).congr
    exact (H'.continuous.tendsto (x, 0)).eventually hg

end TopologyByExample.FixedPointIndex.Sweep.Grid
