/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.MetricSpace.CantorScheme
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Axioms.ConsolidatedPart01
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle07

/-!
# `TopologyByExample.Theorems.SetTheoretic.Bundle04`

Consolidated from 9 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CardinalArithmeticCases
section _Consolidated_001

/-!
# Conditional cardinal arithmetic for source representatives

The statements are hypotheses, not additional Lean axioms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal
namespace TopologyByExample.CardinalArithmeticCases

/-- The power of aleph one is at least the continuum. -/
theorem continuum_le_power_aleph_one : continuum.{0} ≤ 2 ^ (aleph 1 : Cardinal.{0}) := by
  rw [← two_power_aleph0]
  exact power_le_power_left two_ne_zero (aleph0_le_aleph _)

/-- Failure of the power equality means that the power is strictly larger. -/
theorem power_ne_iff_lt : 2 ^ (aleph 1 : Cardinal.{0}) ≠ continuum ↔
    continuum < 2 ^ (aleph 1 : Cardinal.{0}) :=
  ⟨fun h => lt_of_le_of_ne continuum_le_power_aleph_one h.symm, fun h => h.ne'⟩

/-- Continuum equal to the power of aleph one rules out CH. -/
theorem power_aleph_one_implies_not_ch (h : 2 ^ (aleph 1 : Cardinal.{0}) = continuum) :
    continuum.{0} ≠ aleph 1 := by
  intro hc
  exact (cantor (aleph 1 : Cardinal.{0})).ne' (h.trans hc)

/-- Continuum equal to aleph two rules out CH. -/
theorem aleph_two_implies_not_ch (h : continuum.{0} = aleph 2) :
    continuum.{0} ≠ aleph 1 := by
  intro hc
  have hlt : (aleph 1 : Cardinal.{0}) < aleph 2 := aleph_lt_aleph.mpr (by norm_num)
  exact hlt.ne (hc.symm.trans h)

/-- Continuum greater than aleph two rules out CH. -/
theorem above_aleph_two_implies_not_ch (h : (aleph 2 : Cardinal.{0}) < continuum) :
    continuum.{0} ≠ aleph 1 := by
  intro hc
  rw [hc] at h
  exact (not_lt_of_ge (aleph_le_aleph.mpr (by norm_num))) h

/-- Strictly exceeding aleph two excludes equality to aleph two. -/
theorem above_aleph_two_implies_not_eq (h : (aleph 2 : Cardinal.{0}) < continuum) :
    continuum.{0} ≠ aleph 2 := h.ne'

/-- The lexicographic ordinal integer power has continuum size under the power equality. -/
theorem lexicographic_continuum (h : 2 ^ (aleph 1 : Cardinal.{0}) = continuum) :
    CardinalityContinuum LexicographicIntegerOmegaOne :=
  LexicographicIntegerOmegaOne.cardinality_continuum_iff.mpr h

/-- The lexicographic ordinal integer power does not have continuum size otherwise. -/
theorem lexicographic_not_continuum (h : 2 ^ (aleph 1 : Cardinal.{0}) ≠ continuum) :
    ¬ CardinalityContinuum LexicographicIntegerOmegaOne :=
  fun hc => h (LexicographicIntegerOmegaOne.cardinality_continuum_iff.mp hc)

/-- The aleph-two Fortissimo space has continuum size when continuum is aleph two. -/
theorem fortissimo_continuum (h : continuum.{0} = aleph 2) :
    CardinalityContinuum (Fortissimo FortissimoCardinalities.AlephTwo) :=
  FortissimoCardinalities.alephTwo_continuum_iff.mpr h

/-- The aleph-two Fortissimo space does not have continuum size otherwise. -/
theorem fortissimo_not_continuum (h : continuum.{0} ≠ aleph 2) :
    ¬ CardinalityContinuum (Fortissimo FortissimoCardinalities.AlephTwo) :=
  fun hc => h (FortissimoCardinalities.alephTwo_continuum_iff.mp hc)

/-- The aleph-two Fortissimo space is smaller than continuum exactly under the strict comparison. -/
theorem fortissimo_less (h : (aleph 2 : Cardinal.{0}) < continuum) :
    CardinalityLessThanContinuum (Fortissimo FortissimoCardinalities.AlephTwo) :=
  FortissimoCardinalities.alephTwo_less_iff.mpr h

/-- The aleph-two Fortissimo space is not smaller than continuum when that comparison fails. -/
theorem fortissimo_not_less (h : ¬ (aleph 2 : Cardinal.{0}) < continuum) :
    ¬ CardinalityLessThanContinuum (Fortissimo FortissimoCardinalities.AlephTwo) :=
  fun hc => h (FortissimoCardinalities.alephTwo_less_iff.mp hc)

end TopologyByExample.CardinalArithmeticCases

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.DiamondLadders
section _Consolidated_002

/-!
# Guessing ladders from diamond

A ladder is an increasing countable sequence cofinal below a nonzero countable
limit ordinal. Diamond supplies a ladder system which guesses every uncountable
subset by a whole ladder, the combinatorial principle used in Nyikos's example.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order
open scoped Cardinal Ordinal

namespace TopologyByExample.OrdinalCombinatorics

/-- The first uncountable ordinal has a least element. -/
local instance : OrderBot OmegaOne := WellFoundedLT.toOrderBot OmegaOne

