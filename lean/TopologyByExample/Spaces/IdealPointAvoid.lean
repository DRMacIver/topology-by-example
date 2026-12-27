/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointApproach

/-!
# A column escapes pieces with a different bound

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports

namespace Block.Column

variable {B : Block} {n : ℕ} (C : B.Column n)

/-- A sparse piece with any other bound hits the column only finitely
often. Below the limit rank the ranks suffice. Above it use the finite
test at the limiting label. -/
theorem escapes {P : Piece} (h : P.Good RankedIdeal.Valid) (hb : B.top ≠ P.bound) :
    ∀ᶠ i in atTop, (C.row i).val ∉ P.carrier := by
  rcases lt_or_gt_of_ne hb with hl | hl
  · obtain ⟨K, hk, he⟩ := h.2 _ (C.height.trans_lt hl) C.limit.property
    have hi : Injective (fun i ↦ (C.row i).val) := by
      intro i j e
      exact B.mono.injective ((C.ranks i).symm.trans ((congrArg rank e).trans (C.ranks j)))
    have hm := (hk.preimage hi.injOn).eventually_cofinite_notMem
    have ht : ∀ᶠ i in atTop, (C.row i).val ∉ K :=
      Nat.cofinite_eq_atTop ▸ hm
    have hg : ∀ᶠ i in atTop, ∀ d ∈ K, code (C.row i).val d = code C.limit.val d :=
      (eventually_all_finite hk).mpr fun d _ ↦ C.converge d
    filter_upwards [hg, ht] with i hi hn
    exact fun hp ↦ hn (he _ hp fun d hd ↦ hi d hd)
  obtain ⟨j, hj⟩ := B.reach hl
  filter_upwards [eventually_ge_atTop j] with i hi
  exact fun h' ↦ (hj.trans_le (B.mono.monotone hi)).not_ge
    ((C.ranks i).symm.trans_le (h.1 _ h').le)

/-- The column cannot be contained in a support all of whose
witnessing bounds differ from the column's top rank. -/
theorem escapes_finite {H : Set Piece} (hs : H.Finite) (hg : ∀ P ∈ H, P.Good RankedIdeal.Valid)
    (hb : ∀ P ∈ H, B.top ≠ P.bound) :
    ∃ i, ∀ P ∈ H, (C.row i).val ∉ P.carrier :=
  (show ∀ᶠ i in atTop, ∀ P ∈ H, (C.row i).val ∉ P.carrier from
    (eventually_all_finite hs).mpr fun P hp ↦ C.escapes (hg P hp) (hb P hp)).exists

end Block.Column

end Ranked

end TopologyByExample.IdealPoint
