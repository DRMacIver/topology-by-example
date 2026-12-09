/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0201.Codes
public import TopologyByExample.OpenProblems.Solutions.TbeOp0201.Skeleton

/-!
# Codes of Miller trees

The analogue for Miller trees of the code of a positive set. For a Miller tree `q`, the first
index `ξ` below `dOrd` such that `q` is good both for `S ξ` and for its complement exists when `S`
splits every countable family of infinite sets; below it, the bit of the code records for which
side of `S ζ` the tree is good. Codes grow as Miller trees shrink, and every Miller tree has two
Miller subtrees whose codes extend its own and disagree at its first splitting index.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Cardinal Ordinal TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0201

variable {S : Ordinal.{0} → Set ℕ}

variable (S) in
/-- The indices below `dOrd` for which `q` is good both for `S ξ` and for its complement. -/
def treeSplitSet (q : Set (List ℕ)) : Set Ordinal.{0} :=
  {ξ | ξ < dOrd ∧ Good q (S ξ) ∧ Good q (S ξ)ᶜ}

variable (S) in
/-- The first index for which `q` is good for both sides. -/
noncomputable def treeAlpha (q : Set (List ℕ)) : Ordinal.{0} := sInf (treeSplitSet S q)

variable (S) in
/-- The code of a tree: its first splitting index, and for each index whether the tree is good
for `S ζ`. -/
noncomputable def treeCode (q : Set (List ℕ)) : Code :=
  (treeAlpha S q, fun ζ => @decide (Good q (S ζ)) (Classical.propDecidable _))

/-- The countable family of successor sets of splitting nodes of `q`, indexed through an
encoding of lists (with `univ` at the unused indices). -/
def splitSuccFam (q : Set (List ℕ)) (n : ℕ) : Set ℕ :=
  {k | ∀ s, Encodable.decode (α := List ℕ) n = some s → s ∈ Split q → s ++ [k] ∈ q}

/-- Every member of `splitSuccFam q` is infinite. -/
theorem splitSuccFam_infinite (q : Set (List ℕ)) (n : ℕ) : (splitSuccFam q n).Infinite := by
  rcases hd : Encodable.decode (α := List ℕ) n with _ | s
  · refine infinite_univ.mono fun k _ => ?_
    intro s hs
    rw [hd] at hs
    cases hs
  · by_cases hs : s ∈ Split q
    · refine hs.2.mono fun k hk => ?_
      intro s' hs' _
      rw [hd] at hs'
      cases hs'
      exact hk
    · refine infinite_univ.mono fun k _ => ?_
      intro s' hs' h
      rw [hd] at hs'
      cases hs'
      exact absurd h hs

/-- The member of `splitSuccFam q` at the code of a splitting node `s` is the successor set of
`s`. -/
theorem mem_splitSuccFam {q : Set (List ℕ)} {s : List ℕ} (hs : s ∈ Split q) {k : ℕ}
    (hk : k ∈ splitSuccFam q (Encodable.encode s)) : s ++ [k] ∈ q :=
  hk s (Encodable.encodek s) hs

/-- If `T` splits every successor set of a splitting node of a Miller tree `q`, then `q` is good
for `T`. -/
theorem good_of_splitsInf {q : Set (List ℕ)} (hq : IsMiller q) {T : Set ℕ}
    (h : ∀ n, (splitSuccFam q n ∩ T).Infinite) : Good q T := by
  refine ⟨Split q, hq.ext [] hq.tree.1 |>.imp fun s hs => hs.1, subset_rfl, fun s hs => ?_⟩
  refine (h (Encodable.encode s)).mono fun k (hk : k ∈ splitSuccFam q _ ∩ T) => ⟨hk.2, ?_⟩
  exact hq.ext _ (mem_splitSuccFam hs hk.1)

/-- A Miller tree is good for both sides of some `S ξ` with `ξ < dOrd`. -/
theorem treeSplitSet_nonempty (hS : OmegaSplitting S) {q : Set (List ℕ)} (hq : IsMiller q) :
    (treeSplitSet S q).Nonempty := by
  obtain ⟨ξ, hξ, hsplit⟩ := hS (splitSuccFam q) (splitSuccFam_infinite q)
  refine ⟨ξ, hξ, good_of_splitsInf hq fun n => (hsplit n).1, good_of_splitsInf hq fun n => ?_⟩
  simpa [Set.sdiff_eq] using (hsplit n).2

/-- The first splitting index of a Miller tree is a splitting index. -/
theorem treeAlpha_mem (hS : OmegaSplitting S) {q : Set (List ℕ)} (hq : IsMiller q) :
    treeAlpha S q ∈ treeSplitSet S q :=
  csInf_mem (treeSplitSet_nonempty hS hq)

/-- The first splitting index of a Miller tree lies below `dOrd`. -/
theorem treeAlpha_lt (hS : OmegaSplitting S) {q : Set (List ℕ)} (hq : IsMiller q) :
    treeAlpha S q < dOrd :=
  (treeAlpha_mem hS hq).1

/-- A bit of the code is `true` exactly when the tree is good for `S ζ`. -/
theorem treeCode_bit_eq_true {q : Set (List ℕ)} {ζ : Ordinal.{0}} :
    (treeCode S q).2 ζ = true ↔ Good q (S ζ) := by
  simp [treeCode]