/-- The nonzero countable limit stages. -/
abbrev LimitStage := {a : OmegaOne // IsSuccLimit a}

/-- A strictly increasing countable cofinal sequence below a stage. -/
structure Ladder (a : OmegaOne) where
  /-- The successive points of the ladder. -/
  point : ℕ → OmegaOne
  /-- Ladder points precede the stage. -/
  below : ∀ n, point n < a
  /-- Points occur in strictly increasing order. -/
  strictMono : StrictMono point
  /-- Every earlier ordinal is below some ladder point. -/
  cofinal : ∀ b < a, ∃ n, b < point n

/-- A cofinal subset below a countable limit stage contains a ladder. -/
theorem exists_ladder_in (a : LimitStage) {A : Set OmegaOne}
    (hA : A ⊆ Iio a.val) (hcof : ∀ b < a.val, ∃ c ∈ A, b < c) :
    ∃ L : Ladder a.val, range L.point ⊆ A := by
  classical
  obtain ⟨e, he⟩ := (to_countable (Iio a.val)).exists_surjective
    ⟨⊥, a.property.bot_lt⟩
  have hex (b : Iio a.val) : ∃ c : Iio a.val, c.val ∈ A ∧ b < c := by
    obtain ⟨c, hc, hbc⟩ := hcof b b.property
    exact ⟨⟨c, hA hc⟩, hc, hbc⟩
  choose f hf using hex
  let g : ℕ → Iio a.val := Nat.rec (f (e 0)) (fun n p ↦ f (max p (e (n + 1))))
  have hgA (n : ℕ) : (g n).val ∈ A := by
    cases n with
    | zero => exact (hf _).1
    | succ n => exact (hf _).1
  have hge (n : ℕ) : e n < g n := by
    cases n with
    | zero => exact (hf _).2
    | succ n => exact (le_max_right _ _).trans_lt (hf _).2
  have hgm : StrictMono g := strictMono_nat_of_lt_succ fun n ↦
    (le_max_left _ _).trans_lt (hf _).2
  refine ⟨⟨fun n ↦ (g n).val, fun n ↦ (g n).property,
    fun _ _ h ↦ hgm h, ?_⟩, ?_⟩
  · intro b hb
    obtain ⟨n, hn⟩ := he ⟨b, hb⟩
    refine ⟨n, ?_⟩
    have h := hge n
    rw [hn] at h
    exact h
  · rintro _ ⟨n, rfl⟩
    exact hgA n

/-- Every countable limit stage has a ladder. -/
theorem exists_ladder (a : LimitStage) : Nonempty (Ladder a.val) := by
  obtain ⟨L, _⟩ := exists_ladder_in a (A := Iio a.val) Subset.rfl (fun b hb ↦ by
    obtain ⟨c, hbc, hca⟩ := a.property.lt_iff_nonempty_Ioo.1 hb
    exact ⟨c, hca, hbc⟩)
  exact ⟨L⟩

/-- An uncountable subset of the first uncountable ordinal is cofinal. -/
theorem isCofinal_of_uncountable {S : Set OmegaOne} (hS : ¬S.Countable) : IsCofinal S := by
  by_contra h
  obtain ⟨a, ha⟩ := not_isCofinal_iff.1 h
  exact hS ((to_countable (Iio a)).mono (fun x hx ↦ ha x hx))

/-- A ladder system which guesses every uncountable subset by an entire ladder. -/
structure GuessingLadderSystem where
  /-- The ladder at each countable limit stage. -/
  ladder : ∀ a : LimitStage, Ladder a.val
  /-- Some ladder is contained in each uncountable subset. -/
  guesses : ∀ S : Set OmegaOne, ¬S.Countable → ∃ a, range (ladder a).point ⊆ S

/-- Nonzero limit stages form a club in the first uncountable ordinal. -/
theorem isClub_limitStages : IsClub {a : OmegaOne | IsSuccLimit a} := by
  let := SuccOrder.ofLinearWellFoundedLT OmegaOne
  have hcf : Order.cof OmegaOne ≠ ℵ₀ := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have hc : IsClub {a : OmegaOne | ∀ b < a, Order.succ b < a} :=
    IsClub.diag hcf (fun b ↦ isClub_Ioi (Order.succ b))
  have he : {a : OmegaOne | IsSuccLimit a} =
      {a : OmegaOne | ∀ b < a, Order.succ b < a} ∩ Ioi ⊥ := by
    ext a
    simp only [mem_ofPred_eq, mem_inter_iff, mem_Ioi,
      ← isSuccPrelimit_iff_succ_lt, isSuccLimit_iff_of_orderBot, ne_eq, ← bot_lt_iff_ne_bot]
    exact and_comm
  rw [he]
  exact hc.inter hcf (isClub_Ioi _)

/-- A bounded set is guessed completely at a later limit stage. -/
theorem DiamondSequence.guess_bounded_limit (d : DiamondSequence) {A : Set OmegaOne}
    {b : OmegaOne} (hA : A ⊆ Iio b) : ∃ a : LimitStage, b < a.val ∧ d.guess a = A := by
  have hcf : Order.cof OmegaOne ≠ ℵ₀ := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  obtain ⟨a, ha, halim, hba⟩ := d.stationary A
    (isClub_limitStages.inter hcf (isClub_Ioi b))
  change b < a at hba
  refine ⟨⟨a, halim⟩, hba, ha.trans (inter_eq_left.2 ?_)⟩
  intro x hx
  change x < a
  exact (show x < b from hA hx).trans hba

/-- Diamond implies the uncountable-set guessing ladder principle. -/
theorem Diamond.guessing_ladders (h : Diamond) : Nonempty GuessingLadderSystem := by
  classical
  obtain ⟨d⟩ := h
  let good (a : LimitStage) := ∀ b < a.val, ∃ c ∈ d.guess a, b < c
  have hex (a : LimitStage) : ∃ L : Ladder a.val,
      good a → range L.point ⊆ d.guess a := by
    by_cases ha : good a
    · obtain ⟨L, hL⟩ := exists_ladder_in a (d.below a) ha
      exact ⟨L, fun _ ↦ hL⟩
    · exact ⟨Classical.choice (exists_ladder a), fun h ↦ (ha h).elim⟩
  choose L hL using hex
  refine ⟨⟨L, ?_⟩⟩
  intro S hS
  have hcof := isCofinal_of_uncountable hS
  have hex (b : OmegaOne) : ∃ c ∈ S, b < c := by
    obtain ⟨b', hb'⟩ := exists_gt b
    obtain ⟨c, hc, hbc⟩ := hcof b'
    exact ⟨c, hc, hb'.trans_le hbc⟩
  choose f hf using hex
  have hcf : Order.cof OmegaOne ≠ ℵ₀ := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have hC : IsClub {a : OmegaOne | ∀ b < a, f b < a} :=
    IsClub.diag hcf (fun b ↦ isClub_Ioi (f b))
  obtain ⟨a, ha, hCa, hpos⟩ := d.stationary S
    (hC.inter hcf (isClub_Ioi (⊥ : OmegaOne)))
  have halim : IsSuccLimit a := by
    apply isSuccLimit_iff_of_orderBot.2
    refine ⟨ne_of_gt hpos, isSuccPrelimit_iff_forall_lt_nonempty_Ioo.2 ?_⟩
    intro b hb
    exact ⟨f b, (hf b).2, hCa b hb⟩
  let aa : LimitStage := ⟨a, halim⟩
  have hgood : good aa := by
    intro b hb
    refine ⟨f b, ?_, (hf b).2⟩
    rw [ha]
    exact ⟨(hf b).1, hCa b hb⟩
  refine ⟨aa, (hL aa hgood).trans ?_⟩
  rw [ha]
  exact inter_subset_left

end TopologyByExample.OrdinalCombinatorics

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.DiamondEnumerations
section _Consolidated_003

/-!
# Delayed enumeration of countable subsets of an ordinal strip

Diamond enumerates every countable subset of `ω₁ × ℕ` at a limit stage strictly
above a bound for its first coordinates. This is the bookkeeping used to preserve
separations in the Nyikos construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order
open scoped Cardinal Ordinal

namespace TopologyByExample.OrdinalCombinatorics

/-- The first uncountable ordinal has a least element. -/
local instance : OrderBot OmegaOne := WellFoundedLT.toOrderBot OmegaOne

/-- The countable-height strip over the first uncountable ordinal. -/
abbrev OrdinalStrip := OmegaOne × ℕ

/-- The strip has cardinality `ℵ₁`. -/
theorem cardinal_ordinalStrip : Cardinal.mk OrdinalStrip = ℵ₁ := by
  simp only [OrdinalStrip, Cardinal.mk_prod, Cardinal.mk_nat,
    RudinDowker.cardinal_index, Nat.cast_zero, zero_add, Cardinal.lift_id,
    Cardinal.aleph_mul_aleph0]

/-- A fixed coding of the strip by the first uncountable ordinal. -/
def stripEquiv : OrdinalStrip ≃ OmegaOne :=
  Classical.choice (Cardinal.eq.1 (by
    rw [cardinal_ordinalStrip, RudinDowker.cardinal_index]
    simp))

/-- A delayed list of all countable subsets of the strip. -/
structure StripEnumeration where
  /-- The countable set considered at a limit stage. -/
  listed : LimitStage → Set OrdinalStrip
  /-- Every listed set lies strictly below an earlier stage. -/
  bounded : ∀ a, ∃ b < a.val, listed a ⊆ {x | x.1 < b}
  /-- Every countable subset appears. -/
  enumerates : ∀ A : Set OrdinalStrip, A.Countable → ∃ a, listed a = A

/-- Diamond provides the delayed countable-set enumeration on the ordinal strip. -/
theorem Diamond.stripEnumeration (h : Diamond) : Nonempty StripEnumeration := by
  classical
  obtain ⟨d⟩ := h
  let candidate (a : LimitStage) := stripEquiv ⁻¹' d.guess a
  let acceptable (a : LimitStage) := ∃ b < a.val, candidate a ⊆ {x | x.1 < b}
  let listed (a : LimitStage) := if acceptable a then candidate a else ∅
  refine ⟨⟨listed, ?_, ?_⟩⟩
  · intro a
    dsimp only [listed]
    split_ifs with ha
    · exact ha
    · exact ⟨⊥, a.property.bot_lt, empty_subset _⟩
  · intro A hA
    obtain ⟨b, hb⟩ := exists_bound_of_countable (hA.image Prod.fst)
    obtain ⟨c, hc⟩ := exists_bound_of_countable (hA.image stripEquiv)
    obtain ⟨a, hca, ha⟩ := d.guess_bounded_limit
      (A := stripEquiv '' A) (b := max b c)
      (fun x hx ↦ show x < max b c from
        (show x < c from hc hx).trans_le (le_max_right _ _))
    have hcandidate : candidate a = A := by
      dsimp only [candidate]
      rw [ha, preimage_image_eq _ stripEquiv.injective]
    have hacceptable : acceptable a := by
      refine ⟨b, (le_max_left _ _).trans_lt hca, ?_⟩
      rw [hcandidate]
      exact fun x hx ↦ hb ⟨x, hx, rfl⟩
    refine ⟨a, ?_⟩
    dsimp only [listed]
    split_ifs
    exact hcandidate

end TopologyByExample.OrdinalCombinatorics

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.DiscreteTraceExtensions
section _Consolidated_004

/-!
# Extending prescribed traces on a closed discrete subspace

Separated neighbourhoods and open envelopes of decreasing closed sets can be chosen with
prescribed traces on a closed discrete subspace. These extensions allow compatible choices in
an adjunction of spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.PortAdjunction

variable {Y : Type*} [TopologicalSpace Y] {P : Set Y}

/-- Each subset of a closed discrete subspace is closed in the ambient space. -/
theorem isClosed_port_subset [DiscreteTopology P] (hP : IsClosed P) {A : Set Y} (hA : A ⊆ P) :
    IsClosed A := by
  have he : Subtype.val '' (Subtype.val ⁻¹' A : Set P) = A := by
    ext x
    exact ⟨fun ⟨_, hx, he⟩ ↦ he ▸ hx, fun hx ↦ ⟨⟨x, hA hx⟩, hx, rfl⟩⟩
  rw [← he]
  exact hP.isClosedEmbedding_subtypeVal.isClosedMap _ (isClosed_discrete _)

/-- In a completely normal space two separated sets have disjoint open neighbourhoods with
prescribed traces on a closed discrete subspace, provided the traces avoid the opposite closures. -/
theorem exists_open_separation_with_traces [CompletelyNormalSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) {E F S T : Set Y} (hEF : Disjoint (closure E) F)
    (hFE : Disjoint E (closure F)) (hSP : S ⊆ P) (hTP : T ⊆ P)
    (hES : E ∩ P ⊆ S) (hFT : F ∩ P ⊆ T) (hST : Disjoint S T)
    (hSF : Disjoint S (closure F)) (hET : Disjoint (closure E) T) :
    ∃ U V : Set Y, IsOpen U ∧ IsOpen V ∧ E ⊆ U ∧ F ⊆ V ∧ Disjoint U V ∧
      (∀ p ∈ P, p ∈ U ↔ p ∈ S) ∧ (∀ p ∈ P, p ∈ V ↔ p ∈ T) := by
  have hS := hP _ hSP
  have hT := hP _ hTP
  have h₁ : Disjoint (closure (E ∪ S)) (F ∪ T) := by
    rw [closure_union, hS.closure_eq, disjoint_union_left, disjoint_union_right,
      disjoint_union_right]
    exact ⟨⟨hEF, hET⟩, hSF.mono_right subset_closure, hST⟩
  have h₂ : Disjoint (E ∪ S) (closure (F ∪ T)) := by
    rw [closure_union, hT.closure_eq, disjoint_union_left, disjoint_union_right,
      disjoint_union_right]
    exact ⟨⟨hFE, hET.mono_left subset_closure⟩, hSF, hST⟩
  obtain ⟨U, V, hU, hV, hEU, hFV, hUV⟩ := separatedNhds_iff_disjoint.2 (completely_normal h₁ h₂)
  refine ⟨U \ (P \ S), V \ (P \ T), hU.sdiff (hP _ sdiff_subset),
    hV.sdiff (hP _ sdiff_subset), ?_, ?_,
    hUV.mono sdiff_subset sdiff_subset, ?_, ?_⟩
  · exact fun x hx ↦ ⟨hEU (Or.inl hx), fun h ↦ h.2 (hES ⟨hx, h.1⟩)⟩
  · exact fun x hx ↦ ⟨hFV (Or.inl hx), fun h ↦ h.2 (hFT ⟨hx, h.1⟩)⟩
  · intro p hp
    exact ⟨fun h ↦ by_contra fun hs ↦ h.2 ⟨hp, hs⟩,
      fun hs ↦ ⟨hEU (Or.inr hs), fun h ↦ h.2 hs⟩⟩
  · intro p hp
    exact ⟨fun h ↦ by_contra fun ht ↦ h.2 ⟨hp, ht⟩,
      fun ht ↦ ⟨hFV (Or.inr ht), fun h ↦ h.2 ht⟩⟩

/-- A decreasing sequence of closed sets with empty intersection has decreasing open envelopes
with empty intersection in a countably metacompact space. -/
theorem exists_antitone_open_envelopes [CountablyMetacompactSpace Y] (F : ℕ → Set Y)
    (hF : ∀ n, IsClosed (F n)) (hm : Antitone F) (hi : (⋂ n, F n) = ∅) :
    ∃ G : ℕ → Set Y, (∀ n, IsOpen (G n)) ∧ (∀ n, F n ⊆ G n) ∧ Antitone G ∧
      (⋂ n, G n) = ∅ := by
  obtain ⟨U, hU, hFU, hiU⟩ := exists_open_supersets_of_countablyMetacompactSpace F hF hm hi
  refine ⟨fun n ↦ ⋂ i ∈ Finset.range (n + 1), U i,
    fun n ↦ isOpen_biInter_finset fun i _ ↦ hU i, ?_, ?_, ?_⟩
  · exact fun n x hx ↦ mem_iInter₂.mpr fun i hi ↦ hFU i (hm (by simpa using hi) hx)
  · intro m n h x hx
    exact mem_iInter₂.mpr fun i hi ↦ mem_iInter₂.mp hx i
      (Finset.mem_range.mpr ((Finset.mem_range.mp hi).trans_le (by omega)))
  · apply eq_empty_of_forall_notMem
    intro x hx
    have h : x ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦
      mem_iInter₂.mp (mem_iInter.mp hx n) n (by simp)
    simp only [hiU, notMem_empty] at h

/-- Open envelopes with a prescribed decreasing null sequence of port traces. -/
theorem exists_open_envelopes_with_traces [CountablyMetacompactSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) (F S : ℕ → Set Y) (hF : ∀ n, IsClosed (F n)) (hFm : Antitone F)
    (hFi : (⋂ n, F n) = ∅) (hSP : ∀ n, S n ⊆ P) (hFS : ∀ n, F n ∩ P ⊆ S n)
    (hSm : Antitone S) (hSi : (⋂ n, S n) = ∅) :
    ∃ U : ℕ → Set Y, (∀ n, IsOpen (U n)) ∧ (∀ n, F n ⊆ U n) ∧ (⋂ n, U n) = ∅ ∧
      ∀ n p, p ∈ P → (p ∈ U n ↔ p ∈ S n) := by
  let K n := F n ∪ S n
  have hKi : (⋂ n, K n) = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    by_cases hp : x ∈ P
    · have h : x ∈ ⋂ n, S n := mem_iInter.mpr fun n ↦
        (mem_iInter.mp hx n).elim (fun hf ↦ hFS n ⟨hf, hp⟩) id
      simp [hSi] at h
    · have h : x ∈ ⋂ n, F n := mem_iInter.mpr fun n ↦
        (mem_iInter.mp hx n).resolve_right (fun hs ↦ hp (hSP n hs))
      simp [hFi] at h
  obtain ⟨V, hV, hKV, hiV⟩ := exists_open_supersets_of_countablyMetacompactSpace K
    (fun n ↦ (hF n).union (hP _ (hSP n)))
    (fun _ _ h ↦ union_subset_union (hFm h) (hSm h)) hKi
  refine ⟨fun n ↦ V n \ (P \ S n), fun n ↦ (hV n).sdiff (hP _ sdiff_subset),
    ?_, ?_, ?_⟩
  · exact fun n x hx ↦ ⟨hKV n (Or.inl hx), fun h ↦ h.2 (hFS n ⟨hx, h.1⟩)⟩
  · apply eq_empty_of_forall_notMem
    intro x hx
    have h : x ∈ ⋂ n, V n := mem_iInter.mpr fun n ↦ (mem_iInter.mp hx n).1
    simp [hiV] at h
  · intro n p hp
    exact ⟨fun h ↦ by_contra fun hs ↦ h.2 ⟨hp, hs⟩,
      fun hs ↦ ⟨hKV n (Or.inr hs), fun h ↦ h.2 hs⟩⟩

end TopologyByExample.PortAdjunction

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.FilterAttachment
section _Consolidated_005

/-!
# Spaces obtained by attaching filter limits to a discrete set

This construction supplies the topology underlying ladder-system spaces.
No existence principle for ladder systems is assumed here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.FilterAttachment

variable {B I : Type*}

/-- A discrete lower layer and a layer of points attached along filters. -/
inductive Space (F : I → Filter B) where
  | lower : B → Space F
  | upper : I → Space F

instance (F : I → Filter B) : TopologicalSpace (Space F) where
  IsOpen U := ∀ i, Space.upper i ∈ U → Space.lower ⁻¹' U ∈ F i
  isOpen_univ := fun _ _ ↦ Filter.univ_mem
  isOpen_inter U V hU hV i hi := Filter.inter_mem (hU i hi.1) (hV i hi.2)
  isOpen_sUnion S hS i hi := by
    obtain ⟨U, hUS, hiU⟩ := hi
    exact mem_of_superset (hS U hUS i hiU) (preimage_mono (subset_sUnion_of_mem hUS))

/-- A basic neighbourhood of an upper point. -/
def basic (F : I → Filter B) (i : I) (s : Set B) : Set (Space F) :=
  Space.lower '' s ∪ {Space.upper i}

/-- A filter member gives an open basic neighbourhood. -/
theorem isOpen_basic (F : I → Filter B) (i : I) {s : Set B} (hs : s ∈ F i) :
    IsOpen (basic F i s) := by
  intro j hj
  have hji : j = i := by simpa [basic] using hj
  subst j
  have he : Space.lower ⁻¹' basic F i s = s := by
    ext b
    simp [basic]
  rw [he]
  exact hs

/-- Every lower-layer point is isolated. -/
theorem isOpen_singleton_lower (F : I → Filter B) (b : B) :
    IsOpen ({Space.lower b} : Set (Space F)) := by
  intro i hi
  simp at hi

/-- Every subset of the upper layer is closed. -/
theorem isClosed_upper (F : I → Filter B) (s : Set I) :
    IsClosed (Space.upper '' s : Set (Space F)) := by
  rw [← isOpen_compl_iff]
  intro i hi
  have he : Space.lower ⁻¹' (Space.upper '' s : Set (Space F))ᶜ = univ := by
    ext b
    simp
  rw [he]
  exact Filter.univ_mem

/-- The attached-filter space is scattered, with at most two nonempty derivative layers. -/
instance (F : I → Filter B) : ScatteredSpace (Space F) := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro s hs
  by_cases hlow : ∃ b : B, Space.lower b ∈ s
  · obtain ⟨b, hb⟩ := hlow
    exact ⟨Space.lower b, hb, {Space.lower b},
      (isOpen_singleton_lower F b).mem_nhds (mem_singleton _), inter_subset_left⟩
  · obtain ⟨x, hx⟩ := hs
    cases x with
    | lower b => exact (hlow ⟨b, hx⟩).elim
    | upper i =>
      refine ⟨Space.upper i, hx, basic F i univ,
        (isOpen_basic F i Filter.univ_mem).mem_nhds (Or.inr rfl), ?_⟩
      rintro y ⟨hy, hys⟩
      rcases hy with ⟨b, _, rfl⟩ | hy
      · exact (hlow ⟨b, hys⟩).elim
      · exact hy

/-- Countable metacompactness bounds every natural-valued upper-layer label by a
natural-valued function on the lower layer, eventually along each attaching filter. -/
theorem exists_eventual_domination (F : I → Filter B)
    [CountablyMetacompactSpace (Space F)] (g : I → ℕ) :
    ∃ f : B → ℕ, ∀ i, {b | g i < f b} ∈ F i := by
  classical
  let D : ℕ → Set (Space F) := fun n ↦ Space.upper '' {i | n ≤ g i}
  have hclosed (n : ℕ) : IsClosed (D n) := isClosed_upper F _
  have hanti : Antitone D := fun n m hnm ↦ image_mono (fun i hi ↦ hnm.trans hi)
  have hempty : ⋂ n, D n = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨i, _, rfl⟩ := mem_iInter.mp hx 0
    have h := mem_iInter.mp hx (g i + 1)
    simp [D] at h
  obtain ⟨G, hGo, hDG, hG⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace D hclosed hanti hempty
  have hex (b : B) : ∃ n, (Space.lower b : Space F) ∉ G n := by
    by_contra h
    push Not at h
    have hb : (Space.lower b : Space F) ∈ ⋂ n, G n := mem_iInter.mpr h
    simp [hG] at hb
  let f : B → ℕ := fun b ↦ Nat.find (hex b)
  refine ⟨f, fun i ↦ ?_⟩
  have htrace (k : Fin (g i + 1)) : Space.lower ⁻¹' G k ∈ F i :=
    hGo k i (hDG k ⟨i, Nat.le_of_lt_succ k.isLt, rfl⟩)
  have hinter : (⋂ k : Fin (g i + 1), Space.lower ⁻¹' G k) ∈ F i :=
    Filter.iInter_mem.mpr htrace
  apply mem_of_superset hinter
  intro b hb
  by_contra hlt
  have hle : f b ≤ g i := le_of_not_gt hlt
  exact Nat.find_spec (hex b) (mem_iInter.mp hb ⟨f b, Nat.lt_succ_of_le hle⟩)

end TopologyByExample.FilterAttachment

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.MadPsiDevelopable
section _Consolidated_006

/-!
# Ψ-spaces are developable

For every family `𝒜` of subsets of `ℕ`, the Ψ-space `PsiSpace 𝒜` is developable: at level `n`, an
isolated point `m` is assigned the set `{m}`, and an added point `p_A` the basic neighbourhood
`{p_A} ∪ (A ∖ {0, …, n - 1})`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatX2

open PsiSpace

variable {𝒜 : Set (Set ℕ)}

/-- The Ψ-space of any family of subsets of `ℕ` is developable. -/
theorem developable_psiSpace : Develop.Developable (PsiSpace 𝒜) := by
  refine ⟨fun n x ↦ PsiSpace.casesOn x (fun m ↦ {PsiSpace.nat m})
    (fun A ↦ basic A (Finset.range n)), ?_, ?_⟩
  · intro n x
    cases x with
    | nat m => exact ⟨isOpen_singleton_nat m, rfl⟩
    | point A => exact ⟨isOpen_basic A _, mem_basic A _⟩
  · intro x U hU
    cases x with
    | nat m =>
      refine ⟨m + 1, ?_⟩
      intro y hy
      cases y with
      | nat m' =>
        have : m = m' := by simpa using hy
        subst this
        simpa using mem_of_mem_nhds hU
      | point A =>
        exact absurd (Finset.mem_range.mpr (Nat.lt_succ_self m)) (inl_mem_basic_iff.mp hy).2
    | point A =>
      obtain ⟨F, hF⟩ := mem_nhds_point_iff.mp hU
      refine ⟨F.sup id + 1, ?_⟩
      intro y hy
      cases y with
      | nat m' => exact absurd hy (by simp)
      | point B =>
        have hBA : A = B := inr_mem_basic_iff.mp hy
        subst hBA
        refine Subset.trans ?_ hF
        rintro z (hz | ⟨m, hm, rfl⟩)
        · exact Or.inl hz
        · refine Or.inr ⟨m, ⟨hm.1, fun hmF ↦ hm.2 ?_⟩, rfl⟩
          simp only [Finset.coe_range, mem_Iio]
          have := Finset.le_sup (f := id) hmF
          simp only [id] at this
          omega

end TopologyByExample.SatX2

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.PerfectCardinality
section _Consolidated_007

/-!
# Cardinality of nonempty perfect compact Hausdorff spaces

An actual binary tree of nonempty perfect closed subsets is constructed by
successive splitting. Compactness gives all branch intersections and disjoint
siblings give distinct branch points. No metrizability is assumed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal Function

namespace TopologyByExample.CardinalFunctions

namespace PerfectCardinality

universe u
variable (X : Type u) [TopologicalSpace X]

/-- A nonempty perfect closed subset, retained throughout the splitting construction. -/
structure Piece where
  /-- The underlying closed set. -/
  carrier : Set X
  /-- Every point is a limit point of the set. -/
  perfect : Perfect carrier
  /-- The set is nonempty. -/
  nonempty : carrier.Nonempty

variable {X} [T2Space X] [CompactSpace X]

/-- Two disjoint nonempty perfect children of a perfect piece. -/
structure Split (P : Piece X) where
  /-- The first child. -/
  left : Piece X
  /-- The second child. -/
  right : Piece X
  /-- The first child lies in its parent. -/
  left_subset : left.carrier ⊆ P.carrier
  /-- The second child lies in its parent. -/
  right_subset : right.carrier ⊆ P.carrier
  /-- Distinct children are disjoint. -/
  disjoint : Disjoint left.carrier right.carrier

/-- Construct the two children using disjoint neighbourhood closures. -/
def split (P : Piece X) : Split P := by
  apply Classical.choice
  obtain ⟨A, B, hA, hB, hd⟩ := P.perfect.splitting P.nonempty
  exact ⟨⟨⟨A, hA.1, hA.2.1⟩, ⟨B, hB.1, hB.2.1⟩, hA.2.2, hB.2.2, hd⟩⟩

/-- Choose one of the two children. -/
def child (P : Piece X) (b : Bool) : Piece X :=
  if b then (split P).right else (split P).left

/-- A child lies in its parent. -/
theorem child_subset (P : Piece X) (b : Bool) : (child P b).carrier ⊆ P.carrier := by
  cases b
  · exact (split P).left_subset
  · exact (split P).right_subset

/-- The two children are disjoint. -/
theorem children_disjoint (P : Piece X) :
    Disjoint (child P false).carrier (child P true).carrier :=
  (split P).disjoint

/-- The binary tree, with the latest choice at the head of each finite list. -/
def tree (P : Piece X) : List Bool → Piece X
  | [] => P
  | b :: l => child (tree P l) b

/-- The closed sets at successive nodes of the tree are nested. -/
theorem tree_antitone (P : Piece X) : CantorScheme.Antitone (fun l => (tree P l).carrier) :=
  fun l b => child_subset (tree P l) b

/-- Different children of any tree node have disjoint carriers. -/
theorem tree_disjoint (P : Piece X) : CantorScheme.Disjoint (fun l => (tree P l).carrier) := by
  intro l a b hab
  cases a <;> cases b
  · exact (hab rfl).elim
  · exact children_disjoint (tree P l)
  · exact (children_disjoint (tree P l)).symm
  · exact (hab rfl).elim

/-- Compactness gives a nonempty intersection along every infinite binary branch. -/
theorem branch_nonempty (P : Piece X) (b : ℕ → Bool) :
    (⋂ n, (tree P (PiNat.res b n)).carrier).Nonempty := by
  apply IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
  · intro n
    rw [PiNat.res_succ]
    exact tree_antitone P _ _
  · intro n
    exact (tree P (PiNat.res b n)).nonempty
  · exact (tree P (PiNat.res b 0)).perfect.isClosed.isCompact
  · intro n
    exact (tree P (PiNat.res b n)).perfect.isClosed

/-- Branch intersections produce an injection of binary sequences into the ambient space. -/
theorem exists_binary_injection (P : Piece X) : ∃ f : (ℕ → Bool) → X, Injective f := by
  let A : List Bool → Set X := fun l => (tree P l).carrier
  let f : (ℕ → Bool) → X := fun b => (CantorScheme.inducedMap A).2 ⟨b, branch_nonempty P b⟩
  refine ⟨f, fun b c hbc => ?_⟩
  exact congrArg Subtype.val ((tree_disjoint P).map_injective hbc)

/-- Any compact Hausdorff space containing a nonempty perfect subset has continuum many points. -/
theorem continuum_le_cardinal (P : Piece X) : 𝔠 ≤ #X := by
  obtain ⟨f, hf⟩ := exists_binary_injection P
  have hg : Injective (fun b : ULift.{u} (ℕ → Bool) => f b.down) :=
    hf.comp ULift.down_injective
  have h := mk_le_of_injective hg
  simpa using h

end PerfectCardinality

universe u
variable {X : Type u} [TopologicalSpace X]

/-- Infinite local character rules out isolated points. -/
theorem perfectSpace_of_aleph0_le_localCharacter (h : ∀ x : X, ℵ₀ ≤ localCharacter x) :
    PerfectSpace X := by
  apply perfectSpace_iff_forall_not_isolated.mpr
  intro x
  apply neBot_iff.mpr
  intro hx
  have he := localCharacter_eq_one_of_isOpen_singleton
    ((isOpen_singleton_iff_punctured_nhds x).mpr hx)
  exact not_le_of_gt one_lt_aleph0 (he ▸ h x)

/-- The countable instance of the Čech–Pospíšil lower-character theorem. -/
theorem continuum_le_cardinal_of_aleph0_le_localCharacter
    [CompactSpace X] [T2Space X] [Nonempty X] (h : ∀ x : X, ℵ₀ ≤ localCharacter x) :
    𝔠 ≤ #X := by
  have : PerfectSpace X := perfectSpace_of_aleph0_le_localCharacter h
  exact PerfectCardinality.continuum_le_cardinal
    ⟨Set.univ, PerfectSpace.univ_perfect X, univ_nonempty⟩

end TopologyByExample.CardinalFunctions

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.TowerUltrafilters
section _Consolidated_008

/-!
# Tower-generated ultrafilters

If `𝔠 ≤ 𝔱` (that is, `𝔱 = 𝔠`) one can build, by a recursion of length `𝔱`, strictly almost
decreasing towers `A : towerLength.ToType → Set ℕ` that generate non-principal ultrafilters on `ℕ`
and satisfy requirements indexed by the continuum: each stage can decide a subset of `ℕ` and avoid
a prescribed bad set of conditions. Such an ultrafilter is a `P_𝔠`-point: any family of fewer than
`𝔱` members has a pseudo-intersection in the ultrafilter.

## Main definitions and results

* `TopologyByExample.TowerUltrafilter.exists_almostDecreasing`: the recursion. Given a step
  function that shrinks every infinite set to an infinite subset with infinite complement in it,
  there is a family `A` indexed by `towerLength.ToType`, strictly almost decreasing, with
  `A α` the step applied to a pseudo-intersection of the earlier members. (No hypothesis on `𝔱`.)
* `TopologyByExample.TowerUltrafilter.IsTowerGenerated q A`: the ultrafilter `q` on `ℕ` consists of
  the sets almost containing some member of the strictly almost decreasing family `A`.
* `TopologyByExample.TowerUltrafilter.IsTowerGenerated.exists_pseudoIntersection`: such an
  ultrafilter is a `P_𝔱`-point.
* `TopologyByExample.TowerUltrafilter.IsTowerGenerated.eq_of_forall_mem`: a non-principal
  ultrafilter containing every `A α` equals `q`, so the clopen sets determined by the `A α`
  meet only in `q` in the remainder.
* `TopologyByExample.TowerUltrafilter.exists_towerGenerated`: under `𝔠 ≤ 𝔱`, a tower-generated
  ultrafilter exists, with `A α` chosen among prescribed alternatives at every stage.
* `TopologyByExample.TowerUltrafilter.exists_pair`: under `𝔱 = 𝔠` there are tower-generated
  ultrafilters `p` and `q` such that `q` is not the image of `p` under any map `ℕ → ℕ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal Ordinal Order Filter

namespace TopologyByExample

namespace TowerUltrafilter

/-- The index type of the towers built here: the indices of a tower of length `𝔱`. -/
abbrev Idx : Type := towerLength.ToType

/-- A proper initial segment of the index type has fewer than `𝔱` elements. -/
theorem card_Iio_lt (i : Idx) : #(Iio i) < 𝔱 := by
  have h : Cardinal.ord #Idx = typeLT Idx := by
    rw [mk_toType_towerLength, ord_towerNumber]
    simp
  have := Cardinal.mk_Iio_lt i h
  rw [mk_toType_towerLength] at this
  exact this

/-- Fewer than `𝔱` indices are strictly bounded in `Idx`. -/
theorem exists_forall_lt_of_card_lt {s : Set Idx} (hs : #s < 𝔱) : ∃ γ : Idx, ∀ α ∈ s, α < γ := by
  rw [← not_isCofinal_iff]
  intro hcof
  exact absurd (towerNumber_le_mk (isTower_tower.comp_subtype hcof)) (not_le.2 hs)

/-- **The recursion.** Given a step function shrinking infinite sets to infinite subsets of
infinite co-size, there is a strictly almost decreasing family indexed by `Idx` each of whose
members is the step applied to a pseudo-intersection of the earlier members. -/
theorem exists_almostDecreasing (step : Idx → Set ℕ → Set ℕ)
    (hstep : ∀ α B, B.Infinite → step α B ⊆ B ∧ (step α B).Infinite ∧ (B \ step α B).Infinite) :
    ∃ A : Idx → Set ℕ, (∀ α, (A α).Infinite) ∧
      (∀ β α, β < α → A α ⊆* A β ∧ (A β \ A α).Infinite) ∧
      ∀ α, ∃ B, B.Infinite ∧ (∀ β < α, B ⊆* A β) ∧ A α = step α B := by
  classical
  let F : ∀ α : Idx, (∀ β : Idx, β < α → Set ℕ) → Set ℕ := fun α prev =>
    step α (if h : ∃ S : Set ℕ, S.Infinite ∧ ∀ β (hβ : β < α), S ⊆* prev β hβ then h.choose
      else univ)
  let A : Idx → Set ℕ := WellFounded.fix wellFounded_lt F
  have hA : ∀ α, A α = F α (fun β _ => A β) := fun α => WellFounded.fix_eq _ _ _
  -- the consequences of the stage-`γ` description
  have derive : ∀ γ, (∃ B, B.Infinite ∧ (∀ β < γ, B ⊆* A β) ∧ A γ = step γ B) →
      (A γ).Infinite ∧ ∀ β < γ, A γ ⊆* A β ∧ (A β \ A γ).Infinite := by
    rintro γ ⟨B, hB, hBA, hAγ⟩
    obtain ⟨hsub, hinf, hgap⟩ := hstep γ B hB
    rw [hAγ]
    refine ⟨hinf, fun β hβ => ⟨AlmostSubset.subset_trans hsub (hBA β hβ), ?_⟩⟩
    -- `(B \ step B) \ (B \ A β) ⊆ A β \ step B`
    have h1 : (B \ step γ B) \ (B \ A β) ⊆ A β \ step γ B := by
      rintro x ⟨⟨hxB, hxs⟩, hx⟩
      exact ⟨by by_contra h; exact hx ⟨hxB, h⟩, hxs⟩
    exact (hgap.sdiff (hBA β hβ)).mono h1
  have main : ∀ α, ∃ B, B.Infinite ∧ (∀ β < α, B ⊆* A β) ∧ A α = step α B := by
    intro α
    refine wellFounded_lt.induction (C := fun α => ∃ B, B.Infinite ∧ (∀ β < α, B ⊆* A β) ∧
      A α = step α B) α ?_
    intro α ih
    · classical
      have hex : ∃ S : Set ℕ, S.Infinite ∧ ∀ β (_ : β < α), S ⊆* A β := by
        by_contra hne
        have hT : IsTower (fun β : Iio α => A β) := by
          refine ⟨fun β => (derive β (ih β β.property)).1, ?_, ?_, ?_⟩
          · intro β γ hle
            rcases hle.eq_or_lt with h | h
            · rw [show β = γ from h]
            · exact ((derive γ (ih γ γ.property)).2 β h).1
          · intro β γ hlt
            exact ((derive γ (ih γ γ.property)).2 β hlt).2
          · intro S hS
            by_contra h
            push Not at h
            exact hne ⟨S, hS, fun β hβ => h ⟨β, hβ⟩⟩
        exact absurd (towerNumber_le_mk hT) (not_le.2 (card_Iio_lt α))
      refine ⟨hex.choose, hex.choose_spec.1, hex.choose_spec.2, ?_⟩
      rw [hA α]
      simp only [F]
      simp only [hex, ↓reduceDIte]
  exact ⟨A, fun α => (derive α (main α)).1, fun β α h => (derive α (main α)).2 β h, main⟩

/-- The ultrafilter `q` on `ℕ` is generated by the strictly almost decreasing family `A`: its
members are the sets almost containing some `A α`. -/
structure IsTowerGenerated (q : Ultrafilter ℕ) (A : Idx → Set ℕ) : Prop where
  /-- Every member of the tower is infinite. -/
  infinite (α : Idx) : (A α).Infinite
  /-- The tower is strictly almost decreasing. -/
  decreasing ⦃β α : Idx⦄ : β < α → A α ⊆* A β ∧ (A β \ A α).Infinite
  /-- The ultrafilter consists of the sets almost containing a member of the tower. -/
  mem_iff (S : Set ℕ) : S ∈ q ↔ ∃ α, A α ⊆* S

namespace IsTowerGenerated

variable {q : Ultrafilter ℕ} {A : Idx → Set ℕ}

/-- A tower-generated ultrafilter is non-principal: it contains every cofinite set. -/
theorem le_cofinite (h : IsTowerGenerated q A) : (q : Filter ℕ) ≤ cofinite := by
  intro S hS
  obtain ⟨α⟩ : Nonempty Idx := inferInstance
  refine (h.mem_iff S).2 ⟨α, ?_⟩
  exact (Set.Finite.subset (mem_cofinite.1 hS) fun x hx => hx.2 : (A α \ S).Finite)

/-- **`P_𝔱`-point.** Fewer than `𝔱` members of a tower-generated ultrafilter have a common
pseudo-intersection in the ultrafilter. -/
theorem exists_pseudoIntersection (h : IsTowerGenerated q A) {κ : Type} (S : κ → Set ℕ)
    (hκ : #κ < 𝔱) (hS : ∀ i, S i ∈ q) : ∃ R ∈ q, ∀ i, R ⊆* S i := by
  choose α hα using fun i => (h.mem_iff _).1 (hS i)
  obtain ⟨γ, hγ⟩ := exists_forall_lt_of_card_lt (s := range α)
    ((mk_range_le (f := α)).trans_lt hκ)
  exact ⟨A γ, (h.mem_iff _).2 ⟨γ, AlmostSubset.refl _⟩, fun i =>
    ((h.decreasing (hγ _ (mem_range_self i))).1).trans (hα i)⟩

/-- A non-principal ultrafilter containing every member of the tower is the tower-generated
ultrafilter. -/
theorem eq_of_forall_mem (h : IsTowerGenerated q A) {q' : Ultrafilter ℕ}
    (hq' : (q' : Filter ℕ) ≤ cofinite) (hA : ∀ α, A α ∈ q') : q' = q := by
  refine Ultrafilter.eq_of_le (fun S hS => ?_)
  obtain ⟨α, hα⟩ := (h.mem_iff S).1 hS
  have hfin : (A α \ S)ᶜ ∈ q' := hq' hα.compl_mem_cofinite
  refine mem_of_superset (inter_mem (hA α) hfin) fun x hx => ?_
  by_contra hxS
  exact hx.2 ⟨hx.1, hxS⟩

end IsTowerGenerated

/-- A set almost contained in two sets is almost contained in their intersection. -/
theorem almostSubset_inter {α : Type*} {s t u : Set α} (ht : s ⊆* t) (hu : s ⊆* u) :
    s ⊆* t ∩ u :=
  (ht.union hu).subset fun x hx => by
    by_cases hxt : x ∈ t
    · exact Or.inr ⟨hx.1, fun h => hx.2 ⟨hxt, h⟩⟩
    · exact Or.inl ⟨hx.1, hxt⟩

/-- An infinite set has two disjoint infinite subsets whose union is the set. -/
theorem exists_split {D : Set ℕ} (hD : D.Infinite) :
    ∃ t ⊆ D, t.Infinite ∧ (D \ t).Infinite :=
  exists_infinite_subset_infinite_sdiff hD

/-- **Existence of tower-generated ultrafilters.** If `𝔠 ≤ 𝔱`, then for any assignment `good` of a
collection of sets to each index such that, of any two disjoint sets, one is good, there is a
tower-generated ultrafilter whose `α`-th tower member is `good α`. -/
theorem exists_towerGenerated (hT : 𝔠 ≤ 𝔱) (good : Idx → Set (Set ℕ))
    (hgood : ∀ α D D', Disjoint D D' → D ∈ good α ∨ D' ∈ good α) :
    ∃ (q : Ultrafilter ℕ) (A : Idx → Set ℕ), IsTowerGenerated q A ∧ ∀ α, A α ∈ good α := by
  classical
  -- an enumeration of `Set ℕ` by `Idx`
  obtain ⟨X, hX⟩ : ∃ X : Idx → Set ℕ, Function.Surjective X := by
    have hle : #(Set ℕ) ≤ #Idx := by
      rw [mk_set, mk_nat, two_power_aleph0, mk_toType_towerLength]; exact hT
    obtain ⟨g⟩ := hle
    exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩
  -- the step: decide `X α`, split, and choose a good piece
  have hexists : ∀ α B, B.Infinite → ∃ R : Set ℕ, R ⊆ B ∧ R.Infinite ∧ (B \ R).Infinite ∧
      (R ⊆ X α ∨ R ⊆ (X α)ᶜ) ∧ R ∈ good α := by
    intro α B hB
    obtain ⟨D, hDB, hDinf, hDdec, hDmem⟩ : ∃ D, D ⊆ B ∧ D.Infinite ∧ (D ⊆ X α ∨ D ⊆ (X α)ᶜ) ∧
        True := by
      by_cases h : (B ∩ X α).Infinite
      · exact ⟨B ∩ X α, inter_subset_left, h, Or.inl inter_subset_right, trivial⟩
      · refine ⟨B \ X α, sdiff_subset, ?_, Or.inr fun x hx => hx.2, trivial⟩
        intro hfin
        refine hB ((Set.not_infinite.1 h).union hfin |>.subset ?_)
        intro x hx
        by_cases hxX : x ∈ X α
        · exact Or.inl ⟨hx, hxX⟩
        · exact Or.inr ⟨hx, hxX⟩
    obtain ⟨t, htD, htinf, hDt⟩ := exists_split hDinf
    have hdisj : Disjoint t (D \ t) := disjoint_sdiff_right
    rcases hgood α t (D \ t) hdisj with hg | hg
    · refine ⟨t, htD.trans hDB, htinf, ?_, ?_, hg⟩
      · exact Set.Infinite.mono (s := D \ t) (t := B \ t) (fun x hx => ⟨hDB hx.1, hx.2⟩) hDt
      · rcases hDdec with h | h
        · exact Or.inl (htD.trans h)
        · exact Or.inr (htD.trans h)
    · refine ⟨D \ t, sdiff_subset.trans hDB, hDt, ?_, ?_, hg⟩
      · exact Set.Infinite.mono (s := t) (t := B \ (D \ t))
          (fun x hx => ⟨hDB (htD hx), fun h => h.2 hx⟩) htinf
      · rcases hDdec with h | h
        · exact Or.inl (sdiff_subset.trans h)
        · exact Or.inr (sdiff_subset.trans h)
  choose! step hstepB hstepinf hstepco hstepdec hstepgood using hexists
  obtain ⟨A, hAinf, hAdec, hAstep⟩ := exists_almostDecreasing step
    (fun α B hB => ⟨hstepB α B hB, hstepinf α B hB, hstepco α B hB⟩)
  have hAgood : ∀ α, A α ∈ good α := fun α => by
    obtain ⟨B, hB, -, hAB⟩ := hAstep α
    rw [hAB]; exact hstepgood α B hB
  have hAdecide : ∀ α, A α ⊆ X α ∨ A α ⊆ (X α)ᶜ := fun α => by
    obtain ⟨B, hB, -, hAB⟩ := hAstep α
    rw [hAB]; exact hstepdec α B hB
  -- the filter
  have hle : ∀ {α β : Idx}, α ≤ β → A β ⊆* A α := fun {α β} h => by
    rcases h.eq_or_lt with rfl | h
    · exact AlmostSubset.refl _
    · exact (hAdec _ _ h).1
  let F : Filter ℕ :=
    { sets := {S | ∃ α, A α ⊆* S}
      univ_sets := by
        obtain ⟨α⟩ : Nonempty Idx := inferInstance
        exact ⟨α, (Set.finite_empty.subset fun x hx => hx.2 trivial)⟩
      sets_of_superset := fun ⟨α, hα⟩ hST => ⟨α, hα.trans_subset hST⟩
      inter_sets := by
        rintro S T ⟨α, hα⟩ ⟨β, hβ⟩
        rcases le_total α β with h | h
        · exact ⟨β, almostSubset_inter ((hle h).trans hα) hβ⟩
        · exact ⟨α, almostSubset_inter hα ((hle h).trans hβ)⟩ }
  have hFmem : ∀ S, S ∈ F ↔ ∃ α, A α ⊆* S := fun S => Iff.rfl
  have hFdec : ∀ S, Sᶜ ∉ F ↔ S ∈ F := by
    intro S
    constructor
    · intro hS
      obtain ⟨α, rfl⟩ := hX S
      rcases hAdecide α with h | h
      · exact (hFmem _).2 ⟨α, almostSubset_of_subset h⟩
      · exact absurd ((hFmem _).2 ⟨α, almostSubset_of_subset (by simpa using h)⟩) hS
    · rintro ⟨α, hα⟩ ⟨β, hβ⟩
      have key : ∀ γ, A γ ⊆* S → A γ ⊆* Sᶜ → False := fun γ h1 h2 => by
        have := almostSubset_inter h1 h2
        exact hAinf γ (by simpa [AlmostSubset] using this)
      rcases le_total α β with h | h
      · exact key β ((hle h).trans hα) hβ
      · exact key α hα ((hle h).trans hβ)
  refine ⟨Ultrafilter.ofComplNotMemIff F hFdec, A, ⟨hAinf, fun β α h => hAdec β α h, fun S => ?_⟩,
    hAgood⟩
  exact Iff.rfl


/-- **Two tower-generated ultrafilters, the second not an image of the first.** Under `𝔱 = 𝔠`
there are tower-generated ultrafilters `p` and `q` on `ℕ` such that `q` is not the image
`Ultrafilter.map f p` of `p` under any map `f : ℕ → ℕ`.

At stage `α` the construction of `q` splits the current set into two disjoint infinite pieces and
keeps one whose `f_α`-preimage is not in `p`, where `f_α` enumerates all maps `ℕ → ℕ`. -/
theorem exists_pair (hT : 𝔱 = 𝔠) :
    ∃ (p q : Ultrafilter ℕ) (A B : Idx → Set ℕ), IsTowerGenerated p A ∧ IsTowerGenerated q B ∧
      ∀ f : ℕ → ℕ, q ≠ Ultrafilter.map f p := by
  obtain ⟨p, A, hpA, -⟩ := exists_towerGenerated hT.ge (fun _ => univ)
    (fun _ _ _ _ => Or.inl trivial)
  obtain ⟨f, hf⟩ : ∃ f : Idx → ℕ → ℕ, Function.Surjective f := by
    have hle : #(ℕ → ℕ) ≤ #Idx := by
      rw [mk_toType_towerLength, hT]; simp
    obtain ⟨g⟩ := hle
    exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩
  obtain ⟨q, B, hqB, hgood⟩ := exists_towerGenerated hT.ge
    (fun α => {R | f α ⁻¹' R ∉ p}) (fun α D D' hDD' => by
      by_contra hcon
      simp only [mem_ofPred_eq, not_or, not_not] at hcon
      have h1 : f α ⁻¹' D ∩ f α ⁻¹' D' ∈ p := inter_mem hcon.1 hcon.2
      have h2 : f α ⁻¹' D ∩ f α ⁻¹' D' = ∅ := by
        rw [← preimage_inter]
        rw [Set.disjoint_iff_inter_eq_empty.1 hDD']
        rfl
      rw [h2] at h1
      exact p.empty_notMem h1)
  refine ⟨p, q, A, B, hpA, hqB, fun g hg => ?_⟩
  obtain ⟨α, rfl⟩ := hf g
  have hmem : B α ∈ q := (hqB.mem_iff _).2 ⟨α, AlmostSubset.refl _⟩
  rw [hg, Ultrafilter.mem_map] at hmem
  exact hgood α hmem

end TowerUltrafilter

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.UltrafilterAttachmentTransfers
section _Consolidated_009

/-!
# Connectedness and coverings of ultrafilter attachments

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UltrafilterCap

variable {D : Type*} [TopologicalSpace D] {K : Set D}

/-- Any two distinguished points have intersecting open neighbourhoods. -/
theorem meets_of_attached {x y : UltrafilterCap K} (hx : attached x) (hy : attached y)
    {U V : Set (UltrafilterCap K)} (hu : IsOpen U) (hv : IsOpen V) (hxu : x ∈ U)
    (hyv : y ∈ V) : (U ∩ V).Nonempty := by
  obtain ⟨n, hn, hn'⟩ := Ultrafilter.nonempty_of_mem
    (inter_mem ((isOpen_iff.mp hu).2 x hxu hx) ((isOpen_iff.mp hv).2 y hyv hy))
  exact ⟨natPt n, hn, hn'⟩

/-- Distinct natural-number points cannot have disjoint neighbourhoods. -/
theorem not_t2 : ¬ T2Space (UltrafilterCap K) := by
  intro h
  have hn : (natPt 0 : UltrafilterCap K) ≠ natPt 1 := fun he ↦ Nat.zero_ne_one (Sum.inl.inj he)
  obtain ⟨U,V,hu,hv,h0,h1,hd⟩ := t2_separation hn
  obtain ⟨x, hx, hy⟩ := meets_of_attached (x := natPt 0) (y := natPt 1) trivial trivial hu hv h0 h1
  exact disjoint_left.mp hd hx hy

/-- Connectedness holds if every nonempty clopen part of the base meets the attachment set. -/
theorem preconnected_of_hits (hits : ∀ s : Set D, IsClopen s → s.Nonempty → (s ∩ K).Nonempty) :
    PreconnectedSpace (UltrafilterCap K) := by
  have emptySide (s : Set (UltrafilterCap K)) (hs : IsClopen s) (h0 : natPt 0 ∉ s) : s = ∅ := by
    have avoid (x : UltrafilterCap K) (hx : attached x) : x ∉ s := by
      intro hxs
      obtain ⟨z,hz,hz'⟩ := meets_of_attached hx (x := x) (y := natPt 0) trivial
        hs.isOpen hs.compl.isOpen hxs h0
      exact hz' hz
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    cases x with
    | inl n => exact avoid (natPt n) trivial hx
    | inr d =>
      obtain ⟨k,hks,hk⟩ := hits _ (hs.preimage isClosedEmbedding_basePt.continuous) ⟨d,hx⟩
      exact avoid (basePt k) hk hks
  apply preconnectedSpace_iff_clopen.mpr
  intro s hs
  by_cases h : natPt 0 ∈ s
  · exact Or.inr (compl_empty_iff.mp (emptySide _ hs.compl (by simpa using h)))
  · exact Or.inl (emptySide _ hs h)

/-- Extend a function by zero on the natural-number part. -/
def extendZero (f : D → ℝ) (x : UltrafilterCap K) : ℝ := Sum.elim (fun _ ↦ 0) f x

/-- A continuous real function on the base vanishing on the attachment set extends by zero. -/
theorem continuous_zeroExtension {f : D → ℝ} (hf : Continuous f) (hK : ∀ d ∈ K, f d = 0) :
    Continuous (extendZero (K := K) f) := by
  apply continuous_def.mpr
  intro U hU
  refine ⟨hU.preimage hf, ?_⟩
  intro x hx ha
  have hzero : (0 : ℝ) ∈ U := by
    cases x with
    | inl n => exact hx
    | inr d =>
      change f d ∈ U at hx
      rwa [hK d ha] at hx
  apply mem_of_superset (univ_mem : (univ : Set ℕ) ∈ hyperfilter ℕ)
  exact fun _ _ ↦ hzero

/-- A countable closed cover consists of the base and the remaining singleton points. -/
theorem countablyMetacompact [T1Space D] [CountablyMetacompactSpace D] :
    CountablyMetacompactSpace (UltrafilterCap K) := by
  let C : ℕ → Set (UltrafilterCap K)
    | 0 => range basePt
    | n+1 => {natPt n}
  apply countablyMetacompactSpace_of_countable_closed_cover C
  · rintro (_ | n)
    · exact isClosedEmbedding_basePt.isClosed_range
    · exact isClosed_singleton
  · apply eq_univ_of_forall
    rintro (n | d)
    · exact mem_iUnion.mpr ⟨n+1, rfl⟩
    · exact mem_iUnion.mpr ⟨0,d,rfl⟩
  · rintro (_ | n)
    · exact (Homeomorph.countablyMetacompactSpace_iff
        (isClosedEmbedding_basePt (K := K)).toIsEmbedding.toHomeomorph).mp inferInstance
    · change CountablyMetacompactSpace ({natPt n} : Set (UltrafilterCap K))
      infer_instance

end TopologyByExample.UltrafilterCap

end

end _Consolidated_009
