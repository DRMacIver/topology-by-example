/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Forcing.Internal.Axioms

import TopologyByExample.Forcing.Bridge.Tree
import Mathlib.Order.PiLex
import Mathlib.Tactic.NormNum

/-!
# The definable lexicographic order of a binary Souslin tree

The order compares nodes at their first differing coordinate, treating the end
of a node as a letter between the two binary letters. Every nonempty open
interval contains an extension cone, and every node's extension cone contains
the open interval between its two children.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {T : ZFSet.{0}}

/-- The digit `b` occurs at position `i` of a node's graph. -/
private def hasBit (b : ℕ) (i t : ZFSet.{0}) : Prop :=
  ZFSet.pair i (zfNat b) ∈ t

/-- The zero digit, given lower priority on arbitrary graphs. -/
private def hasZero (i t : ZFSet.{0}) : Prop :=
  ¬ hasBit 1 i t ∧ hasBit 0 i t

open Classical in
/-- A graph's padded digit, with codes `-1` and `1` for the binary letters. -/
private def digit (i t : ZFSet.{0}) : ℤ :=
  if hasBit 1 i t then 1 else if hasBit 0 i t then -1 else 0

private theorem digit_eq_iff {i a b : ZFSet.{0}} :
    digit i a = digit i b ↔
      (hasBit 1 i a ↔ hasBit 1 i b) ∧ (hasZero i a ↔ hasZero i b) := by
  classical
  unfold digit
  split_ifs <;> norm_num [hasZero, *]

private theorem digit_lt_iff {i a b : ZFSet.{0}} :
    digit i a < digit i b ↔
      (hasZero i a ∧ ¬ hasZero i b) ∨ (¬ hasBit 1 i a ∧ hasBit 1 i b) := by
  classical
  unfold digit
  split_ifs <;> norm_num [hasZero, *]

/-- The relation expressed by a bounded formula in the two nodes and the tree and ordinal
parameters. -/
private def TreeLex (M : Set ZFSet.{0}) [TransitiveModel M] (T a b : ZFSet.{0}) : Prop :=
  a ∈ T ∧ b ∈ T ∧ ∃ i ∈ aleph1In M,
    (∀ j ∈ i, digit j a = digit j b) ∧ digit i a < digit i b

private theorem definable_treeLex (ht : T ∈ M) : Definable2 M (TreeLex M T) := by
  have hBit (b i t : ℕ) : Delta0Pred M (fun ρ => hasBit b (ρ i) (ρ t)) :=
    (Delta0Pred.pair_mem trans nonempty (i + 1) 0 (t + 1)).spec
      (trans omega_mem (zfNat_mem_omega b))
  have hZero (i t : ℕ) : Delta0Pred M (fun ρ => hasZero (ρ i) (ρ t)) :=
    (hBit 1 i t).not.and (hBit 0 i t)
  have hEq (i a b : ℕ) : Delta0Pred M (fun ρ => digit (ρ i) (ρ a) = digit (ρ i) (ρ b)) :=
    (((hBit 1 i a).iff (hBit 1 i b)).and ((hZero i a).iff (hZero i b))).of_iff
      fun _ _ => digit_eq_iff.symm
  have hLt (i a b : ℕ) : Delta0Pred M (fun ρ => digit (ρ i) (ρ a) < digit (ρ i) (ρ b)) :=
    (((hZero i a).and (hZero i b).not).or ((hBit 1 i a).not.and (hBit 1 i b))).of_iff
      fun _ _ => digit_lt_iff.symm
  exact ((Delta0Pred.mem_const ht 0).and ((Delta0Pred.mem_const ht 1).and
    (Delta0Pred.bex_const trans aleph1In_mem
      ((Delta0Pred.ball trans 0 (hEq 0 2 3)).and (hLt 0 1 2))))).toDefinable

/-- An integer sequence indexed by the elements of an ordinal. -/
private def paddedCode (o : Ordinal.{0}) (t : ZFSet.{0}) (i : o.ToType) : ℤ :=
  digit (toZFSetOrderIso o i) t