/-- A bit of the code is `false` exactly when the tree is not good for `S ζ`. -/
theorem treeCode_bit_eq_false {q : Set (List ℕ)} {ζ : Ordinal.{0}} :
    (treeCode S q).2 ζ = false ↔ ¬ Good q (S ζ) := by
  simp [treeCode]

/-- Below the length, the side opposite to the bit is not good. -/
theorem not_good_opp_of_lt {q : Set (List ℕ)} (_hq : IsMiller q) {ζ : Ordinal.{0}}
    (hζ : ζ < treeAlpha S q) :
    ¬ Good q (side (S ζ) (!(treeCode S q).2 ζ)) := by
  rcases (treeSplitSet S q).eq_empty_or_nonempty with he | hne
  · simp [treeAlpha, he] at hζ
  have hnot : ζ ∉ treeSplitSet S q := notMem_of_lt_csInf' hζ
  have hζd : ζ < dOrd := hζ.trans (csInf_mem hne).1
  simp only [treeSplitSet, mem_ofPred_eq, not_and] at hnot
  cases hb : (treeCode S q).2 ζ
  · rw [treeCode_bit_eq_false] at hb
    simpa [side] using hb
  · rw [treeCode_bit_eq_true] at hb
    simpa [side] using hnot hζd hb

/-- Codes grow as Miller trees shrink. -/
theorem codeLE_treeCode (hS : OmegaSplitting S) {q q' : Set (List ℕ)} (hq : IsMiller q)
    (hq' : IsMiller q') (h : q' ⊆ q) :
    CodeLE (treeCode S q) (treeCode S q') := by
  have key : ∀ ζ < treeAlpha S q, Good q' (side (S ζ) ((treeCode S q).2 ζ)) ∧
      ¬ Good q' (side (S ζ) (!(treeCode S q).2 ζ)) := by
    intro ζ hζ
    have hn : ¬ Good q' (side (S ζ) (!(treeCode S q).2 ζ)) :=
      fun hg => not_good_opp_of_lt hq hζ (hg.mono h)
    refine ⟨?_, hn⟩
    cases hb : (treeCode S q).2 ζ <;> rw [hb] at hn <;>
      simp only [side, Bool.not_false, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hn ⊢
    · exact (good_or_good_compl hq' (S ζ)).resolve_left hn
    · exact (good_or_good_compl hq' (S ζ)).resolve_right hn
  refine ⟨?_, fun ζ hζ => ?_⟩
  · refine le_csInf (treeSplitSet_nonempty hS hq') fun ξ hξ => ?_
    by_contra hlt
    obtain ⟨-, hn⟩ := key ξ (not_le.mp hlt)
    obtain ⟨-, h1, h2⟩ := hξ
    cases hb : (treeCode S q).2 ξ <;> rw [hb] at hn
    · exact hn h1
    · exact hn h2
  · obtain ⟨hg, hn⟩ := key ζ hζ
    cases hb : (treeCode S q).2 ζ <;> rw [hb] at hg hn
    · exact (treeCode_bit_eq_false.2 hn).symm
    · exact (treeCode_bit_eq_true.2 hg).symm

/-- Two Miller subtrees whose codes extend that of `q` and disagree at `treeAlpha S q`. -/
theorem exists_split_children (hS : OmegaSplitting S) {q : Set (List ℕ)} (hq : IsMiller q) :
    ∃ r : Bool → Set (List ℕ), ∀ b, IsMiller (r b) ∧ r b ⊆ q ∧
      treeAlpha S q < treeAlpha S (r b) ∧ (treeCode S (r b)).2 (treeAlpha S q) = b := by
  obtain ⟨-, h1, h2⟩ := treeAlpha_mem hS hq
  have hex : ∀ b, ∃ r, IsMiller r ∧ r ⊆ q ∧ Valued r (side (S (treeAlpha S q)) b) := by
    intro b
    cases b
    · exact exists_miller_of_good hq.tree h2
    · exact exists_miller_of_good hq.tree h1
  choose r hr hrq hrv using hex
  refine ⟨r, fun b => ⟨hr b, hrq b, ?_, ?_⟩⟩
  · have hle := (codeLE_treeCode hS hq (hr b) (hrq b)).1
    refine lt_of_le_of_ne hle fun heq => ?_
    obtain ⟨-, g1, g2⟩ := treeAlpha_mem hS (hr b)
    rw [← heq] at g1 g2
    have hng := not_good_compl_of_valued (hr b).tree (hrv b)
    cases b
    · simp only [side, Bool.false_eq_true, ↓reduceIte, compl_compl] at hng
      exact hng g1
    · simp only [side, ↓reduceIte] at hng
      exact hng g2
  · have hg := good_of_valued (hr b) (hrv b)
    have hng := not_good_compl_of_valued (hr b).tree (hrv b)
    cases b
    · simp only [side, Bool.false_eq_true, ↓reduceIte, compl_compl] at hng
      exact treeCode_bit_eq_false.2 hng
    · simp only [side, ↓reduceIte] at hg
      exact treeCode_bit_eq_true.2 hg

end TopologyByExample.OpenProblems.Solutions.TbeOp0201
