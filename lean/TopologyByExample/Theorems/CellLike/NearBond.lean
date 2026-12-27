/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Bond
public import TopologyByExample.Theorems.CellLike.ClosedStars

/-!
# Preservation and closeness of the closed relation

Small images of stars force a large vertex of the full image
to lie in the common simplex with the skeletal image.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

/-- Part of the geometric two-skeleton in the closed relation to y. -/
def slice (y : Poly P) : Set (skel P 3) := {x | Near x.val y}

theorem closed_slice (y : Poly P) : IsClosed (slice y) :=
  Near.closed continuous_subtypeVal continuous_const

theorem nonempty_slice (y : Poly P) : (slice y).Nonempty := by
  obtain ⟨p, hp⟩ := large y
  exact ⟨⟨pt p, pt_skel (by decide) _⟩, Near.vertex hp⟩

namespace Bond

/-- Bond between the two-dimensional skeleta. -/
def low (B : Bond Q P) (x : skel Q 3) : skel P 3 :=
  ⟨B.b x.val, B.mem _ (skel_mono (by decide : 3 ≤ 4) x.property)⟩

theorem continuous_low (B : Bond Q P) : Continuous B.low :=
  Continuous.subtype_mk (continuousOn_iff_continuous_domRestrict.mp
    (B.cont.mono (skel_mono (by decide : 3 ≤ 4)))) _

namespace Small

variable {B : Bond Q P} {d : ℝ} {x y z : Poly Q}

theorem near_gap (h : B.Small d) (e : Near x y) : gap (B.a x) (B.a y) < d := by
  obtain ⟨p, hp⟩ := large y
  exact h p x (e p hp) y (star_of_pos (pos_of_large hp))

theorem near_pair (h : B.Small d) (hy : Near x y) (hz : Near x z) :
    gap (B.a y) (B.a z) < d + d :=
  (gap_triangle _ (B.a x) _).trans_lt <| add_lt_add
    ((gap_comm _ _).trans_lt (h.near_gap hy)) (h.near_gap hz)

theorem near (h : B.Small d) (hd : d ≤ cut P) (e : Near x y) (hx : x ∈ skel Q 4) :
    Near (B.b x) (B.a y) := by
  intro p hp i hi
  have hp' : 0 < (B.a x).weight p := weight_pos_of_gap hp
    ((gap_comm _ _).trans_le ((h.near_gap e).le.trans hd))
  exact (B.common _ hx _ hp' _ hi).symm

theorem maps (h : B.Small d) (hd : d ≤ cut P) (y : Poly Q) :
    Set.MapsTo B.low (slice y) (slice (B.a y)) :=
  fun x hx ↦ h.near hd hx (skel_mono (by decide : 3 ≤ 4) x.property)

end Small

end Bond

end Poly

end TopologyByExample.CellLike