private theorem paddedCode_eq_binaryCode {o : Ordinal.{0}} {h : o.ToType} {t : ZFSet.{0}}
    (hf : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) t) :
    paddedCode o t = binaryCode o t := by
  classical
  funext i
  let j : ZFSet.{0} := toZFSetOrderIso o i
  change digit j t = binaryCode o t i
  by_cases hj : j ∈ dom t
  · have he (b : ℕ) : hasBit b j t ↔ apply t j = zfNat b :=
      ⟨apply_eq_of_mem (isFunction_of_isFunc hf),
        fun e => by
          change ZFSet.pair j (zfNat b) ∈ t
          rw [← e]
          exact pair_apply_mem (isFunction_of_isFunc hf) hj⟩
    have hval := mem_zfNat_two.mp (apply_mem_codomain hf ((dom_eq_of_isFunc hf) ▸ hj))
    change digit j t = (if j ∈ dom t then if apply t j = zfNat 1 then 1 else -1 else 0)
    rw [ite_eq_left hj, digit, he 1, he 0]
    rcases hval with heq | heq <;> simp [heq, zfNat_zero_ne_zfNat_one]
  · have hn (b : ℕ) : ¬ hasBit b j t := fun hb => hj (mem_dom.mpr ⟨_, hb⟩)
    change digit j t = (if j ∈ dom t then if apply t j = zfNat 1 then 1 else -1 else 0)
    simp [digit, hj, hn]

/-- The external index order for the internal ordinal `ω₁`. -/
private abbrev treeOrdinal (M : Set ZFSet.{0}) [TransitiveModel M] : Ordinal.{0} :=
  (aleph1In M).rank

private theorem treeOrdinal_toZFSet : (treeOrdinal M).toZFSet = aleph1In M :=
  isOrdinal_aleph1In.toZFSet_rank_eq

private theorem treeLex_iff {a b : ZFSet.{0}} (ha : a ∈ T) (hb : b ∈ T) :
    TreeLex M T a b ↔
      toLex (paddedCode (treeOrdinal M) a) < toLex (paddedCode (treeOrdinal M) b) := by
  constructor
  · rintro ⟨_, _, i, hi, he, hl⟩
    obtain ⟨k, rfl⟩ := exists_toZFSetOrderIso_eq ((treeOrdinal_toZFSet (M := M)).symm ▸ hi)
    exact ⟨k, fun j hj => he _ (toZFSetOrderIso_mem_iff.mpr hj), hl⟩
  · rintro ⟨k, he, hl⟩
    refine ⟨ha, hb, toZFSetOrderIso (treeOrdinal M) k,
      (treeOrdinal_toZFSet (M := M)) ▸ (toZFSetOrderIso (treeOrdinal M) k).property, ?_, hl⟩
    intro j hj
    obtain ⟨l, hlt, rfl⟩ := mem_toZFSetOrderIso_iff.mp hj
    exact he l hlt

private theorem tree_func (hs : IsBinarySouslinTreeIn M T) {a : ZFSet.{0}} (ha : a ∈ T) :
    ∃ h : (treeOrdinal M).ToType, ZFSet.IsFunc (toZFSetOrderIso (treeOrdinal M) h) (zfNat 2) a := by
  obtain ⟨i, hi, hf⟩ := hs.1 a ha
  obtain ⟨h, rfl⟩ := exists_toZFSetOrderIso_eq ((treeOrdinal_toZFSet (M := M)).symm ▸ hi)
  exact ⟨h, hf⟩

private theorem subset_iff_paddedCode {o : Ordinal.{0}} {h k : o.ToType} {a b : ZFSet.{0}}
    (ha : ZFSet.IsFunc (toZFSetOrderIso o h) (zfNat 2) a)
    (hb : ZFSet.IsFunc (toZFSetOrderIso o k) (zfNat 2) b) :
    a ⊆ b ↔ h ≤ k ∧ ∀ i < h, paddedCode o a i = paddedCode o b i := by
  rw [paddedCode_eq_binaryCode ha, paddedCode_eq_binaryCode hb]
  exact subset_iff_binaryCode ha hb

open Classical in
/-- A child and all its extensions have the specified digit at the parent's length. -/
private theorem child_spec (hs : IsBinarySouslinTreeIn M T) {a b : ZFSet.{0}} (ha : a ∈ T)
    {h : (treeOrdinal M).ToType}
    (hf : ZFSet.IsFunc (toZFSetOrderIso (treeOrdinal M) h) (zfNat 2) a) (hb : b ∈ zfNat 2) :
    ∃ s ∈ T, a ⊆ s ∧ ∀ u ∈ T, s ⊆ u →
      paddedCode (treeOrdinal M) u h = if b = zfNat 1 then 1 else -1 := by
  let s := insert (ZFSet.pair (dom a) b) a
  refine ⟨s, hs.2.2.2.1 a ha b hb, fun _ hx => ZFSet.mem_insert_of_mem _ hx, ?_⟩
  intro u hu hsu
  obtain ⟨k, hfᵤ⟩ := tree_func hs hu
  have hp : ZFSet.pair (toZFSetOrderIso (treeOrdinal M) h) b ∈ u := by
    rw [← dom_eq_of_isFunc hf]
    exact hsu (ZFSet.mem_insert _ _)
  have hlt : h < k := toZFSetOrderIso_mem_iff.mp (ZFSet.pair_mem_prod.mp (hfᵤ.1 hp)).1
  rw [paddedCode_eq_binaryCode hfᵤ, binaryCode_of_lt hfᵤ hlt,
    apply_eq_of_mem (isFunction_of_isFunc hfᵤ) hp]

