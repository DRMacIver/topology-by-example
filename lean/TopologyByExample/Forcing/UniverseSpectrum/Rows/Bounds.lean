/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Pattern
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Which entries need proofs in a cell?

In the rows where CH fails, separate cases according as `𝔟` is large, `𝔟` is small but
`𝔡` is large, or `𝔡` is small. Record which of the seven entries then follow from the
others. All lemmas apply in any one model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

/-- `𝔟 > ℵ₁` determines `𝔡`, `non(ℳ)` and the partition entry. -/
def largeB (s c B : Bool) : Pattern := ⟨s, true, true, c, true, B, false⟩

/-- `𝔟 = ℵ₁ < 𝔡` determines the Borel and partition entries. -/
def splitBD (s c n : Bool) : Pattern := ⟨s, false, true, c, n, false, false⟩

/-- `𝔡 = ℵ₁` determines `𝔟`, `𝔰`, `cov(ℳ)` and the Borel entry. -/
def smallD (n P : Bool) : Pattern := ⟨true, false, false, false, n, false, P⟩

/-- The sixteen cells in which CH fails and `𝔱 = ℵ₁`. -/
def cells : List Pattern :=
  [largeB false true false, largeB false false true, largeB false false false,
   splitBD false true true, splitBD false false true, largeB true true false,
   largeB true false false, largeB true false true, splitBD true true true,
   splitBD true true false, splitBD true false true, splitBD true false false,
   smallD true false, smallD true true, smallD false false, smallD false true]

variable {V : Set ZFSet.{u}} [TransitiveModel V] {s c n B P : Bool}

/-- Fill in the entries forced by a large bounding number. -/
theorem fits_largeB (hs : s ↔ SplittingNumberEqAleph1In V) (hb : ¬ BoundingNumberEqAleph1In V)
    (hc : c ↔ ¬ MeagreCoveringEqAleph1In V) (hB : B ↔ BorelIn V) :
    (largeB s c B).Fits V := by
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  exact ⟨hs, iff_of_true rfl hb, iff_of_true rfl hd, hc, iff_of_true rfl hn, hB,
    iff_of_false Bool.false_ne_true hP⟩

/-- Large bounding and covering numbers. -/
theorem fits_largeBC (hs : s ↔ SplittingNumberEqAleph1In V) (hb : ¬ BoundingNumberEqAleph1In V)
    (hc : ¬ MeagreCoveringEqAleph1In V) : (largeB s true false).Fits V :=
  fits_largeB hs hb (iff_of_true rfl hc)
    (iff_of_false Bool.false_ne_true (not_borelIn_of_not_meagreCoveringEqAleph1In hc))

/-- Borel's conjecture forces small covering. -/
theorem fits_borel (hs : s ↔ SplittingNumberEqAleph1In V) (hb : ¬ BoundingNumberEqAleph1In V)
    (hB : BorelIn V) : (largeB s false true).Fits V :=
  fits_largeB hs hb
    (iff_of_false Bool.false_ne_true fun hc ↦ not_borelIn_of_not_meagreCoveringEqAleph1In hc hB)
    (iff_of_true rfl hB)

/-- Fill in the Borel and partition entries when `𝔟 = ℵ₁ < 𝔡`. -/
theorem fits_splitBD (hs : s ↔ SplittingNumberEqAleph1In V) (hb : BoundingNumberEqAleph1In V)
    (hd : ¬ DominatingNumberEqAleph1In V) (hc : c ↔ ¬ MeagreCoveringEqAleph1In V)
    (hn : n ↔ ¬ MeagreUniformityEqAleph1In V) : (splitBD s c n).Fits V :=
  ⟨hs, iff_of_false Bool.false_ne_true (not_not_intro hb), iff_of_true rfl hd, hc, hn,
    iff_of_false Bool.false_ne_true (not_borelIn_of_boundingNumberEqAleph1In hb),
    iff_of_false Bool.false_ne_true (not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd)⟩

/-- `𝔟 = ℵ₁ < cov(ℳ)` also gives large `𝔡`. -/
theorem fits_smallB_largeC (hs : s ↔ SplittingNumberEqAleph1In V) (hb : BoundingNumberEqAleph1In V)
    (hc : ¬ MeagreCoveringEqAleph1In V) (hn : n ↔ ¬ MeagreUniformityEqAleph1In V) :
    (splitBD s true n).Fits V :=
  fits_splitBD hs hb (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hc)
    (iff_of_true rfl hc) hn

/-- Fill in the entries forced by a small dominating number. -/
theorem fits_smallD (hd : DominatingNumberEqAleph1In V) (hn : n ↔ ¬ MeagreUniformityEqAleph1In V)
    (hP : P ↔ ClosedPartitionIn V) : (smallD n P).Fits V := by
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hs := dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd
  have hc := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  exact ⟨iff_of_true rfl hs, iff_of_false Bool.false_ne_true (not_not_intro hb),
    iff_of_false Bool.false_ne_true (not_not_intro hd),
    iff_of_false Bool.false_ne_true (not_not_intro hc), hn,
    iff_of_false Bool.false_ne_true (not_borelIn_of_boundingNumberEqAleph1In hb), hP⟩

end TopologyByExample.Forcing.UniverseProfile.Pattern
