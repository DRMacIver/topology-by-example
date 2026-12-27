/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Order.PiLex
public import TopologyByExample.Forcing.Cardinals.Continuum
public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.TowerLength
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.Cohen.BoundingNumber
public import TopologyByExample.Forcing.Cohen.Precaliber
public import TopologyByExample.Forcing.Cohen.Profiles
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.Examples.NSVGammaNDefs
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.LadderChain
public import TopologyByExample.Forcing.MartinAxiom.LadderPoset
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.Preservation.PowerBounds
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.NormNum.Abs
import Mathlib.Tactic.NormNum.DivMod
import Mathlib.Tactic.NormNum.OfScientific
import Mathlib.Tactic.NormNum.Pow

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.PerfectNormal`

Consolidated from 29 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: PerfectNormal/Finite.lean
section _Consolidated_001

/-!
# Finiteness in transitive models

A finite collection of elements of a transitive model is itself represented in the
model. Finiteness of a set in the model agrees with finiteness of its set of members.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {A : ZFSet.{0}}

omit [TransitiveModel M] in
/-- The members of an internally finite set form a finite set. -/
theorem finite_members {F : ZFSet.{0}} (hF : IsFiniteIn M F) :
    Set.Finite {x : ZFSet.{0} | x ∈ F} := by
  obtain ⟨n, f, _, hf, hs⟩ := hF
  apply (Set.finite_range (fun i : Fin n ↦ apply f (zfNat i.val))).subset
  intro x hx
  obtain ⟨j, hj, hjx⟩ := hs.2 x hx
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hj)
  exact ⟨⟨m, zfNat_mem_iff.mp hj⟩, apply_eq_of_mem (isFunction_of_isFunc hf.1) hjx⟩

/-- A finite set of model elements is coded by an internally finite set. -/
theorem realize_finite_aux {B : Set ZFSet.{0}} (hf : B.Finite) (hm : ∀ b ∈ B, b ∈ M) :
    ∃ C ∈ M, C.toSet = B ∧ IsFiniteIn M C := by
  induction B, hf using Set.Finite.induction_on with
  | empty =>
    refine ⟨∅, empty_mem M, ?_, isFiniteIn_empty⟩
    exact Set.ext fun x ↦ iff_of_false (ZFSet.notMem_empty x) (Set.notMem_empty x)
  | @insert a S _ _ ih =>
    obtain ⟨C, hc, he, hcf⟩ := ih fun b hb ↦ hm b (Set.mem_insert_of_mem _ hb)
    have ha := hm a (Set.mem_insert _ _)
    refine ⟨insert a C, insert_mem ha hc, ?_, isFiniteIn_insert ha hc hcf⟩
    rw [← he]
    exact Set.ext fun _ ↦ ZFSet.mem_insert_iff.trans Set.mem_insert_iff.symm

/-- Every finite set of elements of M belongs to M. -/
theorem realize_finite {B : Set ZFSet.{0}} (hf : B.Finite) (hm : ∀ b ∈ B, b ∈ M) :
    ∃ C ∈ M, C.toSet = B := by
  obtain ⟨C, hc, he, _⟩ := realize_finite_aux hf hm
  exact ⟨C, hc, he⟩

/-- Finiteness is absolute for transitive models. -/
theorem finite_internal_iff (hA : A ∈ M) : IsFiniteIn M A ↔ A.toSet.Finite := by
  constructor
  · exact finite_members
  · intro hf
    obtain ⟨C, _, he, hcf⟩ := realize_finite_aux hf fun _ h ↦ trans hA h
    have h : C = A := ZFSet.ext fun x ↦ Set.ext_iff.mp he x
    exact h ▸ hcf

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_001

-- Source: PerfectNormal/Lex.lean
section _Consolidated_002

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
    simp only [digit, hn, ↓reduceIte, hj]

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

end
end _Consolidated_002

-- Source: PerfectNormal/Recursion.lean
section _Consolidated_003

/-!
# Chains with upper bounds for their countable subsets

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing

private theorem surjectionToRange {M : Set ZFSet.{0}} {B A f : ZFSet.{0}}
    (hfM : f ∈ M) (hf : ZFSet.IsFunc B A f) : HasSurjectionIn M B (ran f) := by
  have hdom := dom_eq_of_isFunc hf
  refine ⟨f, hfM, hdom ▸ (isFunction_of_isFunc hf).isFunc_dom_ran, ?_⟩
  intro y hy
  obtain ⟨x, hxy⟩ := mem_ran.mp hy
  exact ⟨x, (ZFSet.pair_mem_prod.mp (hf.1 hxy)).1, hxy⟩

/-- The least indices of the preimages of a countable part of the range of an `ω₁`-sequence
are strictly bounded in `ω₁`, all internally to the model. -/
private theorem boundedPreimages {M : Set ZFSet.{0}} [TransitiveModel M] {A C f : ZFSet.{0}}
    (hfM : f ∈ M) (hf : ZFSet.IsFunc (aleph1In M) A f) (hCM : C ∈ M) (hC : C ⊆ ran f)
    (hCount : IsCountableIn M C) :
    ∃ α ∈ aleph1In M, ∀ x ∈ C, ∃ β ∈ α, ZFSet.pair β x ∈ f := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hκOrd := isOrdinal_aleph1In (M := M)
  let first (β : ZFSet.{0}) : Prop :=
    ∃ x ∈ C, ZFSet.pair β x ∈ f ∧ ∀ γ ∈ β, ZFSet.pair γ x ∉ f
  let I := ZFSet.sep first (aleph1In M)
  have hIM : I ∈ M := by
    have hFirst : Definable1 M first :=
      Delta0Pred.toDefinable <| Delta0Pred.bex_const hTrans hCM
        ((Delta0Pred.pair_mem_const hTrans hNe hfM 1 0).and
          (Delta0Pred.ball hTrans 1 (Delta0Pred.pair_mem_const hTrans hNe hfM 0 1).not))
    exact TransitiveModel.sep_mem_of_definable hFirst aleph1In_mem
  have hIsub : I ⊆ aleph1In M := ZFSet.sep_subset
  have hFirstMem {β x : ZFSet.{0}} (hβ : β ∈ I) (hβx : ZFSet.pair β x ∈ f) :
      x ∈ C ∧ ∀ γ ∈ β, ZFSet.pair γ x ∉ f := by
    obtain ⟨y, hy, hβy, hmin⟩ := (ZFSet.mem_sep.mp hβ).2
    rw [(isFunction_of_isFunc hf).2 β y x hβy hβx] at hy hmin
    exact ⟨hy, hmin⟩
  have hRestrict : ZFSet.IsFunc I C (restrict f I) := by
    refine ⟨fun p hp => ?_, fun β hβ => ?_⟩
    · obtain ⟨hpf, β, hβ, x, rfl⟩ := mem_restrict.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hβ, (hFirstMem hβ hpf).1⟩
    · obtain ⟨x, _, hβx, _⟩ := (ZFSet.mem_sep.mp hβ).2
      exact ⟨x, pair_mem_restrict.mpr ⟨hβx, hβ⟩, fun y hy =>
        (isFunction_of_isFunc hf).2 β y x (pair_mem_restrict.mp hy).1 hβx⟩
  have hInj : HasInjectionIn M I C := by
    refine ⟨restrict f I, restrict_mem hfM hIM, hRestrict, ?_⟩
    intro β hβ γ hγ x _ hβx hγx
    have hp := (pair_mem_restrict.mp hβx).1
    have hq := (pair_mem_restrict.mp hγx).1
    rcases (hκOrd.mem (hIsub hβ)).mem_trichotomous (hκOrd.mem (hIsub hγ)) with h | h | h
    · exact ((hFirstMem hγ hq).2 β h hp).elim
    · exact h
    · exact ((hFirstMem hβ hp).2 γ h hq).elim
  have hICount := isCountableIn_of_hasInjectionIn hIM hCM hInj hCount
  obtain ⟨α, hα, hBound⟩ := exists_bound_of_isCountableIn_aleph1 hIM hIsub hICount
  refine ⟨α, hα, fun x hx => ?_⟩
  obtain ⟨β, hβx⟩ := mem_ran.mp (hC hx)
  obtain ⟨γ, hγx, hmin⟩ := ZFSet.mem_wf.has_min {γ | ZFSet.pair γ x ∈ f} ⟨β, hβx⟩
  have hγκ : γ ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hf.1 hγx)).1
  have hγI : γ ∈ I := ZFSet.mem_sep.mpr ⟨hγκ, x, hx, hγx, fun δ hδ hp => hmin δ hp hδ⟩
  exact ⟨γ, hBound γ hγI, hγx⟩

/-- If every internally countable part of `A` has an `R`-upper bound in `A`, there is an
internal `R`-chain of size at most `ω₁` with the same upper-bound property. -/
theorem longChain {M : Set ZFSet.{0}} [TransitiveModel M] {A : ZFSet.{0}}
    (hA : A ∈ M) {R : ZFSet.{0} → ZFSet.{0} → Prop} (hR : Definable2 M R)
    (step : ∀ C ∈ M, C ⊆ A → IsCountableIn M C → ∃ y ∈ A, ∀ x ∈ C, R x y) :
    ∃ D ∈ M, D ⊆ A ∧ HasInjectionIn M D (aleph1In M) ∧
      (∀ C ∈ M, C ⊆ D → IsCountableIn M C → ∃ y ∈ D, ∀ x ∈ C, R x y) ∧
      ∀ x ∈ D, ∀ y ∈ D, x ≠ y → R x y ∨ R y x := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hκOrd := isOrdinal_aleph1In (M := M)
  have hκM := aleph1In_mem (M := M)
  let advance (α r y : ZFSet.{0}) : Prop :=
    ∀ x ∈ A, (∃ β ∈ α, ZFSet.pair β x ∈ r) → R x y
  have hAdvance : Definable3 M advance :=
    DefinablePred.ball_const hTrans hA
      ((DefinablePred.bex hTrans 1 (Delta0Pred.pair_mem hTrans hNe 0 1 3).toDefinable).imp
        (hR.reindex (fun | 0 => 0 | 1 => 3 | n => n)))
  have hRanSub {B r : ZFSet.{0}} (hr : ZFSet.IsFunc B A r) : ran r ⊆ A := by
    intro x hx
    obtain ⟨β, hβx⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hr.1 hβx)).2
  obtain ⟨a₀, ha₀, _⟩ :=
    step ∅ (TransitiveModel.empty_mem M) (ZFSet.empty_subset _) isCountableIn_empty
  obtain ⟨f, hf, hseq⟩ := exists_ord_seq_of_step hκM hκOrd hA ha₀ hAdvance
    (fun α hα r hrM hr _ => by
      have hRngCount := isCountableIn_of_hasSurjectionIn (ran_mem hrM) (hTrans hκM hα)
        (surjectionToRange hrM hr) (isCountableIn_of_mem_aleph1In hα)
      obtain ⟨y, hy, hUpper⟩ := step (ran r) (ran_mem hrM) (hRanSub hr) hRngCount
      exact ⟨y, hy, fun x _ ⟨β, _, hβx⟩ => hUpper x (mem_ran.mpr ⟨β, hβx⟩)⟩)
  obtain ⟨hfM, hf⟩ := (TransitiveModel.mem_funsIn hκM hA).mp hf
  have hDM := ran_mem hfM
  have hSub := hRanSub hf
  have hBefore {β α x : ZFSet.{0}} (hα : α ∈ aleph1In M) (hβα : β ∈ α)
      (hβx : ZFSet.pair β x ∈ f) : R x (apply f α) :=
    hseq α hα x ((ZFSet.pair_mem_prod.mp (hf.1 hβx)).2)
      ⟨β, hβα, pair_mem_restrict.mpr ⟨hβx, hβα⟩⟩
  refine ⟨ran f, hDM, hSub,
    hasInjectionIn_of_hasSurjectionIn hDM hκM (surjectionToRange hfM hf), ?_, ?_⟩
  · intro C hCM hC hCount
    obtain ⟨α, hα, hBound⟩ := boundedPreimages hfM hf hCM hC hCount
    have hαf := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hα)
    refine ⟨apply f α, mem_ran.mpr ⟨α, hαf⟩, fun x hx => ?_⟩
    obtain ⟨β, hβα, hβx⟩ := hBound x hx
    exact hBefore hα hβα hβx
  · intro x hx y hy hxy
    obtain ⟨β, hβx⟩ := mem_ran.mp hx
    obtain ⟨α, hαy⟩ := mem_ran.mp hy
    have hβ := (ZFSet.pair_mem_prod.mp (hf.1 hβx)).1
    have hα := (ZFSet.pair_mem_prod.mp (hf.1 hαy)).1
    have hfn := isFunction_of_isFunc hf
    rcases (hκOrd.mem hβ).mem_trichotomous (hκOrd.mem hα) with h | rfl | h
    · exact Or.inl (apply_eq_of_mem hfn hαy ▸ hBefore hα h hβx)
    · exact (hxy (hfn.2 β x y hβx hαy)).elim
    · exact Or.inr (apply_eq_of_mem hfn hβx ▸ hBefore hβ h hαy)

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_003

-- Source: PerfectNormal/Sentences.lean
section _Consolidated_004

/-!
# First-order sentences for three perfectly normal space problems

The carrier and the topology are separate variables. Unbounded quantifiers range over
the model. In particular, only open covers belonging to the model are tested. Countability
and finiteness require injections in the model.

The compact nonseparable witness for TBE-OP-4829 works for TBE-OP-4827. Conversely a
witness for TBE-OP-4827 gives one for TBE-OP-4829 or TBE-OP-4864 according to its
internal compactness. Both deductions hold in the very same model.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing ZFFormula

/-- All opens lie in the carrier, which is open. The family is closed under binary
intersections and arbitrary unions, including the empty union. -/
def topologyF (x t : ℕ) : ZFFormula :=
  .and (.mem x t) <| .and (ball t (subset 0 (x + 1))) <| .and
    (ball t (ball (t + 1) (bex (t + 2) (ball (x + 3)
      ((ZFFormula.mem 0 1).iff (.and (.mem 0 2) (.mem 0 3)))))))
    (all ((subset 0 (t + 1)).imp (bex (t + 1) (ball (x + 2)
      ((ZFFormula.mem 0 1).iff (bex 2 (.mem 1 0)))))))

/-- Two sets cover the carrier. -/
def coverPairF (x a b : ℕ) : ZFFormula :=
  ball x ((ZFFormula.mem 0 (a + 1)).or (.mem 0 (b + 1)))

/-- If two opens cover the space, their complements have disjoint open neighbourhoods. -/
def normalF (x t : ℕ) : ZFFormula :=
  ball t (ball (t + 1) ((coverPairF (x + 2) 0 1).imp
    (bex (t + 2) (bex (t + 3) (.and (coverPairF (x + 4) 2 1)
      (.and (coverPairF (x + 4) 3 0) (ball (x + 4) (.not (.and (.mem 0 1) (.mem 0 2))))))))))

/-- The complement of each open set is a countable intersection of open sets. -/
def closedGdeltaF (x t w : ℕ) : ZFFormula :=
  ball t (.ex (.and (subset 0 (t + 2)) (.and (hasInjectionF 0 (w + 2))
    (ball (x + 2) ((ZFFormula.not (.mem 0 2)).iff (ball 1 (.mem 1 0)))))))

/-- A family covers the carrier. -/
def coversF (x f : ℕ) : ZFFormula :=
  ball x (bex (f + 1) (.mem 1 0))

/-- A subfamily covering the carrier and injecting into some natural number. -/
def finiteSubcoverF (x f w : ℕ) : ZFFormula :=
  .ex (.and (subset 0 (f + 1)) (.and (coversF (x + 1) 0)
    (bex (w + 1) (hasInjectionF 1 0))))

/-- Compactness, or countable compactness if the covers are restricted to countable ones. -/
def compactF (x t w : ℕ) (countableOnly : Bool) : ZFFormula :=
  all ((ZFFormula.and (subset 0 (t + 1)) (coversF (x + 1) 0)).imp
    (if countableOnly then (hasInjectionF 0 (w + 1)).imp (finiteSubcoverF (x + 1) 0 (w + 1))
     else finiteSubcoverF (x + 1) 0 (w + 1)))

/-- An internally countable subset of the carrier meets every nonempty open set. -/
def separableF (x t w : ℕ) : ZFFormula :=
  .ex (.and (subset 0 (x + 1)) (.and (hasInjectionF 0 (w + 1))
    (ball (t + 1) ((bex 0 top).imp (bex 1 (.mem 0 1))))))

/-- The bound variables in the body are the topology, its carrier, and omega, in that order. -/
def findSpace (extra : ZFFormula) : ZFFormula :=
  .ex (.and (isOmega 0) (.ex (.ex (.and (topologyF 1 0) (.and (normalF 1 0)
    (.and (closedGdeltaF 1 0 2) (.and (compactF 1 0 2 true) extra)))))))

/-- A noncompact perfectly normal countably compact space. -/
def sentence4864 := findSpace (.not (compactF 1 0 2 false))

/-- A nonseparable perfectly normal compact space. -/
def sentence4829 := findSpace (.and (compactF 1 0 2 false) (.not (separableF 1 0 2)))

/-- A nonseparable perfectly normal countably compact space. -/
def sentence4827 := findSpace (.not (separableF 1 0 2))

theorem closed4864 : sentence4864.IsSentence := rfl
theorem closed4829 : sentence4829.IsSentence := rfl
theorem closed4827 : sentence4827.IsSentence := rfl

variable {M : Set ZFSet.{0}}

/-- The compact witness works in the countably compact case in the very same model. -/
theorem positive (h : Satisfies M sentence4829) : Satisfies M sentence4827 := by
  obtain ⟨w, hw, ho, x, hx, t, ht, hT, hn, hg, hc, _, hs⟩ := h
  exact ⟨w, hw, ho, x, hx, t, ht, hT, hn, hg, hc, hs⟩

/-- In any model, split a nonseparable witness according to its internal compactness. -/
theorem cases4827 (h : Satisfies M sentence4827) :
    Satisfies M sentence4829 ∨ Satisfies M sentence4864 := by
  obtain ⟨w, hw, ho, x, hx, t, ht, hT, hn, hg, hc, hs⟩ := h
  by_cases hk : Realize M (compactF 1 0 2 false) (envCons t (envCons x (envCons w fun _ ↦ ∅)))
  · exact Or.inl ⟨w, hw, ho, x, hx, t, ht, hT, hn, hg, hc, hk, hs⟩
  · exact Or.inr ⟨w, hw, ho, x, hx, t, ht, hT, hn, hg, hc, hk⟩

/-! ## Decoding each formula in a transitive model -/

variable [TransitiveModel M] {ρ : ℕ → ZFSet.{0}} {x t w : ℕ}

/-- Semantic form of the topology axioms. The family whose union is taken must be in M. -/
def IsTopologyIn (M : Set ZFSet.{0}) (X T : ZFSet.{0}) : Prop :=
  X ∈ T ∧ (∀ U ∈ T, U ⊆ X) ∧
    (∀ U ∈ T, ∀ V ∈ T, ∃ W ∈ T, ∀ p ∈ X, p ∈ W ↔ p ∈ V ∧ p ∈ U) ∧
    (∀ F ∈ M, F ⊆ T → ∃ W ∈ T, ∀ p ∈ X, p ∈ W ↔ ∃ U ∈ F, p ∈ U)

theorem realize_topologyF (hx : ρ x ∈ M) (ht : ρ t ∈ M) :
    Realize M (topologyF x t) ρ ↔ IsTopologyIn M (ρ x) (ρ t) := by
  have tr := TransitiveModel.trans (M := M)
  rw [topologyF, IsTopologyIn, realize_and, realize_and, realize_and]
  refine and_congr Iff.rfl (and_congr ?_ (and_congr ?_ ?_))
  · rw [realize_ball_of_transitive tr ht]
    refine forall_congr' fun U ↦ imp_congr_right fun hu ↦ ?_
    exact realize_subset tr (tr ht hu)
  · simp (disch := first | assumption | simp only [envCons_zero, envCons_succ]; assumption)
      only [realize_iff, realize_and, realize_mem, realize_ball_of_transitive tr,
        realize_bex_of_transitive tr, envCons_zero, envCons_succ]
  · rw [realize_all]
    refine forall_congr' fun F ↦ imp_congr_right fun hf ↦ ?_
    rw [realize_imp, realize_subset tr hf]
    simp (disch := first | assumption | simp only [envCons_zero, envCons_succ]; assumption)
      only [realize_iff, realize_mem, realize_ball_of_transitive tr,
        realize_bex_of_transitive tr, envCons_zero, envCons_succ]

/-- A two-element open cover gives disjoint neighbourhoods of the complements. -/
def NormalIn (X T : ZFSet.{0}) : Prop :=
  ∀ U ∈ T, ∀ V ∈ T, (∀ p ∈ X, p ∈ V ∨ p ∈ U) →
    ∃ A ∈ T, ∃ B ∈ T, (∀ p ∈ X, p ∈ V ∨ p ∈ A) ∧ (∀ p ∈ X, p ∈ U ∨ p ∈ B) ∧
      ∀ p ∈ X, ¬ (p ∈ B ∧ p ∈ A)

theorem realize_normalF (hx : ρ x ∈ M) (ht : ρ t ∈ M) :
    Realize M (normalF x t) ρ ↔ NormalIn (ρ x) (ρ t) := by
  have tr := TransitiveModel.trans (M := M)
  simp (disch := first | assumption | simp only [envCons_zero, envCons_succ]; assumption)
    only [normalF, coverPairF, NormalIn, realize_and, realize_or, realize_imp, realize_not,
      realize_mem, realize_ball_of_transitive tr, realize_bex_of_transitive tr,
      envCons_zero, envCons_succ]

/-- A family in the model witnesses each closed set being Gδ. -/
def ClosedGdeltaIn (M : Set ZFSet.{0}) (X T : ZFSet.{0}) : Prop :=
  ∀ U ∈ T, ∃ F ∈ M, F ⊆ T ∧ IsCountableIn M F ∧
    ∀ p ∈ X, p ∉ U ↔ ∀ V ∈ F, p ∈ V

theorem realize_closedGdeltaF (hx : ρ x ∈ M) (ht : ρ t ∈ M) (hw : ρ w = ZFSet.omega) :
    Realize M (closedGdeltaF x t w) ρ ↔ ClosedGdeltaIn M (ρ x) (ρ t) := by
  have tr := TransitiveModel.trans (M := M)
  have hwm : ρ w ∈ M := hw.symm ▸ TransitiveModel.omega_mem
  rw [closedGdeltaF, ClosedGdeltaIn, realize_ball_of_transitive tr ht]
  refine forall_congr' fun U ↦ imp_congr_right fun _ ↦ ?_
  rw [realize_ex]
  refine exists_congr fun F ↦ and_congr_right fun hf ↦ ?_
  rw [realize_and, realize_subset tr hf, realize_and, realize_hasInjectionF tr hf (by exact hwm),
    realize_ball_of_transitive tr (by exact hx)]
  refine and_congr Iff.rfl (and_congr ?_ ?_)
  · change HasInjectionIn M F (ρ w) ↔ _
    rw [hw, IsCountableIn]
  · exact forall_congr' fun p ↦ imp_congr_right fun _ ↦ by
      rw [realize_iff, realize_ball_of_transitive tr hf]
      rfl

/-- A countable set in the model meets every nonempty open. -/
def SeparableIn (M : Set ZFSet.{0}) (X T : ZFSet.{0}) : Prop :=
  ∃ D ∈ M, D ⊆ X ∧ IsCountableIn M D ∧ ∀ U ∈ T, (∃ _p ∈ U, True) → ∃ p ∈ D, p ∈ U

theorem realize_separableF (ht : ρ t ∈ M) (hw : ρ w = ZFSet.omega) :
    Realize M (separableF x t w) ρ ↔ SeparableIn M (ρ x) (ρ t) := by
  have tr := TransitiveModel.trans (M := M)
  have hwm : ρ w ∈ M := hw.symm ▸ TransitiveModel.omega_mem
  rw [separableF, SeparableIn, realize_ex]
  refine exists_congr fun D ↦ and_congr_right fun hd ↦ ?_
  rw [realize_and, realize_subset tr hd, realize_and, realize_hasInjectionF tr hd (by exact hwm),
    realize_ball_of_transitive tr (by exact ht)]
  refine and_congr Iff.rfl (and_congr ?_ ?_)
  · change HasInjectionIn M D (ρ w) ↔ _
    rw [hw, IsCountableIn]
  · refine forall_congr' fun U ↦ imp_congr_right fun hu ↦ ?_
    rw [realize_imp, realize_bex_of_transitive tr (tr ht hu), realize_bex_of_transitive tr hd]
    simp only [realize_top, realize_mem, envCons_zero, envCons_succ]

/-- A cover of X by a family F. -/
def Covers (X F : ZFSet.{0}) : Prop := ∀ p ∈ X, ∃ U ∈ F, p ∈ U

theorem realize_coversF {f : ℕ} (hx : ρ x ∈ M) (hf : ρ f ∈ M) :
    Realize M (coversF x f) ρ ↔ Covers (ρ x) (ρ f) := by
  have tr := TransitiveModel.trans (M := M)
  rw [coversF, Covers, realize_ball_of_transitive tr hx]
  exact forall_congr' fun p ↦ imp_congr_right fun _ ↦ by
    rw [realize_bex_of_transitive tr (by exact hf)]
    rfl

/-- Internal finite subcover, with a bound in omega. -/
def FiniteSubcoverIn (M : Set ZFSet.{0}) (X F : ZFSet.{0}) : Prop :=
  ∃ G ∈ M, G ⊆ F ∧ Covers X G ∧ ∃ n ∈ ZFSet.omega, HasInjectionIn M G n

theorem realize_finiteSubcoverF {f : ℕ} (hx : ρ x ∈ M) (hw : ρ w = ZFSet.omega) :
    Realize M (finiteSubcoverF x f w) ρ ↔ FiniteSubcoverIn M (ρ x) (ρ f) := by
  have tr := TransitiveModel.trans (M := M)
  have hwm : ρ w ∈ M := hw.symm ▸ TransitiveModel.omega_mem
  rw [finiteSubcoverF, FiniteSubcoverIn, realize_ex]
  refine exists_congr fun G ↦ and_congr_right fun hg ↦ ?_
  rw [realize_and, realize_subset tr hg, realize_and, realize_coversF (by exact hx) hg,
    realize_bex_of_transitive tr (by exact hwm)]
  refine and_congr Iff.rfl (and_congr Iff.rfl ?_)
  rw [← hw]
  refine exists_congr fun n ↦ and_congr_right fun hn ↦ ?_
  exact realize_hasInjectionF tr hg (tr hwm hn)

/-- Internal compactness with optional restriction to countable covers. -/
def CompactIn (M : Set ZFSet.{0}) (X T : ZFSet.{0}) (b : Bool) : Prop :=
  ∀ F ∈ M, F ⊆ T ∧ Covers X F →
    if b then IsCountableIn M F → FiniteSubcoverIn M X F else FiniteSubcoverIn M X F

theorem realize_compactF (b : Bool) (hx : ρ x ∈ M) (hw : ρ w = ZFSet.omega) :
    Realize M (compactF x t w b) ρ ↔ CompactIn M (ρ x) (ρ t) b := by
  have tr := TransitiveModel.trans (M := M)
  have hwm : ρ w ∈ M := hw.symm ▸ TransitiveModel.omega_mem
  rw [compactF, CompactIn, realize_all]
  refine forall_congr' fun F ↦ imp_congr_right fun hf ↦ ?_
  rw [realize_imp, realize_and, realize_subset tr hf, realize_coversF (by exact hx) hf]
  refine imp_congr Iff.rfl ?_
  cases b
  · exact realize_finiteSubcoverF (by exact hx) (by exact hw)
  · simp only [ite_true, realize_imp]
    rw [realize_hasInjectionF tr hf (by exact hwm), realize_finiteSubcoverF (by exact hx)
      (by exact hw)]
    simp only [envCons_zero, envCons_succ, IsCountableIn, hw]

/-- The common part of the witness in all three problems. -/
def BaseIn (M : Set ZFSet.{0}) (X T : ZFSet.{0}) : Prop :=
  IsTopologyIn M X T ∧ NormalIn X T ∧ ClosedGdeltaIn M X T ∧ CompactIn M X T true

/-- Semantic form of the shared existential quantifiers. -/
theorem satisfies_findSpace {extra : ZFFormula} {P : ZFSet.{0} → ZFSet.{0} → Prop}
    (h : ∀ X ∈ M, ∀ T ∈ M,
      Realize M extra (envCons T (envCons X (envCons ZFSet.omega fun _ ↦ ∅))) ↔ P X T) :
    Satisfies M (findSpace extra) ↔ ∃ X ∈ M, ∃ T ∈ M, BaseIn M X T ∧ P X T := by
  have tr := TransitiveModel.trans (M := M)
  have ho : ZFSet.omega ∈ M := TransitiveModel.omega_mem
  unfold Satisfies findSpace
  rw [realize_ex]
  have aux : ∀ w ∈ M, Realize M (isOmega 0) (envCons w fun _ ↦ ∅) ↔ w = ZFSet.omega :=
    fun _ hw ↦ realize_isOmega_iff tr hw
  constructor
  · rintro ⟨w, hw, he, X, hx, T, ht, hT, hn, hg, hc, hp⟩
    obtain rfl := (aux w hw).mp he
    exact ⟨X, hx, T, ht, ⟨(realize_topologyF (by exact hx) ht).mp hT,
      (realize_normalF (by exact hx) ht).mp hn, (realize_closedGdeltaF (by exact hx) ht rfl).mp hg,
      (realize_compactF true (by exact hx) rfl).mp hc⟩, (h X hx T ht).mp hp⟩
  · rintro ⟨X, hx, T, ht, ⟨hT, hn, hg, hc⟩, hp⟩
    exact ⟨ZFSet.omega, ho, (aux _ ho).mpr rfl, X, hx, T, ht,
      (realize_topologyF (by exact hx) ht).mpr hT, (realize_normalF (by exact hx) ht).mpr hn,
      (realize_closedGdeltaF (by exact hx) ht rfl).mpr hg,
      (realize_compactF true (by exact hx) rfl).mpr hc, (h X hx T ht).mpr hp⟩

theorem satisfies4864 :
    Satisfies M sentence4864 ↔ ∃ X ∈ M, ∃ T ∈ M, BaseIn M X T ∧ ¬ CompactIn M X T false := by
  apply satisfies_findSpace
  intro X hx T _
  rw [realize_not, realize_compactF false (by exact hx) rfl]
  rfl

theorem satisfies4829 :
    Satisfies M sentence4829 ↔ ∃ X ∈ M, ∃ T ∈ M,
      BaseIn M X T ∧ CompactIn M X T false ∧ ¬ SeparableIn M X T := by
  apply satisfies_findSpace
  intro X hx T ht
  rw [realize_and, realize_not, realize_compactF false (by exact hx) rfl,
    realize_separableF ht rfl]
  rfl

theorem satisfies4827 :
    Satisfies M sentence4827 ↔ ∃ X ∈ M, ∃ T ∈ M, BaseIn M X T ∧ ¬ SeparableIn M X T := by
  apply satisfies_findSpace
  intro X _ T ht
  rw [realize_not, realize_separableF ht rfl]
  rfl

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_004

-- Source: PerfectNormal/SplitOmega.lean
section _Consolidated_005

/-!
# Splitting a countable family of subsets of omega

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

private def wide (R : ZFSet.{0} → ZFSet.{0} → Prop) (i : ZFSet.{0}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∃ x ∈ ZFSet.omega, k ∈ x ∧ R i x

private def between (R : ZFSet.{0} → ZFSet.{0} → Prop) (i l u : ZFSet.{0}) : Prop :=
  ∃ x ∈ u, l ∈ x ∧ R i x

private theorem omega_mem_trans {x y z : ZFSet.{0}} (hz : z ∈ ZFSet.omega)
    (hxy : x ∈ y) (hyz : y ∈ z) : x ∈ z :=
  (isOrdinal_omega.mem hz).isTransitive _ hyz hxy

private theorem common_bound {E e : ZFSet.{0}} (he : ZFSet.IsFunc ZFSet.omega E e)
    (R : ZFSet.{0} → ZFSet.{0} → Prop) {l : ZFSet.{0}} (hl : l ∈ ZFSet.omega) (n : ℕ) :
    ∃ u ∈ ZFSet.omega, l ∈ u ∧
      ∀ j ∈ zfNat n, ∀ i ∈ E, ZFSet.pair j i ∈ e → wide R i → between R i l u := by
  classical
  induction n with
  | zero =>
    exact ⟨insert l l, isLimitOrdinal_omega.2.2 l hl, ZFSet.mem_insert _ _,
      fun j hj => (ZFSet.notMem_empty j hj).elim⟩
  | succ n ih =>
    obtain ⟨u, hu, hlu, hith⟩ := ih
    obtain ⟨i, hi, _⟩ := he.2 (zfNat n) (zfNat_mem_omega n)
    by_cases hWide : wide R i
    · obtain ⟨x, hx, hux, hRx⟩ := hWide u hu
      have hul := omega_mem_trans hx hlu hux
      refine ⟨insert x x, isLimitOrdinal_omega.2.2 x hx, ZFSet.mem_insert_of_mem x hul,
        fun j hj q hq hjq hWideq => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hj with rfl | hjn
      · have hqi := (isFunction_of_isFunc he).2 _ _ _ hjq hi
        exact ⟨x, ZFSet.mem_insert _ _, hul, hqi.symm ▸ hRx⟩
      · obtain ⟨z, hz, hlz, hRz⟩ := hith j hjn q hq hjq hWideq
        exact ⟨z, ZFSet.mem_insert_of_mem x (omega_mem_trans hx hz hux), hlz, hRz⟩
    · refine ⟨u, hu, hlu, fun j hj q hq hjq hWideq => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hj with rfl | hjn
      · have hqi := (isFunction_of_isFunc he).2 _ _ _ hjq hi
        exact (hWide (hqi ▸ hWideq)).elim
      · exact hith j hjn q hq hjq hWideq

/-- An internally countable family of subsets of `ω` has an internal set that splits every
unbounded member into two unbounded subsets. -/
theorem split_omega_family {M : Set ZFSet.{0}} [TransitiveModel M] {E : ZFSet.{0}}
    (hE : E ∈ M) (hne : ∃ i, i ∈ E) (hc : IsCountableIn M E)
    {R : ZFSet.{0} → ZFSet.{0} → Prop} (hR : Definable2 M R) :
    ∃ S ∈ M, S ⊆ ZFSet.omega ∧ ∀ i ∈ E,
      (∀ k ∈ ZFSet.omega, ∃ x ∈ ZFSet.omega, k ∈ x ∧ R i x) →
      (∀ k ∈ ZFSet.omega, ∃ x ∈ S, k ∈ x ∧ R i x) ∧
      ∀ k ∈ ZFSet.omega, ∃ x ∈ ZFSet.omega, k ∈ x ∧ R i x ∧ x ∉ S := by
  obtain ⟨_, hi₀⟩ := hne
  obtain ⟨e, heM, he, heSurj⟩ := hasSurjectionIn_of_hasInjectionIn hE omega_mem hi₀ hc
  let W := ZFSet.prod ZFSet.omega ZFSet.omega
  have hWM : W ∈ M := prod_mem omega_mem omega_mem
  let meets (n l m u : ZFSet.{0}) : Prop :=
    ∀ j ∈ n, ∀ i ∈ E, ZFSet.pair j i ∈ e → wide R i → between R i l m ∧ between R i m u
  let advance (n p q : ZFSet.{0}) : Prop :=
    ∃ l ∈ ZFSet.omega, ∃ u ∈ ZFSet.omega, ∃ v ∈ ZFSet.omega, ∃ w ∈ ZFSet.omega,
      p = ZFSet.pair l u ∧ q = ZFSet.pair v w ∧ u ∈ v ∧ v ∈ w ∧ meets n u v w
  have hWide (i : ℕ) : DefinablePred M (fun ρ => wide R (ρ i)) :=
    DefinablePred.ball_const trans omega_mem (DefinablePred.bex_const trans omega_mem
      ((DefinablePred.mem nonempty 1 0).and (hR.reindex (fun | 0 => i + 2 | _ => 0))))
  have hBetween (i l u : ℕ) : DefinablePred M (fun ρ => between R (ρ i) (ρ l) (ρ u)) :=
    DefinablePred.bex trans u ((DefinablePred.mem nonempty (l + 1) 0).and
      (hR.reindex (fun | 0 => i + 1 | _ => 0)))
  have hMeets : DefinablePred M (fun ρ => meets (ρ 4) (ρ 2) (ρ 1) (ρ 0)) :=
    DefinablePred.ball trans 4 (DefinablePred.ball_const trans hE
      ((Delta0Pred.pair_mem_const trans nonempty heM 1 0).toDefinable.imp
        ((hWide 0).imp ((hBetween 0 4 3).and (hBetween 0 3 2)))))
  have hAdvance : Definable3 M advance :=
    DefinablePred.bex_const trans omega_mem (DefinablePred.bex_const trans omega_mem
      (DefinablePred.bex_const trans omega_mem (DefinablePred.bex_const trans omega_mem
        ((Delta0Pred.isPair trans nonempty 3 2 5).toDefinable.and
          ((Delta0Pred.isPair trans nonempty 1 0 6).toDefinable.and
            ((DefinablePred.mem nonempty 2 1).and
              ((DefinablePred.mem nonempty 1 0).and hMeets)))))))
  obtain ⟨g, hg, hg0, hgStep⟩ := exists_omega_chain_of_step hWM
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ZFSet.omega_zero⟩) hAdvance (by
      intro n hn p hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨l, hl, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨v, hv, huv, hvMeets⟩ := common_bound he R hu n
      obtain ⟨w, hw, hvw, hwMeets⟩ := common_bound he R hv n
      exact ⟨ZFSet.pair v w, ZFSet.pair_mem_prod.mpr ⟨hv, hw⟩,
        l, hl, u, hu, v, hv, w, hw, rfl, rfl, huv, hvw,
        fun j hj i hi hji hwide => ⟨hvMeets j hj i hi hji hwide, hwMeets j hj i hi hji hwide⟩⟩)
  obtain ⟨hgM, hgFun⟩ := (mem_funsIn omega_mem hWM).mp hg
  have hCoords (n : ℕ) : ∃ l u : ℕ, apply g (zfNat n) = ZFSet.pair (zfNat l) (zfNat u) := by
    obtain ⟨l, hl, u, hu, heq⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hgFun (zfNat_mem_omega n))
    obtain ⟨nl, rfl⟩ := mem_omega_iff.mp hl
    obtain ⟨nu, rfl⟩ := mem_omega_iff.mp hu
    exact ⟨nl, nu, heq⟩
  choose l u hCoords using hCoords
  have hStep (n : ℕ) : u n < l (n + 1) ∧ l (n + 1) < u (n + 1) ∧
      meets (zfNat n) (zfNat (u n)) (zfNat (l (n + 1))) (zfNat (u (n + 1))) := by
    have h := hgStep n
    rw [hCoords n, hCoords (n + 1)] at h
    obtain ⟨l', _, u', _, v', _, w', _, hp, hq, huv, hvw, hMeets⟩ := h
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp.symm
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq.symm
    exact ⟨zfNat_mem_iff.mp huv, zfNat_mem_iff.mp hvw, hMeets⟩
  have hle (n : ℕ) : l n ≤ u n := by
    cases n with
    | zero =>
      have h := ZFSet.pair_inj.mp ((hCoords 0).symm.trans hg0)
      exact le_of_eq (zfNat_injective (h.1.trans h.2.symm))
    | succ n => exact (hStep n).2.1.le
  have hlMono : StrictMono l :=
    strictMono_nat_of_lt_succ fun n => (hle n).trans_lt (hStep n).1
  have huMono : StrictMono u :=
    strictMono_nat_of_lt_succ fun n => (hStep n).1.trans (hStep n).2.1
  let inside (k : ZFSet.{0}) : Prop :=
    ∃ n ∈ ZFSet.omega, ∃ p ∈ W, ZFSet.pair n p ∈ g ∧
      ∃ left ∈ ZFSet.omega, ∃ right ∈ ZFSet.omega,
        p = ZFSet.pair left right ∧ left ∈ k ∧ k ∈ right
  have hInside : Definable1 M inside :=
    Delta0Pred.toDefinable <| Delta0Pred.bex_const trans omega_mem
      (Delta0Pred.bex_const trans hWM ((Delta0Pred.pair_mem_const trans nonempty hgM 1 0).and
        (Delta0Pred.bex_const trans omega_mem (Delta0Pred.bex_const trans omega_mem
          ((Delta0Pred.isPair trans nonempty 1 0 2).and
            ((Delta0Pred.mem nonempty 1 4).and (Delta0Pred.mem nonempty 4 0)))))))
  let S := ZFSet.sep inside ZFSet.omega
  have hS (k : ℕ) : zfNat k ∈ S ↔ ∃ n, l n < k ∧ k < u n := by
    constructor
    · intro hk
      obtain ⟨n, hn, p, _, hnp, left, _, right, _, rfl, hlk, hkr⟩ := (ZFSet.mem_sep.mp hk).2
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have h := (hCoords n).symm.trans (apply_eq_of_mem (isFunction_of_isFunc hgFun) hnp)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h.symm
      exact ⟨n, zfNat_mem_iff.mp hlk, zfNat_mem_iff.mp hkr⟩
    · rintro ⟨n, hlk, hkr⟩
      have hnm := zfNat_mem_omega.{0} n
      have hp := pair_apply_mem (isFunction_of_isFunc hgFun) ((dom_eq_of_isFunc hgFun).symm ▸ hnm)
      exact ZFSet.mem_sep.mpr ⟨zfNat_mem_omega k, zfNat n, hnm, apply g (zfNat n),
        apply_mem_codomain hgFun hnm, hp, zfNat (l n), zfNat_mem_omega _, zfNat (u n),
        zfNat_mem_omega _, hCoords n, zfNat_mem_iff.mpr hlk, zfNat_mem_iff.mpr hkr⟩
  refine ⟨S, sep_mem_of_definable hInside omega_mem, ZFSet.sep_subset, fun i hi hwide => ?_⟩
  obtain ⟨j, hj, hji⟩ := heSurj i hi
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  have hBoth (k : ZFSet.{0}) (hk : k ∈ ZFSet.omega) :
      (∃ x ∈ S, k ∈ x ∧ R i x) ∧
        (∃ x ∈ ZFSet.omega, k ∈ x ∧ R i x ∧ x ∉ S) := by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    let n := max k j + 1
    have hjn : j < n := Nat.lt_succ_of_le (Nat.le_max_right _ _)
    have hku : k < u n := (Nat.lt_succ_of_le (Nat.le_max_left _ _)).trans_le huMono.le_apply
    have ⟨⟨x, hxl, hux, hRx⟩, ⟨y, hyu, hly, hRy⟩⟩ :=
      (hStep n).2.2 (zfNat j) (zfNat_mem_iff.mpr hjn) i hi hji hwide
    obtain ⟨x, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hxl)
    obtain ⟨y, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hyu)
    have hxu := zfNat_mem_iff.mp hux
    have hxl := zfNat_mem_iff.mp hxl
    have hly := zfNat_mem_iff.mp hly
    have hyu := zfNat_mem_iff.mp hyu
    refine ⟨⟨zfNat y, (hS y).mpr ⟨n + 1, hly, hyu⟩,
      zfNat_mem_iff.mpr (hku.trans ((hStep n).1.trans hly)), hRy⟩,
      ⟨zfNat x, zfNat_mem_omega x, zfNat_mem_iff.mpr (hku.trans hxu), hRx, ?_⟩⟩
    rintro hx
    obtain ⟨m, hmx, hxm⟩ := (hS x).mp hx
    rcases le_or_gt m n with hm | hm
    · exact (not_lt_of_ge (huMono.monotone hm)) (hxu.trans hxm)
    · exact (not_lt_of_ge (hlMono.monotone (Nat.succ_le_of_lt hm))) (hmx.trans hxl)
  exact ⟨fun k hk => (hBoth k hk).1, fun k hk => (hBoth k hk).2⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_005

-- Source: PerfectNormal/TreeGap.lean
section _Consolidated_006

/-!
# Intervals avoiding countable sets of Souslin tree nodes

A countable family of nodes has bounded heights in the model. Every nonempty
interval contains an extension cone, and normality lets us extend its node
above that bound. An interval in the higher cone avoids the family.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {L E : ZFSet.{0}}

/-- The height of a node belongs to the model's first uncountable ordinal. -/
private theorem dom_mem_aleph1 (hs : IsBinarySouslinTreeIn M L) {u : ZFSet.{0}} (hu : u ∈ L) :
    dom u ∈ aleph1In M := by
  obtain ⟨α, hα, hf⟩ := hs.1 u hu
  rwa [dom_eq_of_isFunc hf]

/-- The heights of an internally countable family of tree nodes are strictly bounded. -/
private theorem bound_heights (hl : L ∈ M) (hs : IsBinarySouslinTreeIn M L) (he : E ∈ M)
    (hes : E ⊆ L) (hec : IsCountableIn M E) :
    ∃ β ∈ aleph1In M, ∀ u ∈ E, dom u ∈ β := by
  obtain ⟨f, hfM, hf, hfdom, hfval⟩ :=
    mkFuncIn_mem he (fun u hu => dom_mem (trans hl (hes hu)))
      (Delta0Pred.isDom trans nonempty 0 1).toDefinable
  have hsub : ran f ⊆ aleph1In M := by
    intro γ hγ
    obtain ⟨u, hu⟩ := mem_ran.mp hγ
    have hue : u ∈ E := hfdom ▸ mem_dom.mpr ⟨γ, hu⟩
    rw [← apply_eq_of_mem hf hu, hfval u hue]
    exact dom_mem_aleph1 hs (hes hue)
  have hsurj : HasSurjectionIn M E (ran f) := by
    refine ⟨f, hfM, hfdom ▸ hf.isFunc_dom_ran, ?_⟩
    intro γ hγ
    obtain ⟨u, hu⟩ := mem_ran.mp hγ
    exact ⟨u, hfdom ▸ mem_dom.mpr ⟨γ, hu⟩, hu⟩
  obtain ⟨β, hβ, hbnd⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem hfM) hsub
    (isCountableIn_of_hasSurjectionIn (ran_mem hfM) he hsurj hec)
  refine ⟨β, hβ, fun u hu => hbnd (dom u) (mem_ran.mpr ⟨u, ?_⟩)⟩
  rw [← hfval u hu]
  exact pair_apply_mem hf (hfdom.symm ▸ hu)

/-- Every nonempty interval in the tree order contains a nonempty subinterval disjoint from any
internally countable set of nodes. -/
theorem tree_gap {a b : ZFSet.{0}} {r : ZFSet.{0} → ZFSet.{0} → Prop}
    (hl : L ∈ M) (hs : IsBinarySouslinTreeIn M L) (ha : a ∈ L) (hb : b ∈ L) (hab : r a b)
    (tr : ∀ i ∈ L, ∀ j ∈ L, ∀ k ∈ L, r i j → r j k → r i k)
    (inside : ∀ a ∈ L, ∀ b ∈ L, r a b → ∃ t ∈ L, ∀ u ∈ L, t ⊆ u → r a u ∧ r u b)
    (around : ∀ t ∈ L, ∃ a ∈ L, ∃ b ∈ L, r a b ∧ ∀ u ∈ L, r a u → r u b → t ⊆ u)
    (he : E ∈ M) (hes : E ⊆ L) (hec : IsCountableIn M E) :
    ∃ i ∈ L, ∃ j ∈ L, r a i ∧ r i j ∧ r j b ∧ ∀ u ∈ E, r i u → ¬ r u j := by
  obtain ⟨t, ht, htCone⟩ := inside a ha b hb hab
  obtain ⟨β, hβ, hβE⟩ := bound_heights hl hs he hes hec
  have htDom := dom_mem_aleph1 hs ht
  have hmax : ∃ γ ∈ aleph1In M, dom t ⊆ γ ∧ β ⊆ γ := by
    rcases (isOrdinal_aleph1In.mem htDom).subset_total (isOrdinal_aleph1In.mem hβ) with h | h
    · exact ⟨β, hβ, h, fun _ hx => hx⟩
    · exact ⟨dom t, htDom, fun _ hx => hx, h⟩
  obtain ⟨γ, hγ, htγ, hβγ⟩ := hmax
  obtain ⟨s, hsL, hsDom, hts⟩ := hs.2.2.2.2.1 t ht γ hγ htγ
  have hmiss u (hu : u ∈ E) (hsu : s ⊆ u) : False := by
    have hmem : dom u ∈ dom s := hsDom.symm ▸ hβγ (hβE u hu)
    obtain ⟨v, hv⟩ := mem_dom.mp hmem
    exact ZFSet.mem_irrefl _ (mem_dom.mpr ⟨v, hsu hv⟩)
  obtain ⟨p, hp, q, hq, hpq, hsCone⟩ := around s hsL
  obtain ⟨i, hi, hiCone⟩ := inside p hp q hq hpq
  obtain ⟨hpi, hiq⟩ := hiCone i hi (fun _ h => h)
  obtain ⟨j, hj, hjCone⟩ := inside i hi q hq hiq
  obtain ⟨hij, hjq⟩ := hjCone j hj (fun _ h => h)
  have hsi := hsCone i hi hpi hiq
  have hsj := hsCone j hj (tr p hp i hi j hj hpi hij) hjq
  refine ⟨i, hi, j, hj, (htCone i hi (hts.trans hsi)).1, hij, (htCone j hj (hts.trans hsj)).2, ?_⟩
  intro u hu hiu huj
  exact hmiss u hu (hsCone u (hes hu)
    (tr p hp i hi u (hes hu) hpi hiu) (tr u (hes hu) j hj q hq huj hjq))

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_006

-- Source: PerfectNormal/Pseudo.lean
section _Consolidated_007

/-!
# Thinning a countable set by a pseudo-intersection

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing

variable {M : Set ZFSet.{0}} [TransitiveModel M]

private theorem finite_zfNat (k : ℕ) : (zfNat.{0} k).toSet.Finite := by
  induction k with
  | zero =>
    exact (Set.finite_empty : (∅ : Set ZFSet.{0}).Finite).subset
      (fun x hx => (ZFSet.notMem_empty x hx).elim)
  | succ k ih =>
    exact (ih.insert (zfNat k)).subset fun x hx =>
      Set.mem_insert_iff.mpr (ZFSet.mem_insert_iff.mp hx)

private theorem exists_internal_finite_choice {X : Set ZFSet.{0}} (hX : X.Finite)
    {A : ZFSet.{0}} (hA : A ∈ M) {R : ZFSet.{0} → ZFSet.{0} → Prop}
    (hR : ∀ x ∈ X, ∃ U ∈ A, R x U) :
    ∃ B ∈ M, B ⊆ A ∧ IsFiniteIn M B ∧ ∀ x ∈ X, ∃ U ∈ B, R x U := by
  refine Set.Finite.induction_on
    (motive := fun X _ => (∀ x ∈ X, ∃ U ∈ A, R x U) →
      ∃ B ∈ M, B ⊆ A ∧ IsFiniteIn M B ∧ ∀ x ∈ X, ∃ U ∈ B, R x U)
    X hX (fun _ => ⟨∅, TransitiveModel.empty_mem M, ZFSet.empty_subset _,
      isFiniteIn_empty, fun x hx => (Set.notMem_empty x hx).elim⟩) ?_ hR
  intro x X _ _ ih h
  obtain ⟨U, hU, hxU⟩ := h x (Set.mem_insert _ _)
  obtain ⟨B, hBM, hBA, hBfin, hB⟩ :=
    ih fun y hy => h y (Set.mem_insert_of_mem _ hy)
  have hUM := TransitiveModel.trans hA hU
  refine ⟨insert U B, TransitiveModel.insert_mem hUM hBM, ?_,
    isFiniteIn_insert hUM hBM hBfin, ?_⟩
  · intro V hV
    rcases ZFSet.mem_insert_iff.mp hV with rfl | hV
    · exact hU
    · exact hBA hV
  · intro y hy
    rcases Set.mem_insert_iff.mp hy with rfl | hy
    · exact ⟨U, ZFSet.mem_insert _ _, hxU⟩
    · obtain ⟨V, hV, hyV⟩ := hB y hy
      exact ⟨V, ZFSet.mem_insert_iff.mpr (Or.inr hV), hyV⟩

private theorem finite_of_nat_bound {D f N : ZFSet.{0}}
    (hf : IsInjection D ZFSet.omega f) (hN : N ∈ ZFSet.omega) :
    {x | x ∈ D ∧ N ∉ apply f x}.Finite := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
  refine Set.Finite.of_injOn (f := apply f) (t := (zfNat (k + 1)).toSet)
    (fun x hx => ?_) (fun x hx y hy heq => hf.apply_inj hx.1 hy.1 heq)
    (finite_zfNat (k + 1))
  obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain hf.1 hx.1)
  have hle : m ≤ k := by
    exact Nat.le_of_not_gt (fun h => hx.2 (hm ▸ zfNat_mem_iff.mpr h))
  change apply f x ∈ zfNat (k + 1)
  exact hm.symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_of_le hle)

private theorem finite_subset_omega_bound {S : Set ZFSet.{0}} (hS : S.Finite)
    (hω : S ⊆ ZFSet.omega.toSet) :
    ∃ N ∈ ZFSet.omega, ∀ n ∈ S, N ∉ n := by
  refine Set.Finite.induction_on
    (motive := fun S _ => S ⊆ ZFSet.omega.toSet →
      ∃ N ∈ ZFSet.omega, ∀ n ∈ S, N ∉ n) S hS
    (fun _ => ⟨zfNat 0, zfNat_mem_omega 0, fun n hn => (Set.notMem_empty n hn).elim⟩) ?_ hω
  intro a S _ _ ih h
  obtain ⟨N, hN, hSN⟩ := ih fun n hn => h (Set.mem_insert_of_mem _ hn)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (h (Set.mem_insert _ _))
  refine ⟨zfNat (max k j), zfNat_mem_omega _, fun n hn hlt => ?_⟩
  rcases Set.mem_insert_iff.mp hn with rfl | hn
  · exact (not_lt_of_ge (le_max_right k j)) (zfNat_mem_iff.mp hlt)
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp (h (Set.mem_insert_of_mem _ hn))
    exact hSN _ hn (zfNat_mem_iff.mpr ((le_max_left k j).trans_lt (zfNat_mem_iff.mp hlt)))

private def codedComplement (D f U : ZFSet.{0}) : ZFSet.{0} :=
  ZFSet.sep (fun n => ∃ x ∈ D, x ∉ U ∧ ZFSet.pair x n ∈ f) ZFSet.omega

private theorem codedComplement_mem {D f U : ZFSet.{0}}
    (hD : D ∈ M) (hf : f ∈ M) (hU : U ∈ M) :
    codedComplement D f U ∈ TransitiveModel.powersetIn M ZFSet.omega := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  apply (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr
  have hdef : Definable1 M (fun n => ∃ x ∈ D, x ∉ U ∧ ZFSet.pair x n ∈ f) :=
    (Delta0Pred.bex_const hTrans hD ((Delta0Pred.mem_const hU 0).not.and
      (Delta0Pred.pair_mem_const hTrans hNe hf 0 1))).toDefinable
  exact ⟨TransitiveModel.sep_mem_of_definable hdef TransitiveModel.omega_mem, ZFSet.sep_subset⟩

private theorem exists_complement_family {D f A : ZFSet.{0}}
    (hD : D ∈ M) (hf : f ∈ M) (hA : A ∈ M) :
    ∃ F ∈ M, HasSurjectionIn M A F ∧ ∀ X, X ∈ F ↔ ∃ U ∈ A, X = codedComplement D f U := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hω : ZFSet.omega.{0} ∈ M := TransitiveModel.omega_mem
  let W := TransitiveModel.powersetIn M ZFSet.omega
  have hW : W ∈ M := TransitiveModel.powersetIn_mem hω
  let g := ZFSet.sep (fun p => ∃ U ∈ A, ∃ X ∈ W, p = ZFSet.pair U X ∧
    ∀ n ∈ ZFSet.omega, n ∈ X ↔ ∃ x ∈ D, x ∉ U ∧ ZFSet.pair x n ∈ f) (ZFSet.prod A W)
  have hgM : g ∈ M := by
    have hd : Definable1 M (fun p => ∃ U ∈ A, ∃ X ∈ W, p = ZFSet.pair U X ∧
        ∀ n ∈ ZFSet.omega, n ∈ X ↔ ∃ x ∈ D, x ∉ U ∧ ZFSet.pair x n ∈ f) :=
      (Delta0Pred.bex_const hTrans hA (Delta0Pred.bex_const hTrans hW
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.ball_const hTrans hω ((Delta0Pred.mem hNe 0 1).iff
            (Delta0Pred.bex_const hTrans hD ((Delta0Pred.mem hNe 0 3).not.and
              (Delta0Pred.pair_mem_const hTrans hNe hf 0 1)))))))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hd (TransitiveModel.prod_mem hA hW)
  have hpair (U X : ZFSet.{0}) : ZFSet.pair U X ∈ g ↔ U ∈ A ∧ X = codedComplement D f U := by
    constructor
    · intro h
      obtain ⟨_, V, hV, Y, hY, heq, hmem⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      refine ⟨hV, ?_⟩
      have hsub := ((TransitiveModel.mem_powersetIn hω).mp hY).2
      ext n
      rw [codedComplement, ZFSet.mem_sep]
      exact ⟨fun hn => ⟨hsub hn, (hmem n (hsub hn)).mp hn⟩, fun hn => (hmem n hn.1).mpr hn.2⟩
    · rintro ⟨hU, rfl⟩
      have hX : codedComplement D f U ∈ W := codedComplement_mem hD hf (hTrans hA hU)
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hU, hX⟩, U, hU,
        codedComplement D f U, hX, rfl, fun n hn => by simp [codedComplement, hn]⟩
  have hmem (X : ZFSet.{0}) : X ∈ ran g ↔ ∃ U ∈ A, X = codedComplement D f U := by
    simp only [mem_ran, hpair]
  refine ⟨ran g, ran_mem hgM, ⟨g, hgM, ⟨?_, ?_⟩, ?_⟩, hmem⟩
  · intro p hp
    obtain ⟨U, hU, X, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hU, mem_ran.mpr ⟨U, hp⟩⟩
  · intro U hU
    exact ⟨codedComplement D f U, (hpair U _).mpr ⟨hU, rfl⟩,
      fun X hX => ((hpair U X).mp hX).2⟩
  · intro X hX
    obtain ⟨U, hU, hUX⟩ := (hmem X).mp hX
    exact ⟨U, hU, (hpair U X).mpr ⟨hU, hUX⟩⟩

/-- A countable set covered by at most ℵ₁ sets, with no finite subcover, has an infinite
subset meeting every member of the cover only finitely under `ℵ₁ < 𝔭 = 𝔠`. -/
theorem thin_set {D A : ZFSet.{0}}
    (hP : PseudoIntersectionNumberEqContinuumIn M)
    (hbig : ¬ HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (aleph1In M))
    (hd : D ∈ M) (hc : IsCountableIn M D) (ha : A ∈ M)
    (ha1 : HasInjectionIn M A (aleph1In M)) (hcov : ∀ x ∈ D, ∃ U ∈ A, x ∈ U)
    (hno : ∀ B ∈ M, B ⊆ A → IsFiniteIn M B → ¬ (∀ x ∈ D, ∃ U ∈ B, x ∈ U)) :
    ∃ P ∈ M, P ⊆ D ∧ ¬ IsFiniteIn M P ∧ ∀ U ∈ A, IsFiniteIn M (P ∩ U) := by
  classical
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hω : ZFSet.omega.{0} ∈ M := TransitiveModel.omega_mem
  obtain ⟨f, hfM, hf⟩ := hc
  have hfp (x : ZFSet.{0}) (hx : x ∈ D) : ZFSet.pair x (apply f x) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hf.1) ((dom_eq_of_isFunc hf.1).symm ▸ hx)
  have hfω (x : ZFSet.{0}) (hx : x ∈ D) : apply f x ∈ ZFSet.omega :=
    apply_mem_codomain hf.1 hx
  have hAf : A.toSet.Nonempty := by
    obtain ⟨x, hx⟩ := not_forall.mp
      (hno ∅ (TransitiveModel.empty_mem M) (ZFSet.empty_subset _) isFiniteIn_empty)
    have hxD : x ∈ D := by by_contra h; exact hx (fun hh => (h hh).elim)
    obtain ⟨U, hU, _⟩ := hcov x hxD
    exact ⟨U, hU⟩
  obtain ⟨F, hFM, hsurj, hmem⟩ := exists_complement_family hd hfM ha
  have hfinj : HasInjectionIn M F (aleph1In M) := hasInjectionIn_trans hFM ha aleph1In_mem
    (hasInjectionIn_of_hasSurjectionIn hFM ha hsurj) ha1
  have hsfip : HasSFIPIn M F := by
    refine ⟨?_, ?_, ?_⟩
    · intro X hX
      obtain ⟨U, hU, rfl⟩ := (hmem X).mp hX
      exact codedComplement_mem hd hfM (hTrans ha hU)
    · obtain ⟨U, hU⟩ := hAf
      intro heq
      have hX := (hmem _).mpr ⟨U, hU, rfl⟩
      exact ZFSet.notMem_empty _ (heq ▸ hX)
    · intro G _ hGF _ hGfin N hN
      obtain ⟨B, hBM, hBA, hBfin, hB⟩ :=
        exists_internal_finite_choice (finite_members hGfin) ha
          (fun X hX => (hmem X).mp (hGF hX))
      obtain ⟨C, hCM, hCA, hCfin, hC⟩ :=
        exists_internal_finite_choice (finite_of_nat_bound hf hN) ha
          (R := fun x U => x ∈ U) (fun x hx => hcov x hx.1)
      have hBC : B ∪ C ⊆ A := fun U hU => (ZFSet.mem_union.mp hU).elim
        (fun h => hBA h) (fun h => hCA h)
      have hmiss := hno (B ∪ C) (TransitiveModel.union_mem hBM hCM) hBC
        (isFiniteIn_union hBM hCM hBfin hCfin)
      push Not at hmiss
      obtain ⟨x, hx, hxmiss⟩ := hmiss
      have hlt : N ∈ apply f x := by
        by_contra h
        obtain ⟨U, hU, hxU⟩ := hC x ⟨hx, h⟩
        exact hxmiss U (ZFSet.mem_union.mpr (Or.inr hU)) hxU
      refine ⟨apply f x, hfω x hx, hlt, fun X hX => ?_⟩
      obtain ⟨U, hU, rfl⟩ := hB X hX
      exact ZFSet.mem_sep.mpr ⟨hfω x hx, x, hx,
        hxmiss U (ZFSet.mem_union.mpr (Or.inl hU)), hfp x hx⟩
  obtain ⟨Q, hQP, hQinf, hQ⟩ :=
    hP (aleph1In M) aleph1In_mem isOrdinal_aleph1In hbig F hFM hfinj hsfip
  have hQM := ((TransitiveModel.mem_powersetIn hω).mp hQP).1
  let P := ZFSet.sep (fun x => ∃ n ∈ Q, ZFSet.pair x n ∈ f) D
  have hPdef : Definable1 M (fun x => ∃ n ∈ Q, ZFSet.pair x n ∈ f) :=
    (Delta0Pred.bex_const hTrans hQM (Delta0Pred.pair_mem_const hTrans hNe hfM 1 0)).toDefinable
  have hPM : P ∈ M := TransitiveModel.sep_mem_of_definable hPdef hd
  have hPmem (x : ZFSet.{0}) : x ∈ P ↔ x ∈ D ∧ apply f x ∈ Q := by
    constructor
    · intro hx
      obtain ⟨hxD, n, hn, hxn⟩ := ZFSet.mem_sep.mp hx
      exact ⟨hxD, (apply_eq_of_mem (isFunction_of_isFunc hf.1) hxn).symm ▸ hn⟩
    · rintro ⟨hx, hQx⟩
      exact ZFSet.mem_sep.mpr ⟨hx, apply f x, hQx, hfp x hx⟩
  refine ⟨P, hPM, ZFSet.sep_subset, ?_, ?_⟩
  · intro hfinite
    obtain ⟨U, hU⟩ := hAf
    obtain ⟨N, hN, hTail⟩ := hQ _ ((hmem _).mpr ⟨U, hU, rfl⟩)
    have hTailSub : {n | n ∈ Q ∧ N ∈ n} ⊆ apply f '' P.toSet := by
      intro n hn
      obtain ⟨_, x, hx, _, hxn⟩ := ZFSet.mem_sep.mp (hTail n hn.1 hn.2)
      have hEq := apply_eq_of_mem (isFunction_of_isFunc hf.1) hxn
      exact ⟨x, (hPmem x).mpr ⟨hx, hEq.symm ▸ hn.1⟩, hEq⟩
    have hTailFin := ((finite_members hfinite).image (apply f)).subset hTailSub
    obtain ⟨K, hK, hbound⟩ := finite_subset_omega_bound hTailFin (fun _ hn => hQinf.1 hn.1)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hK
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨n, hn, hnl⟩ := hQinf.2 _ (zfNat_mem_omega (max j k))
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hQinf.1 hn)
    have hlt := zfNat_mem_iff.mp hnl
    exact hbound _ ⟨hn, zfNat_mem_iff.mpr ((le_max_left j k).trans_lt hlt)⟩
      (zfNat_mem_iff.mpr ((le_max_right j k).trans_lt hlt))
  · intro U hU
    obtain ⟨N, hN, hTail⟩ := hQ _ ((hmem _).mpr ⟨U, hU, rfl⟩)
    have hsub : (P ∩ U).toSet ⊆ {x | x ∈ D ∧ N ∉ apply f x} := by
      intro x hx
      obtain ⟨hxP, hxU⟩ := ZFSet.mem_inter.mp hx
      obtain ⟨hxD, hQx⟩ := (hPmem x).mp hxP
      refine ⟨hxD, fun hNx => ?_⟩
      obtain ⟨_, y, hyD, hyU, hxy⟩ := ZFSet.mem_sep.mp (hTail _ hQx hNx)
      have hyx := hf.apply_inj hyD hxD (apply_eq_of_mem (isFunction_of_isFunc hf.1) hxy)
      exact hyU (hyx ▸ hxU)
    have hFin := (finite_of_nat_bound hf hN).subset hsub
    have hPU : P ∩ U ∈ M := TransitiveModel.inter_mem hPM (hTrans ha hU)
    obtain ⟨B, hBM, _, hBfin, hB⟩ :=
      exists_internal_finite_choice hFin hPU (R := fun x y => x = y) (fun x hx => ⟨x, hx, rfl⟩)
    exact isFiniteIn_of_subset hPU hBM
      (fun x hx => let ⟨y, hy, hxy⟩ := hB x hx; hxy.symm ▸ hy) hBfin

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_007

-- Source: PerfectNormal/Selection.lean
section _Consolidated_008

/-!
# Choosing small families of witnesses in a transitive model

An internal relation total on a set of size at most κ has a set of at most κ
witnesses. Index the domain by κ and use the existing ordinal recursion theorem
for the choices. The range of the resulting function is the required family.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T A : ZFSet.{0}}

/-- Collect witnesses without increasing an ordinal bound on the size of the domain. -/
theorem selectFamily {B κ : ZFSet.{0}} (ha : A ∈ M) (hb : B ∈ M)
    (hk : κ ∈ M) (ho : κ.IsOrdinal) (hi : HasInjectionIn M A κ)
    {R : ZFSet.{0} → ZFSet.{0} → Prop} (hr : Definable2 M R)
    (hex : ∀ x ∈ A, ∃ y ∈ B, R x y) :
    ∃ C ∈ M, C ⊆ B ∧ HasInjectionIn M C κ ∧ (∀ x ∈ A, ∃ y ∈ C, R x y) ∧
      ∀ y ∈ C, ∃ x ∈ A, R x y := by
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, h⟩
  · exact ⟨∅, ha, ZFSet.empty_subset _, hi,
      fun _ hy ↦ (ZFSet.notMem_empty _ hy).elim, fun _ hy ↦ (ZFSet.notMem_empty _ hy).elim⟩
  obtain ⟨b, hbb, _⟩ := hex a h
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn ha hk h hi
  let step : ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → Prop :=
    fun i _ y ↦ ∃ x ∈ A, ZFSet.pair i x ∈ e ∧ R x y
  have hd : Definable3 M step :=
    DefinablePred.bex_const trans ha
      ((Delta0Pred.pair_mem_const trans nonempty he 1 0).toDefinable.and
        (DefinablePred.reindex hr (fun | 0 => 0 | _ => 3)))
  obtain ⟨f, hfm, hf⟩ := exists_ord_seq_of_step hk ho hb hbb hd (by
    intro i hii _ _ _ _
    obtain ⟨x, hix, _⟩ := hef.2 i hii
    have hx := (ZFSet.pair_mem_prod.mp (hef.1 hix)).2
    obtain ⟨y, hy, hrxy⟩ := hex _ hx
    exact ⟨y, hy, x, hx, hix, hrxy⟩)
  obtain ⟨hm, hfunc⟩ := (mem_funsIn hk hb).mp hfm
  have hsub : ran f ⊆ B := by
    intro y hy
    obtain ⟨i, hi'⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hfunc.1 hi')).2
  have hs : IsSurjection κ (ran f) f := by
    refine ⟨⟨fun p hp ↦ ?_, hfunc.2⟩, fun y hy ↦ ?_⟩
    · obtain ⟨i, hii, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfunc.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hii, mem_ran.mpr ⟨i, hp⟩⟩
    · obtain ⟨i, hi'⟩ := mem_ran.mp hy
      exact ⟨i, (ZFSet.pair_mem_prod.mp (hfunc.1 hi')).1, hi'⟩
  refine ⟨ran f, ran_mem hm, hsub,
    hasInjectionIn_of_hasSurjectionIn (ran_mem hm) hk ⟨f, hm, hs⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨i, hii, hix⟩ := hes x hx
    obtain ⟨z, _, hiz, hzy⟩ := hf i hii
    have : z = x := (apply_eq_of_mem (isFunction_of_isFunc hef) hiz).symm.trans
      (apply_eq_of_mem (isFunction_of_isFunc hef) hix)
    exact ⟨_, apply_mem_codomain hs.1 hii, this ▸ hzy⟩
  · intro y hy
    obtain ⟨i, hii, hiy⟩ := hs.2 y hy
    obtain ⟨x, hx, _, hrxy⟩ := hf i hii
    exact ⟨x, hx, apply_eq_of_mem (isFunction_of_isFunc hfunc) hiy ▸ hrxy⟩

/-- The countable case of internal choice for a family of sets. -/
theorem selectCountable {B : ZFSet.{0}} (ha : A ∈ M) (hb : B ∈ M) (hi : IsCountableIn M A)
    {R : ZFSet.{0} → ZFSet.{0} → Prop} (hr : Definable2 M R)
    (hex : ∀ x ∈ A, ∃ y ∈ B, R x y) :
    ∃ C ∈ M, C ⊆ B ∧ IsCountableIn M C ∧ (∀ x ∈ A, ∃ y ∈ C, R x y) ∧
      ∀ y ∈ C, ∃ x ∈ A, R x y :=
  selectFamily ha hb omega_mem isOrdinal_omega hi hr hex

/-- A countable collection of pairs has countable domain. -/
theorem countable_dom {B : ZFSet.{0}} (ha : A ∈ M) (hx : X ∈ M) (hb : B ∈ M)
    (hsub : A ⊆ ZFSet.prod X B) (hc : IsCountableIn M A) :
    IsCountableIn M (dom A) := by
  have hd : Definable2 M (fun p x ↦ ∃ U ∈ B, p = ZFSet.pair x U) :=
    (Delta0Pred.bex_const trans hb (Delta0Pred.isPair trans nonempty 2 0 1)).toDefinable
  obtain ⟨D, hm, _, hd', hh, _⟩ := selectCountable ha hx hc hd (by
    intro p hp
    obtain ⟨x, hxx, U, hu, rfl⟩ := ZFSet.mem_prod.mp (hsub hp)
    exact ⟨x, hxx, U, hu, rfl⟩)
  refine isCountableIn_of_subset (dom_mem ha) hm ?_ hd'
  intro x hhx
  obtain ⟨U, hu⟩ := mem_dom.mp hhx
  obtain ⟨y, hy, V, _, eq⟩ := hh _ hu
  exact (ZFSet.pair_inj.mp eq).1.symm ▸ hy

/-- If the collection of pairs has size at most ω₁, so does its second projection. -/
theorem small_ran {B : ZFSet.{0}} (ha : A ∈ M) (hx : X ∈ M) (hb : B ∈ M)
    (hsub : A ⊆ ZFSet.prod X B) (hc : HasInjectionIn M A (aleph1In M)) :
    HasInjectionIn M (ran A) (aleph1In M) := by
  have hd : Definable2 M (fun p U ↦ ∃ x ∈ X, p = ZFSet.pair x U) :=
    (Delta0Pred.bex_const trans hx (Delta0Pred.isPair trans nonempty 0 2 1)).toDefinable
  obtain ⟨D, hm, _, hd', hh, _⟩ :=
    selectFamily ha hb aleph1In_mem isOrdinal_aleph1In hc hd (by
      intro p hp
      obtain ⟨x, hxx, U, hu, rfl⟩ := ZFSet.mem_prod.mp (hsub hp)
      exact ⟨U, hu, x, hxx, rfl⟩)
  refine hasInjectionIn_trans (ran_mem ha) hm aleph1In_mem
    (hasInjectionIn_of_subset (ran_mem ha) ?_) hd'
  intro U hu
  obtain ⟨x, hp⟩ := mem_ran.mp hu
  obtain ⟨V, hv, y, _, eq⟩ := hh _ hp
  exact (ZFSet.pair_inj.mp eq).2.symm ▸ hv

omit [TransitiveModel M] in
/-- The union of an internal family of opens is open. -/
theorem union_open (hb : IsTopologyIn M X T) (ha : A ∈ M) (hao : A ⊆ T) :
    ZFSet.sUnion A ∈ T := by
  obtain ⟨W, hw, he⟩ := hb.2.2.2 A ha hao
  suffices W = ZFSet.sUnion A by rwa [← this]
  refine ZFSet.ext fun x ↦ ⟨fun h ↦ ZFSet.mem_sUnion.mpr ((he x (hb.2.1 W hw h)).mp h), ?_⟩
  intro h
  obtain ⟨U, hu, hxu⟩ := ZFSet.mem_sUnion.mp h
  exact (he x (hb.2.1 U (hao hu) hxu)).mpr ⟨U, hu, hxu⟩

omit [TransitiveModel M] in
/-- An open set containing a point and contained in both given opens. -/
theorem intersect_open {U V x : ZFSet.{0}} (hb : IsTopologyIn M X T)
    (hu : U ∈ T) (hv : V ∈ T) (hxu : x ∈ U) (hxv : x ∈ V) :
    ∃ W ∈ T, x ∈ W ∧ W ⊆ U ∧ W ⊆ V := by
  obtain ⟨W, hw, he⟩ := hb.2.2.1 V hv U hu
  exact ⟨W, hw, (he _ (hb.2.1 _ hu hxu)).mpr ⟨hxu, hxv⟩,
    fun y hy ↦ ((he y (hb.2.1 _ hw hy)).mp hy).1,
    fun y hy ↦ ((he y (hb.2.1 _ hw hy)).mp hy).2⟩

omit [TransitiveModel M] in
/-- Internal finiteness is enough to take a finite intersection of neighbourhoods. -/
theorem avoid_finite {x : ZFSet.{0}} (hb : IsTopologyIn M X T) (hx : x ∈ X)
    (hf : IsFiniteIn M A) (h : ∀ U ∈ A, ∃ V ∈ T, x ∈ V ∧ ∀ y ∈ V, y ∉ U) :
    ∃ W ∈ T, x ∈ W ∧ ∀ U ∈ A, ∀ y ∈ W, y ∉ U := by
  obtain ⟨n, f, _, _, hfn, hsur⟩ := hf
  have aux : ∀ k : ℕ, zfNat k ⊆ zfNat n →
      ∃ W ∈ T, x ∈ W ∧ ∀ i ∈ zfNat k, ∀ y ∈ W, y ∉ apply f i := by
    intro k
    induction k with
    | zero => exact fun _ ↦ ⟨X, hb.1, hx, fun i hi ↦ (ZFSet.notMem_empty _ hi).elim⟩
    | succ k ih =>
      intro hle
      obtain ⟨W, hw, hxw, he⟩ := ih (fun _ hi ↦ hle (ZFSet.mem_insert_of_mem _ hi))
      obtain ⟨V, hv, hxv, hav⟩ :=
        h _ (apply_mem_codomain hfn (hle (ZFSet.mem_insert (zfNat k) (zfNat k))))
      obtain ⟨Z, hz, hxz, hzw, hzv⟩ := intersect_open hb hw hv hxw hxv
      refine ⟨Z, hz, hxz, fun i hi y hy ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hi'
      · exact hav y (hzv hy)
      · exact he i hi' y (hzw hy)
  obtain ⟨W, hw, hxw, he⟩ := aux n fun _ hi ↦ hi
  refine ⟨W, hw, hxw, fun U hu ↦ ?_⟩
  obtain ⟨i, hi, hip⟩ := hsur _ hu
  exact apply_eq_of_mem (isFunction_of_isFunc hfn) hip ▸ he i hi

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_008

-- Source: PerfectNormal/Thin.lean
section _Consolidated_009

/-!
# Thin sets in internally perfectly normal countably compact spaces

A countable open cover can detect an infinite set that is locally finite on a closed
subspace. Perfect normality then gives the corresponding countability result on open
subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing

variable {M : Set ZFSet.{0}} [TransitiveModel M]

private theorem countable_image {D : ZFSet.{0}} (hd : D ∈ M) (hc : IsCountableIn M D)
    {F : ZFSet.{0} → ZFSet.{0}} (hm : ∀ x ∈ D, F x ∈ M)
    (hdef : Definable2 M (fun x y ↦ y = F x)) :
    ∃ R ∈ M, IsCountableIn M R ∧ ∀ y, y ∈ R ↔ ∃ x ∈ D, y = F x := by
  obtain ⟨f, hf, hfun, hdom, happ⟩ := mkFuncIn_mem hd hm hdef
  refine ⟨ran f, ran_mem hf, ?_, ?_⟩
  · apply isCountableIn_of_hasSurjectionIn (ran_mem hf) hd _ hc
    refine ⟨f, hf, hdom ▸ hfun.isFunc_dom_ran, ?_⟩
    intro y hy
    obtain ⟨x, hxy⟩ := mem_ran.mp hy
    exact ⟨x, hdom ▸ mem_dom.mpr ⟨y, hxy⟩, hxy⟩
  · intro y
    rw [mem_ran]
    constructor
    · rintro ⟨x, hxy⟩
      have hx : x ∈ D := hdom ▸ mem_dom.mpr ⟨y, hxy⟩
      exact ⟨x, hx, (apply_eq_of_mem hfun hxy).symm.trans (happ x hx)⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x, happ x hx ▸ pair_apply_mem hfun (hdom.symm ▸ hx)⟩

private theorem omega_injects_of_not_finite {P : ZFSet.{0}} (hp : P ∈ M)
    (hn : ¬ IsFiniteIn M P) : HasInjectionIn M ZFSet.omega P := by
  obtain ⟨θ, hθ, hOrd, hb⟩ := exists_hasBijectionIn_ordinal hp
  have hs : ZFSet.omega ⊆ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hOrd isOrdinal_omega with h | h | h
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp h
      exact (hn ⟨n, hb⟩).elim
    · exact h.symm ▸ fun _ hx ↦ hx
    · exact hOrd.isTransitive _ h
  exact hasInjectionIn_trans TransitiveModel.omega_mem hθ hp
    (hasInjectionIn_of_subset TransitiveModel.omega_mem hs)
    ⟨hb.choose, hb.choose_spec.1, hb.choose_spec.2.1⟩

private def boundedTrace (E U n : ZFSet.{0}) : Prop :=
  ∀ x ∈ U, ∀ i ∈ ZFSet.omega, ZFSet.pair i x ∈ E → i ∈ n

private def boundedTraceUnion (E A n : ZFSet.{0}) : ZFSet.{0} :=
  ZFSet.sUnion (ZFSet.sep (fun U ↦ boundedTrace E U n) A)

private theorem mem_boundedTraceUnion {E A n x : ZFSet.{0}} :
    x ∈ boundedTraceUnion E A n ↔ ∃ U ∈ A, x ∈ U ∧ boundedTrace E U n := by
  simp only [boundedTraceUnion, ZFSet.mem_sUnion, ZFSet.mem_sep]
  constructor
  · rintro ⟨U, ⟨hu, hn⟩, hx⟩
    exact ⟨U, hu, hx, hn⟩
  · rintro ⟨U, hu, hx, hn⟩
    exact ⟨U, ⟨hu, hn⟩, hx⟩

private theorem definable_boundedTrace {E : ZFSet.{0}} (he : E ∈ M) (u n : ℕ) :
    Delta0Pred M (fun ρ ↦ boundedTrace E (ρ u) (ρ n)) :=
  Delta0Pred.ball TransitiveModel.trans u
    (Delta0Pred.ball_const TransitiveModel.trans TransitiveModel.omega_mem
      ((Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty he 0 1).imp
        (Delta0Pred.mem TransitiveModel.nonempty 0 (n + 2))))

private theorem definable_boundedTraceUnion {E A X : ZFSet.{0}} (he : E ∈ M) (ha : A ∈ M)
    (hx : X ∈ M) (hax : ∀ U ∈ A, U ⊆ X) :
    Definable2 M (fun n W ↦ W = boundedTraceUnion E A n) := by
  have h₁ := ((Delta0Pred.subset (M := M) TransitiveModel.trans TransitiveModel.nonempty
    2 0).spec hx)
  have h₂ := Delta0Pred.ball_const (M := M) TransitiveModel.trans hx
    ((Delta0Pred.mem TransitiveModel.nonempty 0 2).iff
      (Delta0Pred.bex_const TransitiveModel.trans ha
        ((Delta0Pred.mem TransitiveModel.nonempty 1 0).and (definable_boundedTrace he 0 2))))
  refine (h₁.and h₂).toDefinable.of_iff fun ρ _ ↦ ?_
  change (ρ 1 ⊆ X ∧
    ∀ x ∈ X, x ∈ ρ 1 ↔ ∃ U ∈ A, x ∈ U ∧ boundedTrace E U (ρ 0)) ↔ ρ 1 = boundedTraceUnion E A (ρ 0)
  have hs : boundedTraceUnion E A (ρ 0) ⊆ X := fun _ h ↦
    let ⟨U, hu, hp, _⟩ := mem_boundedTraceUnion.mp h
    hax U hu hp
  constructor
  · rintro ⟨hy, h⟩
    exact ZFSet.ext fun x ↦
      ⟨fun hp ↦ mem_boundedTraceUnion.mpr ((h x (hy hp)).mp hp),
        fun hp ↦ (h x (hs hp)).mpr (mem_boundedTraceUnion.mp hp)⟩
  · intro heq
    rw [heq]
    exact ⟨hs, fun _ _ ↦ mem_boundedTraceUnion⟩

/-- A subset of a closed set is internally finite if an open cover of the closed set
meets the subset in only internally finite sets. -/
theorem finite_thin {X T A P V : ZFSet.{0}}
    (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T) (ha : A ∈ M) (hao : A ⊆ T)
    (hv : V ∈ T) (hpx : P ⊆ X) (hp : P ∈ M) (hpv : ∀ x ∈ P, x ∉ V)
    (hcov : ∀ x ∈ X, x ∉ V → ∃ U ∈ A, x ∈ U)
    (hthin : ∀ U ∈ A, IsFiniteIn M (P ∩ U)) : IsFiniteIn M P := by
  classical
  by_contra hInf
  obtain ⟨E, he, hE⟩ := omega_injects_of_not_finite hp hInf
  let point (n : ℕ) := apply E (zfNat n)
  have hPair (n : ℕ) : ZFSet.pair (zfNat n) (point n) ∈ E :=
    pair_apply_mem (isFunction_of_isFunc hE.1)
      ((dom_eq_of_isFunc hE.1).symm ▸ zfNat_mem_omega n)
  have hPoint (n : ℕ) : point n ∈ P := (ZFSet.pair_mem_prod.mp (hE.1.1 (hPair n))).2
  have hInjective : Function.Injective point := fun i j hij ↦
    zfNat_injective (hE.2 _ (zfNat_mem_omega i) _ (zfNat_mem_omega j) _ (hPoint i)
      (hPair i) (hij.symm ▸ hPair j))
  have hLocal : ∀ U ∈ A, ∃ n : ℕ, boundedTrace E U (zfNat n) := by
    intro U hu
    have hf : Set.Finite {n : ℕ | point n ∈ U} :=
      (finite_members (hthin U hu)).of_injOn
        (fun n hn ↦ ZFSet.mem_inter.mpr ⟨hPoint n, hn⟩) hInjective.injOn
    obtain ⟨m, hm⟩ := hf.bddAbove
    refine ⟨m + 1, fun x hxu i hi hix ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    have hEq : x = point n := (apply_eq_of_mem (isFunction_of_isFunc hE.1) hix).symm
    have hnu : point n ∈ U := hEq ▸ hxu
    exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hm hnu))
  have hax : ∀ U ∈ A, U ⊆ X := fun U hu ↦ hb.1.2.1 U (hao hu)
  have hOpen (n : ZFSet.{0}) (hn : n ∈ ZFSet.omega) :
      boundedTraceUnion E A n ∈ T := by
    let D := ZFSet.sep (fun U ↦ boundedTrace E U n) A
    have hDef : Definable1 M (fun U ↦ boundedTrace E U n) :=
      (((definable_boundedTrace he 1 0).spec
        (TransitiveModel.trans TransitiveModel.omega_mem hn)).toDefinable).of_iff
          fun _ _ ↦ Iff.rfl
    have hd : D ∈ M := TransitiveModel.sep_mem_of_definable hDef ha
    obtain ⟨W, hw, heq⟩ := hb.1.2.2.2 D hd (fun _ h ↦ hao (ZFSet.sep_subset h))
    have hEq : W = boundedTraceUnion E A n := ZFSet.ext fun x ↦ by
      constructor
      · intro h
        obtain ⟨U, hu, hxu⟩ := (heq x (hb.1.2.1 W hw h)).mp h
        exact mem_boundedTraceUnion.mpr ⟨U, (ZFSet.mem_sep.mp hu).1, hxu,
          (ZFSet.mem_sep.mp hu).2⟩
      · intro h
        obtain ⟨U, hu, hp, hn⟩ := mem_boundedTraceUnion.mp h
        exact (heq x (hax U hu hp)).mpr ⟨U, ZFSet.mem_sep.mpr ⟨hu, hn⟩, hp⟩
    exact hEq ▸ hw
  obtain ⟨R, hr, hc, hR⟩ := countable_image TransitiveModel.omega_mem isCountableIn_omega
    (fun n hn ↦ TransitiveModel.trans ht (hOpen n hn))
    (definable_boundedTraceUnion he ha hx hax)
  have hvM := TransitiveModel.trans ht hv
  let B := {V} ∪ R
  have hB := TransitiveModel.union_mem (TransitiveModel.singleton_mem hvM) hr
  have hCount : IsCountableIn M B :=
    isCountableIn_union (TransitiveModel.singleton_mem hvM) hr (isCountableIn_singleton hvM) hc
  have hBT : B ⊆ T := by
    intro W hW
    rcases ZFSet.mem_union.mp hW with h | h
    · exact (ZFSet.mem_singleton.mp h).symm ▸ hv
    · obtain ⟨n, hn, rfl⟩ := (hR W).mp h
      exact hOpen n hn
  have hCover : Covers X B := by
    intro x hxp
    by_cases h : x ∈ V
    · exact ⟨V, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_singleton.mpr rfl)), h⟩
    · obtain ⟨U, hU, hxU⟩ := hcov x hxp h
      obtain ⟨n, hn⟩ := hLocal U hU
      refine ⟨boundedTraceUnion E A (zfNat n), ZFSet.mem_union.mpr (Or.inr
        ((hR _).mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩)), ?_⟩
      exact mem_boundedTraceUnion.mpr ⟨U, hU, hxU, hn⟩
  obtain ⟨G, hg, hGB, hCG, n, hn, hInj⟩ := hb.2.2.2 B hB ⟨hBT, hCover⟩ hCount
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  have hFin := finite_members (isFiniteIn_of_hasInjectionIn_zfNat hg hInj)
  have hBound : ∀ W ∈ G, ∃ n : ℕ, boundedTrace E W (zfNat n) := by
    intro W hW
    rcases ZFSet.mem_union.mp (hGB hW) with h | h
    · obtain rfl := ZFSet.mem_singleton.mp h
      refine ⟨0, fun x h xv hi hix ↦ ?_⟩
      exact (hpv x (ZFSet.pair_mem_prod.mp (hE.1.1 hix)).2 h).elim
    · obtain ⟨n, hn, rfl⟩ := (hR W).mp h
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨k, fun x hw i hi hix ↦ ?_⟩
      obtain ⟨U, _, hxu, h⟩ := mem_boundedTraceUnion.mp hw
      exact h x hxu i hi hix
  obtain ⟨bound, hbnd⟩ := Classical.skolem.mp
    (show ∀ w : { W : ZFSet.{0} // W ∈ G }, ∃ n : ℕ, boundedTrace E w.val (zfNat n)
      from fun w ↦ hBound w.val w.prop)
  have hFinRange : (Set.range bound).Finite := @Set.finite_range _ _ bound hFin.to_subtype
  obtain ⟨m, hm⟩ := hFinRange.bddAbove
  obtain ⟨W, hw, hpW⟩ := hCG (point m) (hpx (hPoint m))
  have hlt := zfNat_mem_iff.mp (hbnd ⟨W, hw⟩ (point m) hpW (zfNat m)
    (zfNat_mem_omega m) (hPair m))
  exact (Nat.not_lt_of_ge (hm (Set.mem_range_self ⟨W, hw⟩))) hlt

/-- An internally open cover meeting a set only in internally finite subsets makes that
set internally countable. -/
theorem no_thin {X T A P : ZFSet.{0}}
    (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T) (ha : A ∈ M) (hao : A ⊆ T)
    (hp : P ∈ M) (hpx : P ⊆ X) (hcov : ∀ x ∈ P, ∃ U ∈ A, x ∈ U)
    (hthin : ∀ U ∈ A, IsFiniteIn M (P ∩ U)) : IsCountableIn M P := by
  classical
  obtain ⟨W, hw, hW⟩ := hb.1.2.2.2 A ha hao
  obtain ⟨D, hd, hDT, hDC, hD⟩ := hb.2.2.1 W hw
  have hDiffDef : Definable2 M (fun V S ↦ S = P \ V) := by
    have h₁ := ((Delta0Pred.subset (M := M) TransitiveModel.trans TransitiveModel.nonempty
      2 0).spec hp)
    have h₂ := Delta0Pred.ball_const (M := M) TransitiveModel.trans hp
      ((Delta0Pred.mem TransitiveModel.nonempty 0 2).iff
        (Delta0Pred.mem TransitiveModel.nonempty 0 1).not)
    refine (h₁.and h₂).toDefinable.of_iff fun ρ _ ↦ ?_
    change (ρ 1 ⊆ P ∧ ∀ x ∈ P, x ∈ ρ 1 ↔ x ∉ ρ 0) ↔ ρ 1 = P \ ρ 0
    constructor
    · rintro ⟨hsub, h⟩
      exact ZFSet.ext fun x ↦ ⟨fun hx ↦ ZFSet.mem_sdiff.mpr
        ⟨hsub hx, (h x (hsub hx)).mp hx⟩,
        fun hx ↦ (h x (ZFSet.mem_sdiff.mp hx).1).mpr (ZFSet.mem_sdiff.mp hx).2⟩
    · intro heq
      rw [heq]
      exact ⟨fun _ h ↦ (ZFSet.mem_sdiff.mp h).1,
        fun _ h ↦ ⟨fun h' ↦ (ZFSet.mem_sdiff.mp h').2, fun h' ↦ ZFSet.mem_sdiff.mpr ⟨h, h'⟩⟩⟩
  obtain ⟨F, hf, hFC, hF⟩ := countable_image hd hDC
    (fun V hv ↦ TransitiveModel.sdiff_mem hp (TransitiveModel.trans hd hv)) hDiffDef
  have hEach : ∀ S ∈ F, IsCountableIn M S := by
    intro S hs
    obtain ⟨V, hv, rfl⟩ := (hF S).mp hs
    have hvT := hDT hv
    have hS := TransitiveModel.sdiff_mem hp (TransitiveModel.trans hd hv)
    apply isCountableIn_of_isFiniteIn hS
    refine finite_thin hx ht hb ha hao hvT (fun _ h ↦ hpx (ZFSet.mem_sdiff.mp h).1)
      hS (fun _ h ↦ (ZFSet.mem_sdiff.mp h).2) ?_ ?_
    · intro x hxX hxV
      apply (hW x hxX).mp
      by_contra hxW
      exact hxV ((hD x hxX).mp hxW V hv)
    · intro U hu
      have huM := TransitiveModel.trans ht (hao hu)
      exact isFiniteIn_of_subset (TransitiveModel.inter_mem hS huM)
        (TransitiveModel.inter_mem hp huM)
        (fun _ h ↦ ZFSet.mem_inter.mpr
          ⟨(ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp h).1).1, (ZFSet.mem_inter.mp h).2⟩)
        (hthin U hu)
  apply isCountableIn_of_subset hp (TransitiveModel.sUnion_mem hf) _
    (isCountableIn_sUnion_of_isCountableIn hf hFC hEach)
  intro x hxp
  have hxW := (hW x (hpx hxp)).mpr (hcov x hxp)
  have hxD : ¬ ∀ V ∈ D, x ∈ V := fun h ↦ (hD x (hpx hxp)).mpr h hxW
  push Not at hxD
  obtain ⟨V, hv, hxV⟩ := hxD
  exact ZFSet.mem_sUnion.mpr ⟨P \ V, (hF _).mpr ⟨V, hv, rfl⟩,
    ZFSet.mem_sdiff.mpr ⟨hxp, hxV⟩⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_009

-- Source: PerfectNormal/Blocks.lean
section _Consolidated_010

/-!
# Finite tests for the ordinal construction

The graph r associates a set of smaller or equal ordinals to each point. A set
is large if no finite collection of earlier sets covers it. A new set is decided
on each earlier set if membership there depends on finitely many old coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T A : ZFSet.{0}}

/-- No finite family of blocks indexed below a covers E. -/
def Large (a r E : ZFSet.{0}) : Prop :=
  ∀ B : Set ZFSet.{0}, B.Finite → B ⊆ a.toSet → ∃ x ∈ E, ∀ b ∈ B, x ∉ apply r b

/-- Membership on each old block is decided by finitely many earlier coordinates. -/
def Decided (a r U : ZFSet.{0}) : Prop :=
  ∀ b ∈ a, ∃ B : Set ZFSet.{0}, B.Finite ∧ B ⊆ a.toSet ∧
    ∀ x ∈ apply r b, ∀ y ∈ apply r b,
      (∀ c ∈ B, x ∈ apply r c ↔ y ∈ apply r c) → (x ∈ U ↔ y ∈ U)

/-- At x, a neighbourhood contains the block at x minus finitely many earlier blocks. -/
def BasicOpen (X K U : ZFSet.{0}) : Prop :=
  U ⊆ X ∧ ∀ x ∈ U, ∃ B : Set ZFSet.{0}, B.Finite ∧ B ⊆ x.toSet ∧
    ∀ y ∈ apply K x, (∀ b ∈ B, y ∉ apply K b) → y ∈ U

/-- Membership in a value of a graph is definable even for partial graphs. -/
theorem mem_apply_def (M : Set ZFSet.{0}) [TransitiveModel M] (x r b : ℕ) :
    DefinablePred M (fun ρ ↦ ρ x ∈ apply (ρ r) (ρ b)) := by
  have h : DefinablePred M (fun ρ ↦ ∃ Y ∈ M, ZFSet.pair (ρ b) Y ∈ ρ r ∧ ρ x ∈ Y) :=
    DefinablePred.ex ((Delta0Pred.pair_mem trans nonempty (b + 1) 0 (r + 1)).toDefinable.and
      (DefinablePred.mem nonempty (x + 1) 0))
  refine h.of_iff fun ρ hρ ↦ ?_
  rw [apply, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨Y, _, hp, hy⟩
    exact ⟨Y, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hp⟩, hp⟩, hy⟩
  · rintro ⟨Y, hY, hy⟩
    obtain ⟨hYr, hp⟩ := ZFSet.mem_sep.mp hY
    exact ⟨Y, trans (ran_mem (hρ r)) hYr, hp, hy⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_010

-- Source: PerfectNormal/Cofinal.lean
section _Consolidated_011

/-!
# Countable cofinal sets in a Souslin order

If no countable subset of a given set is cofinal, then above any
countable family of cones bounded by points of this set we can place
another such cone. The resulting chain in the linear order is an
antichain in the tree.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]

variable {L A : ZFSet.{0}} {r : ZFSet.{0} → ZFSet.{0} → Prop}

/-- A relation on nodes comparing whole cones cannot have strict upper bounds
for every countable subset if related nodes are incomparable in the tree. -/
theorem tree_obstruction (hs : IsBinarySouslinTreeIn M L)
    (ha : A ∈ M) (hal : A ⊆ L) (hr : Definable2 M r)
    (hin : ∀ i ∈ A, ∀ j ∈ A, r i j → ¬ i ⊆ j ∧ ¬ j ⊆ i)
    (hstep : ∀ C ∈ M, C ⊆ A → IsCountableIn M C → ∃ y ∈ A, ∀ x ∈ C, r x y) :
    False := by
  obtain ⟨D, hd, hda, _, he, hc⟩ := longChain ha hr hstep
  have hdc := hs.2.2.2.2.2 D hd (hda.trans hal) (by
    intro i hi j hj hne
    rcases hc i hi j hj hne with h | h
    · exact (hin i (hda hi) j (hda hj) h).1
    · exact (hin j (hda hj) i (hda hi) h).2)
  obtain ⟨x, hx, h⟩ := he D hd (fun _ hp ↦ hp) hdc
  exact (hin x (hda hx) x (hda hx) (h x hx)).1 (fun _ hp ↦ hp)

/-- Each internal subset of the ordered tree has a countable cofinal subset. -/
theorem tree_cofinal
    (hl : L ∈ M) (hs : IsBinarySouslinTreeIn M L) (hr : Definable2 M r)
    (irr : ∀ i ∈ L, ¬ r i i)
    (tr : ∀ i ∈ L, ∀ j ∈ L, ∀ k ∈ L, r i j → r j k → r i k)
    (inside : ∀ a ∈ L, ∀ b ∈ L, r a b → ∃ t ∈ L, ∀ u ∈ L, t ⊆ u → r a u ∧ r u b)
    (ha : A ∈ M) (hal : A ⊆ L) :
    ∃ C ∈ M, C ⊆ A ∧ IsCountableIn M C ∧ ∀ x ∈ A, ∃ y ∈ C, ¬ r y x := by
  by_contra hn
  have higher : ∀ C ∈ M, C ⊆ A → IsCountableIn M C → ∃ x ∈ A, ∀ y ∈ C, r y x := by
    intro C hc hca hcc
    by_contra h
    refine hn ⟨C, hc, hca, hcc, fun x hx ↦ ?_⟩
    by_contra hh
    exact h ⟨x, hx, fun y hy ↦ of_not_not fun hyx ↦ hh ⟨y, hy, hyx⟩⟩
  let bound (t x : ZFSet.{0}) : Prop := ∀ u ∈ L, t ⊆ u → r u x
  have hb : Definable2 M bound := DefinablePred.ball_const trans hl
    ((Delta0Pred.subset trans nonempty 1 0).toDefinable.imp
      (DefinablePred.reindex hr (fun | 0 => 0 | _ => 2)))
  let B := ZFSet.sep (fun t ↦ ∃ x ∈ A, bound t x) L
  have hm : B ∈ M := by
    apply sep_mem_of_definable _ hl
    exact DefinablePred.bex_const trans ha (DefinablePred.reindex hb (fun | 0 => 1 | _ => 0))
  let R (t s : ZFSet.{0}) : Prop := ∀ x ∈ L, ∀ y ∈ L, t ⊆ x → s ⊆ y → r x y
  have hd : Definable2 M R := DefinablePred.ball_const trans hl
    (DefinablePred.ball_const trans hl ((Delta0Pred.subset trans nonempty 2 1).toDefinable.imp
      ((Delta0Pred.subset trans nonempty 3 0).toDefinable.imp
        (DefinablePred.reindex hr (fun | 0 => 1 | _ => 0)))))
  apply tree_obstruction hs hm ZFSet.sep_subset hd
  · intro i hi j hj hij
    have hil : i ∈ L := ZFSet.sep_subset hi
    have hjl : j ∈ L := ZFSet.sep_subset hj
    exact ⟨fun h ↦ irr j hjl (hij j hjl j hjl h (fun _ hp ↦ hp)),
      fun h ↦ irr i hil (hij i hil i hil (fun _ hp ↦ hp) h)⟩
  intro C hc hcb hcc
  obtain ⟨E, he, hes, hec, hhit, _⟩ :=
    selectCountable hc ha hcc hb (fun _ h ↦ (ZFSet.mem_sep.mp (hcb h)).2)
  obtain ⟨x, hx, hlow⟩ := higher E he hes hec
  have hmX := trans ha hx
  obtain ⟨y, hy, hxy⟩ := higher {x} (singleton_mem hmX)
    (fun _ h ↦ (ZFSet.mem_singleton.mp h) ▸ hx) (isCountableIn_singleton hmX)
  have hlt := hxy x (ZFSet.mem_singleton.mpr rfl)
  obtain ⟨t, ht, hcone⟩ := inside x (hal hx) y (hal hy) hlt
  refine ⟨t, ZFSet.mem_sep.mpr ⟨ht, y, hy, fun u hu htu ↦ (hcone u hu htu).2⟩, ?_⟩
  intro s hs' u hu v hv hsu htv
  obtain ⟨z, hz, hsz⟩ := hhit s hs'
  exact tr u hu x (hal hx) v hv
    (tr u hu z (hal (hes hz)) x (hal hx) (hsz u hu hsu) (hlow z hz)) (hcone v hv htv).1

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_011

-- Source: PerfectNormal/Cover.lean
section _Consolidated_012

/-!
# Small covers without countable subcovers

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

/-- A countably compact, noncompact space admits an internal family of at most `ω₁` open sets
whose union has no internally countable subcover. -/
theorem small_bad_cover {M : Set ZFSet.{0}} [TransitiveModel M] {X T : ZFSet.{0}}
    (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T) (hn : ¬ CompactIn M X T false) :
    ∃ A ∈ M, A ⊆ T ∧ HasInjectionIn M A (aleph1In M) ∧
      ∀ C ∈ M, C ⊆ A → IsCountableIn M C → ¬ (ZFSet.sUnion A ⊆ ZFSet.sUnion C) := by
  have hFail : ¬ ∀ F ∈ M, F ⊆ T → Covers X F → FiniteSubcoverIn M X F :=
    fun h => hn fun F hF hf => h F hF hf.1 hf.2
  push Not at hFail
  obtain ⟨F, hFM, hFT, hCov, hNoFinite⟩ := hFail
  have hNoCount {G : ZFSet.{0}} (hGM : G ∈ M) (hGF : G ⊆ F) (hGC : IsCountableIn M G) :
      ¬ Covers X G := by
    intro hG
    obtain ⟨H, hHM, hHG, hHC, hFin⟩ := hb.2.2.2 G hGM ⟨hGF.trans hFT, hG⟩ hGC
    exact hNoFinite ⟨H, hHM, hHG.trans hGF, hHC, hFin⟩
  let supported (p : ZFSet.{0}) : Prop :=
    ∃ x ∈ X, ∃ U ∈ F, p = ZFSet.pair x U ∧ x ∈ U
  let P := ZFSet.sep supported (ZFSet.prod X T)
  have hSupported : Definable1 M supported :=
    Delta0Pred.toDefinable <| Delta0Pred.bex_const trans hx (Delta0Pred.bex_const trans hFM
      ((Delta0Pred.isPair trans nonempty 1 0 2).and (Delta0Pred.mem nonempty 1 0)))
  have hPM : P ∈ M := sep_mem_of_definable hSupported (prod_mem hx ht)
  have hP {p : ZFSet.{0}} (hp : p ∈ P) : supported p := (ZFSet.mem_sep.mp hp).2
  have hPair {x U : ZFSet.{0}} (hxX : x ∈ X) (hUF : U ∈ F) (hxU : x ∈ U) :
      ZFSet.pair x U ∈ P :=
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxX, hFT hUF⟩, x, hxX, U, hUF, rfl, hxU⟩
  let R (p q : ZFSet.{0}) : Prop :=
    ∃ x ∈ X, ∃ U ∈ F, ∃ y ∈ X, ∃ V ∈ F,
      p = ZFSet.pair x U ∧ q = ZFSet.pair y V ∧ y ∉ U
  have hR : Definable2 M R :=
    Delta0Pred.toDefinable <| Delta0Pred.bex_const trans hx (Delta0Pred.bex_const trans hFM
      (Delta0Pred.bex_const trans hx (Delta0Pred.bex_const trans hFM
        ((Delta0Pred.isPair trans nonempty 3 2 4).and
          ((Delta0Pred.isPair trans nonempty 1 0 5).and (Delta0Pred.mem nonempty 1 2).not)))))
  let second (p U : ZFSet.{0}) : Prop := ∃ x ∈ X, p = ZFSet.pair x U
  have hSecond : Definable2 M second :=
    (Delta0Pred.bex_const trans hx (Delta0Pred.isPair trans nonempty 0 2 1)).toDefinable
  have hExtend : ∀ E ∈ M, E ⊆ P → IsCountableIn M E → ∃ q ∈ P, ∀ p ∈ E, R p q := by
    intro E hEM hEP hEC
    obtain ⟨G, hGM, hGF, hGC, hRepr, _⟩ := selectCountable hEM hFM hEC hSecond (by
      intro p hp
      obtain ⟨x, hxX, U, hUF, heq, _⟩ := hP (hEP hp)
      exact ⟨U, hUF, x, hxX, heq⟩)
    have hMiss := hNoCount hGM hGF hGC
    unfold Covers at hMiss
    push Not at hMiss
    obtain ⟨y, hy, hAvoid⟩ := hMiss
    obtain ⟨V, hVF, hyV⟩ := hCov y hy
    refine ⟨ZFSet.pair y V, hPair hy hVF hyV, fun p hp => ?_⟩
    obtain ⟨U, hUG, x, hxX, heq⟩ := hRepr p hp
    exact ⟨x, hxX, U, hGF hUG, y, hy, V, hVF, heq, rfl, hAvoid U hUG⟩
  obtain ⟨D, hDM, hDP, hDsmall, hDextend, _⟩ := longChain hPM hR hExtend
  have hDprod : D ⊆ ZFSet.prod X T := hDP.trans ZFSet.sep_subset
  refine ⟨ran D, ran_mem hDM, ?_, small_ran hDM hx ht hDprod hDsmall, ?_⟩
  · intro U hU
    obtain ⟨x, hxU⟩ := mem_ran.mp hU
    exact (ZFSet.pair_mem_prod.mp (hDprod hxU)).2
  · intro C hCM hCD hCC hCover
    have hSecond' : Definable2 M (fun U p => second p U) :=
      (Delta0Pred.bex_const trans hx (Delta0Pred.isPair trans nonempty 0 1 2)).toDefinable
    obtain ⟨E, hEM, hED, hEC, hRepr, _⟩ := selectCountable hCM hDM hCC hSecond' (by
      intro U hU
      obtain ⟨x, hxU⟩ := mem_ran.mp (hCD hU)
      exact ⟨ZFSet.pair x U, hxU, x, (ZFSet.pair_mem_prod.mp (hDprod hxU)).1, rfl⟩)
    obtain ⟨q, hqD, hUpper⟩ := hDextend E hEM hED hEC
    obtain ⟨y, _, V, _, rfl, hyV⟩ := hP (hDP hqD)
    have hyD := ZFSet.mem_sUnion.mpr ⟨V, mem_ran.mpr ⟨y, hqD⟩, hyV⟩
    obtain ⟨U, hUC, hyU⟩ := ZFSet.mem_sUnion.mp (hCover hyD)
    obtain ⟨p, hpE, x, _, rfl⟩ := hRepr U hUC
    obtain ⟨x', _, U', _, y', _, V', _, hp, hq, hNotMem⟩ := hUpper _ hpE
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hq
    exact hNotMem hyU

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_012

-- Source: PerfectNormal/Cuts.lean
section _Consolidated_013

/-!
# A clopen basis for an interval of cuts

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]

/-- The interval of all initial segments containing `a` and omitting `b`, with the topology
generated by deciding membership of individual coordinates. -/
structure CutSystem (M : Set ZFSet.{0}) [TransitiveModel M] (L X T a b : ZFSet.{0})
    (r : ZFSet.{0} → ZFSet.{0} → Prop) : Prop where
  hl : L ∈ M
  hx : X ∈ M
  ht : T ∈ M
  hr : Definable2 M r
  ha : a ∈ L
  hb : b ∈ L
  hab : r a b
  irr : ∀ i ∈ L, ¬ r i i
  total : ∀ i ∈ L, ∀ j ∈ L, i ≠ j → r i j ∨ r j i
  tr : ∀ i ∈ L, ∀ j ∈ L, ∀ k ∈ L, r i j → r j k → r i k
  cut : ∀ d, d ∈ X ↔ d ∈ M ∧ d ⊆ L ∧ a ∈ d ∧ b ∉ d ∧ ∀ i ∈ L, ∀ j ∈ d, r i j → i ∈ d
  top : IsTopologyIn M X T
  basic : ∀ U ∈ T, ∀ d ∈ U, ∃ i ∈ d, ∃ j ∈ L, j ∉ d ∧ ∀ e ∈ X, i ∈ e → j ∉ e → e ∈ U
  pos : ∀ i ∈ L, ZFSet.sep (fun d ↦ i ∈ d) X ∈ T
  neg : ∀ i ∈ L, ZFSet.sep (fun d ↦ i ∉ d) X ∈ T

variable {L X T a b : ZFSet.{0}} {r : ZFSet.{0} → ZFSet.{0} → Prop}

/-- Initial segments are linearly ordered by inclusion. -/
theorem CutSystem.compare (s : CutSystem M L X T a b r) {d e : ZFSet.{0}}
    (hd : d ∈ X) (he : e ∈ X) : d ⊆ e ∨ e ⊆ d := by
  obtain ⟨_, hdL, _, _, hd'⟩ := (s.cut d).mp hd
  obtain ⟨_, heL, _, _, he'⟩ := (s.cut e).mp he
  by_cases h : ∀ i ∈ d, i ∈ e
  · exact Or.inl fun _ hi ↦ h _ hi
  push Not at h
  obtain ⟨i, hi, hne⟩ := h
  right
  intro j hj
  rcases s.total i (hdL hi) j (heL hj) (fun h ↦ hne (h ▸ hj)) with hij | hji
  · exact (hne (he' i (hdL hi) j hj hij)).elim
  · exact hd' j (heL hj) i hi hji

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_013

-- Source: PerfectNormal/Refinement.lean
section _Consolidated_014

/-!
# Refining open covers inside a transitive model

Every open set is a countable union of closed pieces. Normality gives an open
neighbourhood of each piece whose closure is contained in the original open.
Collecting these neighbourhoods preserves an upper bound of ℵ₁ on the size of a family.
The same decomposition reduces countable subcovers of an open union to its closed pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T A : ZFSet.{0}}

/-- It is enough to cover each closed piece of an open union countably. -/
theorem countable_subfamily (hx : X ∈ M) (hb : BaseIn M X T)
    (ha : A ∈ M) (hao : A ⊆ T)
    (h : ∀ V ∈ T, X \ V ⊆ ZFSet.sUnion A →
      ∃ C ∈ M, C ⊆ A ∧ IsCountableIn M C ∧ X \ V ⊆ ZFSet.sUnion C) :
    ∃ C ∈ M, C ⊆ A ∧ IsCountableIn M C ∧ ZFSet.sUnion A ⊆ ZFSet.sUnion C := by
  have hu := union_open hb.1 ha hao
  obtain ⟨G, hg, hgo, hgc, he⟩ := hb.2.2.1 _ hu
  let R : ZFSet.{0} → ZFSet.{0} → Prop := fun V C ↦
    IsCountableIn M C ∧ ∀ x ∈ X, x ∉ V → ∃ U ∈ C, x ∈ U
  have hd : Definable2 M R :=
    (DefinablePred.reindex (definable1_isCountableIn (M := M)) (fun _ ↦ 1)).and
      (DefinablePred.ball_const trans hx ((DefinablePred.mem nonempty 0 1).not.imp
        (DefinablePred.bex trans 2 (DefinablePred.mem nonempty 1 0))))
  have hex : ∀ V ∈ G, ∃ C ∈ powersetIn M A, R V C := by
    intro V hv
    obtain ⟨C, hc, hca, hcc, hcover⟩ := h V (hgo hv) (by
      intro x hxx
      obtain ⟨hxX, hnv⟩ := ZFSet.mem_sdiff.mp hxx
      exact of_not_not fun hnu ↦ hnv ((he x hxX).mp hnu V hv))
    exact ⟨C, (mem_powersetIn ha).mpr ⟨hc, hca⟩, hcc,
      fun x hxx hnv ↦ ZFSet.mem_sUnion.mp (hcover (ZFSet.mem_sdiff.mpr ⟨hxx, hnv⟩))⟩
  obtain ⟨B, hm, hsub, hc, hhit, hsmall⟩ :=
    selectCountable hg (powersetIn_mem ha) hgc hd hex
  refine ⟨_, sUnion_mem hm, ?_, isCountableIn_sUnion_of_isCountableIn hm hc ?_, ?_⟩
  · intro U hu'
    obtain ⟨C, hC, hU⟩ := ZFSet.mem_sUnion.mp hu'
    exact ((mem_powersetIn ha).mp (hsub hC)).2 hU
  · intro C hC
    obtain ⟨_, _, hcc, _⟩ := hsmall C hC
    exact hcc
  · intro x hxu
    have hxx := hb.1.2.1 _ hu hxu
    by_contra hn
    apply (he x hxx).mpr _ hxu
    intro V hv
    obtain ⟨C, hC, _, hcV⟩ := hhit V hv
    by_contra hnv
    obtain ⟨U, hU, hxU⟩ := hcV x hxx hnv
    exact hn (ZFSet.mem_sUnion.mpr ⟨U, ZFSet.mem_sUnion.mpr ⟨C, hC, hU⟩, hxU⟩)

/-- An open set separating the complement of U from W witnesses that the closure
of W is contained in U. This formulation avoids a separate closure operator. -/
def Shrunk (X T W U : ZFSet.{0}) : Prop :=
  ∃ V ∈ T, (∀ x ∈ X, x ∈ U ∨ x ∈ V) ∧ ∀ x ∈ W, x ∉ V

theorem shrunk_definable (hx : X ∈ M) (ht : T ∈ M) : Definable2 M (Shrunk X T) :=
  (Delta0Pred.bex_const trans ht
    ((Delta0Pred.ball_const trans hx ((Delta0Pred.mem nonempty 0 3).or
      (Delta0Pred.mem nonempty 0 1))).and
      (Delta0Pred.ball trans 1 (Delta0Pred.mem nonempty 0 1).not))).toDefinable

/-- Use perfect normality to shrink one open to a countable family. -/
theorem shrink_one {U : ZFSet.{0}} (hx : X ∈ M) (ht : T ∈ M)
    (hb : BaseIn M X T) (hu : U ∈ T) :
    ∃ C ∈ powersetIn M T, IsCountableIn M C ∧
      (∀ x ∈ U, ∃ W ∈ C, x ∈ W) ∧ ∀ W ∈ C, Shrunk X T W U := by
  obtain ⟨G, hg, hgo, hgc, he⟩ := hb.2.2.1 U hu
  let R : ZFSet.{0} → ZFSet.{0} → Prop := fun V W ↦
    Shrunk X T W U ∧ ∀ x ∈ X, x ∈ V ∨ x ∈ W
  have hd : Definable2 M R := by
    have hU := trans ht hu
    have hs : DefinablePred M (fun ρ ↦ Shrunk X T (ρ 1) U) :=
      (DefinablePred.reindex (shrunk_definable hx ht)
        (fun | 0 => 2 | _ => 0)).spec hU
    exact hs.and (DefinablePred.ball_const trans hx ((DefinablePred.mem nonempty 0 1).or
      (DefinablePred.mem nonempty 0 2)))
  have hex : ∀ V ∈ G, ∃ W ∈ T, R V W := by
    intro V hv
    obtain ⟨W, hw, Y, hy, hW, hY, hd'⟩ := hb.2.1 U hu V (hgo hv)
      (fun x hxx ↦ or_iff_not_imp_right.mpr fun hn ↦ (he x hxx).mp hn V hv)
    exact ⟨W, hw, ⟨Y, hy, hY,
      fun x hxw hxy ↦ hd' x (hb.1.2.1 W hw hxw) ⟨hxy, hxw⟩⟩, hW⟩
  obtain ⟨C, hm, hsub, hc, hhit, hall⟩ := selectCountable hg ht hgc hd hex
  refine ⟨C, (mem_powersetIn ht).mpr ⟨hm, hsub⟩, hc, fun x hxu ↦ ?_, fun W hw ↦ ?_⟩
  · have hxx := hb.1.2.1 _ hu hxu
    by_contra hn
    apply (he x hxx).mpr _ hxu
    intro V hv
    obtain ⟨W, hw, _, hW⟩ := hhit V hv
    exact (hW x hxx).resolve_right fun hxw ↦ hn ⟨W, hw, hxw⟩
  · obtain ⟨V, _, hW, _⟩ := hall W hw
    exact hW

/-- Shrink an entire family of size at most ω₁ without increasing this bound. -/
theorem shrink_family (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T)
    (ha : A ∈ M) (hao : A ⊆ T) (hi : HasInjectionIn M A (aleph1In M)) :
    ∃ B ∈ M, B ⊆ T ∧ HasInjectionIn M B (aleph1In M) ∧
      ZFSet.sUnion A ⊆ ZFSet.sUnion B ∧ ∀ W ∈ B, ∃ U ∈ A, Shrunk X T W U := by
  let R : ZFSet.{0} → ZFSet.{0} → Prop := fun U C ↦ IsCountableIn M C ∧
    (∀ x ∈ U, ∃ W ∈ C, x ∈ W) ∧ ∀ W ∈ C, Shrunk X T W U
  have hd : Definable2 M R :=
    (DefinablePred.reindex (definable1_isCountableIn (M := M)) (fun _ ↦ 1)).and
      ((DefinablePred.ball trans 0 (DefinablePred.bex trans 2 (DefinablePred.mem nonempty 1 0))).and
        (DefinablePred.ball trans 1 (shrunk_definable hx ht)))
  obtain ⟨S, hs, hsub, hsi, hhit, hall⟩ :=
    selectFamily ha (powersetIn_mem ht) aleph1In_mem isOrdinal_aleph1In hi hd
      (fun _ hu ↦ shrink_one hx ht hb (hao hu))
  refine ⟨_, sUnion_mem hs, ?_, hasInjectionIn_sUnion_of_aleph1 hs hsi ?_, ?_, ?_⟩
  · intro W hw
    obtain ⟨C, hc, hW⟩ := ZFSet.mem_sUnion.mp hw
    exact ((mem_powersetIn ht).mp (hsub hc)).2 hW
  · intro C hc
    obtain ⟨_, _, hcc, _⟩ := hall C hc
    exact hasInjectionIn_trans (trans hs hc) omega_mem aleph1In_mem hcc
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  · intro x h
    obtain ⟨U, hu, hxU⟩ := ZFSet.mem_sUnion.mp h
    obtain ⟨C, hc, _, hcov, _⟩ := hhit U hu
    obtain ⟨W, hw, hxw⟩ := hcov x hxU
    exact ZFSet.mem_sUnion.mpr ⟨W, ZFSet.mem_sUnion.mpr ⟨C, hc, hw⟩, hxw⟩
  · intro W hw
    obtain ⟨C, hc, hW⟩ := ZFSet.mem_sUnion.mp hw
    obtain ⟨U, hu, _, _, hsh⟩ := hall C hc
    exact ⟨U, hu, hsh W hW⟩

/-- If a finite family of shrunk opens covers D, a countable family of original opens
covers its closure. This form gives a separating neighbourhood at each remaining point. -/
theorem separate_countable {D C : ZFSet.{0}} (hx : X ∈ M) (ht : T ∈ M)
    (hb : BaseIn M X T) (ha : A ∈ M) (hc : C ∈ M) (hfin : IsFiniteIn M C)
    (hcover : Covers D C) (hs : ∀ W ∈ C, ∃ U ∈ A, Shrunk X T W U) :
    ∃ B ∈ M, B ⊆ A ∧ IsCountableIn M B ∧
      ∀ x ∈ X, x ∉ ZFSet.sUnion B → ∃ W ∈ T, x ∈ W ∧ ∀ y ∈ D, y ∉ W := by
  obtain ⟨B, hm, hsub, hbc, hhit, _⟩ := selectCountable hc ha
    (isCountableIn_of_isFiniteIn hc hfin) (shrunk_definable hx ht) hs
  refine ⟨B, hm, hsub, hbc, fun x hxx hn ↦ ?_⟩
  have hsep : ∀ U ∈ C, ∃ V ∈ T, x ∈ V ∧ ∀ y ∈ V, y ∉ U := by
    intro U hu
    obtain ⟨Y, hy, V, hv, hpair, hd⟩ := hhit U hu
    exact ⟨V, hv, (hpair x hxx).resolve_left
      (fun hxy ↦ hn (ZFSet.mem_sUnion.mpr ⟨Y, hy, hxy⟩)),
      fun y hyv hyu ↦ hd y hyu hyv⟩
  obtain ⟨W, hw, hxw, hd⟩ := avoid_finite hb.1 hxx hfin hsep
  refine ⟨W, hw, hxw, fun y hy hyw ↦ ?_⟩
  obtain ⟨U, hu, hyu⟩ := hcover y hy
  exact hd U hu y hyw hyu

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_014

-- Source: PerfectNormal/Discrete.lean
section _Consolidated_015

/-!
# Countable subcovers from separation of countable subsets

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing

private def separatedPair (F T p q : ZFSet.{0}) : Prop :=
  ∃ x ∈ F, ∃ U ∈ T, ∃ y ∈ F, ∃ V ∈ T,
    p = ZFSet.pair x U ∧ q = ZFSet.pair y V ∧ x ∉ V ∧ y ∉ U

private theorem separatedPair_iff {F T x U y V : ZFSet.{0}}
    (hx : x ∈ F) (hU : U ∈ T) (hy : y ∈ F) (hV : V ∈ T) :
    separatedPair F T (ZFSet.pair x U) (ZFSet.pair y V) ↔ x ∉ V ∧ y ∉ U := by
  constructor
  · rintro ⟨a, _, W, _, b, _, Z, _, hp, hq, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
    exact h
  · exact fun h => ⟨x, hx, U, hU, y, hy, V, hV, rfl, rfl, h⟩

/-- If each countable subset can be avoided by neighbourhoods away from a countable
part of an open cover, that cover has a countable subcover of the given set. -/
theorem discrete_cover {M : Set ZFSet.{0}} [TransitiveModel M] {X T A F : ZFSet.{0}}
    (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T) (ha : A ∈ M) (hao : A ⊆ T)
    (hf : F ∈ M) (hfx : F ⊆ X) (hcov : F ⊆ ZFSet.sUnion A)
    (hc : ∀ D ∈ M, D ⊆ F → IsCountableIn M D →
      ∃ B ∈ M, B ⊆ A ∧ IsCountableIn M B ∧
        ∀ x ∈ F, x ∉ ZFSet.sUnion B → ∃ W ∈ T, x ∈ W ∧ ∀ y ∈ D, y ∉ W) :
    ∃ B ∈ M, B ⊆ A ∧ IsCountableIn M B ∧ F ⊆ ZFSet.sUnion B := by
  classical
  by_contra h
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  let admissible (x U : ZFSet.{0}) := x ∈ U ∧ ∃ V ∈ A, U ⊆ V
  let S := ZFSet.pairSep admissible F T
  have hAdmissible : Definable2 M admissible :=
    ((Delta0Pred.mem hNe 0 1).and (Delta0Pred.bex_const hTrans ha
      (Delta0Pred.subset hTrans hNe 2 0))).toDefinable
  have hSM : S ∈ M := TransitiveModel.pairSep_mem hAdmissible hf ht
  have hSsub : S ⊆ ZFSet.prod F T := by
    intro p hp
    obtain ⟨x, hxF, U, hUT, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hxF, hUT⟩
  have hPair {x U : ZFSet.{0}} (hp : ZFSet.pair x U ∈ S) :
      x ∈ F ∧ U ∈ T ∧ x ∈ U ∧ ∃ V ∈ A, U ⊆ V := by
    obtain ⟨y, hyF, V, hVT, heq, hyV, hSub⟩ := ZFSet.mem_pairSep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hyF, hVT, hyV, hSub⟩
  have hSep : Definable2 M (separatedPair F T) :=
    (Delta0Pred.bex_const hTrans hf (Delta0Pred.bex_const hTrans ht
      (Delta0Pred.bex_const hTrans hf (Delta0Pred.bex_const hTrans ht
        ((Delta0Pred.isPair hTrans hNe 3 2 4).and
          ((Delta0Pred.isPair hTrans hNe 1 0 5).and
            ((Delta0Pred.mem hNe 3 0).not.and (Delta0Pred.mem hNe 1 2).not))))))).toDefinable
  have hControl : Definable2 M (fun p V =>
      ∃ x ∈ F, ∃ U ∈ T, p = ZFSet.pair x U ∧ U ⊆ V) :=
    (Delta0Pred.bex_const hTrans hf (Delta0Pred.bex_const hTrans ht
      ((Delta0Pred.isPair hTrans hNe 1 0 2).and
        (Delta0Pred.subset hTrans hNe 0 3)))).toDefinable
  have hStep : ∀ C ∈ M, C ⊆ S → IsCountableIn M C →
      ∃ q ∈ S, ∀ p ∈ C, separatedPair F T p q := by
    intro C hCM hCS hC
    have hDom : dom C ⊆ F := by
      intro x hxD
      obtain ⟨U, hU⟩ := mem_dom.mp hxD
      exact (hPair (hCS hU)).1
    have hDomC := countable_dom hCM hf ht (fun _ hp => hSsub (hCS hp)) hC
    obtain ⟨B, hBM, hBA, hBC, hAvoid⟩ := hc (dom C) (dom_mem hCM) hDom hDomC
    obtain ⟨E, hEM, hEA, hEC, hRefine, _⟩ := selectCountable hCM ha hC hControl (by
      intro p hp
      obtain ⟨x, hxF, U, hUT, rfl, _, V, hVA, hUV⟩ := ZFSet.mem_pairSep.mp (hCS hp)
      exact ⟨V, hVA, x, hxF, U, hUT, rfl, hUV⟩)
    have hBEA : B ∪ E ⊆ A := fun x hxBE =>
      (ZFSet.mem_union.mp hxBE).elim (fun hxB => hBA hxB) (fun hxE => hEA hxE)
    have hBEC := isCountableIn_union hBM hEM hBC hEC
    have hmiss : ¬ F ⊆ ZFSet.sUnion (B ∪ E) :=
      fun hCover => h ⟨B ∪ E, TransitiveModel.union_mem hBM hEM, hBEA, hBEC, hCover⟩
    have hex : ∃ x ∈ F, x ∉ ZFSet.sUnion (B ∪ E) := by
      by_contra! hAll
      exact hmiss fun x hxF => hAll x hxF
    obtain ⟨x, hxF, hxNot⟩ := hex
    have hxUB : x ∉ ZFSet.sUnion B := by
      intro hxB
      obtain ⟨U, hU, hxU⟩ := ZFSet.mem_sUnion.mp hxB
      exact hxNot (ZFSet.mem_sUnion.mpr ⟨U, ZFSet.mem_union.mpr (Or.inl hU), hxU⟩)
    obtain ⟨W, hWT, hxW, hWavoid⟩ := hAvoid x hxF hxUB
    obtain ⟨V, hVA, hxV⟩ := ZFSet.mem_sUnion.mp (hcov hxF)
    obtain ⟨U, hUT, hxU, hUW, hUV⟩ := intersect_open hb.1 hWT (hao hVA) hxW hxV
    refine ⟨ZFSet.pair x U, ZFSet.mem_pairSep.mpr ⟨x, hxF, U, hUT, rfl, hxU, V, hVA, hUV⟩, ?_⟩
    intro p hp
    obtain ⟨L, hLE, y, hyF, K, hKT, rfl, hKL⟩ := hRefine p hp
    refine (separatedPair_iff hyF hKT hxF hUT).mpr ⟨?_, ?_⟩
    · exact fun hyU => hWavoid y (mem_dom.mpr ⟨K, hp⟩) (hUW hyU)
    · exact fun hxK => hxNot (ZFSet.mem_sUnion.mpr ⟨L, ZFSet.mem_union.mpr (Or.inr hLE), hKL hxK⟩)
  obtain ⟨D, hDM, hDS, _, hUpper, hChain⟩ := longChain hSM hSep hStep
  have hDomM := dom_mem hDM
  have hRanM := ran_mem hDM
  have hDomX : dom D ⊆ X := by
    intro x hd
    obtain ⟨U, hp⟩ := mem_dom.mp hd
    exact hfx (hPair (hDS hp)).1
  have hRanT : ran D ⊆ T := by
    intro U hU
    obtain ⟨x, hp⟩ := mem_ran.mp hU
    exact (hPair (hDS hp)).2.1
  have hDomCover : ∀ x ∈ dom D, ∃ U ∈ ran D, x ∈ U := by
    intro x hd
    obtain ⟨U, hp⟩ := mem_dom.mp hd
    exact ⟨U, mem_ran.mpr ⟨x, hp⟩, (hPair (hDS hp)).2.2.1⟩
  have hThin : ∀ U ∈ ran D, IsFiniteIn M (dom D ∩ U) := by
    intro U hU
    obtain ⟨x, hp⟩ := mem_ran.mp hU
    obtain ⟨hxF, hUT, _, _⟩ := hPair (hDS hp)
    have hUM := hTrans ht hUT
    have hxM := hTrans hf hxF
    have hSub : dom D ∩ U ⊆ ({x} : ZFSet.{0}) := by
      intro y hy
      obtain ⟨K, hq⟩ := mem_dom.mp (ZFSet.mem_inter.mp hy).1
      obtain ⟨hyF, hKT, _, _⟩ := hPair (hDS hq)
      apply ZFSet.mem_singleton.mpr
      by_contra hne
      have hDifferent : ZFSet.pair x U ≠ ZFSet.pair y K :=
        fun heq => hne ((ZFSet.pair_inj.mp heq).1.symm)
      have hSep := hChain _ hp _ hq hDifferent
      exact (hSep.elim (fun hR => ((separatedPair_iff hxF hUT hyF hKT).mp hR).2)
        (fun hR => ((separatedPair_iff hyF hKT hxF hUT).mp hR).1)) (ZFSet.mem_inter.mp hy).2
    exact isFiniteIn_of_subset (TransitiveModel.inter_mem hDomM hUM)
      (TransitiveModel.singleton_mem hxM) hSub
      (isFiniteIn_insert hxM (TransitiveModel.empty_mem M) isFiniteIn_empty)
  have hDomC := no_thin hx ht hb hRanM hRanT hDomM hDomX hDomCover hThin
  have hRep : Definable2 M (fun x p => ∃ U ∈ T, p = ZFSet.pair x U) :=
    (Delta0Pred.bex_const hTrans ht (Delta0Pred.isPair hTrans hNe 1 0 2)).toDefinable
  obtain ⟨C, hCM, hCD, hCC, hChoice, _⟩ := selectCountable hDomM hDM hDomC hRep (by
    intro x hd
    obtain ⟨U, hp⟩ := mem_dom.mp hd
    exact ⟨ZFSet.pair x U, hp, U, (hPair (hDS hp)).2.1, rfl⟩)
  obtain ⟨q, hq, hAbove⟩ := hUpper C hCM hCD hCC
  obtain ⟨x, hxF, U, hUT, rfl, hxU, _⟩ := ZFSet.mem_pairSep.mp (hDS hq)
  obtain ⟨p, hp, V, hVT, rfl⟩ := hChoice x (mem_dom.mpr ⟨U, hq⟩)
  exact ((separatedPair_iff hxF hVT hxF hUT).mp (hAbove _ hp)).1 hxU

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_015

-- Source: PerfectNormal/Open.lean
section _Consolidated_016

/-!
# The topology defined by finite exceptions to ordinal neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing

variable {M : Set ZFSet.{0}} [TransitiveModel M]

private theorem definable_basicOpen {W K : ZFSet.{0}} (hW : W ∈ M) (hK : K ∈ M)
    (hf : ZFSet.IsFunc W (TransitiveModel.powersetIn M W) K) :
    Definable1 M (BasicOpen W K) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hKmem : DefinablePred M (fun ρ => ρ 1 ∈ apply K (ρ 0)) :=
    (mem_apply_def M 2 0 1).spec hK
  have hSubset := (Delta0Pred.subset hTrans hNe 1 0).spec hW
  have hFin : DefinablePred M (fun ρ => IsFiniteIn M (ρ 0)) := definable1_isFiniteIn
  have hQ := DefinablePred.ball_const hTrans hW
    ((hKmem.reindex (fun | 0 => 2 | 1 => 0 | i => i)).imp
      ((DefinablePred.ball hTrans 1 hKmem.not).imp (Delta0Pred.mem hNe 0 3).toDefinable))
  refine (hSubset.toDefinable.and (DefinablePred.ball hTrans 0
    (hFin.and ((Delta0Pred.subset hTrans hNe 0 1).toDefinable.and hQ)).ex)).of_iff fun ρ _ => ?_
  change ((ρ 0) ⊆ W ∧ ∀ x ∈ ρ 0, ∃ B ∈ M, IsFiniteIn M B ∧ B ⊆ x ∧
    ∀ y ∈ W, y ∈ apply K x → (∀ b ∈ B, y ∉ apply K b) → y ∈ ρ 0) ↔ BasicOpen W K (ρ 0)
  constructor
  · rintro ⟨hU, h⟩
    refine ⟨hU, fun x hx => ?_⟩
    obtain ⟨B, hBM, hBfin, hBx, hAll⟩ := h x hx
    have hKW := ((TransitiveModel.mem_powersetIn hW).mp
      (apply_mem_codomain hf (hU hx))).2
    exact ⟨B.toSet, (finite_internal_iff hBM).mp hBfin, hBx,
      fun y hy hAvoid => hAll y (hKW hy) hy hAvoid⟩
  · rintro ⟨hU, h⟩
    refine ⟨hU, fun x hx => ?_⟩
    obtain ⟨B, hBfin, hBx, hAll⟩ := h x hx
    obtain ⟨C, hCM, hC, hCfin⟩ := realize_finite_aux hBfin
      (fun b hb => hTrans (hTrans hW (hU hx)) (hBx hb))
    refine ⟨C, hCM, hCfin, ?_, fun y _ hy hAvoid => hAll y hy ?_⟩
    · intro b hb
      exact hBx (hC ▸ hb)
    · intro b hb
      apply hAvoid b
      change b ∈ C.toSet
      rwa [hC]

private theorem locallyDecides {W K : ZFSet.{0}} (hW : W.IsOrdinal)
    (hx : ∀ x ∈ W, x ∈ apply K x) (hsub : ∀ x ∈ W, apply K x ⊆ insert x x)
    (hdec : ∀ x ∈ W, Decided x K (apply K x)) :
    ∀ a ∈ W, ∀ x ∈ W, ∃ B : Set ZFSet.{0}, B.Finite ∧ B ⊆ x.toSet ∧
      ∀ y ∈ apply K x, (∀ b ∈ B, y ∉ apply K b) → (y ∈ apply K a ↔ x ∈ apply K a) := by
  classical
  intro a
  refine ZFSet.mem_wf.induction (C := fun a => a ∈ W → ∀ x ∈ W,
    ∃ B : Set ZFSet.{0}, B.Finite ∧ B ⊆ x.toSet ∧ ∀ y ∈ apply K x,
      (∀ b ∈ B, y ∉ apply K b) → (y ∈ apply K a ↔ x ∈ apply K a)) a ?_
  intro a ih ha x hxW
  rcases (hW.mem hxW).mem_trichotomous (hW.mem ha) with hxa | rfl | hax
  · obtain ⟨C, hCfin, hCa, hC⟩ := hdec a ha x hxa
    have hOld (c : C) : ∃ B : Set ZFSet.{0}, B.Finite ∧ B ⊆ x.toSet ∧
        ∀ y ∈ apply K x, (∀ b ∈ B, y ∉ apply K b) →
          (y ∈ apply K c.val ↔ x ∈ apply K c.val) :=
      ih c.val (hCa c.property) (hW.mem_trans (hCa c.property) ha) x hxW
    choose B hBfin hBx hB using hOld
    have : Finite C := hCfin.to_subtype
    refine ⟨⋃ c, B c, Set.finite_iUnion hBfin, ?_, fun y hy hAvoid => ?_⟩
    · intro b hb
      obtain ⟨c, hc⟩ := Set.mem_iUnion.mp hb
      exact hBx c hc
    · refine hC y hy x (hx x hxW) fun c hc => hB ⟨c, hc⟩ y hy fun b hb => ?_
      exact hAvoid b (Set.mem_iUnion.mpr ⟨⟨c, hc⟩, hb⟩)
  · exact ⟨∅, Set.finite_empty, Set.empty_subset _, fun _ hy _ =>
      ⟨fun _ => hx _ ha, fun _ => hy⟩⟩
  · have hxNot : x ∉ apply K a := by
      intro h
      rcases ZFSet.mem_insert_iff.mp (hsub a ha h) with rfl | h'
      · exact ZFSet.mem_irrefl _ hax
      · exact ZFSet.mem_asymm hax h'
    refine ⟨{a}, Set.finite_singleton a, ?_, fun y _ hAvoid => ?_⟩
    · intro b hb
      exact (Set.mem_singleton_iff.mp hb).symm ▸ hax
    · exact iff_of_false (hAvoid a (Set.mem_singleton a)) hxNot

/-- The ordinal blocks and their complements are open in the internal topology determined
by finite exceptions to the blocks. -/
theorem basic_topology {K : ZFSet.{0}} (hk : K ∈ M)
    (hf : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M (aleph1In M)) K)
    (hx : ∀ x ∈ aleph1In M, x ∈ apply K x)
    (hsub : ∀ x ∈ aleph1In M, apply K x ⊆ insert x x)
    (hdec : ∀ x ∈ aleph1In M, Decided x K (apply K x)) :
    ∃ T ∈ M, IsTopologyIn M (aleph1In M) T ∧
      (∀ U ∈ M, U ∈ T ↔ BasicOpen (aleph1In M) K U) ∧
      ∀ x ∈ aleph1In M, apply K x ∈ T ∧ (aleph1In M \ apply K x) ∈ T := by
  let W := aleph1In M
  have hW : W ∈ M := aleph1In_mem
  have hTrans := TransitiveModel.trans (M := M)
  let T := ZFSet.sep (BasicOpen W K) (TransitiveModel.powersetIn M W)
  have hT : T ∈ M :=
    TransitiveModel.sep_mem_of_definable (definable_basicOpen hW hk hf)
      (TransitiveModel.powersetIn_mem hW)
  have hMem {U : ZFSet.{0}} (hU : U ∈ M) : U ∈ T ↔ BasicOpen W K U := by
    change U ∈ ZFSet.sep (BasicOpen W K) (TransitiveModel.powersetIn M W) ↔ _
    rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hW]
    exact ⟨And.right, fun h => ⟨⟨hU, h.1⟩, h⟩⟩
  have hK (x : ZFSet.{0}) (hxW : x ∈ W) : apply K x ∈ M ∧ apply K x ⊆ W :=
    (TransitiveModel.mem_powersetIn hW).mp (apply_mem_codomain hf hxW)
  refine ⟨T, hT, ⟨?_, ?_, ?_, ?_⟩, fun _ hU => hMem hU, ?_⟩
  · exact (hMem hW).mpr ⟨fun _ h => h, fun x hxW =>
      ⟨∅, Set.finite_empty, Set.empty_subset _, fun _ hy _ => (hK x hxW).2 hy⟩⟩
  · exact fun U hU => ((hMem (hTrans hT hU)).mp hU).1
  · intro U hUT V hVT
    have hU := (hMem (hTrans hT hUT)).mp hUT
    have hV := (hMem (hTrans hT hVT)).mp hVT
    refine ⟨V ∩ U, (hMem (TransitiveModel.inter_mem (hTrans hT hVT) (hTrans hT hUT))).mpr ?_,
      fun _ _ => ZFSet.mem_inter⟩
    refine ⟨fun _ hp => hU.1 (ZFSet.mem_inter.mp hp).2, fun x hxVU => ?_⟩
    obtain ⟨hxV, hxU⟩ := ZFSet.mem_inter.mp hxVU
    obtain ⟨B, hBfin, hBx, hB⟩ := hU.2 x hxU
    obtain ⟨C, hCfin, hCx, hC⟩ := hV.2 x hxV
    exact ⟨B ∪ C, hBfin.union hCfin, Set.union_subset hBx hCx, fun y hy hAvoid =>
      ZFSet.mem_inter.mpr ⟨hC y hy (fun c hc => hAvoid c (Or.inr hc)),
        hB y hy (fun b hb => hAvoid b (Or.inl hb))⟩⟩
  · intro F hFM hFT
    refine ⟨ZFSet.sUnion F, (hMem (TransitiveModel.sUnion_mem hFM)).mpr ?_,
      fun _ _ => ZFSet.mem_sUnion⟩
    have hOpen (U : ZFSet.{0}) (hUF : U ∈ F) : BasicOpen W K U :=
      (hMem (hTrans hFM hUF)).mp (hFT hUF)
    refine ⟨?_, ?_⟩
    · intro x hxUF
      obtain ⟨U, hUF, hxU⟩ := ZFSet.mem_sUnion.mp hxUF
      exact (hOpen U hUF).1 hxU
    · intro x hxUF
      obtain ⟨U, hUF, hxU⟩ := ZFSet.mem_sUnion.mp hxUF
      obtain ⟨B, hBfin, hBx, hB⟩ := (hOpen U hUF).2 x hxU
      exact ⟨B, hBfin, hBx, fun y hy hAvoid => ZFSet.mem_sUnion.mpr ⟨U, hUF, hB y hy hAvoid⟩⟩
  · intro a ha
    have hLoc := locallyDecides (isOrdinal_aleph1In (M := M)) hx hsub hdec a ha
    refine ⟨(hMem (hK a ha).1).mpr ⟨(hK a ha).2, ?_⟩,
      (hMem (TransitiveModel.sdiff_mem hW (hK a ha).1)).mpr
        ⟨fun _ h => (ZFSet.mem_sdiff.mp h).1, ?_⟩⟩
    · intro x hxK
      obtain ⟨B, hBfin, hBx, hB⟩ := hLoc x ((hK a ha).2 hxK)
      exact ⟨B, hBfin, hBx, fun y hy hAvoid => (hB y hy hAvoid).mpr hxK⟩
    · intro x hxDiff
      obtain ⟨hxW, hxNot⟩ := ZFSet.mem_sdiff.mp hxDiff
      obtain ⟨B, hBfin, hBx, hB⟩ := hLoc x hxW
      exact ⟨B, hBfin, hBx, fun y hy hAvoid => ZFSet.mem_sdiff.mpr
        ⟨(hK x hxW).2 hy, fun hyK => hxNot ((hB y hy hAvoid).mp hyK)⟩⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_016

-- Source: PerfectNormal/Properties.lean
section _Consolidated_017

/-!
# Topological properties of the Ostaszewski construction

The ordinal blocks are compact by induction. The dichotomy between countable open
sets and open sets with complements covered by finitely many blocks then yields
normality, the Gδ condition for closed sets, and countable compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]

private abbrev coveredBy (S F : Set ZFSet.{0}) : Prop :=
  ∀ x ∈ S, ∃ U ∈ F, x ∈ U

private def CompactPart (T : ZFSet.{0}) (S : Set ZFSet.{0}) : Prop :=
  ∀ F : Set ZFSet.{0}, F ⊆ T.toSet → coveredBy S F →
    ∃ G : Set ZFSet.{0}, G.Finite ∧ G ⊆ F ∧ coveredBy S G

private theorem finite_cover_blocks {K : ZFSet.{0}} {B F : Set ZFSet.{0}} (hb : B.Finite)
    (h : ∀ b ∈ B, ∃ G : Set ZFSet.{0}, G.Finite ∧ G ⊆ F ∧ coveredBy (apply K b).toSet G) :
    ∃ G : Set ZFSet.{0}, G.Finite ∧ G ⊆ F ∧
      coveredBy {x | ∃ b ∈ B, x ∈ apply K b} G := by
  induction B, hb using Set.Finite.induction_on with
  | empty =>
    exact ⟨∅, Set.finite_empty, Set.empty_subset _, fun _ ⟨b, hb, _⟩ ↦
      (Set.notMem_empty b hb).elim⟩
  | @insert b B _ _ ih =>
    obtain ⟨G, hgfin, hgf, hg⟩ := h b (Set.mem_insert _ _)
    obtain ⟨H, hhfin, hhf, hh⟩ := ih fun b hb ↦ h b (Set.mem_insert_of_mem _ hb)
    refine ⟨G ∪ H, hgfin.union hhfin, Set.union_subset hgf hhf, ?_⟩
    rintro x ⟨a, ha, hx⟩
    rcases Set.mem_insert_iff.mp ha with rfl | ha
    · obtain ⟨U, hu, hxu⟩ := hg x hx
      exact ⟨U, Or.inl hu, hxu⟩
    · obtain ⟨U, hu, hxu⟩ := hh x ⟨a, ha, hx⟩
      exact ⟨U, Or.inr hu, hxu⟩

private theorem compact_complement_of_blocks {K T X U : ZFSet.{0}}
    (hu : U ∈ T) (hcompact : ∀ b ∈ X, CompactPart T (apply K b).toSet)
    (hsub : ∀ b ∈ X, apply K b ⊆ X)
    {B : Set ZFSet.{0}} (hb : B.Finite) (hB : B ⊆ X.toSet)
    (hcov : ∀ x ∈ X, x ∉ U → ∃ b ∈ B, x ∈ apply K b) :
    CompactPart T (X \ U).toSet := by
  classical
  intro F hf hF
  have hUF : insert U F ⊆ T.toSet := by
    intro W hw
    rcases Set.mem_insert_iff.mp hw with rfl | hw
    · exact hu
    · exact hf hw
  obtain ⟨G, hG, hGF, hGC⟩ := finite_cover_blocks hb (fun b hb ↦
    hcompact b (hB hb) (insert U F) hUF (by
      intro x hx
      by_cases hxu : x ∈ U
      · exact ⟨U, Set.mem_insert _ _, hxu⟩
      · obtain ⟨V, hv, hxv⟩ := hF x (ZFSet.mem_sdiff.mpr ⟨hsub b (hB hb) hx, hxu⟩)
        exact ⟨V, Set.mem_insert_of_mem _ hv, hxv⟩))
  refine ⟨G ∩ F, hG.inter_of_left _, Set.inter_subset_right, ?_⟩
  intro x hx
  obtain ⟨hxX, hxu⟩ := ZFSet.mem_sdiff.mp hx
  obtain ⟨V, hv, hxv⟩ := hGC x (hcov x hxX hxu)
  rcases Set.mem_insert_iff.mp (hGF hv) with rfl | hvF
  · exact (hxu hxv).elim
  · exact ⟨V, ⟨hv, hvF⟩, hxv⟩

omit [TransitiveModel M] in
private theorem inter_open {X T U V : ZFSet.{0}} (htop : IsTopologyIn M X T)
    (hu : U ∈ T) (hv : V ∈ T) : U ∩ V ∈ T := by
  obtain ⟨W, hw, hW⟩ := htop.2.2.1 V hv U hu
  have heq : W = U ∩ V := ZFSet.ext fun x ↦
    ⟨fun hx ↦ ZFSet.mem_inter.mpr ((hW x (htop.2.1 W hw hx)).mp hx),
      fun hx ↦ (hW x (htop.2.1 U hu (ZFSet.mem_inter.mp hx).1)).mpr (ZFSet.mem_inter.mp hx)⟩
  exact heq ▸ hw

private theorem clopen_union {X T U V : ZFSet.{0}} (ht : T ∈ M)
    (htop : IsTopologyIn M X T) (hu : U ∈ T ∧ X \ U ∈ T)
    (hv : V ∈ T ∧ X \ V ∈ T) : U ∪ V ∈ T ∧ X \ (U ∪ V) ∈ T := by
  have hUV : U ∪ V = ZFSet.sUnion ({U, V} : ZFSet.{0}) := by
    ext x
    simp only [ZFSet.mem_union, ZFSet.mem_sUnion, ZFSet.mem_pair]
    constructor
    · rintro (h | h)
      · exact ⟨U, Or.inl rfl, h⟩
      · exact ⟨V, Or.inr rfl, h⟩
    · rintro ⟨W, rfl | rfl, h⟩
      · exact Or.inl h
      · exact Or.inr h
  have hc : X \ (U ∪ V) = (X \ U) ∩ (X \ V) := by
    ext x
    simp only [ZFSet.mem_sdiff, ZFSet.mem_union, ZFSet.mem_inter]
    tauto
  refine ⟨hUV ▸ union_open htop (upair_mem (trans ht hu.1) (trans ht hv.1)) ?_,
    hc ▸ inter_open htop hu.2 hv.2⟩
  intro W hw
  rcases ZFSet.mem_pair.mp hw with rfl | rfl
  · exact hu.1
  · exact hv.1

private theorem finite_clopen_union {X T : ZFSet.{0}} (ht : T ∈ M)
    (htop : IsTopologyIn M X T) {F : Set ZFSet.{0}} (hf : F.Finite)
    (hF : ∀ U ∈ F, U ∈ T ∧ X \ U ∈ T) :
    ∃ V ∈ T, (X \ V) ∈ T ∧ ∀ x, x ∈ V ↔ ∃ U ∈ F, x ∈ U := by
  induction F, hf using Set.Finite.induction_on with
  | empty =>
    have he : (∅ : ZFSet.{0}) ∈ T := by
      rw [← ZFSet.sUnion_empty]
      exact union_open htop (empty_mem M) (ZFSet.empty_subset _)
    have hxc : X \ ∅ = X := by ext x; simp
    exact ⟨∅, he, hxc.symm ▸ htop.1, fun x ↦ by simp⟩
  | @insert U F _ _ ih =>
    obtain ⟨V, hv, hvc, hV⟩ := ih fun W hw ↦ hF W (Set.mem_insert_of_mem _ hw)
    have hnew := clopen_union ht htop (hF U (Set.mem_insert _ _)) ⟨hv, hvc⟩
    refine ⟨U ∪ V, hnew.1, hnew.2, fun x ↦ ?_⟩
    simp only [ZFSet.mem_union, hV, Set.mem_insert_iff]
    constructor
    · rintro (hx | ⟨W, hw, hx⟩)
      · exact ⟨U, Or.inl rfl, hx⟩
      · exact ⟨W, Or.inr hw, hx⟩
    · rintro ⟨W, rfl | hw, hx⟩
      · exact Or.inl hx
      · exact Or.inr ⟨W, hw, hx⟩

private theorem clopen_sdiff {X T U V : ZFSet.{0}} (ht : T ∈ M)
    (htop : IsTopologyIn M X T) (hu : U ∈ T ∧ X \ U ∈ T)
    (hv : V ∈ T ∧ X \ V ∈ T) : U \ V ∈ T ∧ X \ (U \ V) ∈ T := by
  have h₁ : U \ V = U ∩ (X \ V) := by
    ext x
    simp only [ZFSet.mem_sdiff, ZFSet.mem_inter]
    exact ⟨fun ⟨hx, hnv⟩ ↦ ⟨hx, htop.2.1 U hu.1 hx, hnv⟩,
      fun ⟨hx, _, hnv⟩ ↦ ⟨hx, hnv⟩⟩
  have h₂ : X \ (U \ V) = (X \ U) ∪ V := by
    ext x
    simp only [ZFSet.mem_sdiff, ZFSet.mem_union]
    have hV : x ∈ V → x ∈ X := fun h ↦ htop.2.1 V hv.1 h
    tauto
  have h₃ : X \ (X \ U) = U := by
    ext x
    simp only [ZFSet.mem_sdiff]
    have hU : x ∈ U → x ∈ X := fun h ↦ htop.2.1 U hu.1 h
    tauto
  exact ⟨h₁.symm ▸ inter_open htop hu.1 hv.2,
    h₂.symm ▸ (clopen_union ht htop ⟨hu.2, h₃.symm ▸ hu.1⟩ hv).1⟩

private theorem block_compact {X T K : ZFSet.{0}} (ht : T ∈ M) (ho : X.IsOrdinal)
    (hopen : ∀ U ∈ M, U ∈ T ↔ BasicOpen X K U)
    (hx : ∀ x ∈ X, x ∈ apply K x) (hsub : ∀ x ∈ X, apply K x ⊆ X)
    (hcl : ∀ x ∈ X, apply K x ∈ T ∧ X \ apply K x ∈ T) :
    ∀ x ∈ X, CompactPart T (apply K x).toSet := by
  classical
  intro x
  induction x using ZFSet.mem_wf.induction with
  | h x ih =>
    intro hxX F hFT hF
    obtain ⟨U, hu, hxU⟩ := hF x (hx x hxX)
    obtain ⟨B, hb, hB, hBasic⟩ :=
      ((hopen U (trans ht (hFT hu))).mp (hFT hu)).2 x hxU
    let V := X \ apply K x
    have hV : V ∈ T := (hcl x hxX).2
    have hIns : insert V F ⊆ T.toSet := by
      intro W hw
      rcases Set.mem_insert_iff.mp hw with rfl | hw
      · exact hV
      · exact hFT hw
    obtain ⟨G, hg, hGF, hG⟩ := finite_cover_blocks hb (fun b hb ↦ by
      have hbX := ho.isTransitive.mem_trans (hB hb) hxX
      refine ih b (hB hb) hbX (insert V F) hIns (fun z hz ↦ ?_)
      by_cases hzx : z ∈ apply K x
      · obtain ⟨W, hw, hzw⟩ := hF z hzx
        exact ⟨W, Set.mem_insert_of_mem _ hw, hzw⟩
      · exact ⟨V, Set.mem_insert _ _, ZFSet.mem_sdiff.mpr ⟨hsub b hbX hz, hzx⟩⟩)
    refine ⟨insert U (G ∩ F), (hg.inter_of_left _).insert _, ?_, ?_⟩
    · intro W hw
      rcases Set.mem_insert_iff.mp hw with rfl | hw
      · exact hu
      · exact hw.2
    · intro y hy
      by_cases hyU : y ∈ U
      · exact ⟨U, Set.mem_insert _ _, hyU⟩
      · have hex : ∃ b ∈ B, y ∈ apply K b := by
          by_contra hn
          exact hyU (hBasic y hy fun b hb hyb ↦ hn ⟨b, hb, hyb⟩)
        obtain ⟨W, hw, hyW⟩ := hG y hex
        rcases Set.mem_insert_iff.mp (hGF hw) with rfl | hwF
        · exact ((ZFSet.mem_sdiff.mp hyW).2 hy).elim
        · exact ⟨W, Set.mem_insert_of_mem _ ⟨hw, hwF⟩, hyW⟩

private theorem clopen_basis {X T K : ZFSet.{0}} (ht : T ∈ M)
    (htop : IsTopologyIn M X T) (ho : X.IsOrdinal)
    (hopen : ∀ U ∈ M, U ∈ T ↔ BasicOpen X K U)
    (hx : ∀ x ∈ X, x ∈ apply K x)
    (hsub : ∀ x ∈ X, apply K x ⊆ insert x x)
    (hcl : ∀ x ∈ X, apply K x ∈ T ∧ X \ apply K x ∈ T)
    {x U : ZFSet.{0}} (hu : U ∈ T) (hxu : x ∈ U) :
    ∃ V ∈ T, X \ V ∈ T ∧ x ∈ V ∧ V ⊆ U := by
  obtain ⟨B, hb, hB, hBasic⟩ := ((hopen U (trans ht hu)).mp hu).2 x hxu
  have hxX := htop.2.1 U hu hxu
  have hBx : ∀ b ∈ B, b ∈ X := fun b hb ↦ ho.isTransitive.mem_trans (hB hb) hxX
  obtain ⟨C, hc, hcc, heq⟩ := finite_clopen_union ht htop (hb.image (apply K))
    (fun W ⟨b, hb, heq⟩ ↦ heq ▸ hcl b (hBx b hb))
  have hxnc : x ∉ C := by
    intro h
    obtain ⟨W, ⟨b, hb, rfl⟩, hxW⟩ := (heq x).mp h
    rcases ZFSet.mem_insert_iff.mp (hsub b (hBx b hb) hxW) with h | h
    · exact ZFSet.mem_irrefl _ (h ▸ hB hb)
    · exact ZFSet.mem_asymm (hB hb) h
  have hdiff := clopen_sdiff ht htop (hcl x hxX) ⟨hc, hcc⟩
  refine ⟨apply K x \ C, hdiff.1, hdiff.2, ZFSet.mem_sdiff.mpr ⟨hx x hxX, hxnc⟩, ?_⟩
  intro y hy
  obtain ⟨hyK, hyC⟩ := ZFSet.mem_sdiff.mp hy
  exact hBasic y hyK fun b hb hyb ↦ hyC ((heq y).mpr ⟨apply K b, ⟨b, hb, rfl⟩, hyb⟩)

private theorem clopen_shrink {X T U V : ZFSet.{0}} (ht : T ∈ M)
    (htop : IsTopologyIn M X T)
    (hbasis : ∀ x ∈ V, ∃ W ∈ T, X \ W ∈ T ∧ x ∈ W ∧ W ⊆ V)
    (hc : CompactPart T (X \ U).toSet)
    (hUV : ∀ x ∈ X, x ∉ U → x ∈ V) :
    ∃ W ∈ T, X \ W ∈ T ∧ (X \ U) ⊆ W ∧ W ⊆ V := by
  let F := { W | W ∈ T ∧ X \ W ∈ T ∧ W ⊆ V }
  obtain ⟨G, hg, hGF, hG⟩ := hc F (fun _ h ↦ h.1) (by
    intro x hx
    obtain ⟨hxX, hxu⟩ := ZFSet.mem_sdiff.mp hx
    obtain ⟨W, hw, hwc, hxW, hWV⟩ := hbasis x (hUV x hxX hxu)
    exact ⟨W, ⟨hw, hwc, hWV⟩, hxW⟩)
  obtain ⟨W, hw, hwc, heq⟩ := finite_clopen_union ht htop hg
    (fun U hu ↦ ⟨(hGF hu).1, (hGF hu).2.1⟩)
  refine ⟨W, hw, hwc, fun x hx ↦ (heq x).mpr (hG x hx), ?_⟩
  intro x hx
  obtain ⟨A, ha, hxa⟩ := (heq x).mp hx
  exact (hGF ha).2.2 hxa

private theorem singleton_complement_open {X T K a : ZFSet.{0}}
    (hXm : X ∈ M) (ho : X.IsOrdinal) (ha : a ∈ X)
    (hopen : ∀ U ∈ M, U ∈ T ↔ BasicOpen X K U)
    (hx : ∀ x ∈ X, x ∈ apply K x)
    (hsub : ∀ x ∈ X, apply K x ⊆ insert x x)
    (hKX : ∀ x ∈ X, apply K x ⊆ X) : X \ {a} ∈ T := by
  apply (hopen _ (sdiff_mem hXm (singleton_mem (trans hXm ha)))).mpr
  refine ⟨fun _ h ↦ (ZFSet.mem_sdiff.mp h).1, ?_⟩
  intro x hxa
  obtain ⟨hxX, hne⟩ := ZFSet.mem_sdiff.mp hxa
  rcases (ho.mem hxX).mem_trichotomous (ho.mem ha) with h | rfl | h
  · refine ⟨∅, Set.finite_empty, Set.empty_subset _, fun y hy _ ↦
      ZFSet.mem_sdiff.mpr ⟨hKX x hxX hy, ?_⟩⟩
    intro hy'
    obtain rfl := ZFSet.mem_singleton.mp hy'
    rcases ZFSet.mem_insert_iff.mp (hsub x hxX hy) with rfl | hh
    · exact ZFSet.mem_irrefl _ h
    · exact ZFSet.mem_asymm h hh
  · exact (hne (ZFSet.mem_singleton.mpr rfl)).elim
  · refine ⟨{a}, Set.finite_singleton _, fun y hy ↦ (Set.mem_singleton_iff.mp hy).symm ▸ h,
      fun y hy hB ↦ ZFSet.mem_sdiff.mpr ⟨hKX x hxX hy, ?_⟩⟩
    intro hy'
    have hya := ZFSet.mem_singleton.mp hy'
    exact hB a (Set.mem_singleton _) (hya.symm ▸ hx a ha)

private theorem closed_gdelta_of_trace {X T U W : ZFSet.{0}}
    (hx : X ∈ M) (ht : T ∈ M) (hu : U ∈ T) (hw : W ∈ T)
    (hOne : ∀ x ∈ X, X \ {x} ∈ T)
    (huX : U ⊆ X) (hWU : X \ U ⊆ W)
    (hCount : IsCountableIn M (U ∩ W)) :
    ∃ F ∈ M, F ⊆ T ∧ IsCountableIn M F ∧
      ∀ p ∈ X, p ∉ U ↔ ∀ V ∈ F, p ∈ V := by
  classical
  let R (x V : ZFSet.{0}) := ∀ p ∈ X, p ∈ V ↔ p ≠ x
  have hDef : Definable2 M R :=
    (Delta0Pred.ball_const trans hx
      ((Delta0Pred.mem nonempty 0 2).iff (Delta0Pred.eq nonempty 0 1).not)).toDefinable
  obtain ⟨A, ha, hAT, hCnt, hselect, hall⟩ :=
    selectCountable (inter_mem (trans ht hu) (trans ht hw)) ht hCount hDef (by
      intro x hxA
      refine ⟨X \ {x}, hOne x (huX (ZFSet.mem_inter.mp hxA).1), ?_⟩
      intro p hp
      simp only [ZFSet.mem_sdiff, hp, ZFSet.mem_singleton, true_and, ne_eq])
  refine ⟨insert W A, insert_mem (trans ht hw) ha, ?_,
    isCountableIn_insert (trans ht hw) ha hCnt, ?_⟩
  · intro V hv
    rcases ZFSet.mem_insert_iff.mp hv with rfl | hv
    · exact hw
    · exact hAT hv
  · intro p hp
    constructor
    · intro hn V hv
      rcases ZFSet.mem_insert_iff.mp hv with rfl | hv
      · exact hWU (ZFSet.mem_sdiff.mpr ⟨hp, hn⟩)
      · obtain ⟨x, hxa, hRV⟩ := hall V hv
        exact (hRV p hp).mpr (fun hpx ↦ hn (hpx.symm ▸ (ZFSet.mem_inter.mp hxa).1))
    · intro h hpu
      have hpW := h W (ZFSet.mem_insert _ _)
      obtain ⟨V, hv, hRV⟩ := hselect p (ZFSet.mem_inter.mpr ⟨hpu, hpW⟩)
      exact (hRV p hp).mp (h V (ZFSet.mem_insert_iff.mpr (Or.inr hv))) rfl

private theorem countable_of_finite_blocks {K X W : ZFSet.{0}}
    (hW : W ∈ M) {B : Set ZFSet.{0}} (hb : B.Finite) (hBX : B ⊆ X.toSet)
    (hKM : ∀ b ∈ X, apply K b ∈ M) (hKC : ∀ b ∈ X, IsCountableIn M (apply K b))
    (hcov : ∀ x ∈ W, ∃ b ∈ B, x ∈ apply K b) : IsCountableIn M W := by
  obtain ⟨F, hFM, hFB, hFfin⟩ := realize_finite_aux (hb.image (apply K))
    (fun V ⟨b, hB, heq⟩ ↦ heq ▸ hKM b (hBX hB))
  have hCnt : IsCountableIn M (ZFSet.sUnion F) :=
    isCountableIn_sUnion_of_isCountableIn hFM (isCountableIn_of_isFiniteIn hFM hFfin)
      (fun V hVF ↦ by
        have hv : V ∈ F.toSet := hVF
        rw [hFB] at hv
        obtain ⟨b, hb, rfl⟩ := hv
        exact hKC b (hBX hb))
  apply isCountableIn_of_subset hW (sUnion_mem hFM) _ hCnt
  intro x hx
  obtain ⟨b, hB, hxb⟩ := hcov x hx
  refine ZFSet.mem_sUnion.mpr ⟨apply K b, ?_, hxb⟩
  change apply K b ∈ F.toSet
  rw [hFB]
  exact ⟨b, hB, rfl⟩

private theorem countable_cover_has_large_member {F : ZFSet.{0}} (hf : F ∈ M)
    (hCount : IsCountableIn M F) (hC : Covers (aleph1In M) F) :
    ∃ U ∈ F, ¬ IsCountableIn M U := by
  classical
  by_contra h
  push Not at h
  exact not_isCountableIn_aleph1In (isCountableIn_of_subset aleph1In_mem
    (sUnion_mem hf) (fun x hx ↦ ZFSet.mem_sUnion.mpr (hC x hx))
    (isCountableIn_sUnion_of_isCountableIn hf hCount h))

private theorem internal_subcover {X T F : ZFSet.{0}} (ht : T ∈ M)
    (hF : F ⊆ T) {G : Set ZFSet.{0}} (hG : G.Finite) (hGF : G ⊆ F.toSet)
    (hCG : coveredBy X.toSet G) : FiniteSubcoverIn M X F := by
  obtain ⟨B, hb, heq, hfin⟩ := realize_finite_aux hG (fun U hu ↦ trans ht (hF (hGF hu)))
  refine ⟨B, hb, ?_, ?_, ?_⟩
  · intro U hu
    exact hGF (Set.ext_iff.mp heq U |>.mp hu)
  · intro x hx
    obtain ⟨U, hu, hxu⟩ := hCG x hx
    exact ⟨U, (Set.ext_iff.mp heq U).mpr hu, hxu⟩
  · obtain ⟨n, hj⟩ := hfin
    have hj' := hasBijectionIn_symm (trans omega_mem (zfNat_mem_omega n)) hb hj
    exact ⟨zfNat n, zfNat_mem_omega n, hj'.choose, hj'.choose_spec.1, hj'.choose_spec.2.1⟩

/-- The ordinal-block topology is internally perfectly normal, countably compact, and
noncompact when every open set is countable or its complement is finitely covered by
blocks. -/
theorem ostaszewski_properties {K T : ZFSet.{0}}
    (hk : K ∈ M) (hf : ZFSet.IsFunc (aleph1In M) (powersetIn M (aleph1In M)) K)
    (ht : T ∈ M) (htop : IsTopologyIn M (aleph1In M) T)
    (hx : ∀ x ∈ aleph1In M, x ∈ apply K x)
    (hsub : ∀ x ∈ aleph1In M, apply K x ⊆ insert x x)
    (hopen : ∀ U ∈ M, U ∈ T ↔ BasicOpen (aleph1In M) K U)
    (hcl : ∀ x ∈ aleph1In M, apply K x ∈ T ∧ (aleph1In M \ apply K x) ∈ T)
    (hdich : ∀ U ∈ T, IsCountableIn M U ∨ ∃ B : Set ZFSet.{0},
      B.Finite ∧ B ⊆ (aleph1In M).toSet ∧
        ∀ x ∈ aleph1In M, x ∉ U → ∃ b ∈ B, x ∈ apply K b) :
    BaseIn M (aleph1In M) T ∧ ¬ CompactIn M (aleph1In M) T false := by
  classical
  let X := aleph1In M
  have hXm : X ∈ M := aleph1In_mem
  have ho : X.IsOrdinal := isOrdinal_aleph1In
  have hKM : ∀ x ∈ X, apply K x ∈ M := fun x hx ↦ trans ht (hcl x hx).1
  have hKX : ∀ x ∈ X, apply K x ⊆ X := fun x hx ↦ htop.2.1 _ (hcl x hx).1
  have hKC : ∀ x ∈ X, IsCountableIn M (apply K x) := by
    intro x hxX
    have hxm := trans hXm hxX
    exact isCountableIn_of_subset (hKM x hxX) (insert_mem hxm hxm) (hsub x hxX)
      (isCountableIn_insert hxm hxm (isCountableIn_of_mem_aleph1In hxX))
  have hComp := block_compact ht ho hopen hx hKX hcl
  have hCompCompl {U : ZFSet.{0}} (hu : U ∈ T) (hn : ¬ IsCountableIn M U) :
      CompactPart T (X \ U).toSet := by
    rcases hdich U hu with h | ⟨B, hB, hBX, h⟩
    · exact (hn h).elim
    · exact compact_complement_of_blocks hu hComp hKX hB hBX h
  have hOne : ∀ x ∈ X, X \ {x} ∈ T :=
    fun x hxX ↦ singleton_complement_open hXm ho hxX hopen hx hsub hKX
  have hSeparate {U V : ZFSet.{0}} (hu : U ∈ T) (hv : V ∈ T)
      (hn : ¬ IsCountableIn M U) (hUV : ∀ x ∈ X, x ∈ V ∨ x ∈ U) :
      ∃ A ∈ T, ∃ B ∈ T, (∀ x ∈ X, x ∈ V ∨ x ∈ A) ∧
        (∀ x ∈ X, x ∈ U ∨ x ∈ B) ∧ ∀ x ∈ X, ¬ (x ∈ B ∧ x ∈ A) := by
    obtain ⟨W, hw, hwc, hUW, hWV⟩ := clopen_shrink ht htop
      (fun x h ↦ clopen_basis ht htop ho hopen hx hsub hcl hv h)
      (hCompCompl hu hn) (fun x hx h ↦ (hUV x hx).resolve_right h)
    refine ⟨X \ W, hwc, W, hw, ?_, ?_, ?_⟩
    · intro x hxX
      by_cases h : x ∈ W
      · exact Or.inl (hWV h)
      · exact Or.inr (ZFSet.mem_sdiff.mpr ⟨hxX, h⟩)
    · intro x hxX
      by_cases h : x ∈ U
      · exact Or.inl h
      · exact Or.inr (hUW (ZFSet.mem_sdiff.mpr ⟨hxX, h⟩))
    · exact fun x _ ⟨ha, hb⟩ ↦ (ZFSet.mem_sdiff.mp hb).2 ha
  constructor
  · refine ⟨htop, ?_, ?_, ?_⟩
    · intro U hu V hv hUV
      by_cases hU : IsCountableIn M U
      · have hnV : ¬ IsCountableIn M V := by
          intro hV
          exact not_isCountableIn_aleph1In (isCountableIn_of_subset hXm
            (union_mem (trans ht hv) (trans ht hu))
            (fun x hx ↦ ZFSet.mem_union.mpr (hUV x hx))
            (isCountableIn_union (trans ht hv) (trans ht hu) hV hU))
        obtain ⟨A, ha, B, hb, hAU, hBV, hAB⟩ :=
          hSeparate hv hu hnV (fun x hx ↦ (hUV x hx).symm)
        exact ⟨B, hb, A, ha, hBV, hAU, fun x hx h ↦ hAB x hx h.symm⟩
      · exact hSeparate hu hv hU hUV
    · intro U hu
      rcases hdich U hu with hc | ⟨B, hb, hBX, hcov⟩
      · exact closed_gdelta_of_trace hXm ht hu htop.1 hOne (htop.2.1 U hu)
          (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1)
          (isCountableIn_of_subset (inter_mem (trans ht hu) hXm) (trans ht hu)
            (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hc)
      · obtain ⟨W, hw, _, heq⟩ := finite_clopen_union ht htop (hb.image (apply K))
          (fun V ⟨b, hb, hEq⟩ ↦ hEq ▸ hcl b (hBX hb))
        have hCount : IsCountableIn M W :=
          countable_of_finite_blocks (trans ht hw) hb hBX hKM hKC (by
            intro y hy
            obtain ⟨V, ⟨b, hb, rfl⟩, hyv⟩ := (heq y).mp hy
            exact ⟨b, hb, hyv⟩)
        exact closed_gdelta_of_trace hXm ht hu hw hOne (htop.2.1 U hu)
          (fun y hy ↦ by
            obtain ⟨b, hb, hyb⟩ := hcov y (ZFSet.mem_sdiff.mp hy).1 (ZFSet.mem_sdiff.mp hy).2
            exact (heq y).mpr ⟨apply K b, ⟨b, hb, rfl⟩, hyb⟩)
          (isCountableIn_of_subset (inter_mem (trans ht hu) (trans ht hw)) (trans ht hw)
            (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hCount)
    · intro F hF hFC
      simp only [ite_true]
      intro hCount
      obtain ⟨U, hu, hU⟩ := countable_cover_has_large_member hF hCount hFC.2
      obtain ⟨G, hG, hGF, hCov⟩ := hCompCompl (hFC.1 hu) hU F.toSet hFC.1
        (fun x hx ↦ hFC.2 x (ZFSet.mem_sdiff.mp hx).1)
      have hSub : insert U G ⊆ F.toSet := Set.insert_subset_iff.mpr ⟨hu, hGF⟩
      refine internal_subcover ht hFC.1 (hG.insert U) hSub (fun x hx ↦ ?_)
      by_cases hxu : x ∈ U
      · exact ⟨U, Set.mem_insert _ _, hxu⟩
      · obtain ⟨V, hv, hxv⟩ := hCov x (ZFSet.mem_sdiff.mpr ⟨hx, hxu⟩)
        exact ⟨V, Set.mem_insert_of_mem _ hv, hxv⟩
  · intro hCompact
    have hRan {U : ZFSet.{0}} (h : U ∈ ran K) : ∃ x ∈ X, U = apply K x := by
      obtain ⟨x, hxu⟩ := mem_ran.mp h
      exact ⟨x, (ZFSet.pair_mem_prod.mp (hf.1 hxu)).1,
        (apply_eq_of_mem (isFunction_of_isFunc hf) hxu).symm⟩
    have hR : ran K ⊆ T := by
      intro U hu
      obtain ⟨x, hx, rfl⟩ := hRan hu
      exact (hcl x hx).1
    have hCov : Covers X (ran K) := fun x hxX ↦ ⟨apply K x,
      mem_ran.mpr ⟨x, pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hxX)⟩,
      hx x hxX⟩
    obtain ⟨G, hG, hGR, hGC, n, hn, hinj⟩ := hCompact (ran K) (ran_mem hk) ⟨hR, hCov⟩
    have hnm : n ∈ M := trans omega_mem hn
    have hCnt : IsCountableIn M G :=
      isCountableIn_of_hasInjectionIn hG hnm hinj
        (isCountableIn_of_subset hnm omega_mem (isOrdinal_omega.isTransitive _ hn)
          isCountableIn_omega)
    obtain ⟨U, hu, hU⟩ := countable_cover_has_large_member hG hCnt hGC
    obtain ⟨x, hx, rfl⟩ := hRan (hGR hu)
    exact hU (hKC x hx)

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_017

-- Source: PerfectNormal/Split.lean
section _Consolidated_018

/-!
# Splitting large sets while respecting the old block memberships

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

private def graphEntry (P r b x : ZFSet.{0}) : Prop :=
  ∃ V ∈ P, ZFSet.pair b V ∈ r ∧ x ∈ V

private theorem definable_graphEntry {M : Set ZFSet.{0}} [TransitiveModel M]
    {P r : ZFSet.{0}} (hP : P ∈ M) (hr : r ∈ M) (b x : ℕ) :
    Delta0Pred M (fun ρ => graphEntry P r (ρ b) (ρ x)) :=
  Delta0Pred.bex_const trans hP ((Delta0Pred.pair_mem_const trans nonempty hr (b + 1) 0).and
    (Delta0Pred.mem nonempty (x + 1) 0))

private theorem graphEntry_iff {B P r b x : ZFSet.{0}} (hf : ZFSet.IsFunc B P r) (hb : b ∈ B) :
    graphEntry P r b x ↔ x ∈ apply r b := by
  have hFun := isFunction_of_isFunc hf
  constructor
  · rintro ⟨V, _, hp, hx⟩
    exact (apply_eq_of_mem hFun hp).symm ▸ hx
  · intro hx
    exact ⟨apply r b, apply_mem_codomain hf hb,
      pair_apply_mem hFun ((dom_eq_of_isFunc hf).symm ▸ hb), hx⟩

/-- A new block supported on `a` can split every large guessed set up to `a` while
preserving finite determination on each old block. -/
theorem split_blocks {M : Set ZFSet.{0}} [TransitiveModel M] {a r D : ZFSet.{0}}
    (ha : a ∈ aleph1In M) (hr : r ∈ M)
    (hf : ZFSet.IsFunc a (powersetIn M (aleph1In M)) r)
    (hcover : ∀ b ∈ a, b ∈ apply r b) (hrsub : ∀ b ∈ a, apply r b ⊆ a)
    (hd : D ∈ M) (hdf : ZFSet.IsFunc (aleph1In M) (powersetIn M (aleph1In M)) D)
    (hdsub : ∀ i ∈ aleph1In M, apply D i ⊆ i) :
    ∃ U ∈ M, U ⊆ a ∧ Decided a r U ∧ ∀ i ∈ insert a a,
      Large a r (apply D i) → Large a r (apply D i ∩ U) ∧ Large a r (apply D i \ U) := by
  classical
  have haM := trans aleph1In_mem ha
  let P := powersetIn M (aleph1In M)
  have hPM : P ∈ M := powersetIn_mem aleph1In_mem
  let I := insert a a
  have hI := isLimitOrdinal_aleph1In.2.2 a ha
  have hIM : I ∈ M := trans aleph1In_mem hI
  have hiκ {i : ZFSet.{0}} (hi : i ∈ I) : i ∈ aleph1In M :=
    isOrdinal_aleph1In.isTransitive _ hI hi
  have hiSub {i : ZFSet.{0}} (hi : i ∈ I) : i ⊆ a := by
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · exact fun _ h => h
    · exact (isOrdinal_aleph1In.mem ha).isTransitive _ hi
  obtain ⟨f, hfM, hfi⟩ := isCountableIn_of_mem_aleph1In ha
  let index (b : ZFSet.{0}) : ℕ :=
    if h : apply f b ∈ ZFSet.omega then (mem_omega_iff.mp h).choose else 0
  have hIndex {b : ZFSet.{0}} (hb : b ∈ a) : apply f b = zfNat (index b) := by
    dsimp only [index]
    rw [dite_eq_left (apply_mem_codomain hfi.1 hb)]
    exact (mem_omega_iff.mp (apply_mem_codomain hfi.1 hb)).choose_spec
  have hIndexPair {b : ZFSet.{0}} (hb : b ∈ a) : ZFSet.pair b (zfNat (index b)) ∈ f := by
    rw [← hIndex hb]
    exact pair_apply_mem (isFunction_of_isFunc hfi.1) ((dom_eq_of_isFunc hfi.1).symm ▸ hb)
  have hIndexEq {b j : ZFSet.{0}} (hbj : ZFSet.pair b j ∈ f) (hb : b ∈ a) :
      j = zfNat (index b) :=
    (apply_eq_of_mem (isFunction_of_isFunc hfi.1) hbj).symm.trans (hIndex hb)
  let early (n : ℕ) : Set ZFSet.{0} := {b | b ∈ a ∧ index b ≤ n}
  have hEarlySub (n : ℕ) : early n ⊆ a.toSet := fun _ hb => hb.1
  have hEarlyFinite (n : ℕ) : (early n).Finite := by
    let value (i : Fin (n + 1)) : ℕ := i.val
    have hRange : Set.MapsTo index (early n) (Set.range value) := fun b hb =>
      ⟨⟨index b, Nat.lt_succ_of_le hb.2⟩, rfl⟩
    refine (Set.finite_range value).of_injOn hRange fun b hb c hc e => ?_
    exact hfi.apply_inj hb.1 hc.1
      ((hIndex hb.1).trans ((congrArg zfNat e).trans (hIndex hc.1).symm))
  let label (x k : ZFSet.{0}) : Prop :=
    ∃ b ∈ a, ZFSet.pair b k ∈ f ∧ graphEntry P r b x ∧
      ∀ c ∈ a, ∀ j ∈ k, ZFSet.pair c j ∈ f → ¬ graphEntry P r c x
  have hLabelDef (x k : ℕ) : Delta0Pred M (fun ρ => label (ρ x) (ρ k)) :=
    Delta0Pred.bex_const trans haM ((Delta0Pred.pair_mem_const trans nonempty hfM 0 (k + 1)).and
      ((definable_graphEntry hPM hr 0 (x + 1)).and
        (Delta0Pred.ball_const trans haM (Delta0Pred.ball trans (k + 2)
          ((Delta0Pred.pair_mem_const trans nonempty hfM 1 0).imp
            (definable_graphEntry hPM hr 1 (x + 3)).not)))))
  have hLabelNat {x : ZFSet.{0}} {n : ℕ} : label x (zfNat n) ↔
      ∃ b ∈ a, index b = n ∧ x ∈ apply r b ∧ ∀ c ∈ a, index c < n → x ∉ apply r c := by
    constructor
    · rintro ⟨b, hb, hbn, hxb, hmin⟩
      refine ⟨b, hb, zfNat_injective (hIndexEq hbn hb).symm, (graphEntry_iff hf hb).mp hxb,
        fun c hc hcn hxc => hmin c hc _ (zfNat_mem_iff.mpr hcn) (hIndexPair hc)
          ((graphEntry_iff hf hc).mpr hxc)⟩
    · rintro ⟨b, hb, rfl, hxb, hmin⟩
      refine ⟨b, hb, hIndexPair hb, (graphEntry_iff hf hb).mpr hxb, fun c hc j hj hcj hxc => ?_⟩
      rw [hIndexEq hcj hc] at hj
      exact hmin c hc (zfNat_mem_iff.mp hj) ((graphEntry_iff hf hc).mp hxc)
  have hLabelEx {x : ZFSet.{0}} (hx : x ∈ a) : ∃ n : ℕ, label x (zfNat n) := by
    have hex : ∃ n, ∃ b ∈ a, index b = n ∧ x ∈ apply r b :=
      ⟨index x, x, hx, rfl, hcover x hx⟩
    obtain ⟨b, hb, hbn, hxb⟩ := Nat.find_spec hex
    exact ⟨Nat.find hex, hLabelNat.mpr ⟨b, hb, hbn, hxb, fun c hc hcn hxc =>
      (Nat.not_lt_of_ge (Nat.find_min' hex ⟨c, hc, rfl, hxc⟩)) hcn⟩⟩
  have hLabelUnique {x : ZFSet.{0}} {n m : ℕ} (hn : label x (zfNat n)) (hm : label x (zfNat m)) :
      n = m := by
    obtain ⟨b, hb, rfl, hxb, hminb⟩ := hLabelNat.mp hn
    obtain ⟨c, hc, rfl, hxc, hminc⟩ := hLabelNat.mp hm
    rcases lt_trichotomy (index b) (index c) with h | h | h
    · exact (hminc b hb h hxb).elim
    · exact h
    · exact (hminb c hc h hxc).elim
  let labels (i k : ZFSet.{0}) : Prop := ∃ x ∈ a, graphEntry P D i x ∧ label x k
  have hLabelsDef : Definable2 M labels :=
    (Delta0Pred.bex_const trans haM
      ((definable_graphEntry hPM hd 1 0).and (hLabelDef 0 2))).toDefinable
  obtain ⟨S, hSM, hSsub, hSplit⟩ := split_omega_family hIM ⟨a, ZFSet.mem_insert a a⟩
    (isCountableIn_of_mem_aleph1In hI) hLabelsDef
  let U := ZFSet.sep (fun x => ∃ k ∈ S, label x k) a
  have hUDef : Definable1 M (fun x => ∃ k ∈ S, label x k) :=
    (Delta0Pred.bex_const trans hSM (hLabelDef 1 0)).toDefinable
  have hUM : U ∈ M := sep_mem_of_definable hUDef haM
  have hU {x : ZFSet.{0}} {n : ℕ} (hx : x ∈ a) (hn : label x (zfNat n)) :
      x ∈ U ↔ zfNat n ∈ S := by
    constructor
    · intro hxU
      obtain ⟨k, hkS, hkL⟩ := (ZFSet.mem_sep.mp hxU).2
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hSsub hkS)
      rwa [hLabelUnique hkL hn] at hkS
    · intro hnS
      exact ZFSet.mem_sep.mpr ⟨hx, zfNat n, hnS, hn⟩
  refine ⟨U, hUM, ZFSet.sep_subset, ?_, ?_⟩
  · intro b hb
    refine ⟨early (index b), hEarlyFinite _, hEarlySub _, fun x hxb y hyb hAgree => ?_⟩
    have hx := hrsub b hb hxb
    have hy := hrsub b hb hyb
    obtain ⟨n, hxn⟩ := hLabelEx hx
    obtain ⟨c, hc, hcn, hxc, hBefore⟩ := hLabelNat.mp hxn
    have hnb : n ≤ index b := le_of_not_gt fun h => hBefore b hb h hxb
    have hyn : label y (zfNat n) := hLabelNat.mpr
      ⟨c, hc, hcn, (hAgree c ⟨hc, hcn ▸ hnb⟩).mp hxc, fun d hd hdn hyd =>
        hBefore d hd hdn ((hAgree d ⟨hd, hdn.le.trans hnb⟩).mpr hyd)⟩
    exact (hU hx hxn).trans (hU hy hyn).symm
  · intro i hi hLarge
    have hDsub : apply D i ⊆ a := (hdsub i (hiκ hi)).trans (hiSub hi)
    have hWide : ∀ k ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, k ∈ j ∧ labels i j := by
      intro k hk
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨x, hxD, hAvoid⟩ := hLarge (early n) (hEarlyFinite n) (hEarlySub n)
      obtain ⟨m, hm⟩ := hLabelEx (hDsub hxD)
      obtain ⟨b, hb, hbm, hxb, _⟩ := hLabelNat.mp hm
      have hnm : n < m := lt_of_not_ge fun h => hAvoid b ⟨hb, hbm ▸ h⟩ hxb
      exact ⟨zfNat m, zfNat_mem_omega m, zfNat_mem_iff.mpr hnm,
        x, hDsub hxD, (graphEntry_iff hdf (hiκ hi)).mpr hxD, hm⟩
    obtain ⟨hLeft, hRight⟩ := hSplit i hi hWide
    have hWitness {B : Set ZFSet.{0}} (hB : B ⊆ a.toSet) {n m : ℕ}
        (hBound : ∀ b ∈ B, index b ≤ n) (hm : n < m) (hmL : labels i (zfNat m)) :
        ∃ x ∈ apply D i, (x ∈ U ↔ zfNat m ∈ S) ∧ ∀ b ∈ B, x ∉ apply r b := by
      obtain ⟨x, hx, hxD, hxm⟩ := hmL
      obtain ⟨_, _, _, _, hBefore⟩ := hLabelNat.mp hxm
      exact ⟨x, (graphEntry_iff hdf (hiκ hi)).mp hxD, hU hx hxm,
        fun b hb => hBefore b (hB hb) ((hBound b hb).trans_lt hm)⟩
    constructor
    · intro B hBF hB
      obtain ⟨n, hBound⟩ := (hBF.image index).bddAbove
      obtain ⟨k, hk, hnk, hkL⟩ := hLeft (zfNat n) (zfNat_mem_omega n)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hSsub hk)
      obtain ⟨x, hx, hxu, hAvoid⟩ := hWitness hB
        (fun b hb => hBound (Set.mem_image_of_mem _ hb)) (zfNat_mem_iff.mp hnk) hkL
      exact ⟨x, ZFSet.mem_inter.mpr ⟨hx, hxu.mpr hk⟩, hAvoid⟩
    · intro B hBF hB
      obtain ⟨n, hBound⟩ := (hBF.image index).bddAbove
      obtain ⟨k, hk, hnk, hkL, hkS⟩ := hRight (zfNat n) (zfNat_mem_omega n)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨x, hx, hxu, hAvoid⟩ := hWitness hB
        (fun b hb => hBound (Set.mem_image_of_mem _ hb)) (zfNat_mem_iff.mp hnk) hkL
      exact ⟨x, ZFSet.mem_sdiff.mpr ⟨hx, fun hxU => hkS (hxu.mp hxU)⟩, hAvoid⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_018

-- Source: PerfectNormal/Stage.lean
section _Consolidated_019

/-!
# Definability of a stage of the Ostaszewski construction

Finite tests can be checked using internal finite sets because the model is transitive.
The next block must decide its trace on each earlier block using finitely many coordinates.
It splits each guess that still escapes every finite family of earlier blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T A : ZFSet.{0}}

/-- Quantification over a graph value is bounded by the ambient model. -/
private theorem ball_val {P : (ℕ → ZFSet.{0}) → Prop} (r b : ℕ) (hp : DefinablePred M P) :
    DefinablePred M (fun ρ ↦ ∀ x ∈ apply (ρ r) (ρ b), P (envCons x ρ)) := by
  refine (DefinablePred.all ((mem_apply_def M 0 (r + 1) (b + 1)).imp hp)).of_iff
    fun ρ hρ ↦ ?_
  exact ⟨fun h x hx ↦ h x (trans (apply_mem (hρ r) (hρ b)) hx) hx,
    fun h x _ hx ↦ h x hx⟩

/-- The finite decision condition is definable in the old graph and new block. -/
theorem decided_def (M : Set ZFSet.{0}) [TransitiveModel M] : Definable3 M Decided := by
  have body : DefinablePred M (fun ρ ↦ ∀ b ∈ ρ 0, ∃ B ∈ M, IsFiniteIn M B ∧ B ⊆ ρ 0 ∧
      ∀ x ∈ apply (ρ 1) b, ∀ y ∈ apply (ρ 1) b,
        (∀ c ∈ B, x ∈ apply (ρ 1) c ↔ y ∈ apply (ρ 1) c) → (x ∈ ρ 2 ↔ y ∈ ρ 2)) :=
    DefinablePred.ball trans 0 (DefinablePred.ex (DefinablePred.and definable1_isFiniteIn
      ((Delta0Pred.subset trans nonempty 0 2).toDefinable.and
        (ball_val 3 1 (ball_val 4 2
          ((DefinablePred.ball trans 2 ((mem_apply_def M 2 6 0).iff
            (mem_apply_def M 1 6 0))).imp
              ((DefinablePred.mem nonempty 1 6).iff (DefinablePred.mem nonempty 0 6))))))))
  refine body.of_iff fun ρ hρ ↦ ?_
  constructor
  · intro h b hb
    obtain ⟨B, hm, hf, hs, hd⟩ := h b hb
    exact ⟨B.toSet, (finite_internal_iff hm).mp hf, hs, hd⟩
  · intro h b hb
    obtain ⟨B, hf, hs, hd⟩ := h b hb
    obtain ⟨C, hm, rfl, hcf⟩ := realize_finite_aux hf fun _ hc ↦ trans (hρ 0) (hs hc)
    exact ⟨C, hm, hcf, hs, hd⟩

/-- Definability of largeness for any family E with definable membership. -/
private theorem large_def (a r : ℕ) (E : (ℕ → ZFSet.{0}) → ZFSet.{0})
    (he : ∀ ρ, (∀ i, ρ i ∈ M) → E ρ ∈ M)
    (hd : DefinablePred M (fun ρ ↦ ρ 0 ∈ E (fun i ↦ ρ (i + 1)))) :
    DefinablePred M (fun ρ ↦ Large (ρ a) (ρ r) (E ρ)) := by
  have aux : DefinablePred M (fun ρ ↦ ∀ B ∈ M, IsFiniteIn M B → B ⊆ ρ a →
      ∃ x ∈ M, x ∈ E ρ ∧ ∀ b ∈ B, x ∉ apply (ρ r) b) :=
    DefinablePred.all (DefinablePred.imp definable1_isFiniteIn
      ((Delta0Pred.subset trans nonempty 0 (a + 1)).toDefinable.imp
        (DefinablePred.ex ((hd.reindex (fun | 0 => 0 | n + 1 => n + 2)).and
          (DefinablePred.ball trans 1 (mem_apply_def M 1 (r + 3) 0).not)))))
  refine aux.of_iff fun ρ hρ ↦ ?_
  constructor
  · intro h B hf hs
    obtain ⟨C, hm, rfl, hcf⟩ := realize_finite_aux hf fun _ hc ↦ trans (hρ a) (hs hc)
    obtain ⟨x, _, hx, hy⟩ := h C hm hcf hs
    exact ⟨x, hx, hy⟩
  · intro h B hm hf hs
    obtain ⟨x, hx, hy⟩ := h B.toSet ((finite_internal_iff hm).mp hf) hs
    exact ⟨x, trans (he ρ hρ) hx, hx, hy⟩

/-- Requirements at a stage for one prediction of the diamond sequence. -/
def SplitsGuess (D a r U i : ZFSet.{0}) : Prop :=
  Large a r (apply D i) → Large a r (apply D i ∩ U) ∧ Large a r (apply D i \ U)

private theorem splits_def {D : ZFSet.{0}} (hd : D ∈ M) (a r u i : ℕ) :
    DefinablePred M (fun ρ ↦ SplitsGuess D (ρ a) (ρ r) (ρ u) (ρ i)) := by
  have hm : DefinablePred M (fun ρ ↦ ρ 0 ∈ apply D (ρ (i + 1))) :=
    (mem_apply_def M 1 0 (i + 2)).spec hd
  have h₁ := large_def a r (fun ρ ↦ apply D (ρ i)) (fun _ h ↦ apply_mem hd (h i)) hm
  have h₂ := large_def a r (fun ρ ↦ apply D (ρ i) ∩ ρ u)
    (fun _ h ↦ inter_mem (apply_mem hd (h i)) (h u))
    ((hm.and (DefinablePred.mem nonempty 0 (u + 1))).of_iff fun _ _ ↦ ZFSet.mem_inter.symm)
  have h₃ := large_def a r (fun ρ ↦ apply D (ρ i) \ ρ u)
    (fun _ h ↦ sdiff_mem (apply_mem hd (h i)) (h u))
    ((hm.and (DefinablePred.mem nonempty 0 (u + 1)).not).of_iff fun _ _ ↦ ZFSet.mem_sdiff.symm)
  exact h₁.imp (h₂.and h₃)

/-- The new block contains its own index, contains no later points, and splits
every still-large prediction up to and including the present stage. -/
def Stage (D a r U : ZFSet.{0}) : Prop :=
  a ∈ U ∧ U ⊆ insert a a ∧ Decided a r U ∧ ∀ i ∈ insert a a, SplitsGuess D a r U i

theorem stage_def {D : ZFSet.{0}} (hd : D ∈ M) : Definable3 M (Stage D) := by
  have hsub : DefinablePred M (fun ρ ↦ ρ 2 ⊆ insert (ρ 0) (ρ 0)) :=
    (DefinablePred.ball trans 2 ((DefinablePred.eq nonempty 0 1).or
      (DefinablePred.mem nonempty 0 1))).of_iff fun _ _ ↦
        forall_congr' fun _ ↦ imp_congr_right fun _ ↦ ZFSet.mem_insert_iff.symm
  have hall : DefinablePred M (fun ρ ↦ ∀ i ∈ insert (ρ 0) (ρ 0),
      SplitsGuess D (ρ 0) (ρ 1) (ρ 2) i) := by
    refine ((splits_def hd 0 1 2 0).and
      (DefinablePred.ball trans 0 (splits_def hd 1 2 3 0))).of_iff fun ρ _ ↦ ?_
    exact ⟨fun ⟨h, h'⟩ i hi ↦ (ZFSet.mem_insert_iff.mp hi).elim (fun e ↦ e.symm ▸ h) (h' i),
      fun h ↦ ⟨h _ (ZFSet.mem_insert _ _), fun _ hi ↦ h _ (ZFSet.mem_insert_of_mem _ hi)⟩⟩
  exact (DefinablePred.mem nonempty 0 2).and (hsub.and (DefinablePred.and (decided_def M) hall))

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_019

-- Source: PerfectNormal/Classes.lean
section _Consolidated_020

/-!
# Countable choices of coordinates in a Souslin order

For an equivalence relation on the nodes, consider those nodes whose entire
extension cone belongs to one class. Distinct classes give incomparable
nodes, so a countable set represents all classes containing such a cone.
In each represented class we can then choose countably many cofinal points.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]

variable {L B : ZFSet.{0}} {r Q : ZFSet.{0} → ZFSet.{0} → Prop}

/-- Countably many representatives suffice for all monochromatic cones. -/
theorem cone_representatives (hl : L ∈ M) (hs : IsBinarySouslinTreeIn M L)
    (hq : Definable2 M Q) (heq : Equivalence Q) :
    ∃ B ∈ M, B ⊆ L ∧ IsCountableIn M B ∧
      ∀ t ∈ L, (∀ u ∈ L, t ⊆ u → Q t u) → ∃ b ∈ B, Q t b := by
  let A := ZFSet.sep (fun t ↦ ∀ u ∈ L, t ⊆ u → Q t u) L
  have ha : A ∈ M := by
    apply sep_mem_of_definable _ hl
    exact DefinablePred.ball_const trans hl
      ((Delta0Pred.subset trans nonempty 1 0).toDefinable.imp
        (DefinablePred.reindex hq (fun | 0 => 1 | _ => 0)))
  have hal : A ⊆ L := ZFSet.sep_subset
  by_contra hn
  apply tree_obstruction hs ha hal (show Definable2 M (fun t u ↦ ¬ Q t u) from
    DefinablePred.not hq)
  · intro i hi j hj h
    exact ⟨fun hij ↦ h ((ZFSet.mem_sep.mp hi).2 j (hal hj) hij),
      fun hji ↦ h (heq.symm ((ZFSet.mem_sep.mp hj).2 i (hal hi) hji))⟩
  intro C hc hca hcc
  by_contra h
  apply hn
  refine ⟨C, hc, hca.trans hal, hcc, fun t ht hmono ↦ ?_⟩
  by_contra hnone
  exact h ⟨t, ZFSet.mem_sep.mpr ⟨ht, hmono⟩,
    fun x hx hxt ↦ hnone ⟨x, hx, heq.symm hxt⟩⟩

/-- Simultaneous cofinal subsets in the classes meeting a countable set.
The union of the choices still belongs to the model. -/
theorem cofinal_classes
    (hl : L ∈ M) (hs : IsBinarySouslinTreeIn M L) (hr : Definable2 M r)
    (irr : ∀ i ∈ L, ¬ r i i)
    (tr : ∀ i ∈ L, ∀ j ∈ L, ∀ k ∈ L, r i j → r j k → r i k)
    (inside : ∀ a ∈ L, ∀ b ∈ L, r a b → ∃ t ∈ L, ∀ u ∈ L, t ⊆ u → r a u ∧ r u b)
    (hq : Definable2 M Q) (hb : B ∈ M) (hbc : IsCountableIn M B) :
    ∃ E ∈ M, E ⊆ L ∧ IsCountableIn M E ∧
      ∀ b ∈ B, ∀ x ∈ L, Q b x → ∃ y ∈ E, Q b y ∧ ¬ r y x := by
  let R (b C : ZFSet.{0}) : Prop := IsCountableIn M C ∧
    ∀ x ∈ L, Q b x → ∃ y ∈ C, Q b y ∧ ¬ r y x
  have hd : Definable2 M R :=
    (DefinablePred.reindex (definable1_isCountableIn (M := M)) (fun _ ↦ 1)).and
      (DefinablePred.ball_const trans hl
        ((DefinablePred.reindex hq (fun | 0 => 1 | _ => 0)).imp (DefinablePred.bex trans 2
          ((DefinablePred.reindex hq (fun | 0 => 2 | _ => 0)).and (DefinablePred.not hr)))))
  have hex : ∀ b ∈ B, ∃ C ∈ powersetIn M L, R b C := by
    intro b h
    let A := ZFSet.sep (fun x ↦ Q b x) L
    have hm : A ∈ M := by
      apply sep_mem_of_definable _ hl
      exact DefinablePred.spec hq (trans hb h)
    have hal : A ⊆ L := ZFSet.sep_subset
    obtain ⟨C, hc, hca, hcc, hco⟩ := tree_cofinal hl hs hr irr tr inside hm hal
    refine ⟨C, (mem_powersetIn hl).mpr ⟨hc, hca.trans hal⟩, hcc, fun x hx hbx ↦ ?_⟩
    obtain ⟨y, hy, hny⟩ := hco x (ZFSet.mem_sep.mpr ⟨hx, hbx⟩)
    exact ⟨y, hy, (ZFSet.mem_sep.mp (hca hy)).2, hny⟩
  obtain ⟨D, hm, hds, hc, hhit, hsmall⟩ :=
    selectCountable hb (powersetIn_mem hl) hbc hd hex
  refine ⟨_, sUnion_mem hm, ?_, isCountableIn_sUnion_of_isCountableIn hm hc ?_, ?_⟩
  · intro y hy
    obtain ⟨C, hC, hyc⟩ := ZFSet.mem_sUnion.mp hy
    exact ((mem_powersetIn hl).mp (hds hC)).2 hyc
  · intro C hC
    obtain ⟨_, _, hcc, _⟩ := hsmall C hC
    exact hcc
  · intro b hbb x hx hbx
    obtain ⟨C, hC, _, hco⟩ := hhit b hbb
    obtain ⟨y, hy, h⟩ := hco x hx hbx
    exact ⟨y, ZFSet.mem_sUnion.mpr ⟨C, hC, hy⟩, h⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_020

-- Source: PerfectNormal/CutCompact.lean
section _Consolidated_021

/-!
# Compactness and normality of an interval of cuts

The cuts whose initial segments admit finite subcovers form a set in the model.
Their union is a cut. A basic neighbourhood of that union extends a finite
subcover to all cuts omitting its upper coordinate. If any cut contained
that coordinate, one more open set would extend the subcover to the principal
cut there, contradicting the choice of the union.
Compactness and the clopen basis then separate disjoint closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {L X T a b : ZFSet.{0}} {r : ZFSet.{0} → ZFSet.{0} → Prop}

private def principal (L : ZFSet.{0}) (r : ZFSet.{0} → ZFSet.{0} → Prop) (i : ZFSet.{0}) :
    ZFSet.{0} :=
  ZFSet.sep (fun j ↦ j = i ∨ r j i) L

private theorem principal_mem (s : CutSystem M L X T a b r) {i : ZFSet.{0}}
    (hi : i ∈ L) (hai : a = i ∨ r a i) (hbi : ¬ (b = i ∨ r b i)) :
    principal L r i ∈ X := by
  have him := trans s.hl hi
  have hdef : Definable1 M (fun j ↦ j = i ∨ r j i) :=
    (DefinablePred.eq_const him 0).or
      ((DefinablePred.reindex s.hr (fun | 0 => 1 | _ => 0)).spec him)
  refine (s.cut _).mpr ⟨sep_mem_of_definable hdef s.hl, fun _ hj ↦ (ZFSet.mem_sep.mp hj).1,
    ZFSet.mem_sep.mpr ⟨s.ha, hai⟩, fun h ↦ hbi (ZFSet.mem_sep.mp h).2, ?_⟩
  intro j hj k hk hjk
  obtain ⟨hkL, rfl | hki⟩ := ZFSet.mem_sep.mp hk
  · exact ZFSet.mem_sep.mpr ⟨hj, Or.inr hjk⟩
  · exact ZFSet.mem_sep.mpr ⟨hj, Or.inr (s.tr j hj k hkL i hi hjk hki)⟩

private theorem principal_subset (s : CutSystem M L X T a b r) {i d : ZFSet.{0}}
    (hd : d ∈ X) (hi : i ∈ d) : principal L r i ⊆ d := by
  intro j hj
  obtain ⟨hjL, rfl | hji⟩ := ZFSet.mem_sep.mp hj
  · exact hi
  · exact ((s.cut _).mp hd).2.2.2.2 j hjL _ hi hji

private def FiniteInitialCover (M : Set ZFSet.{0}) (X F d : ZFSet.{0}) : Prop :=
  ∃ G ∈ M, G ⊆ F ∧ IsFiniteIn M G ∧ ∀ e ∈ X, e ⊆ d → ∃ U ∈ G, e ∈ U

private theorem definable_finiteInitialCover {F : ZFSet.{0}} (hx : X ∈ M) (hf : F ∈ M) :
    Definable1 M (FiniteInitialCover M X F) := by
  have hsub := (Delta0Pred.subset trans nonempty 1 0).spec hf
  have hfin : DefinablePred M (fun ρ ↦ IsFiniteIn M (ρ 0)) := definable1_isFiniteIn
  have hcover := DefinablePred.ball_const trans hx
    ((Delta0Pred.subset trans nonempty 0 2).toDefinable.imp
      (DefinablePred.bex trans 1 (DefinablePred.mem nonempty 1 0)))
  exact (hsub.toDefinable.and (hfin.and hcover)).ex

private theorem insert_cover {F G U : ZFSet.{0}} (hf : F ∈ M) (hg : G ∈ M)
    (hgf : G ⊆ F) (hfin : IsFiniteIn M G) (hu : U ∈ F) :
    insert U G ∈ M ∧ insert U G ⊆ F ∧ IsFiniteIn M (insert U G) := by
  have hum := trans hf hu
  refine ⟨insert_mem hum hg, ?_, isFiniteIn_insert hum hg hfin⟩
  intro V hv
  rcases ZFSet.mem_insert_iff.mp hv with rfl | hv
  · exact hu
  · exact hgf hv

/-- The interval of internal cuts is compact in the model. -/
theorem CutSystem.compact (s : CutSystem M L X T a b r) : CompactIn M X T false := by
  classical
  intro F hf hF
  obtain ⟨hFT, hcov⟩ := hF
  let D := ZFSet.sep (FiniteInitialCover M X F) X
  have hD : D ∈ M := sep_mem_of_definable (definable_finiteInitialCover s.hx hf) s.hx
  let d₀ := principal L r a
  have hd₀ : d₀ ∈ X := principal_mem s s.ha (Or.inl rfl) (by
    rintro (h | h)
    · exact s.irr a s.ha (h ▸ s.hab)
    · exact s.irr a s.ha (s.tr a s.ha b s.hb a s.ha s.hab h))
  have hd₀D : d₀ ∈ D := by
    obtain ⟨U, hu, hd₀U⟩ := hcov d₀ hd₀
    refine ZFSet.mem_sep.mpr ⟨hd₀,
      {U}, singleton_mem (trans hf hu), ?_, ?_, ?_⟩
    · intro W hW
      exact (ZFSet.mem_singleton.mp hW).symm ▸ hu
    · have hEq : insert U (∅ : ZFSet.{0}) = {U} := by
        ext W
        simp only [ZFSet.mem_insert_iff, ZFSet.notMem_empty, or_false, ZFSet.mem_singleton]
      rw [← hEq]
      exact isFiniteIn_insert (trans hf hu) (empty_mem M) isFiniteIn_empty
    · intro d hd hdd₀
      have hEq := le_antisymm hdd₀ (principal_subset s hd ((s.cut _).mp hd).2.2.1)
      exact ⟨U, ZFSet.mem_singleton.mpr rfl, hEq ▸ hd₀U⟩
  let d := ZFSet.sUnion D
  have hd : d ∈ X := by
    refine (s.cut _).mpr ⟨sUnion_mem hD, ?_, ?_, ?_, ?_⟩
    · intro i hi
      obtain ⟨e, he, hie⟩ := ZFSet.mem_sUnion.mp hi
      exact ((s.cut _).mp (ZFSet.mem_sep.mp he).1).2.1 hie
    · exact ZFSet.mem_sUnion.mpr ⟨d₀, hd₀D, ((s.cut _).mp hd₀).2.2.1⟩
    · intro h
      obtain ⟨e, he, hbe⟩ := ZFSet.mem_sUnion.mp h
      exact ((s.cut _).mp (ZFSet.mem_sep.mp he).1).2.2.2.1 hbe
    · intro i hi j hj hij
      obtain ⟨e, he, hje⟩ := ZFSet.mem_sUnion.mp hj
      exact ZFSet.mem_sUnion.mpr ⟨e, he,
        ((s.cut _).mp (ZFSet.mem_sep.mp he).1).2.2.2.2 i hi j hje hij⟩
  obtain ⟨U, hu, hdU⟩ := hcov d hd
  obtain ⟨i, hid, j, hj, hjd, hU⟩ := s.basic U (hFT hu) d hdU
  obtain ⟨p, hp, hip⟩ := ZFSet.mem_sUnion.mp hid
  obtain ⟨hpX, G, hg, hgf, hfin, hG⟩ := ZFSet.mem_sep.mp hp
  obtain ⟨hH, hHf, hHfin⟩ := insert_cover hf hg hgf hfin hu
  have hHcov (e : ZFSet.{0}) (he : e ∈ X) (hje : j ∉ e) :
      ∃ V ∈ insert U G, e ∈ V := by
    rcases s.compare he hpX with hep | hpe
    · obtain ⟨V, hv, hev⟩ := hG e he hep
      exact ⟨V, ZFSet.mem_insert_of_mem U hv, hev⟩
    · exact ⟨U, ZFSet.mem_insert U G, hU e he (hpe hip) hje⟩
  have hNo (e : ZFSet.{0}) (he : e ∈ X) : j ∉ e := by
    intro hje
    let q := principal L r j
    have hqX : q ∈ X := principal_mem s hj
      (Or.inr (by
        have ha := ((s.cut _).mp hd).2.2.1
        rcases s.total a s.ha j hj (fun h ↦ hjd (h ▸ ha)) with haj | hja
        · exact haj
        · exact (hjd (((s.cut _).mp hd).2.2.2.2 j hj a ha hja)).elim))
      (by
        rintro (h | h)
        · exact ((s.cut _).mp he).2.2.2.1 (h.symm ▸ hje)
        · exact ((s.cut _).mp he).2.2.2.1 (((s.cut _).mp he).2.2.2.2 b s.hb j hje h))
    obtain ⟨V, hv, hqV⟩ := hcov q hqX
    obtain ⟨hI, hIf, hIfin⟩ := insert_cover hf hH hHf hHfin hv
    have hqD : q ∈ D := ZFSet.mem_sep.mpr ⟨hqX, _, hI, hIf, hIfin, by
      intro e he heq
      by_cases hje : j ∈ e
      · have heq' := le_antisymm heq (principal_subset s he hje)
        exact ⟨V, ZFSet.mem_insert _ _, heq' ▸ hqV⟩
      · obtain ⟨W, hw, hew⟩ := hHcov e he hje
        exact ⟨W, ZFSet.mem_insert_of_mem V hw, hew⟩⟩
    exact hjd (ZFSet.mem_sUnion.mpr ⟨q, hqD, ZFSet.mem_sep.mpr ⟨hj, Or.inl rfl⟩⟩)
  exact ⟨insert U G, hH, hHf, fun e he ↦ hHcov e he (hNo e he),
    (isFiniteIn_iff_exists_hasInjectionIn_omega hH).mp hHfin⟩

private theorem open_of_neighbourhoods (s : CutSystem M L X T a b r)
    {A : ZFSet.{0}} (ha : A ∈ M)
    (h : ∀ p ∈ A, ∃ U ∈ T, p ∈ U ∧ U ⊆ A) : A ∈ T := by
  let F := ZFSet.sep (fun U ↦ U ⊆ A) T
  have hdef : Definable1 M (fun U ↦ U ⊆ A) :=
    ((Delta0Pred.subset trans nonempty 1 0).spec ha).toDefinable
  have hf : F ∈ M := sep_mem_of_definable hdef s.ht
  have heq : ZFSet.sUnion F = A := by
    refine ZFSet.ext (fun p ↦ ⟨?_, ?_⟩)
    · intro hp
      obtain ⟨U, hu, hpU⟩ := ZFSet.mem_sUnion.mp hp
      exact (ZFSet.mem_sep.mp hu).2 hpU
    · intro hp
      obtain ⟨U, hu, hpU, huA⟩ := h p hp
      exact ZFSet.mem_sUnion.mpr ⟨U, ZFSet.mem_sep.mpr ⟨hu, huA⟩, hpU⟩
  rw [← heq]
  exact union_open s.top hf (fun _ hu ↦ (ZFSet.mem_sep.mp hu).1)

private theorem clopen_neighbourhood (s : CutSystem M L X T a b r) {U d : ZFSet.{0}}
    (hu : U ∈ T) (hd : d ∈ U) : ∃ W ∈ T, X \ W ∈ T ∧ d ∈ W ∧ W ⊆ U := by
  classical
  have hdX := s.top.2.1 U hu hd
  obtain ⟨i, hi, j, hj, hjd, hU⟩ := s.basic U hu d hd
  have hiL := ((s.cut _).mp hdX).2.1 hi
  obtain ⟨W, hw, hW⟩ := s.top.2.2.1 _ (s.neg j hj) _ (s.pos i hiL)
  have hmem (e : ZFSet.{0}) (he : e ∈ X) : e ∈ W ↔ i ∈ e ∧ j ∉ e := by
    simpa only [ZFSet.mem_sep, he, true_and] using hW e he
  refine ⟨W, hw, ?_, (hmem d hdX).mpr ⟨hi, hjd⟩, fun e he ↦ ?_⟩
  · apply open_of_neighbourhoods s (sdiff_mem s.hx (trans s.ht hw))
    intro e he
    obtain ⟨heX, hne⟩ := ZFSet.mem_sdiff.mp he
    by_cases hie : i ∈ e
    · have hje : j ∈ e := by
        by_contra hj'
        exact hne ((hmem e heX).mpr ⟨hie, hj'⟩)
      refine ⟨_, s.pos j hj, ZFSet.mem_sep.mpr ⟨heX, hje⟩, ?_⟩
      intro p hp
      obtain ⟨hpX, hjp⟩ := ZFSet.mem_sep.mp hp
      exact ZFSet.mem_sdiff.mpr ⟨hpX, fun hpW ↦ ((hmem p hpX).mp hpW).2 hjp⟩
    · refine ⟨_, s.neg i hiL, ZFSet.mem_sep.mpr ⟨heX, hie⟩, ?_⟩
      intro p hp
      obtain ⟨hpX, hip⟩ := ZFSet.mem_sep.mp hp
      exact ZFSet.mem_sdiff.mpr ⟨hpX, fun hpW ↦ hip ((hmem p hpX).mp hpW).1⟩
  · have heX := s.top.2.1 W hw he
    exact hU e heX ((hmem e heX).mp he).1 ((hmem e heX).mp he).2

/-- Compactness and the clopen basis give normality of the interval of cuts. -/
theorem CutSystem.normal (s : CutSystem M L X T a b r)
    (hk : CompactIn M X T false) : NormalIn X T := by
  classical
  intro U hu V hv hUV
  let F := ZFSet.sep (fun W ↦ (W ⊆ U ∨ W ⊆ V) ∧
    ∃ Y ∈ T, ∀ p ∈ X, p ∈ Y ↔ p ∉ W) T
  have hsub (A : ZFSet.{0}) (ha : A ∈ M) : Definable1 M (fun W ↦ W ⊆ A) :=
    ((Delta0Pred.subset trans nonempty 1 0).spec ha).toDefinable
  have hdef : Definable1 M (fun W ↦ (W ⊆ U ∨ W ⊆ V) ∧
      ∃ Y ∈ T, ∀ p ∈ X, p ∈ Y ↔ p ∉ W) :=
    (DefinablePred.or (hsub U (trans s.ht hu)) (hsub V (trans s.ht hv))).and
      (DefinablePred.bex_const trans s.ht
        (DefinablePred.ball_const trans s.hx
          ((DefinablePred.mem nonempty 0 1).iff (DefinablePred.mem nonempty 0 2).not)))
  have hf : F ∈ M := sep_mem_of_definable hdef s.ht
  have hfT : F ⊆ T := fun _ hw ↦ (ZFSet.mem_sep.mp hw).1
  have hfCover : Covers X F := by
    intro p hp
    have hAdd {A : ZFSet.{0}} (ha : A ∈ T) (hpA : p ∈ A)
        (hA : ∀ W ⊆ A, W ⊆ U ∨ W ⊆ V) : ∃ W ∈ F, p ∈ W := by
      obtain ⟨W, hw, hWc, hpW, hWA⟩ := clopen_neighbourhood s ha hpA
      exact ⟨W, ZFSet.mem_sep.mpr ⟨hw, hA W hWA, X \ W, hWc, fun p hp ↦ by
        simp only [ZFSet.mem_sdiff, hp, true_and]⟩, hpW⟩
    rcases hUV p hp with hpV | hpU
    · exact hAdd hv hpV (fun _ h ↦ Or.inr h)
    · exact hAdd hu hpU (fun _ h ↦ Or.inl h)
  obtain ⟨G, hg, hgF, hgCover, hgFin⟩ := hk F hf ⟨hfT, hfCover⟩
  let H := ZFSet.sep (fun W ↦ W ⊆ U) G
  have hh : H ∈ M := sep_mem_of_definable (hsub U (trans s.ht hu)) hg
  have hhG : H ⊆ G := fun _ hw ↦ (ZFSet.mem_sep.mp hw).1
  have hhFin := isFiniteIn_of_subset hh hg hhG ((isFiniteIn_iff_exists_hasInjectionIn_omega hg).mpr
    hgFin)
  let A := ZFSet.sUnion H
  have ha : A ∈ T := union_open s.top hh (fun _ hw ↦ hfT (hgF (hhG hw)))
  have haU : A ⊆ U := by
    intro p hp
    obtain ⟨W, hw, hpW⟩ := ZFSet.mem_sUnion.mp hp
    exact (ZFSet.mem_sep.mp hw).2 hpW
  have hb : X \ A ∈ T := by
    apply open_of_neighbourhoods s (sdiff_mem s.hx (sUnion_mem hh))
    intro p hp
    obtain ⟨hpX, hpA⟩ := ZFSet.mem_sdiff.mp hp
    obtain ⟨B, hB, hpB, hAvoid⟩ := avoid_finite s.top hpX hhFin (by
      intro W hw
      obtain ⟨Y, hy, hY⟩ := (ZFSet.mem_sep.mp (hgF (hhG hw))).2.2
      refine ⟨Y, hy, (hY p hpX).mpr (fun hpW ↦ hpA (ZFSet.mem_sUnion.mpr ⟨W, hw, hpW⟩)),
        fun q hq ↦ (hY q (s.top.2.1 Y hy hq)).mp hq⟩)
    refine ⟨B, hB, hpB, fun q hq ↦ ZFSet.mem_sdiff.mpr ⟨s.top.2.1 B hB hq, ?_⟩⟩
    intro hqA
    obtain ⟨W, hw, hqW⟩ := ZFSet.mem_sUnion.mp hqA
    exact hAvoid W hw q hq hqW
  refine ⟨A, ha, X \ A, hb, ?_, ?_, fun _ _ hp ↦ (ZFSet.mem_sdiff.mp hp.1).2 hp.2⟩
  · intro p hp
    by_cases hpV : p ∈ V
    · exact Or.inl hpV
    · obtain ⟨W, hw, hpW⟩ := hgCover p hp
      have hwU : W ⊆ U := ((ZFSet.mem_sep.mp (hgF hw)).2.1).resolve_right
        (fun hwV ↦ hpV (hwV hpW))
      exact Or.inr (ZFSet.mem_sUnion.mpr ⟨W, ZFSet.mem_sep.mpr ⟨hw, hwU⟩, hpW⟩)
  · intro p hp
    by_cases hpU : p ∈ U
    · exact Or.inl hpU
    · exact Or.inr (ZFSet.mem_sdiff.mpr ⟨hp, fun hpA ↦ hpU (haU hpA)⟩)

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_021

-- Source: PerfectNormal/CutCountable.lean
section _Consolidated_022

/-!
# Countable unions of basic intervals of cuts

A countable set of coordinates determines only countably many basic intervals. The complement
of their union is the intersection of the corresponding open complements.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {L X T a b : ZFSet.{0}} {r : ZFSet.{0} → ZFSet.{0} → Prop}

/-- If a countable set of coordinates supplies basic neighbourhoods covering an open set, its
complement is an internal countable intersection of opens. -/
theorem CutSystem.gdelta_of_countable (s : CutSystem M L X T a b r) {U E : ZFSet.{0}}
    (hu : U ∈ T) (he : E ∈ M) (hes : E ⊆ L) (hec : IsCountableIn M E)
    (hcov : ∀ d ∈ U, ∃ i ∈ E, ∃ j ∈ E, i ∈ d ∧ j ∉ d ∧
      ∀ e ∈ X, i ∈ e → j ∉ e → e ∈ U) :
    ∃ F ∈ M, F ⊆ T ∧ IsCountableIn M F ∧ ∀ p ∈ X, p ∉ U ↔ ∀ V ∈ F, p ∈ V := by
  let Good : ZFSet.{0} → ZFSet.{0} → Prop := fun i j ↦ ∀ d ∈ X, i ∈ d → j ∉ d → d ∈ U
  have hGood : Definable2 M Good := DefinablePred.ball_const trans s.hx
    ((DefinablePred.mem nonempty 1 0).imp ((DefinablePred.mem nonempty 2 0).not.imp
      (DefinablePred.mem_const (trans s.ht hu) 0)))
  let P := ZFSet.pairSep Good E E
  have hP : P ∈ M := pairSep_mem hGood he he
  have hPc : IsCountableIn M P := isCountableIn_of_subset hP (prod_mem he he) (by
    intro p hp
    obtain ⟨i, hi, j, hj, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩) (isCountableIn_prod he he hec hec)
  let R : ZFSet.{0} → ZFSet.{0} → Prop := fun p V ↦
    ∃ i ∈ E, ∃ j ∈ E, p = ZFSet.pair i j ∧ ∀ d ∈ X, d ∈ V ↔ i ∉ d ∨ j ∈ d
  have hR : Definable2 M R := (Delta0Pred.bex_const trans he
    (Delta0Pred.bex_const trans he ((Delta0Pred.isPair trans nonempty 1 0 2).and
      (Delta0Pred.ball_const trans s.hx ((Delta0Pred.mem nonempty 0 4).iff
        ((Delta0Pred.mem nonempty 2 0).not.or (Delta0Pred.mem nonempty 1 0))))))).toDefinable
  have hex : ∀ p ∈ P, ∃ V ∈ T, R p V := by
    intro p hp
    obtain ⟨i, hi, j, hj, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
    have hi' := s.neg i (hes hi)
    have hj' := s.pos j (hes hj)
    let D : ZFSet.{0} := {ZFSet.sep (fun d ↦ i ∉ d) X, ZFSet.sep (fun d ↦ j ∈ d) X}
    have hD : D ∈ M := upair_mem (trans s.ht hi') (trans s.ht hj')
    have hDT : D ⊆ T := fun _ h ↦ (ZFSet.mem_pair.mp h).elim
      (fun h' ↦ h'.symm ▸ hi') (fun h' ↦ h'.symm ▸ hj')
    refine ⟨ZFSet.sUnion D, union_open s.top hD hDT, i, hi, j, hj, rfl, fun d hd ↦ ?_⟩
    constructor
    · intro h
      obtain ⟨W, hw, hdW⟩ := ZFSet.mem_sUnion.mp h
      rcases ZFSet.mem_pair.mp hw with rfl | rfl
      · exact Or.inl (ZFSet.mem_sep.mp hdW).2
      · exact Or.inr (ZFSet.mem_sep.mp hdW).2
    · intro h
      rcases h with h | h
      · exact ZFSet.mem_sUnion.mpr ⟨ZFSet.sep (fun d ↦ i ∉ d) X,
          ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.mem_sep.mpr ⟨hd, h⟩⟩
      · exact ZFSet.mem_sUnion.mpr ⟨ZFSet.sep (fun d ↦ j ∈ d) X,
          ZFSet.mem_pair.mpr (Or.inr rfl), ZFSet.mem_sep.mpr ⟨hd, h⟩⟩
  obtain ⟨F, hf, hFT, hFc, hhit, hall⟩ := selectCountable hP s.ht hPc hR hex
  refine ⟨F, hf, hFT, hFc, fun d hd ↦ ⟨?_, ?_⟩⟩
  · intro hn V hv
    obtain ⟨p, hp, i, _, j, _, rfl, hV⟩ := hall V hv
    obtain ⟨k, _, l, _, heq, hG⟩ := ZFSet.mem_pairSep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact (hV d hd).mpr (or_iff_not_imp_left.mpr fun hi ↦ by
      by_contra hj
      exact hn (hG d hd (of_not_not hi) hj))
  · intro h hu'
    obtain ⟨i, hi, j, hj, hdi, hdj, hG⟩ := hcov d hu'
    have hp : ZFSet.pair i j ∈ P := ZFSet.mem_pairSep.mpr ⟨i, hi, j, hj, rfl, hG⟩
    obtain ⟨V, hv, k, _, l, _, heq, hV⟩ := hhit _ hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ((hV d hd).mp (h V hv)).elim (fun hn ↦ hn hdi) hdj

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_022

-- Source: PerfectNormal/CutNonseparable.lean
section _Consolidated_023

/-!
# Nonseparability of the Souslin interval

An internally countable family of cuts has an internally countable union of
cofinal subsets. A tree interval avoiding that union gives a nonempty basic open
set which misses the family of cuts.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {L X T a b : ZFSet.{0}} {r : ZFSet.{0} → ZFSet.{0} → Prop}

private def CountableCofinal (M : Set ZFSet.{0}) (r : ZFSet.{0} → ZFSet.{0} → Prop)
    (d C : ZFSet.{0}) : Prop :=
  C ⊆ d ∧ IsCountableIn M C ∧ ∀ x ∈ d, ∃ y ∈ C, ¬ r y x

private theorem definable_countableCofinal (hr : Definable2 M r) :
    Definable2 M (CountableCofinal M r) :=
  (Delta0Pred.subset trans nonempty 1 0).toDefinable.and
    ((DefinablePred.reindex (definable1_isCountableIn (M := M)) (fun _ ↦ 1)).and
      (DefinablePred.ball trans 0 (DefinablePred.bex trans 2 (DefinablePred.not hr))))

private theorem countable_cofinal_union {D : ZFSet.{0}} (hl : L ∈ M) (hr : Definable2 M r)
    (hD : D ∈ M) (hDc : IsCountableIn M D)
    (h : ∀ d ∈ D, ∃ C ∈ M, C ⊆ L ∧ CountableCofinal M r d C) :
    ∃ E ∈ M, E ⊆ L ∧ IsCountableIn M E ∧ ∀ d ∈ D, ∃ C, C ⊆ E ∧ CountableCofinal M r d C := by
  obtain ⟨F, hf, hfS, hfC, hhit, hsmall⟩ :=
    selectCountable hD (powersetIn_mem hl) hDc (definable_countableCofinal hr) (by
      intro d hd
      obtain ⟨C, hc, hcL, hdC⟩ := h d hd
      exact ⟨C, (mem_powersetIn hl).mpr ⟨hc, hcL⟩, hdC⟩)
  refine ⟨ZFSet.sUnion F, sUnion_mem hf, ?_,
    isCountableIn_sUnion_of_isCountableIn hf hfC ?_, ?_⟩
  · intro x hx
    obtain ⟨C, hc, hxC⟩ := ZFSet.mem_sUnion.mp hx
    exact ((mem_powersetIn hl).mp (hfS hc)).2 hxC
  · intro C hc
    obtain ⟨_, _, hC⟩ := hsmall C hc
    exact hC.2.1
  · intro d hd
    obtain ⟨C, hc, hC⟩ := hhit d hd
    exact ⟨C, fun _ hy ↦ ZFSet.mem_sUnion.mpr ⟨C, hc, hy⟩, hC⟩

/-- Internally countable sets of cuts fail to meet some nonempty basic open set. -/
theorem CutSystem.nonseparable (s : CutSystem M L X T a b r) (hs : IsBinarySouslinTreeIn M L)
    (inside : ∀ a ∈ L, ∀ b ∈ L, r a b → ∃ t ∈ L, ∀ u ∈ L, t ⊆ u → r a u ∧ r u b)
    (around : ∀ t ∈ L, ∃ a ∈ L, ∃ b ∈ L, r a b ∧ ∀ u ∈ L, r a u → r u b → t ⊆ u) :
    ¬ SeparableIn M X T := by
  rintro ⟨D, hdM, hdX, hdCount, hDense⟩
  obtain ⟨E, he, heL, heC, hE⟩ := countable_cofinal_union s.hl s.hr hdM hdCount (by
    intro d hd
    obtain ⟨hdm, hdL, _⟩ := (s.cut _).mp (hdX hd)
    obtain ⟨C, hc, hcD, hcC, hcd⟩ := tree_cofinal s.hl hs s.hr s.irr s.tr inside hdm hdL
    exact ⟨C, hc, hcD.trans hdL, hcD, hcC, hcd⟩)
  obtain ⟨i, hi, j, hj, hai, hij, hjb, hgap⟩ :=
    tree_gap s.hl hs s.ha s.hb s.hab s.tr inside around he heL heC
  obtain ⟨k, hk, hkCone⟩ := inside i hi j hj hij
  obtain ⟨hik, hkj⟩ := hkCone k hk (fun _ h ↦ h)
  let Q := ZFSet.sep (fun x ↦ r x j) L
  have hdef : Definable1 M (fun x ↦ r x j) :=
    (DefinablePred.reindex s.hr (fun | 0 => 1 | _ => 0)).spec (trans s.hl hj)
  have hQ : Q ∈ X := by
    refine (s.cut _).mpr ⟨sep_mem_of_definable hdef s.hl, fun _ hx ↦ (ZFSet.mem_sep.mp hx).1,
      ZFSet.mem_sep.mpr ⟨s.ha, s.tr a s.ha i hi j hj hai hij⟩, ?_, ?_⟩
    · intro hb
      exact s.irr j hj (s.tr j hj b s.hb j hj hjb (ZFSet.mem_sep.mp hb).2)
    · intro x hx y hy hxy
      obtain ⟨hyL, hyj⟩ := ZFSet.mem_sep.mp hy
      exact ZFSet.mem_sep.mpr ⟨hx, s.tr x hx y hyL j hj hxy hyj⟩
  obtain ⟨U, hu, hU⟩ := s.top.2.2.1 _ (s.neg j hj) _ (s.pos k hk)
  have hQU : Q ∈ U := (hU Q hQ).mpr ⟨ZFSet.mem_sep.mpr ⟨hQ, ZFSet.mem_sep.mpr ⟨hk, hkj⟩⟩,
    ZFSet.mem_sep.mpr ⟨hQ, fun h ↦ s.irr j hj (ZFSet.mem_sep.mp h).2⟩⟩
  obtain ⟨d, hd, hdU⟩ := hDense U hu ⟨Q, hQU, trivial⟩
  have hdX' := hdX hd
  obtain ⟨hdpos, hdneg⟩ := (hU d hdX').mp hdU
  have hkd := (ZFSet.mem_sep.mp hdpos).2
  have hjd := (ZFSet.mem_sep.mp hdneg).2
  obtain ⟨C, hcE, hcD, _, hcd⟩ := hE d hd
  obtain ⟨y, hy, hyk⟩ := hcd k hkd
  have hyE := hcE hy
  have hyL := heL hyE
  have hiy : r i y := by
    by_cases hky : k = y
    · exact hky ▸ hik
    rcases s.total k hk y hyL hky with hky | hyk'
    · exact s.tr i hi k hk y hyL hik hky
    · exact (hyk hyk').elim
  have hyj : r y j := by
    rcases s.total y hyL j hj (fun hyj ↦ hjd (hyj ▸ hcD hy)) with hyj | hjy
    · exact hyj
    · exact (hjd (((s.cut d).mp hdX').2.2.2.2 j hj y (hcD hy) hjy)).elim
  exact hgap y hyE hiy hyj

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_023

-- Source: PerfectNormal/CutTopology.lean
section _Consolidated_024

/-!
# Constructing the topology of an interval of cuts

The interval of cuts and its topology are obtained by separation from internal powersets.
The neighbourhood condition uses one included and one excluded coordinate. Comparable
coordinates allow two neighbourhoods to be refined using the same form of data.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {L a b : ZFSet.{0}} {r : ZFSet.{0} → ZFSet.{0} → Prop}

private def BoundedCut (L a b : ZFSet.{0}) (r : ZFSet.{0} → ZFSet.{0} → Prop)
    (d : ZFSet.{0}) : Prop :=
  a ∈ d ∧ b ∉ d ∧ ∀ i ∈ L, ∀ j ∈ d, r i j → i ∈ d

private theorem definable_boundedCut (hl : L ∈ M) (hr : Definable2 M r)
    (ha : a ∈ L) (hb : b ∈ L) : Definable1 M (BoundedCut L a b r) :=
  (DefinablePred.const_mem (trans hl ha) 0).and
    ((DefinablePred.const_mem (trans hl hb) 0).not.and
      (DefinablePred.ball_const trans hl (DefinablePred.ball trans 1
        ((DefinablePred.reindex hr (fun | 0 => 1 | _ => 0)).imp
          (DefinablePred.mem nonempty 1 2)))))

private def CutOpen (X L U : ZFSet.{0}) : Prop :=
  ∀ d ∈ U, ∃ i ∈ d, ∃ j ∈ L, j ∉ d ∧ ∀ e ∈ X, i ∈ e → j ∉ e → e ∈ U

private theorem definable_cutOpen {X : ZFSet.{0}} (hx : X ∈ M) (hl : L ∈ M) :
    Definable1 M (CutOpen X L) := by
  have hBasic := DefinablePred.ball_const trans hx ((DefinablePred.mem nonempty 2 0).imp
    ((DefinablePred.mem nonempty 1 0).not.imp (DefinablePred.mem nonempty 0 4)))
  exact DefinablePred.ball trans 0 (DefinablePred.bex trans 0
    (DefinablePred.bex_const trans hl ((DefinablePred.mem nonempty 0 2).not.and hBasic)))

/-- Every internally definable strict linear order admits the indicated space of cuts
between two of its points. -/
theorem exists_cutSystem (hl : L ∈ M) (hr : Definable2 M r) (ha : a ∈ L) (hb : b ∈ L)
    (hab : r a b) (irr : ∀ i ∈ L, ¬ r i i)
    (total : ∀ i ∈ L, ∀ j ∈ L, i ≠ j → r i j ∨ r j i)
    (tr : ∀ i ∈ L, ∀ j ∈ L, ∀ k ∈ L, r i j → r j k → r i k) :
    ∃ X T, CutSystem M L X T a b r := by
  classical
  let X := ZFSet.sep (BoundedCut L a b r) (powersetIn M L)
  have hx : X ∈ M := sep_mem_of_definable (definable_boundedCut hl hr ha hb) (powersetIn_mem hl)
  have cut (d : ZFSet.{0}) :
      d ∈ X ↔ d ∈ M ∧ d ⊆ L ∧ a ∈ d ∧ b ∉ d ∧ ∀ i ∈ L, ∀ j ∈ d, r i j → i ∈ d := by
    change d ∈ ZFSet.sep _ _ ↔ _
    rw [ZFSet.mem_sep, mem_powersetIn hl, and_assoc]
    rfl
  let T := ZFSet.sep (CutOpen X L) (powersetIn M X)
  have ht : T ∈ M := sep_mem_of_definable (definable_cutOpen hx hl) (powersetIn_mem hx)
  have hOpen (U : ZFSet.{0}) : U ∈ T ↔ U ∈ M ∧ U ⊆ X ∧ CutOpen X L U := by
    change U ∈ ZFSet.sep _ _ ↔ _
    rw [ZFSet.mem_sep, mem_powersetIn hx, and_assoc]
  have hcoord {i j : ZFSet.{0}} (hi : i ∈ L) (hj : j ∈ L) :
      (∀ d ∈ X, j ∈ d → i ∈ d) ∨ (∀ d ∈ X, i ∈ d → j ∈ d) := by
    by_cases hij : i = j
    · exact Or.inl fun _ _ h ↦ hij.symm ▸ h
    rcases total i hi j hj hij with hij | hji
    · exact Or.inl fun d hd h ↦ ((cut d).mp hd).2.2.2.2 i hi j h hij
    · exact Or.inr fun d hd h ↦ ((cut d).mp hd).2.2.2.2 j hj i h hji
  refine ⟨X, T, hl, hx, ht, hr, ha, hb, hab, irr, total, tr, cut, ⟨?_, ?_, ?_, ?_⟩, ?_, ?_, ?_⟩
  · exact (hOpen X).mpr ⟨hx, fun _ h ↦ h, fun d hd ↦
      ⟨a, ((cut d).mp hd).2.2.1, b, hb, ((cut d).mp hd).2.2.2.1, fun _ he _ _ ↦ he⟩⟩
  · exact fun U hu ↦ ((hOpen U).mp hu).2.1
  · intro U hu V hv
    obtain ⟨huM, huX, hU⟩ := (hOpen U).mp hu
    obtain ⟨hvM, _, hV⟩ := (hOpen V).mp hv
    refine ⟨V ∩ U, (hOpen _).mpr ⟨inter_mem hvM huM,
      fun _ hd ↦ huX (ZFSet.mem_inter.mp hd).2, ?_⟩, fun _ _ ↦ ZFSet.mem_inter⟩
    intro d hd
    obtain ⟨hdV, hdU⟩ := ZFSet.mem_inter.mp hd
    obtain ⟨i, hi, j, hj, hjd, hUi⟩ := hU d hdU
    obtain ⟨i', hi', j', hj', hj'd, hVi⟩ := hV d hdV
    have hdL := ((cut d).mp (huX hdU)).2.1
    have hpos : ∃ k ∈ d, ∀ e ∈ X, k ∈ e → i ∈ e ∧ i' ∈ e := by
      rcases hcoord (hdL hi) (hdL hi') with h | h
      · exact ⟨i', hi', fun e he hk ↦ ⟨h e he hk, hk⟩⟩
      · exact ⟨i, hi, fun e he hk ↦ ⟨hk, h e he hk⟩⟩
    have hneg : ∃ k ∈ L, k ∉ d ∧ ∀ e ∈ X, k ∉ e → j ∉ e ∧ j' ∉ e := by
      rcases hcoord hj hj' with h | h
      · exact ⟨j, hj, hjd, fun e he hk ↦ ⟨hk, fun h' ↦ hk (h e he h')⟩⟩
      · exact ⟨j', hj', hj'd, fun e he hk ↦ ⟨fun h' ↦ hk (h e he h'), hk⟩⟩
    obtain ⟨k, hk, hpos⟩ := hpos
    obtain ⟨l, hl, hld, hneg⟩ := hneg
    refine ⟨k, hk, l, hl, hld, fun e he hke hle ↦ ?_⟩
    obtain ⟨hie, hi'e⟩ := hpos e he hke
    obtain ⟨hje, hj'e⟩ := hneg e he hle
    exact ZFSet.mem_inter.mpr ⟨hVi e he hi'e hj'e, hUi e he hie hje⟩
  · intro F hf hfT
    refine ⟨ZFSet.sUnion F, (hOpen _).mpr ⟨sUnion_mem hf, ?_, ?_⟩,
      fun _ _ ↦ ZFSet.mem_sUnion⟩
    · intro d hd
      obtain ⟨U, hu, hdU⟩ := ZFSet.mem_sUnion.mp hd
      exact ((hOpen U).mp (hfT hu)).2.1 hdU
    · intro d hd
      obtain ⟨U, hu, hdU⟩ := ZFSet.mem_sUnion.mp hd
      obtain ⟨i, hi, j, hj, hjd, hUi⟩ := ((hOpen U).mp (hfT hu)).2.2 d hdU
      exact ⟨i, hi, j, hj, hjd, fun e he hie hje ↦ ZFSet.mem_sUnion.mpr
        ⟨U, hu, hUi e he hie hje⟩⟩
  · exact fun U hu ↦ ((hOpen U).mp hu).2.2
  · intro i hi
    have hdef : Definable1 M (fun d ↦ i ∈ d) := DefinablePred.const_mem (trans hl hi) 0
    refine (hOpen _).mpr ⟨sep_mem_of_definable hdef hx,
      fun _ hd ↦ (ZFSet.mem_sep.mp hd).1, ?_⟩
    intro d hd
    obtain ⟨hdX, hid⟩ := ZFSet.mem_sep.mp hd
    exact ⟨i, hid, b, hb, ((cut d).mp hdX).2.2.2.1,
      fun e he hie _ ↦ ZFSet.mem_sep.mpr ⟨he, hie⟩⟩
  · intro j hj
    have hdef : Definable1 M (fun d ↦ j ∉ d) := (DefinablePred.const_mem (trans hl hj) 0).not
    refine (hOpen _).mpr ⟨sep_mem_of_definable hdef hx, fun _ hd ↦ (ZFSet.mem_sep.mp hd).1, ?_⟩
    intro d hd
    obtain ⟨hdX, hjd⟩ := ZFSet.mem_sep.mp hd
    exact ⟨a, ((cut d).mp hdX).2.2.1, j, hj, hjd, fun e he _ hje ↦
      ZFSet.mem_sep.mpr ⟨he, hje⟩⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_024

-- Source: PerfectNormal/Subfamily.lean
section _Consolidated_025

/-!
# Countable subcovers of open unions in perfectly normal compact spaces

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {X T A : ZFSet.{0}}

/-- Compactness gives a finite subcover of each closed piece of the open union. -/
theorem compact_subfamily (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T)
    (hk : CompactIn M X T false) (ha : A ∈ M) (hao : A ⊆ T) :
    ∃ C ∈ M, C ⊆ A ∧ IsCountableIn M C ∧ ZFSet.sUnion A ⊆ ZFSet.sUnion C := by
  apply countable_subfamily hx hb ha hao
  intro V hv hcov
  have hvt := trans ht hv
  have hsub : insert V A ⊆ T := fun _ hu ↦ (ZFSet.mem_insert_iff.mp hu).elim
    (fun h ↦ h ▸ hv) (fun h ↦ hao h)
  have hc : Covers X (insert V A) := by
    intro x hxx
    by_cases hxv : x ∈ V
    · exact ⟨V, ZFSet.mem_insert_iff.mpr (Or.inl rfl), hxv⟩
    obtain ⟨U, hu, hxu⟩ := ZFSet.mem_sUnion.mp (hcov (ZFSet.mem_sdiff.mpr ⟨hxx, hxv⟩))
    exact ⟨U, ZFSet.mem_insert_iff.mpr (Or.inr hu), hxu⟩
  obtain ⟨F, hf, hfs, hfc, n, hn, hi⟩ := hk _ (insert_mem hvt ha) ⟨hsub, hc⟩
  have hfm := inter_mem hf ha
  refine ⟨F ∩ A, hfm, fun _ h ↦ (ZFSet.mem_inter.mp h).2,
    isCountableIn_of_subset hfm hf (fun _ h ↦ (ZFSet.mem_inter.mp h).1)
      (isCountableIn_of_hasInjectionIn hf (trans omega_mem hn) hi
        (isCountableIn_of_mem_aleph1In (omega_subset_alephNatIn 1 hn))), ?_⟩
  intro x hxv
  obtain ⟨hxx, hnv⟩ := ZFSet.mem_sdiff.mp hxv
  obtain ⟨U, hu, hxu⟩ := hfc x hxx
  have hua := (ZFSet.mem_insert_iff.mp (hfs hu)).resolve_left (fun h ↦ hnv (h ▸ hxu))
  exact ZFSet.mem_sUnion.mpr ⟨U, ZFSet.mem_inter.mpr ⟨hu, hua⟩, hxu⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_025

-- Source: PerfectNormal/Weiss.lean
section _Consolidated_026

/-!
# Weiss's compactness theorem inside a transitive model

Suppose that 𝔭 = 𝔠 > ℵ₁ in the model. On each closed piece of an open union,
a countable set is covered by finitely many members of a given cover of size
at most ℵ₁. Otherwise a pseudo-intersection produces an infinite subset meeting
each member in a finite set, contrary to countable compactness. Applying this to
a refinement controls the closure of the countable set. The discrete family
argument then gives a countable subcover on the whole closed piece.

All families chosen in the proof, including the pseudo-intersection and the
two long sequences used in the cover arguments, belong to the model.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T A : ZFSet.{0}}

/-- A countable subset of a closed piece admits a finite subcover from the small cover
of that piece. -/
theorem finite_on_countable {V D : ZFSet.{0}} (hx : X ∈ M) (ht : T ∈ M)
    (hb : BaseIn M X T) (hp : PseudoIntersectionNumberEqContinuumIn M) (hn : ¬ CHIn M)
    (ha : A ∈ M) (hao : A ⊆ T) (hi : HasInjectionIn M A (aleph1In M))
    (hv : V ∈ T) (hcov : X \ V ⊆ ZFSet.sUnion A) (hd : D ∈ M) (hdf : D ⊆ X \ V)
    (hc : IsCountableIn M D) :
    ∃ B ∈ M, B ⊆ A ∧ IsFiniteIn M B ∧ Covers D B := by
  by_contra h
  obtain ⟨P, hm, hpd, hinf, hthin⟩ := thin_set hp hn hd hc ha hi
    (fun _ hy ↦ ZFSet.mem_sUnion.mp (hcov (hdf hy)))
    (fun B hB hba hf hu ↦ h ⟨B, hB, hba, hf, hu⟩)
  exact hinf (finite_thin hx ht hb ha hao hv (fun _ hy ↦ (ZFSet.mem_sdiff.mp (hdf (hpd hy))).1)
    hm (fun _ hy ↦ (ZFSet.mem_sdiff.mp (hdf (hpd hy))).2)
    (fun _ hxx hxv ↦ ZFSet.mem_sUnion.mp (hcov (ZFSet.mem_sdiff.mpr ⟨hxx, hxv⟩))) hthin)

/-- In a model of 𝔭 = 𝔠 > ℵ₁, every perfectly normal countably compact space is compact. -/
theorem weiss (hp : PseudoIntersectionNumberEqContinuumIn M) (hn : ¬ CHIn M)
    (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T) : CompactIn M X T false := by
  by_contra hnc
  obtain ⟨A, ha, hao, hi, hbad⟩ := small_bad_cover hx ht hb hnc
  obtain ⟨B, hm, hbo, hbi, hsub, hsh⟩ := shrink_family hx ht hb ha hao hi
  suffices ∃ C ∈ M, C ⊆ A ∧ IsCountableIn M C ∧ ZFSet.sUnion A ⊆ ZFSet.sUnion C by
    obtain ⟨C, hc, hca, hcc, hcov⟩ := this
    exact hbad C hc hca hcc hcov
  apply countable_subfamily hx hb ha hao
  intro V hv hcov
  have hfx : X \ V ⊆ X := fun _ hy ↦ (ZFSet.mem_sdiff.mp hy).1
  apply discrete_cover hx ht hb ha hao (sdiff_mem hx (trans ht hv)) hfx hcov
  intro D hd hdf hc
  obtain ⟨C, hC, hcb, hfin, hdc⟩ :=
    finite_on_countable hx ht hb hp hn hm hbo hbi hv (hcov.trans hsub) hd hdf hc
  obtain ⟨E, he, hea, hec, hew⟩ :=
    separate_countable hx ht hb ha hC hfin hdc (fun _ hw ↦ hsh _ (hcb hw))
  exact ⟨E, he, hea, hec, fun x hy ↦ hew x (hfx hy)⟩

/-- The internal hypotheses rule out the first-order sentence, uniformly in the model. -/
theorem not_sentence4864 (hp : PseudoIntersectionNumberEqContinuumIn M) (hn : ¬ CHIn M) :
    ¬ Satisfies M sentence4864 := by
  rw [satisfies4864]
  rintro ⟨X, hx, T, ht, hb, hnc⟩
  exact hnc (weiss hp hn hx ht hb)

/-- In particular the Solovay–Tennenbaum model refutes the noncompactness sentence.
The extra hypotheses are retained to allow reuse of this model for other exclusions. -/
theorem model4_refutes_4864 :
    ∃ N : CTM.{0}, MartinAxiomAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      ¬ Satisfies N.carrier sentence4864 := by
  obtain ⟨N, hn, h2, _, _, _, _, _, _, _, _, _, _, hma⟩ := exists_ctm_ma_aleph1_profile.{0}
  have hs := martinAxiomAleph1In_and_continuumEqAleph2In_implies_martinAxiomSigmaCentredIn hma h2
  have hp := martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hs
  exact ⟨N, hma, h2, not_sentence4864 hp hn⟩

/-- The calculus of the forcing library cannot prove this existence sentence from ZFC. -/
theorem not_provable_4864 : ¬ Provable zfcTheory sentence4864 := by
  obtain ⟨N, _, _, hn⟩ := model4_refutes_4864
  exact not_provable_zfc_of_ctm ⟨N, hn⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_026

-- Source: PerfectNormal/Construction.lean
section _Consolidated_027

/-!
# Building the ordinal blocks by recursion

At stage a the old blocks are split by a subset of a. Adding a itself gives
the new block, which contains no later points. Neither the trace decisions on
earlier blocks nor the splittings of earlier predictions change on adding a.
The recursion takes place entirely in the transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T A : ZFSet.{0}}

/-- The required splitting at a countable stage, before adjoining its new point. -/
def CanSplit (M : Set ZFSet.{0}) [TransitiveModel M] (D : ZFSet.{0}) : Prop :=
  ∀ a ∈ aleph1In M, ∀ r ∈ M, ZFSet.IsFunc a (powersetIn M (aleph1In M)) r →
    (∀ b ∈ a, b ∈ apply r b) → (∀ b ∈ a, apply r b ⊆ a) →
    ∃ U ∈ M, U ⊆ a ∧ Decided a r U ∧ ∀ i ∈ insert a a, SplitsGuess D a r U i

/-- At stage a, appending a does not change any earlier trace. -/
private theorem append_stage {D a r U : ZFSet.{0}} (ho : a.IsOrdinal)
    (hsub : ∀ b ∈ a, apply r b ⊆ insert b b)
    (hd : ∀ i ∈ insert a a, apply D i ⊆ i)
    (hu : U ⊆ a) (hdec : Decided a r U) (hs : ∀ i ∈ insert a a, SplitsGuess D a r U i) :
    Stage D a r (insert a U) := by
  have hold : ∀ b ∈ a, ∀ x ∈ apply r b, x ∈ insert a U ↔ x ∈ U := by
    intro b hb x hx
    have hxa : x ∈ a := (ZFSet.mem_insert_iff.mp (hsub b hb hx)).elim
      (fun e ↦ e.symm ▸ hb) (fun h ↦ ho.isTransitive.mem_trans h hb)
    exact ZFSet.mem_insert_iff.trans (or_iff_right (fun e ↦ ZFSet.mem_irrefl a (e ▸ hxa)))
  refine ⟨ZFSet.mem_insert _ _, fun x hx ↦ ZFSet.mem_insert_iff.mpr
    ((ZFSet.mem_insert_iff.mp hx).imp_right fun h ↦ hu h), ?_, ?_⟩
  · intro b hb
    obtain ⟨B, hf, hba, hh⟩ := hdec b hb
    exact ⟨B, hf, hba, fun x hx y hy h ↦
      (hold b hb x hx).trans ((hh x hx y hy h).trans (hold b hb y hy).symm)⟩
  · intro i hi hl
    obtain ⟨hp, hn⟩ := hs i hi hl
    refine ⟨fun B hf hb ↦ ?_, fun B hf hb ↦ ?_⟩
    · obtain ⟨x, hx, hh⟩ := hp B hf hb
      obtain ⟨hxD, hxu⟩ := ZFSet.mem_inter.mp hx
      exact ⟨x, ZFSet.mem_inter.mpr ⟨hxD, ZFSet.mem_insert_of_mem _ hxu⟩, hh⟩
    · obtain ⟨x, hx, hh⟩ := hn B hf hb
      obtain ⟨hxD, hxu⟩ := ZFSet.mem_sdiff.mp hx
      have hxi := hd i hi hxD
      have hxa : x ∈ a := (ZFSet.mem_insert_iff.mp hi).elim
        (fun e ↦ e ▸ hxi) (fun h ↦ ho.isTransitive.mem_trans hxi h)
      exact ⟨x, ZFSet.mem_sdiff.mpr ⟨hxD, fun hy ↦
        (ZFSet.mem_insert_iff.mp hy).elim (fun e ↦ ZFSet.mem_irrefl a (e ▸ hxa)) hxu⟩, hh⟩

/-- Largeness depends only on values of the graph below a. -/
theorem large_congr {a r K E : ZFSet.{0}} (he : ∀ b ∈ a, apply r b = apply K b) :
    Large a r E ↔ Large a K E := by
  unfold Large
  exact forall_congr' fun _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun hs ↦
    exists_congr fun _ ↦ and_congr_right fun _ ↦ forall_congr' fun b ↦
      imp_congr_right fun hb ↦ by rw [he b (hs hb)]

/-- The graph returned by the recursion can replace its initial segment in a stage. -/
private theorem stage_congr {D a r K U : ZFSet.{0}} (he : ∀ b ∈ a, apply r b = apply K b)
    (h : Stage D a r U) : Stage D a K U := by
  obtain ⟨h₁, h₂, hdec, hs⟩ := h
  refine ⟨h₁, h₂, fun b hb ↦ ?_, fun i hi hl ↦ ?_⟩
  · obtain ⟨B, hfin, hba, hdec'⟩ := hdec b hb
    refine ⟨B, hfin, hba, ?_⟩
    rw [← he b hb]
    exact fun x hx y hy hxy ↦ hdec' x hx y hy fun c hc ↦ by rw [he c (hba hc)]; exact hxy c hc
  · obtain ⟨hp, hn⟩ := hs i hi ((large_congr he).mpr hl)
    exact ⟨(large_congr he).mp hp, (large_congr he).mp hn⟩

/-- A single graph in M satisfies the decision and splitting requirements at every stage. -/
theorem build_blocks {D : ZFSet.{0}} (hd : D ∈ M)
    (hsub : ∀ i ∈ aleph1In M, apply D i ⊆ i) (hs : CanSplit M D) :
    ∃ K ∈ M, ZFSet.IsFunc (aleph1In M) (powersetIn M (aleph1In M)) K ∧
      ∀ a ∈ aleph1In M, Stage D a K (apply K a) := by
  have hm : aleph1In M ∈ M := aleph1In_mem
  have hpo := powersetIn_mem hm
  have he : (∅ : ZFSet.{0}) ∈ powersetIn M (aleph1In M) :=
    (mem_powersetIn hm).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩
  obtain ⟨K, hk, hh⟩ := exists_ord_seq_of_step hm isOrdinal_aleph1In hpo he (stage_def hd) (by
    intro a ha r hr hf ih
    have hle : insert a a ⊆ aleph1In M := fun _ h ↦
      (ZFSet.mem_insert_iff.mp h).elim (fun e ↦ e.symm ▸ ha)
        (fun h' ↦ isOrdinal_aleph1In.isTransitive.mem_trans h' ha)
    have hrsub : ∀ b ∈ a, apply r b ⊆ a := by
      intro b hb x hx
      exact (ZFSet.mem_insert_iff.mp ((ih b hb).2.1 hx)).elim (fun e ↦ e.symm ▸ hb)
        (fun h ↦ (isOrdinal_aleph1In.mem ha).isTransitive.mem_trans h hb)
    obtain ⟨U, hu, hus, hdec, hsplit⟩ := hs a ha r hr hf (fun b hb ↦ (ih b hb).1) hrsub
    have h := append_stage (isOrdinal_aleph1In.mem ha) (fun b hb ↦ (ih b hb).2.1)
      (fun i hi ↦ hsub i (hle hi)) hus hdec hsplit
    exact ⟨_, (mem_powersetIn hm).mpr ⟨insert_mem (trans hm ha) hu, h.2.1.trans hle⟩, h⟩)
  obtain ⟨hkm, hkf⟩ := (mem_funsIn hm hpo).mp hk
  refine ⟨K, hkm, hkf, fun a ha ↦ stage_congr (fun b hb ↦ ?_) (hh a ha)⟩
  exact apply_restrict (isFunction_of_isFunc hkf)
    ((dom_eq_of_isFunc hkf).symm ▸ isOrdinal_aleph1In.isTransitive.mem_trans hb ha) hb

/-- A finite nonempty collection of ordinals has a last member. -/
private theorem last_ordinal {B : Set ZFSet.{0}} (hf : B.Finite)
    (ho : ∀ b ∈ B, ZFSet.IsOrdinal b) (hne : B.Nonempty) :
    ∃ b ∈ B, ∀ c ∈ B, c = b ∨ c ∈ b := by
  induction B, hf using Set.Finite.induction_on with
  | empty => exact (Set.not_nonempty_empty hne).elim
  | @insert b S _ _ ih =>
    have hbo := ho b (Set.mem_insert _ _)
    by_cases hn : S.Nonempty
    · obtain ⟨a, ha, hh⟩ := ih (fun _ h ↦ ho _ (Set.mem_insert_of_mem _ h)) hn
      have hao := ho _ (Set.mem_insert_of_mem _ ha)
      rcases hao.mem_trichotomous hbo with hab | he | hba
      · refine ⟨b, Set.mem_insert _ _, fun c hc ↦ ?_⟩
        rcases Set.mem_insert_iff.mp hc with rfl | h
        · exact Or.inl rfl
        exact Or.inr ((hh c h).elim (fun e ↦ e.symm ▸ hab)
          (fun hca ↦ hbo.isTransitive.mem_trans hca hab))
      · exact ⟨a, Set.mem_insert_of_mem _ ha, fun c hc ↦
          (Set.mem_insert_iff.mp hc).elim (fun e ↦ Or.inl (e.trans he.symm)) (hh c)⟩
      · exact ⟨a, Set.mem_insert_of_mem _ ha, fun c hc ↦
          (Set.mem_insert_iff.mp hc).elim (fun e ↦ Or.inr (e.symm ▸ hba)) (hh c)⟩
    · exact ⟨b, Set.mem_insert _ _, fun c hc ↦
        (Set.mem_insert_iff.mp hc).imp_right fun h ↦ (hn ⟨c, h⟩).elim⟩

/-- If the prediction at i escapes all finite covers by earlier blocks, it keeps doing so.
For a proposed finite cover, split at its last index and use the side outside that block. -/
theorem large_persists {D K i : ZFSet.{0}} (hs : ∀ x ∈ aleph1In M, Stage D x K (apply K x))
    (hi : i ∈ aleph1In M) (hl : Large i K (apply D i)) :
    ∀ a ∈ aleph1In M, Large a K (apply D i) := by
  intro a
  induction a using ZFSet.inductionOn with
  | _ a ih =>
    intro ha B hf hba
    by_cases hbi : B ⊆ i.toSet
    · exact hl B hf hbi
    have hbo : ∀ b ∈ B, ZFSet.IsOrdinal b := fun _ hb ↦
      (isOrdinal_aleph1In.mem ha).mem (hba hb)
    obtain ⟨b, hb, hmax⟩ := last_ordinal hf hbo (by
      by_contra he
      exact hbi fun c hc ↦ (he ⟨c, hc⟩).elim)
    have hbw := isOrdinal_aleph1In.isTransitive.mem_trans (hba hb) ha
    have hib : i ∈ insert b b := by
      rcases (isOrdinal_aleph1In.mem hi).mem_trichotomous (hbo b hb) with h | h | h
      · exact ZFSet.mem_insert_of_mem _ h
      · exact ZFSet.mem_insert_iff.mpr (Or.inl h)
      · exact (hbi fun c hc ↦ (hmax c hc).elim (fun e ↦ e.symm ▸ h)
          (fun hcb ↦ (isOrdinal_aleph1In.mem hi).isTransitive.mem_trans hcb h)).elim
    have hneg := ((hs b hbw).2.2.2 i hib (ih b (hba hb) hbw)).2
    obtain ⟨x, hx, he⟩ := hneg (B \ {b}) hf.sdiff (fun c hc ↦
      (hmax c hc.1).resolve_left fun e ↦ hc.2 (Set.mem_singleton_iff.mpr e))
    obtain ⟨hxi, hxb⟩ := ZFSet.mem_sdiff.mp hx
    refine ⟨x, hxi, fun c hc ↦ ?_⟩
    by_cases h : c = b
    · exact h.symm ▸ hxb
    · exact he c ⟨hc, h⟩

/-- Every later basic neighbourhood meets a large prediction. -/
theorem large_trace {D K : ZFSet.{0}} (hs : ∀ x ∈ aleph1In M, Stage D x K (apply K x)) :
    ∀ i ∈ aleph1In M, Large i K (apply D i) →
      ∀ x ∈ aleph1In M, i ∈ insert x x → Large x K (apply D i ∩ apply K x) :=
  fun i hi hl x hx hix ↦ ((hs x hx).2.2.2 i hix (large_persists hs hi hl x hx)).1

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_027

-- Source: PerfectNormal/CutPerfect.lean
section _Consolidated_028

/-!
# Perfect normality of the compact interval of cuts

For an open set U, identify coordinates when every cut outside U agrees on
them. The two coordinates defining a nonempty basic interval inside U
belong to one class. Between these coordinates lies an entire tree cone
in the same class. Only countably many such classes occur. Choose countable coinitial
and cofinal subsets in them to cover U by countably many clopen intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {L X T a b : ZFSet.{0}} {r : ZFSet.{0} → ZFSet.{0} → Prop}

/-- The coordinates on opposite sides of a cut occur in increasing order. -/
theorem CutSystem.between (s : CutSystem M L X T a b r) {d i j : ZFSet.{0}}
    (hd : d ∈ X) (hi : i ∈ d) (hj : j ∈ L) (hjn : j ∉ d) : r i j := by
  obtain ⟨_, hs, _, _, hc⟩ := (s.cut d).mp hd
  exact (s.total i (hs hi) j hj (fun h ↦ hjn (h ▸ hi))).resolve_right
    (fun h ↦ hjn (hc j hj i hi h))

/-- All closed sets of the cut space are Gδ in the model. -/
theorem CutSystem.gdelta (s : CutSystem M L X T a b r) (hs : IsBinarySouslinTreeIn M L)
    (inside : ∀ i ∈ L, ∀ j ∈ L, r i j → ∃ t ∈ L, ∀ u ∈ L, t ⊆ u → r i u ∧ r u j) :
    ClosedGdeltaIn M X T := by
  intro U hu
  let Q (i j : ZFSet.{0}) : Prop := ∀ d ∈ X, d ∉ U → (i ∈ d ↔ j ∈ d)
  have hq : Definable2 M Q := DefinablePred.ball_const trans s.hx
    ((DefinablePred.mem_const (trans s.ht hu) 0).not.imp
      ((DefinablePred.mem nonempty 1 0).iff (DefinablePred.mem nonempty 2 0)))
  have heq : Equivalence Q :=
    ⟨fun _ _ _ _ ↦ Iff.rfl, fun h _ hd hn ↦ (h _ hd hn).symm,
      fun h h' _ hd hn ↦ (h _ hd hn).trans (h' _ hd hn)⟩
  obtain ⟨B, hb, _, hbc, hrep⟩ := cone_representatives s.hl hs hq heq
  obtain ⟨D, hd, hdl, hdc, hright⟩ :=
    cofinal_classes s.hl hs s.hr s.irr s.tr inside hq hb hbc
  have hrev : Definable2 M (fun i j ↦ r j i) :=
    DefinablePred.reindex s.hr (fun | 0 => 1 | _ => 0)
  obtain ⟨C, hc, hcl, hcc, hleft⟩ := cofinal_classes s.hl hs hrev s.irr
    (fun i hi j hj k hk hji hkj ↦ s.tr k hk j hj i hi hkj hji)
    (fun i hi j hj hji ↦ by
      obtain ⟨t, ht, hcone⟩ := inside j hj i hi hji
      exact ⟨t, ht, fun u hU htu ↦ (hcone u hU htu).symm⟩) hq hb hbc
  have hsub : C ∪ D ⊆ L := fun _ h ↦ (ZFSet.mem_union.mp h).elim
    (fun h ↦ hcl h) (fun h ↦ hdl h)
  apply s.gdelta_of_countable hu (union_mem hc hd) hsub (isCountableIn_union hc hd hcc hdc)
  intro d hdu
  have hdx := s.top.2.1 U hu hdu
  obtain ⟨i, hi, j, hj, hjn, hbasic⟩ := s.basic U hu d hdu
  have hil := ((s.cut d).mp hdx).2.1 hi
  have hij : Q i j := by
    intro e he hn
    exact ⟨fun hie ↦ of_not_not fun hn' ↦ hn (hbasic e he hie hn'),
      fun hje ↦ ((s.cut e).mp he).2.2.2.2 i hil j hje (s.between hdx hi hj hjn)⟩
  obtain ⟨t, ht, hcone⟩ := inside i hil j hj (s.between hdx hi hj hjn)
  have hsame : ∀ u ∈ L, t ⊆ u → Q i u := by
    intro u hul htu e he hn
    have hcut := ((s.cut e).mp he).2.2.2.2
    obtain ⟨hiu, huj⟩ := hcone u hul htu
    exact ⟨fun hie ↦ hcut u hul j ((hij e he hn).mp hie) huj, fun hue ↦ hcut i hil u hue hiu⟩
  have hit := hsame t ht (fun _ h ↦ h)
  obtain ⟨z, hz, htz⟩ := hrep t ht (fun u hu' htu ↦ heq.trans (heq.symm hit) (hsame u hu' htu))
  have hzi := heq.symm (heq.trans hit htz)
  obtain ⟨m, hm, hzm, him⟩ := hleft z hz i hil hzi
  obtain ⟨n, hn, hzn, hnj⟩ := hright z hz j hj (heq.trans hzi hij)
  refine ⟨m, ZFSet.mem_union.mpr (Or.inl hm), n, ZFSet.mem_union.mpr (Or.inr hn),
    of_not_not (fun h ↦ him (s.between hdx hi (hcl hm) h)),
    fun h ↦ hnj (s.between hdx h hj hjn), ?_⟩
  intro e he hme hne
  by_contra hn'
  exact hne ((heq.trans (heq.symm hzm) hzn e he hn').mp hme)

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_028

-- Source: PerfectNormal/Souslin.lean
section _Consolidated_029

/-!
# A compact nonseparable perfectly normal space from a Souslin tree

Take all initial segments between two fixed coordinates of the lexicographically
ordered tree, with membership of a coordinate a clopen condition. The
countable chain condition of the tree gives perfect normality and the height
obstruction gives nonseparability. All relevant sets belong to the model.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]

/-- The compact cut space satisfies the nonseparability sentence. -/
theorem souslin_witness (hs : ExistsBinarySouslinTreeIn M) : Satisfies M sentence4829 := by
  obtain ⟨L, hl, hs⟩ := hs
  obtain ⟨r, hr, irr, total, tr, inside, around⟩ := tree_order hl hs
  obtain ⟨t, ht⟩ := (ZFSet.eq_empty_or_nonempty L).resolve_left hs.2.1
  obtain ⟨a, ha, b, hb, hab, _⟩ := around t ht
  obtain ⟨X, T, s⟩ := exists_cutSystem hl hr ha hb hab irr total tr
  have hk := s.compact
  refine satisfies4829.mpr ⟨X, s.hx, T, s.ht, ⟨s.top, s.normal hk, s.gdelta hs inside, ?_⟩,
    hk, s.nonseparable hs inside around⟩
  exact fun F hf hfc _ ↦ hk F hf hfc

/-- Diamond supplies the normal binary tree inside the model. -/
theorem diamond_witness4829 (hd : DiamondIn M) : Satisfies M sentence4829 :=
  souslin_witness (diamondIn_implies_existsBinarySouslinTreeIn hd)

end TopologyByExample.OpenProblems.Solutions.PerfectNormal

end
end _Consolidated_029
