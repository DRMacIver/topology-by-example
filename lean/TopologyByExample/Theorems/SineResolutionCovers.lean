/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SineResolution
public import TopologyByExample.Theorems.ContinuumwiseDenseSets
public import Mathlib.Data.Nat.Pairing

/-!
# Countable linear covers survive sine insertion

The inserted interval is one new cover member. All other members are lifted
pieces of the old cover a positive distance from the exceptional point.
Their real coordinates remain injective because projection is one-to-one
away from the inserted fibre. Pairing natural indices gives an actual
countable cover of the new space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample

namespace SineInsertion

variable {X : Type*} [MetricSpace X] (D : CountableLinearCover X) (p : X)

/-- An old cover member lifted a fixed positive distance from the inserted fibre. -/
def awayPiece (n k : ℕ) : Set (Resolution p) :=
  {z | projection p z ∈ D.piece n ∧ 1 / ((k : ℝ) + 1) ≤ dist (projection p z) p}

/-- Every point in an away piece projects away from the exceptional point. -/
theorem awayPiece_ne {n k : ℕ} {z : Resolution p} (hz : z ∈ awayPiece D p n k) :
    projection p z ≠ p := by
  intro he
  have hpos : 0 < 1 / ((k : ℝ) + 1) := by positivity
  have h := hz.2
  rw [he, dist_self] at h
  exact not_le_of_gt hpos h

/-- Every away piece is closed. -/
theorem isClosed_awayPiece (n k : ℕ) : IsClosed (awayPiece D p n k) :=
  ((D.compact n).isClosed.preimage (projection p).continuous).inter
    (isClosed_le continuous_const ((projection p).continuous.dist continuous_const))

/-- The old real coordinate lifts continuously to an away piece. -/
def awayCoordinate (n k : ℕ) : C(awayPiece D p n k, ℝ) :=
  (D.coordinate n).comp
    ⟨fun z ↦ ⟨projection p z.val, z.property.1⟩,
      ((projection p).continuous.comp continuous_subtypeVal).subtype_mk _⟩

/-- The lifted real coordinate is injective because its points avoid the exceptional fibre. -/
theorem injective_awayCoordinate (n k : ℕ) : Function.Injective (awayCoordinate D p n k) := by
  intro a b hab
  have he : projection p a.val = projection p b.val :=
    congrArg Subtype.val (D.injective n hab)
  apply Subtype.ext
  apply Subtype.ext
  apply Prod.ext he
  have ha := a.val.property.2.resolve_left (awayPiece_ne D p a.property)
  have hb := b.val.property.2.resolve_left (awayPiece_ne D p b.property)
  change a.val.val.2 = b.val.val.2
  rw [ha, hb]
  exact congrArg (fun x ↦ Real.sin (dist x p)⁻¹) he

/-- A radial sine point resolution has an explicit countable compact linear cover. -/
def resolutionLinearCover [CompactSpace X] : CountableLinearCover (Resolution p) where
  piece
    | 0 => projection p ⁻¹' {p}
    | m + 1 => awayPiece D p (Nat.unpair m).1 (Nat.unpair m).2
  compact
    | 0 => (isClosed_singleton.preimage (projection p).continuous).isCompact
    | m + 1 => (isClosed_awayPiece D p _ _).isCompact
  covers z := by
    by_cases hz : projection p z = p
    · exact ⟨0, hz⟩
    · obtain ⟨n, hn⟩ := D.covers (projection p z)
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt (dist_pos.mpr hz)
      refine ⟨Nat.pair n k + 1, ?_⟩
      simpa only [Nat.unpair_pair] using (show z ∈ awayPiece D p n k from ⟨hn, hk.le⟩)
  coordinate
    | 0 => ⟨fun z ↦ z.val.val.2,
        continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)⟩
    | m + 1 => awayCoordinate D p _ _
  injective
    | 0 => by
      intro a b hab
      exact Subtype.ext (Subtype.ext (Prod.ext (a.property.trans b.property.symm) hab))
    | m + 1 => injective_awayCoordinate D p _ _

end SineInsertion
end TopologyByExample
