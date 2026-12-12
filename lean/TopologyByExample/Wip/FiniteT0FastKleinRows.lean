/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastPerfectRows
public import TopologyByExample.Wip.FiniteT0FastKlein

/-!
# A free involution with torsion in homology and nonzero Euler characteristic

Flipping the low bit pairs the points of the Klein bottle model. Attach
two more copies at exchanged maxima. The resulting 46-point space has
Euler characteristic −2 and inherits a free involution.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PerfectWedge

open Pi1Cert.Examples FiniteT0 SphereProduct

theorem klein : Piece kleinQuotientCode.Space false 0 false := by
  refine ⟨kleinQuotient_pathConnectedSpace, FastKlein.kleinQuotientData.agrees, ?_, ?_⟩
  · rw [Code.eulerNumber_space]
    decide +kernel
  · rw [← Code.checkDimAtMostOne_eq_true_iff]
    decide +kernel

/-- Flip the low bit in the sixteen-point model. -/
@[expose] def freeKlein : Free false 0 false := by
  let flip (x : kleinQuotientCode.Space) : kleinQuotientCode.Space :=
    ⟨x.val ^^^ 1, (show ∀ i : kleinQuotientCode.Space,
      i.val ^^^ 1 < kleinQuotientCode.n by decide +kernel) x⟩
  have twice : ∀ x, flip (flip x) = x := by decide +kernel
  let p := Model.ofCode kleinQuotientCode
  have : Nonempty p.carrier := klein.connected.nonempty
  refine ⟨p, FixedWedge.firstMax p,
    ⟨flip, flip, twice, twice⟩, klein, ?_, ?_, twice⟩
  · change ∀ x y, flip x ≤ flip y ↔ x ≤ y
    decide +kernel
  · change ∀ x, flip x ≠ x
    decide +kernel

/-- The exchanged copies use the same order as the original. -/
@[expose] def kleinSide : Side false 0 false :=
  ⟨freeKlein.model, freeKlein.anchor, klein.connected, klein.homotopy.aspherical.mpr rfl,
    klein.homotopy.trivialFirstHomology, klein.homotopy.torsionFreeHomology, klein.number⟩

/-- Mark the paired Klein bottle order. -/
@[expose] def kleinRowModel (ab : Bool) :
    Certified (if ab then 75506816 else 75506688) := by
  let a := freeKlein.attachPair kleinSide
  refine ⟨a.connectedModel ab, ?_⟩
  unfold Model.Realises
  have eq : profile (values false false) false ab true =
      wordRow32 (if ab then 75506816 else 75506688) := by
    funext i
    cases ab <;> fin_cases i <;> rfl
  rw [← eq]
  exact a.connected_agrees ab

theorem kleinRow (ab : Bool) :
    wordRow32 (if ab then 75506816 else 75506688) ∈ realisedRows :=
  (kleinRowModel ab).mem

assert_standard_axioms kleinRow

end TopologyByExample.FinitePoset.PerfectWedge