/-- If two lexicographic endpoints agree before a coordinate, every point between them agrees
there as well. -/
private theorem paddedCode_eq_of_between {o : Ordinal.{0}} {a b u : ZFSet.{0}} {h : o.ToType}
    (he : ∀ i < h, paddedCode o a i = paddedCode o b i)
    (hau : toLex (paddedCode o a) ≤ toLex (paddedCode o u))
    (hub : toLex (paddedCode o u) ≤ toLex (paddedCode o b)) :
    ∀ i < h, paddedCode o a i = paddedCode o u i := by
  intro i
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    intro hi
    have hprev j (hj : j < i) := ih j hj (hj.trans hi)
    have hl := Pi.apply_le_of_toLex hau hprev
    have hr := Pi.apply_le_of_toLex hub (fun j hj => (hprev j hj).symm.trans (he j (hj.trans hi)))
    exact le_antisymm hl (hr.trans_eq (he i hi).symm)

/-- Every nonempty lexicographic interval contains all extensions of some node. -/
private theorem exists_cone (hs : IsBinarySouslinTreeIn M T) {a b : ZFSet.{0}} (ha : a ∈ T)
    (hb : b ∈ T) (hab : TreeLex M T a b) :
    ∃ t ∈ T, ∀ u ∈ T, t ⊆ u → TreeLex M T a u ∧ TreeLex M T u b := by
  obtain ⟨h, hfa⟩ := tree_func hs ha
  obtain ⟨k, hfb⟩ := tree_func hs hb
  obtain ⟨i, he, hl⟩ := (treeLex_iff ha hb).mp hab
  change ∀ j < i, paddedCode (treeOrdinal M) a j = paddedCode (treeOrdinal M) b j at he
  change paddedCode (treeOrdinal M) a i < paddedCode (treeOrdinal M) b i at hl
  by_cases hi : i < h
  · obtain ⟨t, ht, haT, hchild⟩ :=
      child_spec hs ha hfa (mem_zfNat_two.mpr (Or.inr rfl))
    refine ⟨t, ht, fun u hu htu => ⟨(treeLex_iff ha hu).mpr ?_, (treeLex_iff hu hb).mpr ?_⟩⟩
    all_goals
      obtain ⟨_, hfu⟩ := tree_func hs hu
      have hagree := ((subset_iff_paddedCode hfa hfu).mp (haT.trans htu)).2
    · refine ⟨h, fun j hj => hagree j hj, ?_⟩
      change paddedCode (treeOrdinal M) a h < paddedCode (treeOrdinal M) u h
      rw [paddedCode_eq_binaryCode hfa, binaryCode_of_le hfa le_rfl, hchild u hu htu,
        ite_eq_left rfl]
      exact zero_lt_one
    · refine ⟨i, fun j hj => (hagree j (hj.trans hi)).symm.trans (he j hj), ?_⟩
      change paddedCode (treeOrdinal M) u i < paddedCode (treeOrdinal M) b i
      rwa [← hagree i hi]
  · have hik : i < k := by
      by_contra hn
      rw [paddedCode_eq_binaryCode hfa, paddedCode_eq_binaryCode hfb,
        binaryCode_of_le hfa (le_of_not_gt hi), binaryCode_of_le hfb (le_of_not_gt hn)] at hl
      exact (lt_irrefl (0 : ℤ)) hl
    obtain ⟨t, ht, hbT, hchild⟩ :=
      child_spec hs hb hfb (mem_zfNat_two.mpr (Or.inl rfl))
    refine ⟨t, ht, fun u hu htu => ⟨(treeLex_iff ha hu).mpr ?_, (treeLex_iff hu hb).mpr ?_⟩⟩
    all_goals
      obtain ⟨_, hfu⟩ := tree_func hs hu
      have hagree := ((subset_iff_paddedCode hfb hfu).mp (hbT.trans htu)).2
    · refine ⟨i, fun j hj => (he j hj).trans (hagree j (hj.trans hik)), ?_⟩
      change paddedCode (treeOrdinal M) a i < paddedCode (treeOrdinal M) u i
      rwa [← hagree i hik]
    · refine ⟨k, fun j hj => (hagree j hj).symm, ?_⟩
      change paddedCode (treeOrdinal M) u k < paddedCode (treeOrdinal M) b k
      rw [paddedCode_eq_binaryCode hfb, binaryCode_of_le hfb le_rfl, hchild u hu htu,
        ite_eq_right zfNat_zero_ne_zfNat_one]
      decide

