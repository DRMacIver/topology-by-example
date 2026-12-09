/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.Solutions.TbeOp0773.Plane

/-!
# TBE-OP-0773: products of meagre-additive sets of reals are meagre-additive in the plane

Tsaban's survey of selection principles (Problem 12.5, category part) asks whether `X × Y` is
meagre-additive in `ℝ × ℝ` whenever `X, Y ⊆ ℝ` are meagre-additive in `ℝ`. T. Weiss answered yes
in ZFC (*On meager additive and null additive sets in the Cantor space `2^ω` and in `ℝ`*, Bull.
Pol. Acad. Sci. Math. 57 (2009), 91–99, Summary, Corollary 3, Theorem 10 and Remark 11; read
directly), as Update 18 of the survey records. The transfer step is the one formalized for
TBE-OP-1756, whose departures from Weiss's argument are stated in that file.

The proof here has Weiss's structure:

* a meagre-additive set of reals satisfies the real-line form of the Bartoszyński–Judah–Shelah
  combinatorial condition (`weissProp_of_meagreAdditive`, obtained through Weiss's transfer
  theorem to the Cantor group, formalized for TBE-OP-1756);
* a set satisfying that condition is meagre-additive "in the horizontal direction" of the plane:
  `X × {0} + M` is meagre for every meagre `M ⊆ ℝ²` (`isMeagre_hsum`; Weiss's Theorem 1 argument,
  which he says carries over to `X × {0}` in the proof of Corollary 3);
* `X × Y + M = X × {0} + ({0} × Y + M)`, and `{0} × Y + M` is meagre by symmetry (Corollary 3).

Weiss works with addition modulo one on `[0, 1)` and passes to `ℝ` at the end (Remark 11, via
Tsaban–Weiss); we work with real addition throughout and reduce to `[0, 1)` only inside the
transfer step, by fractional parts. The compactness step and the recursion choosing the levels
are arranged differently from Weiss's Claim 2 (see `Avoid.lean` and `Plane.lean`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0773

/-- The vertical sum `{0} × Y + M` is meagre when `Y` has the Weiss property and `M` is
meagre. -/
lemma isMeagre_vsum {Y : Set ℝ} (hY : WeissProp Y) {M : Set (ℝ × ℝ)} (hM : IsMeagre M) :
    IsMeagre {q : ℝ × ℝ | ∃ y ∈ Y, ∃ m ∈ M, q = (m.1, y + m.2)} := by
  let sw : ℝ × ℝ ≃ₜ ℝ × ℝ := Homeomorph.prodComm ℝ ℝ
  have hM' : IsMeagre (sw ⁻¹' M) := hM.preimage_of_isOpenMap sw.continuous sw.isOpenMap
  have h := (isMeagre_hsum hY hM').preimage_of_isOpenMap sw.continuous sw.isOpenMap
  refine h.mono ?_
  rintro q ⟨y, hy, m, hm, rfl⟩
  refine ⟨y, hy, (m.2, m.1), ?_, ?_⟩
  · simpa [sw] using hm
  · simp [sw]

/-- **TBE-OP-0773** holds: if `X, Y ⊆ ℝ` are meagre-additive, then `X × Y` is meagre-additive in
`ℝ × ℝ`. -/
theorem proved : SelectionAndReals.MeagreAdditiveProductClosed := by
  intro X Y hX hY M hM
  have hWX := weissProp_of_meagreAdditive (X := X) hX
  have hWY := weissProp_of_meagreAdditive (X := Y) hY
  refine (isMeagre_hsum hWX (isMeagre_vsum hWY hM)).mono ?_
  rintro p ⟨q, ⟨hq₁, hq₂⟩, m, hm, rfl⟩
  exact ⟨q.1, hq₁, (m.1, q.2 + m.2), ⟨q.2, hq₂, m, hm, rfl⟩, by simp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0773
