/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpLindelof.SelectReverse
public import TopologyByExample.OpenProblems.Solutions.CpPointwiseDimension.Transfer

/-!
# Reverse labels at actual points

The finite control sets for the inverse must contain the given output point for
some actual input point. Reading its label on the coordinate images gives the two
switch implications at this pair of original points.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients Solutions.BoundedCoord0015 Solutions.CoordinateDim0015
open Solutions.CompactLabels0015 Solutions.OriginalCoord0015
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.LindelofLabels0077
open TopologyByExample.OpenProblems.Solutions.NoncompactTransfer0015

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Each actual y has an actual x passing every selected reverse switch test,
using two members of the original output test family. -/
theorem reverse_hit (A : Set (CpSpace X)) (B : Set (CpSpace Y))
    (C : Set (CpSpace (StoneCech X))) (D : Set (CpSpace (StoneCech Y)))
    (ac : Compatible A C) (bd : Compatible B D)
    (e : CpSpace X ≃ₜ CpSpace Y) (he : e '' A = B) (y : Y) :
    ∃ (u v : B) (k : ℕ) (δ b : ℚ) (x : X), 0 < δ ∧ ∀ j : D × Bool × ℚ × ℚ,
      (((switches D j (project D (stoneCechUnit y))).val < δ) →
        scaledTest e.symm k b (blendFn D u.val v.val j) x = 0) ∧
      ((1 - (switches D j (project D (stoneCechUnit y))).val < δ) →
        scaledTest e.symm k b (blendFn D u.val v.val j) x = 1) := by
  classical
  let P := makeFrame A C ac
  let Q := makeFrame B D bd
  obtain ⟨H, F, scale, hits⟩ := actual_matching_frames ac bd e he P Q rfl rfl
  obtain ⟨⟨c, k, u, v, δ, b⟩, r, hm⟩ := hits (point D y)
  have h : (P.ι r, Q.ι (point D y)) ∈ labelled Q P (F k) (u, v, δ, b) := hm.2
  obtain ⟨x, rfl⟩ := point_rep C r
  unfold labelled at h
  split at h
  · rename_i hδ
    refine ⟨u, v, k, δ, b, x, hδ, ?_⟩
    intro j
    have hj := h j
    change ((_ → P.valI (F k (Q.blend u v j)) b (P.ι (point C x)) = 0) ∧
      (_ → P.valI (F k (Q.blend u v j)) b (P.ι (point C x)) = 1)) at hj
    rw [P.readI, scale] at hj
    exact hj
  · exact h.elim

end TopologyByExample.OpenProblems.Solutions.LindelofLabels0077