/-- The interval between the two children of a node lies inside its extension cone. -/
private theorem interval_subset_cone (hs : IsBinarySouslinTreeIn M T) {t : ZFSet.{0}}
    (ht : t ∈ T) :
    ∃ a ∈ T, ∃ b ∈ T, TreeLex M T a b ∧
      ∀ u ∈ T, TreeLex M T a u → TreeLex M T u b → t ⊆ u := by
  obtain ⟨h, hft⟩ := tree_func hs ht
  obtain ⟨a, ha, hta, hleft⟩ := child_spec hs ht hft (mem_zfNat_two.mpr (Or.inl rfl))
  obtain ⟨b, hb, htb, hright⟩ := child_spec hs ht hft (mem_zfNat_two.mpr (Or.inr rfl))
  obtain ⟨_, hfa⟩ := tree_func hs ha
  obtain ⟨_, hfb⟩ := tree_func hs hb
  have hta' := ((subset_iff_paddedCode hft hfa).mp hta).2
  have htb' := ((subset_iff_paddedCode hft hfb).mp htb).2
  refine ⟨a, ha, b, hb, (treeLex_iff ha hb).mpr ⟨h, fun j hj => (hta' j hj).symm.trans
    (htb' j hj), ?_⟩, ?_⟩
  · change paddedCode (treeOrdinal M) a h < paddedCode (treeOrdinal M) b h
    rw [hleft a ha (fun _ hz => hz), hright b hb (fun _ hz => hz),
      ite_eq_right zfNat_zero_ne_zfNat_one, ite_eq_left rfl]
    decide
  · intro u hu hau hub
    obtain ⟨k, hfu⟩ := tree_func hs hu
    have he := paddedCode_eq_of_between (fun j hj => (hta' j hj).symm.trans (htb' j hj))
      ((treeLex_iff ha hu).mp hau).le ((treeLex_iff hu hb).mp hub).le
    have hagree j (hj : j < h) := (hta' j hj).trans (he j hj)
    apply (subset_iff_paddedCode hft hfu).mpr
    refine ⟨?_, hagree⟩
    by_contra! hk
    have hz := hagree k hk
    rw [paddedCode_eq_binaryCode hft, paddedCode_eq_binaryCode hfu,
      binaryCode_of_le hfu le_rfl] at hz
    rcases binaryCode_eq_neg_one_or_one hft hk with hb | hb <;> omega

/-- A normal binary Souslin tree has a definable strict linear order in which every nonempty
interval contains an extension cone and every extension cone contains a nonempty interval. -/
theorem tree_order (ht : T ∈ M) (hs : IsBinarySouslinTreeIn M T) :
    ∃ r : ZFSet.{0} → ZFSet.{0} → Prop, Definable2 M r ∧
      (∀ a ∈ T, ¬ r a a) ∧
      (∀ a ∈ T, ∀ b ∈ T, a ≠ b → r a b ∨ r b a) ∧
      (∀ a ∈ T, ∀ b ∈ T, ∀ c ∈ T, r a b → r b c → r a c) ∧
      (∀ a ∈ T, ∀ b ∈ T, r a b → ∃ t ∈ T, ∀ u ∈ T, t ⊆ u → r a u ∧ r u b) ∧
      (∀ t ∈ T, ∃ a ∈ T, ∃ b ∈ T, r a b ∧ ∀ u ∈ T, r a u → r u b → t ⊆ u) := by
  refine ⟨TreeLex M T, definable_treeLex ht, ?_, ?_, ?_, fun _ ha _ hb => exists_cone hs ha hb,
    fun _ ha => interval_subset_cone hs ha⟩
  · intro a ha hlt
    exact (lt_irrefl _) ((treeLex_iff ha ha).mp hlt)
  · intro a ha b hb hne
    obtain ⟨_, hfa⟩ := tree_func hs ha
    obtain ⟨_, hfb⟩ := tree_func hs hb
    have hn : toLex (paddedCode (treeOrdinal M) a) ≠ toLex (paddedCode (treeOrdinal M) b) := by
      intro he
      apply hne
      apply eq_of_binaryCode_eq hfa hfb
      rw [← paddedCode_eq_binaryCode hfa, ← paddedCode_eq_binaryCode hfb]
      exact congrArg ofLex he
    exact (lt_or_gt_of_ne hn).imp (treeLex_iff ha hb).mpr (treeLex_iff hb ha).mpr
  · intro a ha b hb c hc hab hbc
    exact (treeLex_iff ha hc).mpr (((treeLex_iff ha hb).mp hab).trans ((treeLex_iff hb hc).mp hbc))

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
