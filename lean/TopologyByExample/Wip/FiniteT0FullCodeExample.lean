/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Witnesses.Batch16
public import TopologyByExample.Slices.FiniteT0.Witnesses.Batch17
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01

/-!
# Test witnesses for the 32-coordinate certificates

Two small witnesses exercise `Wip.FiniteT0FullCode` end to end.

* The Sierpiński space (`Witnesses.w155`) is one piece, dismantling onto a point, so all nine
  homotopy coordinates hold. Its word is certified with `Code.realisesWord32_of_pieces` from the
  cheap tests and the map coordinates, the fixed-point property coming from the Lefschetz
  shortcut (`Code.fpp_iff_of_agrees`).
* The three-point discrete space (`Witnesses.w075`) has three one-point pieces, so it is not
  simply connected, acyclic or rationally acyclic, while the other six homotopy coordinates hold.
  Its word is certified with `Code.realisesWord32_of_realisesWord` from its 23-coordinate
  certificate.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.FullWitnesses

open Witnesses

/-- The Sierpiński space as a single piece dismantling onto its open point. -/
def sierpinskiPieces : List Piece :=
  [⟨3, [(0, 1)], 2, pointCode, [1], pointData⟩]

theorem sierpinski_pieces : w155.piecesOK w155Ups sierpinskiPieces = true := by decide +kernel

theorem sierpinski_agrees : (Piece.combine sierpinskiPieces).Agrees w155.Space :=
  Code.agrees_of_piecesOK sierpinski_pieces

/-- The Sierpiński space realises the row `2147482576`. -/
theorem sierpinski_realises32 : w155.RealisesWord32 2147482576 :=
  w155.realisesWord32_of_pieces 2147482576 (by decide +kernel)
    (Code.iff_bit_of_true w155_rigid rfl)
    (Code.iff_bit_of_true w155_abel rfl)
    (Code.fpp_iff_of_agrees sierpinski_agrees rfl rfl)
    (Code.iff_bit_of_true w155_hfpp rfl)
    (Code.iff_bit_of_true w155_hspace rfl)
    (by decide +kernel) sierpinski_pieces (by decide +kernel)

/-- The three-point discrete space as three one-point pieces. -/
def discrete3Pieces : List Piece :=
  [⟨1, [], 1, pointCode, [0], pointData⟩, ⟨2, [], 2, pointCode, [1], pointData⟩,
    ⟨4, [], 4, pointCode, [2], pointData⟩]

theorem discrete3_pieces : w075.piecesOK w075Ups discrete3Pieces = true := by decide +kernel

/-- The three-point discrete space realises the row `1738546945`. -/
theorem discrete3_realises32 : w075.RealisesWord32 1738546945 :=
  w075.realisesWord32_of_realisesWord w075_realises (by decide +kernel) (by decide +kernel)
    (Code.agrees_of_piecesOK discrete3_pieces) (by decide +kernel)

theorem allRealised32 : AllRealised32 [2147482576, 1738546945] :=
  .cons sierpinski_realises32.mem (.cons discrete3_realises32.mem .nil)

/-- At least two full rows are realised. -/
theorem two_le_ncard_realisedRows : 2 ≤ realisedRows.ncard :=
  le_ncard_of_allRealised32 allRealised32 (by decide) (by decide)

end TopologyByExample.FinitePoset.FullWitnesses
