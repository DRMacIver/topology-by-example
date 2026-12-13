/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastEmbed
public import TopologyByExample.Wip.FiniteT0FullCode

/-!
# Checking component certificates by columns

A component certificate includes the embedding of a beat core. Check that
embedding with packed columns and reuse the existing upper sets of the order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Code

/-- Check the partition and all component certificates given the upper sets. -/
def packedPieces (c : Code) (ups : List ℕ) (ps : List Piece) : Bool :=
  c.partitionCheck (ps.map Piece.mask) && ps.all fun p ↦
    !Nat.beq p.mask 0 && c.clopenMask ups p.mask &&
    c.checkDismantle ups p.mask p.steps p.core && c.packedEmbedding p.code p.emb p.core

theorem piecesOK_of_packed {c : Code} {ups : List ℕ} {ps : List Piece}
    (hu : c.upsOK ups = true) (h : c.packedPieces ups ps = true) : c.piecesOK ups ps = true := by
  simp only [packedPieces, Bool.and_eq_true, List.all_eq_true] at h
  simp only [piecesOK, pieceCheck, Bool.and_eq_true, List.all_eq_true]
  exact ⟨⟨hu, h.1⟩, fun p hp ↦ ⟨(h.2 p hp).1, embedCheck_of_packed (h.2 p hp).2⟩⟩

end TopologyByExample.FinitePoset.Code
