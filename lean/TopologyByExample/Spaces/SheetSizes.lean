/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointedSheet

/-!
# Cardinalities of the marked sign spaces

Sum the multiplicities over the 26 nonzero sign triples, reindexing
by the numbering used for each space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample

open SignTriples (Sheet)

private theorem copies_size (e : Sheet ≃ Fin (Fintype.card Sheet)) (f : ℕ → ℕ) :
    #(MarkedSheet.Copies (fun y ↦ f (e y).val)) =
      ((∑ i : Fin 26, (f i.val + 1) : ℕ) : Cardinal) := by
  rw [MarkedSheet.Copies, mk_fintype, Fintype.card_sigma]
  simp only [Fintype.card_fin]
  rw [e.sum_comp (fun i ↦ f i.val + 1), show Fintype.card Sheet = 26 by decide]

/-- The 26 classes in the marked sign space have sizes from 2 to 27. -/
theorem MarkedSheet.size : #MarkedSheet.Space = 377 := by
  refine (copies_size (Fintype.equivFin Sheet) (fun i ↦ i + 1)).trans ?_
  rw [show (∑ i : Fin 26, (i.val + 1 + 1) : ℕ) = 377 by decide, Nat.cast_ofNat]

/-- The 26 classes in the pointed sign space have odd sizes from 1 to 51. -/
theorem PointedSheet.size : #PointedSheet.Space = 676 := by
  refine (copies_size (swapZero.trans (Fintype.equivFin Sheet)) (fun i ↦ 2 * i)).trans ?_
  rw [show (∑ i : Fin 26, (2 * i.val + 1) : ℕ) = 676 by decide, Nat.cast_ofNat]

end TopologyByExample
