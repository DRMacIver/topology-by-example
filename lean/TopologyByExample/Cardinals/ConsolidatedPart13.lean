/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerPeak
public import TopologyByExample.Cardinals.LargePowerPeakApex
public import TopologyByExample.Cardinals.LargePowerPeakCone
public import TopologyByExample.Cardinals.LargePowerPlateauRecipes
public import TopologyByExample.Cardinals.SparseTwin004
public import TopologyByExample.Cardinals.SpectrumRelative
public import TopologyByExample.Cardinals.StandardOrdinals
public import TopologyByExample.Forcing.CountablePower.Exact
public import TopologyByExample.Forcing.CountablePower.PeakGap
public import TopologyByExample.Forcing.PowerFunction.CHLargePower
public import TopologyByExample.Forcing.PowerFunction.TwoGaps
public import TopologyByExample.Spaces.CohenModifiedPlank
public import TopologyByExample.Spaces.CountableWedgeOmegaOnePlusOne

/-!
# `TopologyByExample.Cardinals.ConsolidatedPart13`

Consolidated from 12 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Cardinals.StandardWedge
section _Consolidated_001

/-!
# The countable ordinal wedge and Cohen's modified plank

Ordinary points are dense but no countable set of them accumulates at
the common endpoint of the wedge, or at any point of the top edge of
the plank. The diagonal of the modified plank is closed and discrete.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Cardinals.Standard

section Wedge

open CountableWedgeOmegaOne

/-- The wedge has one apex and countably many copies of the countable ordinals. -/
theorem mk_countableWedge : #CountableWedgeOmegaOne = ℵ₁ := by
  let f : Option (ℕ × OmegaOne) ≃ CountableWedgeOmegaOne :=
    { toFun := fun p ↦ match p with
        | none => apex
        | some (n, a) => pt n a
      invFun := fun x ↦ match x with
        | apex => none
        | pt n a => some (n, a)
      left_inv := by rintro (_ | ⟨n, a⟩) <;> rfl
      right_inv := by rintro (_ | _) <;> rfl }
  rw [← mk_congr f, mk_option, mk_prod, lift_id, lift_id, mk_nat, mk_omegaOne,
    Cardinal.mul_eq_right aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le aleph0_ne_zero,
    add_eq_max aleph0_lt_aleph_one.le, max_eq_left (one_le_aleph0.trans aleph0_lt_aleph_one.le)]

/-- The common tails give a local base at the apex. -/
theorem character_countableWedge : character CountableWedgeOmegaOne ≤ ℵ₁ := by
  rw [character_le_iff aleph0_lt_aleph_one.le]
  rintro (⟨n, a⟩ | _)
  · obtain ⟨B, ho, hr, hs⟩ := (character_le_iff aleph0_lt_aleph_one.le).mp
      ((character_le_weight _).trans weight_omegaOne) a
    refine ⟨image (pt n) '' B, ?_, ?_, mk_image_le.trans hs⟩
    · rintro _ ⟨b, hb, rfl⟩
      exact ⟨isOpen_image_pt n (ho b hb).1, mem_image_of_mem _ (ho b hb).2⟩
    · intro U hu hx
      obtain ⟨b, hb, hs⟩ := hr _ (hu.preimage (continuous_pt n)) hx
      exact ⟨_, mem_image_of_mem _ hb, image_subset_iff.mpr hs⟩
  · refine ⟨range apexNbhd, ?_, ?_, mk_range_le.trans_eq mk_omegaOne⟩
    · rintro _ ⟨i, rfl⟩
      exact ⟨isOpen_apexNbhd i, apex_mem_apexNbhd i⟩
    · intro U ho hx
      obtain ⟨i, hi⟩ := hasAntitoneBasis_nhds_apex.mem_iff.mp (ho.mem_nhds hx)
      exact ⟨_, mem_range_self i, hi⟩

/-- The union of the local bases has cardinality at most ℵ₁. -/
theorem weight_countableWedge : weight CountableWedgeOmegaOne ≤ ℵ₁ :=
  weight_le_of_card_character ((card_le_iff aleph0_lt_aleph_one.le).mpr mk_countableWedge.le)
    character_countableWedge

/-- Any countable subset of the ordinary arms misses some common tail. -/
theorem piCharacter_countableWedge : ℵ₁ ≤ piCharacter CountableWedgeOmegaOne := by
  let f (x : ℕ × OmegaOne) := pt x.1 x.2
  have hd : DenseRange f := by
    rintro (⟨n, a⟩ | _)
    · exact subset_closure (mem_range_self (f := f) (n, a))
    · refine mem_closure_iff.mpr ?_
      intro U ho hx
      obtain ⟨i, hi⟩ := (CountableWedgeOmegaOne.isOpen_iff.mp ho).2 hx
      exact ⟨_, hi 0 _ (Order.lt_succ i), mem_range_self (f := f) (0, Order.succ i)⟩
  rw [aleph_one_le_iff]
  by_contra! hc
  obtain ⟨S, hs, hx⟩ := exists_small_accumulating_image hd apex
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    ((le_aleph0_iff_set_countable.mp (hs.trans hc)).image Prod.snd)
  obtain ⟨_, hp, s, hS, rfl⟩ := mem_closure_iff.mp hx _
    (isOpen_apexNbhd b) (apex_mem_apexNbhd b)
  exact (pt_mem_apexNbhd b s.1 s.2 |>.mp hp).not_ge (hb (mem_image_of_mem _ hS))

end Wedge

section Cohen

open CohenModifiedPlank

/-- Add isolated singletons to a base for the unmodified product. -/
theorem weight_cohen : weight CohenModifiedPlank ≤ ℵ₁ := by
  have hw : weight (OmegaOne × WithTop OmegaOne) ≤ ℵ₁ := by
    rw [weight_prod, ← weight_homeomorph OmegaOnePlusOne.homeomorphWithTop]
    exact max_le weight_omegaOne weight_omegaOnePlusOne
  obtain ⟨B, hb, hs⟩ := (weight_le_iff aleph0_lt_aleph_one.le).mp hw
  let I := {x : CohenModifiedPlank | (toProd x).2 ≠ ⊤}
  rw [weight_le_iff aleph0_lt_aleph_one.le]
  refine ⟨(preimage toProd '' B) ∪ ((fun x ↦ {x}) '' I), ?_, (mk_union_le _ _).trans
    ((add_le_add (mk_image_le.trans hs) (mk_image_le.trans ((mk_set_le I).trans
      CohenModifiedPlank.cardinality.le))).trans_eq (add_eq_self aleph0_lt_aleph_one.le))⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ (⟨b, h, rfl⟩ | ⟨x, hx, rfl⟩)
    · exact (hb.isOpen h).preimage continuous_toProd
    · exact CohenModifiedPlank.isOpen_singleton hx
  intro x U hx hu
  by_cases h : (toProd x).2 = ⊤
  · have hm := hu.mem_nhds hx
    rw [nhds_of_top h, Filter.mem_comap] at hm
    obtain ⟨V, hv, hsub⟩ := hm
    obtain ⟨b, hb, hxb, hbs⟩ := hb.mem_nhds_iff.mp hv
    exact ⟨_, Or.inl (mem_image_of_mem _ hb), hxb, (preimage_mono hbs).trans hsub⟩
  exact ⟨_, Or.inr (mem_image_of_mem _ h), mem_singleton x, singleton_subset_iff.mpr hx⟩

/-- A countable set of isolated points is closed, while all of them together are dense. -/
theorem piCharacter_cohen : ℵ₁ ≤ piCharacter CohenModifiedPlank := by
  let f (x : OmegaOne × OmegaOne) := toProd.symm (x.1, (x.2 : WithTop OmegaOne))
  have hd : DenseRange f := by
    intro x
    by_cases he : (toProd x).2 = ⊤
    · have hx : x = edge (toProd x).1 := toProd.injective (Prod.ext rfl he)
      rw [hx]
      refine mem_closure_iff.mpr ?_
      intro U ho hu
      obtain ⟨L, γ, hs⟩ := exists_rectangle_subset _ (ho.mem_nhds hu)
      refine ⟨_, hs ?_, mem_range_self (f := f) ((toProd x).1, Order.succ γ)⟩
      exact ⟨L.mem, WithTop.coe_lt_coe.mpr (Order.lt_succ γ)⟩
    obtain ⟨b, hb⟩ := WithTop.ne_top_iff_exists.mp he
    exact subset_closure ⟨((toProd x).1, b), toProd.injective (Prod.ext rfl hb)⟩
  rw [aleph_one_le_iff]
  by_contra! hc
  obtain ⟨S, hs, hx⟩ := exists_small_accumulating_image hd (edge ⊥)
  have hi : ∀ x ∈ f '' S, (toProd x).2 ≠ ⊤ := by
    rintro _ ⟨p, _, rfl⟩
    exact WithTop.coe_ne_top
  rw [(isClosed_of_countable_interior
    ((le_aleph0_iff_set_countable.mp (hs.trans hc)).image _) hi).closure_eq] at hx
  exact hi _ hx rfl

/-- No point of the top edge is a Gδ point. -/
theorem pseudocharacter_cohen : ℵ₁ ≤ pseudocharacter CohenModifiedPlank := by
  rw [aleph_one_le_iff]
  by_contra! hc
  exact not_isGδ_singleton_edge ⊥
    (pseudocharacter_eq_aleph0_iff.mp (le_antisymm hc (aleph0_le_pseudocharacter _)) _)

/-- The graph of the inclusion ω₁ → ω₁+1 is closed and consists of isolated points. -/
theorem extent_cohen : ℵ₁ ≤ extent CohenModifiedPlank := by
  let f (x : OmegaOne) := toProd.symm (x, (x : WithTop OmegaOne))
  have hi : Function.Injective f := fun _ _ h ↦ congrArg (fun x ↦ (toProd x).1) h
  rw [← mk_omegaOne, ← mk_range_eq f hi]
  apply mk_le_extent
  · have he : range f = {x : CohenModifiedPlank | ((toProd x).1 : WithTop OmegaOne) =
        (toProd x).2} := by
      ext x
      exact ⟨by rintro ⟨a, rfl⟩; rfl, fun h ↦ ⟨(toProd x).1, toProd.injective (Prod.ext rfl h)⟩⟩
    rw [he]
    exact isClosed_eq (WithTop.continuous_coe.comp continuous_toProd.fst) continuous_toProd.snd
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨a, rfl⟩
    refine ⟨{f a}, CohenModifiedPlank.isOpen_singleton WithTop.coe_ne_top, ?_⟩
    simp only [singleton_subset_iff, mem_range, exists_apply_eq_apply, inf_of_le_left]

end Cohen

assert_standard_axioms weight_countableWedge
assert_standard_axioms piCharacter_countableWedge
assert_standard_axioms weight_cohen
assert_standard_axioms piCharacter_cohen
assert_standard_axioms extent_cohen

end TopologyByExample.Cardinals.Standard

end

end _Consolidated_001

-- Source: TopologyByExample.Cardinals.SuccessorGaps
section _Consolidated_002

/-!
# Sums at successors of the continuum and of the first limit beth

Insert ℵ₁ below the continuum in each of two cardinal chains. A discrete
or Fort summand of that size gives a previously absent intermediate level
for cellularity, Lindelöf degree or character. The other summands use
final-segment spaces, Katětov extensions and a ranked cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

namespace SuccessorGap

private noncomputable def insertAlephOne (f : ℕ → Cardinal.{0}) : ℕ → Cardinal.{0}
  | 0 => ℵ₀
  | 1 => aleph 1
  | n + 2 => f (n + 1)

private theorem insertAlephOne_strictMono (h : aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    {f : ℕ → Cardinal.{0}} (hf : StrictMono f) (h₁ : f 1 = 𝔠) :
    StrictMono (insertAlephOne f) := by
  apply strictMono_nat_of_lt_succ
  rintro (_ | _ | n)
  · exact condChain_strictMono h (by decide : 0 < 1)
  · exact (condChain_strictMono h (by decide : 1 < 7)).trans_eq (condChain_seven.trans h₁.symm)
  · exact hf (Nat.lt_succ_self (n + 1))

private def shift : ℕ → ℕ
  | 0 => 0
  | n + 1 => n + 2

private def rank (a : CondAtom) (v : Fin 6 → ℕ) : Rank8 :=
  let m := fun i ↦ max (a.vec i) (shift (v i))
  denseRankNat8 ![0, 2, m 0, m 1, m 2, m 3, m 4, m 5]

private theorem sum_rank (h : aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    {f : ℕ → Cardinal.{0}} (hf : StrictMono f) (h₀ : f 0 = ℵ₀) (h₁ : f 1 = 𝔠)
    (a : CondAtom) (ha : ∀ i, a.vec i ≤ 1)
    {X : Type} [TopologicalSpace X] [Infinite X] [T2Space X] {v : Fin 6 → ℕ}
    (hv : classicSixVec X = fun i ↦ f (v i)) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Infinite Y ∧ T2Space Y ∧
      denseRank8 (classicEightVec Y) = rank a v := by
  have hg := insertAlephOne_strictMono h hf h₁
  have he (i : Fin 6) : condChain (a.vec i) = insertAlephOne f (a.vec i) := by
    have hi := ha i
    rcases (show a.vec i = 0 ∨ a.vec i = 1 by omega) with H | H <;> rw [H] <;> rfl
  have hs (n : ℕ) : f n = insertAlephOne f (shift n) := by
    cases n
    · exact h₀
    · rfl
  have : Infinite (a.space h) := a.instInf h
  have : T2Space (a.space h) := a.instT2 h
  refine ⟨a.space h ⊕ X, inferInstance, inferInstance, inferInstance, ?_⟩
  let m := fun i ↦ max (a.vec i) (shift (v i))
  have hv' (i : Fin 6) : classicSixVec (a.space h ⊕ X) i = insertAlephOne f (m i) := by
    rw [classicSixVec_sum, congrFun (a.sound h) i, congrFun hv i, he i, hs (v i)]
    exact hg.monotone.map_max.symm
  have h8 : classicEightVec (a.space h ⊕ X) = fun j ↦
      insertAlephOne f ((![0, 2, m 0, m 1, m 2, m 3, m 4, m 5] : Fin 8 → ℕ) j) := by
    funext j
    fin_cases j
    · rfl
    · exact h₁.symm
    · exact hv' 0
    · exact hv' 1
    · exact hv' 2
    · exact hv' 3
    · exact hv' 4
    · exact hv' 5
  rw [h8, denseRank8_comp_strictMono hg]
  rfl

private theorem succ_realised (h : aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    (a : SuccAtom) (l : List SuccAtom) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Infinite Y ∧ T2Space Y ∧
      denseRank8 (classicEightVec Y) = rank (.disc 1) (succRecipeVec a l) := by
  have : Infinite (evalSuccSpace a l) := instInfEvalSucc a l
  have : T2Space (evalSuccSpace a l) := instT2EvalSucc a l
  exact sum_rank h succChain_strictMono rfl rfl (.disc 1) (by decide) (evalSuccSpace_sound a l)

private theorem ranked_realised (h : aleph.{0} 6 < (𝔠 : Cardinal.{0})) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Infinite Y ∧ T2Space Y ∧
      denseRank8 (classicEightVec Y) = ⟨0, 2, 3, 4, 4, 1, 3, 4⟩ := by
  obtain ⟨X, t, hX, ht, hv⟩ := RankedCube.exists_sum aleph0_le_bethOmega
    bethOmega_lt_pow_aleph0 aleph0_le_bethOmega le_rfl le_rfl aleph0_le_bethOmega
  have hv' : classicSixVec X = fun i ↦
      singSuccChain ((![3, 4, 4, 0, 3, 4] : Fin 6 → ℕ) i) := by
    rw [hv]
    funext i
    fin_cases i <;> rfl
  have he : (⟨0, 2, 3, 4, 4, 1, 3, 4⟩ : Rank8) = rank (.disc 1) ![3, 4, 4, 0, 3, 4] := by
    decide +kernel
  rw [he]
  exact sum_rank h singSuccChain_strictMono rfl rfl (.disc 1) (by decide)
    (v := ![3, 4, 4, 0, 3, 4]) hv'

private theorem baire_realised (h : aleph.{0} 6 < (𝔠 : Cardinal.{0})) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Infinite Y ∧ T2Space Y ∧
      denseRank8 (classicEightVec Y) = ⟨0, 2, 3, 4, 4, 3, 1, 4⟩ := by
  have : Infinite SingSuccAtom.fsb.space := SingSuccAtom.fsb.instInf
  have : T2Space SingSuccAtom.fsb.space := SingSuccAtom.fsb.instT2
  have he : (⟨0, 2, 3, 4, 4, 3, 1, 4⟩ : Rank8) = rank (.fort 1) SingSuccAtom.fsb.vec := by
    decide +kernel
  rw [he]
  exact sum_rank h singSuccChain_strictMono rfl rfl (.fort 1) (by decide)
    (v := SingSuccAtom.fsb.vec) SingSuccAtom.fsb.sound

end SuccessorGap

/-- Six profiles with density a successor and exactly one level below the
continuum strictly above ℵ₀. -/
def successorGaps : List Rank8 := [
  ⟨0, 2, 1, 3, 3, 2, 2, 3⟩,
  ⟨0, 2, 1, 3, 3, 3, 2, 3⟩,
  ⟨0, 2, 1, 4, 4, 3, 3, 4⟩,
  ⟨0, 2, 1, 4, 4, 4, 3, 4⟩,
  ⟨0, 2, 3, 4, 4, 1, 3, 4⟩,
  ⟨0, 2, 3, 4, 4, 3, 1, 4⟩
]

theorem successorGaps_length : successorGaps.length = 6 := by decide

theorem successorGaps_sorted : isStrictlySorted (successorGaps.map Rank8.key) = true := by decide

theorem successorGaps_nodup : successorGaps.Nodup :=
  nodup_of_isStrictlySorted_map Rank8.key successorGaps successorGaps_sorted

theorem successorGaps_not_ch {r : Rank8} (hr : r ∈ successorGaps) : r.isChRule = false := by
  have h : successorGaps.all (fun r ↦ !r.isChRule) = true := by decide
  simpa only [Bool.not_eq_eq_eq_not, Bool.not_true] using List.all_eq_true.mp h r hr

/-- All six profiles occur under the large-continuum hypothesis. -/
theorem successorGaps_realised (h : aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ successorGaps) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  simp only [successorGaps, List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
  · exact SuccessorGap.succ_realised h (.fsc 0) []
  · exact SuccessorGap.succ_realised h (.fsc 0) [.katSucc 0]
  · exact SuccessorGap.succ_realised h (.fsc 1) []
  · exact SuccessorGap.succ_realised h (.fsc 1) [.katSucc 1]
  · exact SuccessorGap.ranked_realised h
  · exact SuccessorGap.baire_realised h

assert_standard_axioms successorGaps_realised

end TopologyByExample.Cardinals

end

end _Consolidated_002

-- Source: TopologyByExample.Cardinals.GapUnion
section _Consolidated_003

/-!
# Classic Six profiles separated by hypotheses on the continuum

The same two hypotheses separate realisation from non-realisation for
all seven families of profiles. Merging the increasing lists of keys lets
a single strict-order check certify that no profile is repeated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals

/-- Merge by recursion on a comparison budget so kernel reduction sees
each step directly. If the budget runs out, keep all remaining keys. -/
def mergeKeys : Nat → List Nat → List Nat → List Nat
  | 0, xs, ys => xs ++ ys
  | _ + 1, [], ys => ys
  | _ + 1, x :: xs, [] => x :: xs
  | n + 1, x :: xs, y :: ys =>
    if x ≤ y then x :: mergeKeys n xs (y :: ys) else y :: mergeKeys n (x :: xs) ys

/-- The merge preserves multiplicities for every budget. -/
private theorem mergeKeys_perm (n : Nat) (xs ys : List Nat) :
    (mergeKeys n xs ys).Perm (xs ++ ys) := by
  induction n generalizing xs ys with
  | zero => exact List.Perm.refl _
  | succ n ih =>
    cases xs with
    | nil => exact List.Perm.refl _
    | cons x xs =>
      cases ys with
      | nil => simp only [mergeKeys, List.append_nil, List.Perm.refl]
      | cons y ys =>
        rw [mergeKeys]
        split
        · exact (ih xs (y :: ys)).cons x
        · exact List.perm_cons_append_cons y (ih (x :: xs) ys)

/-- Replacing concatenation by repeated merging preserves every occurrence. -/
theorem mergeLists_perm (n : Nat) (xss : List (List Nat)) :
    (xss.foldr (mergeKeys n) []).Perm xss.flatten := by
  induction xss with
  | nil => exact List.Perm.refl _
  | cons xs xss ih => exact (mergeKeys_perm n xs _).trans (ih.append_left xs)

/-- Profiles with at least one level strictly between ℵ₀ and the continuum. -/
def gapRanks : List Rank8 :=
  [condWitnessRanks, gapSums, RankedCube.gaps, branchGaps,
    successorGaps, topGaps, IndependentCube.gaps].flatten

private theorem mem_gapRanks {r : Rank8} :
    r ∈ gapRanks ↔ r ∈ condWitnessRanks ∨ r ∈ gapSums ∨ r ∈ RankedCube.gaps ∨
      r ∈ branchGaps ∨ r ∈ successorGaps ∨ r ∈ topGaps ∨ r ∈ IndependentCube.gaps := by
  simp only [gapRanks, List.flatten_cons, List.flatten_nil, List.append_nil, List.mem_append]

/-- Number of profiles from the seven lists. -/
theorem gapRanks_length : gapRanks.length = 1012 := by
  have he : IndependentCube.gaps.length = 2 := by decide
  have hc : RankedCube.gaps.length = 9 := by decide
  simp only [gapRanks, List.flatten_cons, List.flatten_nil, List.append_nil, List.length_append,
    condWitnessRanks_length, gapSums_length, hc, branchGaps_length, successorGaps_length,
    topGaps_length, he]

/-- Fuel-free structural merge helper (pure `List.rec`, no well-founded recursion). -/
private def fastMergeGo (x : Nat) (xs : List Nat) (cont : List Nat → List Nat) :
    List Nat → List Nat
  | [] => x :: xs
  | y :: ys => if Nat.ble x y then x :: cont (y :: ys) else y :: fastMergeGo x xs cont ys

/-- Fuel-free structural merge of two lists of natural numbers. -/
private def fastMerge : List Nat → List Nat → List Nat
  | [], ys => ys
  | x :: xs, ys => fastMergeGo x xs (fastMerge xs) ys

private theorem fastMergeGo_perm (x : Nat) (xs : List Nat) (cont : List Nat → List Nat)
    (hcont : ∀ ys, (cont ys).Perm (xs ++ ys)) :
    ∀ ys, (fastMergeGo x xs cont ys).Perm (x :: xs ++ ys)
  | [] => by simp only [fastMergeGo, List.append_nil, List.Perm.refl]
  | y :: ys => by
    unfold fastMergeGo
    split
    · exact (hcont (y :: ys)).cons x
    · exact List.perm_cons_append_cons y (fastMergeGo_perm x xs cont hcont ys)

private theorem fastMerge_perm : ∀ (xs ys : List Nat), (fastMerge xs ys).Perm (xs ++ ys)
  | [], _ => List.Perm.refl _
  | x :: xs, ys => fastMergeGo_perm x xs (fastMerge xs) (fastMerge_perm xs) ys

/-- Fast strict-ascending check using primitive kernel `Nat.blt`. -/
private def isStrictlySortedNat : List Nat → Bool
  | [] => true
  | [_] => true
  | a :: b :: l => Nat.blt a b && isStrictlySortedNat (b :: l)

private theorem isStrictlySortedNat_eq : ∀ l : List Nat,
    isStrictlySortedNat l = isStrictlySorted l
  | [] => rfl
  | [_] => rfl
  | a :: b :: l => by
    simp only [isStrictlySortedNat, isStrictlySorted, isStrictlySortedNat_eq (b :: l)]

/-- Balanced merge of a list of lists, reducing pass depth to `⌈log₂ k⌉`. -/
private def mergePairs : List (List Nat) → List (List Nat)
  | [] => []
  | [xs] => [xs]
  | xs :: ys :: rest => fastMerge xs ys :: mergePairs rest

private theorem mergePairs_perm : ∀ xss : List (List Nat),
    (mergePairs xss).flatten.Perm xss.flatten
  | [] => List.Perm.refl _
  | [xs] => List.Perm.refl _
  | xs :: ys :: rest => by
    simp only [mergePairs, List.flatten_cons]
    rw [← List.append_assoc]
    exact (fastMerge_perm xs ys).append (mergePairs_perm rest)

private def mergeBalanced : Nat → List (List Nat) → List Nat
  | _, [] => []
  | _, [xs] => xs
  | 0, xss => xss.flatten
  | n + 1, xss => mergeBalanced n (mergePairs xss)

private theorem mergeBalanced_perm : ∀ (n : Nat) (xss : List (List Nat)),
    (mergeBalanced n xss).Perm xss.flatten
  | _, [] => by simp only [mergeBalanced, List.flatten_nil, List.Perm.refl]
  | _, [xs] => by simp only [mergeBalanced, List.flatten_cons, List.flatten_nil, List.append_nil,
      List.Perm.refl]
  | 0, xss => by
    cases xss with
    | nil => simp only [mergeBalanced, List.flatten_nil, List.Perm.refl]
    | cons a t =>
      cases t with
      | nil => simp only [mergeBalanced, List.flatten_cons, List.flatten_nil, List.append_nil,
          List.Perm.refl]
      | cons b rest => exact List.Perm.refl _
  | n + 1, xss => by
    cases xss with
    | nil => simp only [mergeBalanced, List.flatten_nil, List.Perm.refl]
    | cons a t =>
      cases t with
      | nil => simp only [mergeBalanced, List.flatten_cons, List.flatten_nil, List.append_nil,
          List.Perm.refl]
      | cons b rest =>
        exact (mergeBalanced_perm n (mergePairs (a :: b :: rest))).trans
          (mergePairs_perm (a :: b :: rest))

/-- Balanced bottom-up `O(n log n)` merge-sort of a list of `Nat`s (handles up to `2^11 = 2048`). -/
private def sortNatList (xs : List Nat) : List Nat :=
  mergeBalanced 11 (xs.map fun x ↦ [x])

private theorem sortNatList_perm (xs : List Nat) : (sortNatList xs).Perm xs := by
  have hflat : (xs.map fun x ↦ [x]).flatten = xs := by
    induction xs with
    | nil => rfl
    | cons a l ih => simp only [List.map_cons, List.flatten_cons, ih, List.cons_append,
        List.nil_append]
  exact (mergeBalanced_perm 11 (xs.map fun x ↦ [x])).trans (by rw [hflat])

private def violatesSchFast (r : Rank8) : Bool :=
  Nat.beq r.chi r.a0 && Nat.blt r.cont r.d && Nat.blt (r.d + 1) r.card

private theorem violatesSchFast_eq (r : Rank8) : violatesSchFast r = r.violatesSch := by
  apply Bool.eq_iff_iff.mpr
  simp only [violatesSchFast, Bool.and_eq_true, Nat.beq_eq, Nat.blt_eq, and_assoc,
      Rank8.violatesSch, Bool.decide_and, decide_eq_true_eq]

/-- Extract `Rank8.key` and verify `!violatesSchFast` in a single kernel pass. -/
private def keysIfNoSch : List Rank8 → Option (List Nat)
  | [] => some []
  | r :: rs =>
    if violatesSchFast r then none
    else match keysIfNoSch rs with
      | none => none
      | some ks => some (r.key :: ks)

private theorem keysIfNoSch_eq_some : ∀ (rs : List Rank8) (ks : List Nat),
    keysIfNoSch rs = some ks →
      ks = rs.map Rank8.key ∧ (rs.all fun r ↦ !violatesSchFast r) = true
  | [], _, h => by
    simp only [keysIfNoSch, Option.some.injEq] at h
    exact ⟨h.symm, rfl⟩
  | r :: rs, ks, h => by
    simp only [keysIfNoSch] at h
    cases hv : violatesSchFast r with
    | true => simp only [hv, ↓reduceIte, reduceCtorEq] at h
    | false =>
      simp only [hv, Bool.false_eq_true, ↓reduceIte] at h
      cases hrec : keysIfNoSch rs with
      | none => simp only [hrec, reduceCtorEq] at h
      | some ks' =>
        simp only [hrec, Option.some.injEq] at h
        obtain ⟨hm, ha⟩ := keysIfNoSch_eq_some rs ks' hrec
        exact ⟨by simp [← h, hm], by simp [hv, ha]⟩

private def collectKeysIfNoSch : List (Bool × List Rank8) → Option (List (List Nat))
  | [] => some []
  | (doSort, rs) :: rest =>
    match keysIfNoSch rs with
    | none => none
    | some ks =>
      match collectKeysIfNoSch rest with
      | none => none
      | some kss => some ((if doSort then sortNatList ks else ks) :: kss)

private theorem collectKeysIfNoSch_eq_some : ∀ (xss : List (Bool × List Rank8))
    (kss : List (List Nat)),
    collectKeysIfNoSch xss = some kss →
      kss.flatten.Perm ((xss.map Prod.snd).map (List.map Rank8.key)).flatten ∧
        ((xss.map Prod.snd).flatten.all fun r ↦ !violatesSchFast r) = true
  | [], _, h => by
    simp only [collectKeysIfNoSch, Option.some.injEq] at h
    exact ⟨by simp only [← h, List.flatten_nil, List.map_nil, List.Perm.refl], rfl⟩
  | (doSort, rs) :: rest, kss, h => by
    simp only [collectKeysIfNoSch] at h
    cases hk : keysIfNoSch rs with
    | none => simp only [hk, reduceCtorEq] at h
    | some ks =>
      simp only [hk] at h
      cases hr : collectKeysIfNoSch rest with
      | none => simp only [hr, reduceCtorEq] at h
      | some kss' =>
        simp only [hr, Option.some.injEq] at h
        obtain ⟨hm, ha⟩ := keysIfNoSch_eq_some rs ks hk
        obtain ⟨hperm, hall⟩ := collectKeysIfNoSch_eq_some rest kss' hr
        have hhead : (if doSort then sortNatList ks else ks).Perm (rs.map Rank8.key) := by
          cases doSort
          · simp only [Bool.false_eq_true, ↓reduceIte, hm, List.Perm.refl]
          · simpa only [↓reduceIte, hm] using sortNatList_perm ks
        refine ⟨?_, ?_⟩
        · simp only [← h, List.flatten_cons, List.map_cons]
          exact hhead.append hperm
        · simp only [List.map_cons, List.flatten_cons, List.all_append, Bool.and_eq_true]
          exact ⟨ha, hall⟩

private def checkAllKeysAndSch (xss : List (Bool × List Rank8)) : Bool :=
  match collectKeysIfNoSch xss with
  | none => false
  | some kss => isStrictlySortedNat (mergeBalanced 5 kss)

private theorem checkAllKeysAndSch_sound (xss : List (Bool × List Rank8))
    (h : checkAllKeysAndSch xss = true) :
    ((xss.map Prod.snd).map (List.map Rank8.key)).flatten.Nodup ∧
      ((xss.map Prod.snd).flatten.all fun r ↦ !violatesSchFast r) = true := by
  unfold checkAllKeysAndSch at h
  cases hc : collectKeysIfNoSch xss with
  | none => simp only [hc, Bool.false_eq_true] at h
  | some kss =>
    simp only [hc] at h
    obtain ⟨hperm, hall⟩ := collectKeysIfNoSch_eq_some xss kss hc
    refine ⟨?_, hall⟩
    apply hperm.nodup_iff.mp
    apply (mergeBalanced_perm 5 kss).nodup
    apply nodup_of_isStrictlySorted
    rw [← isStrictlySortedNat_eq]
    exact h

/-- Single kernel verification that all 19 witness lists have pairwise distinct keys
and satisfy the countable power test. -/
private theorem all19_keys_nodup_and_sch :
    ([zfcWitnessRanks, Coverage.newRanks, peakChRanks, plateauChRanks, largePowerRanks,
      peakGapRanks, plateauGapRanks, mixedPowerRanks, condWitnessRanks, gapSums,
      RankedCube.gaps, branchGaps, successorGaps, topGaps, IndependentCube.gaps,
      [Coverage.smallDegree], peakApexRanks, peakConeRanks, Coverage.singularGaps].map
        (List.map Rank8.key)).flatten.Nodup ∧
    ([zfcWitnessRanks, Coverage.newRanks, peakChRanks, plateauChRanks, largePowerRanks,
      peakGapRanks, plateauGapRanks, mixedPowerRanks, condWitnessRanks, gapSums,
      RankedCube.gaps, branchGaps, successorGaps, topGaps, IndependentCube.gaps,
      [Coverage.smallDegree], peakApexRanks, peakConeRanks, Coverage.singularGaps].flatten.all
        fun r ↦ !violatesSchFast r) = true := by
  have h : checkAllKeysAndSch [
      (false, zfcWitnessRanks), (true, Coverage.newRanks),
      (false, peakChRanks), (false, plateauChRanks), (false, largePowerRanks),
      (false, peakGapRanks), (false, plateauGapRanks), (false, mixedPowerRanks),
      (false, condWitnessRanks), (false, gapSums), (false, RankedCube.gaps),
      (false, branchGaps), (false, successorGaps), (false, topGaps),
      (false, IndependentCube.gaps), (false, [Coverage.smallDegree]),
      (true, peakApexRanks), (true, peakConeRanks), (true, Coverage.singularGaps)] = true := by
    decide +kernel
  simpa only [List.map_cons, List.map_nil] using checkAllKeysAndSch_sound _ h

private theorem all19_keys_nodup :
    ([zfcWitnessRanks, Coverage.newRanks, peakChRanks, plateauChRanks, largePowerRanks,
      peakGapRanks, plateauGapRanks, mixedPowerRanks, condWitnessRanks, gapSums,
      RankedCube.gaps, branchGaps, successorGaps, topGaps, IndependentCube.gaps,
      [Coverage.smallDegree], peakApexRanks, peakConeRanks, Coverage.singularGaps].map
        (List.map Rank8.key)).flatten.Nodup :=
  all19_keys_nodup_and_sch.1

private theorem all19_no_sch :
    ([zfcWitnessRanks, Coverage.newRanks, peakChRanks, plateauChRanks, largePowerRanks,
      peakGapRanks, plateauGapRanks, mixedPowerRanks, condWitnessRanks, gapSums,
      RankedCube.gaps, branchGaps, successorGaps, topGaps, IndependentCube.gaps,
      [Coverage.smallDegree], peakApexRanks, peakConeRanks, Coverage.singularGaps].flatten.all
        fun r ↦ !violatesSchFast r) = true :=
  all19_keys_nodup_and_sch.2

private theorem all19_nodup :
    [zfcWitnessRanks, Coverage.newRanks, peakChRanks, plateauChRanks, largePowerRanks,
      peakGapRanks, plateauGapRanks, mixedPowerRanks, condWitnessRanks, gapSums,
      RankedCube.gaps, branchGaps, successorGaps, topGaps, IndependentCube.gaps,
      [Coverage.smallDegree], peakApexRanks, peakConeRanks,
      Coverage.singularGaps].flatten.Nodup := by
  apply List.Nodup.of_map Rank8.key
  rw [List.map_flatten]
  exact all19_keys_nodup

/-- The additional profiles with two gaps are distinct from all the earlier ones. -/
theorem mixed_append_gapRanks_nodup : (mixedPowerRanks ++ gapRanks).Nodup := by
  have h := all19_nodup
  have hsplit : [zfcWitnessRanks, Coverage.newRanks, peakChRanks, plateauChRanks, largePowerRanks,
      peakGapRanks, plateauGapRanks, mixedPowerRanks, condWitnessRanks, gapSums,
      RankedCube.gaps, branchGaps, successorGaps, topGaps, IndependentCube.gaps,
      [Coverage.smallDegree], peakApexRanks, peakConeRanks, Coverage.singularGaps].flatten =
      (zfcWitnessRanks ++ Coverage.newRanks ++ peakChRanks ++ plateauChRanks ++ largePowerRanks ++
        peakGapRanks ++ plateauGapRanks) ++ ((mixedPowerRanks ++ gapRanks) ++
        ([Coverage.smallDegree] ++ peakApexRanks ++ peakConeRanks ++ Coverage.singularGaps)) := by
    simp only [gapRanks, List.flatten_cons, List.flatten_nil, List.append_nil, List.append_assoc]
  rw [hsplit] at h
  exact h.of_append_right.of_append_left

/-- Every profile occurs just once in the combined list. -/
theorem gapRanks_nodup : gapRanks.Nodup :=
  (List.nodup_append.mp mixed_append_gapRanks_nodup).2.1

/-- The 677 gap witnesses and the 277 additional sums give 954 distinct profiles. -/
theorem condWitnessRanks_append_gapSums_nodup : (condWitnessRanks ++ gapSums).Nodup := by
  apply List.Nodup.of_append_left
    (l₂ := [RankedCube.gaps, branchGaps, successorGaps, topGaps, IndependentCube.gaps].flatten)
  rw [List.append_assoc]
  exact gapRanks_nodup

/-- Every member has a rank strictly between the first rank and that of the continuum. -/
theorem gapRanks_not_ch {r : Rank8} (hr : r ∈ gapRanks) : r.isChRule = false := by
  rcases mem_gapRanks.mp hr with hr | hr | hr | hr | hr | hr | hr
  · simpa only [Bool.not_eq_eq_eq_not,
      Bool.not_true] using List.all_eq_true.mp condWitnessRanks_summary.2.2 r hr
  · exact gapSums_not_ch hr
  · have h : RankedCube.gaps.all (fun r ↦ !r.isChRule) = true := by decide +kernel
    simpa only [Bool.not_eq_eq_eq_not, Bool.not_true] using List.all_eq_true.mp h r hr
  · exact branchGaps_not_ch hr
  · exact successorGaps_not_ch hr
  · exact topGaps_not_ch hr
  · have h : IndependentCube.gaps.all (fun r ↦ !r.isChRule) = true := by decide +kernel
    simpa only [Bool.not_eq_eq_eq_not, Bool.not_true] using List.all_eq_true.mp h r hr

/-- All the profiles occur among infinite Hausdorff spaces when the continuum is large. -/
theorem gapRanks_realised (h : aleph.{0} 6 < (𝔠 : Cardinal.{0}))
    {r : Rank8} (hr : r ∈ gapRanks) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      denseRank8 (classicEightVec X) = r := by
  rcases mem_gapRanks.mp hr with hr | hr | hr | hr | hr | hr | hr
  · exact condWitnessRanks_realised h hr
  · exact gapSums_realised h hr
  · exact RankedCube.gaps_realised h hr
  · exact branchGaps_realised h hr
  · exact successorGaps_realised h hr
  · exact topGaps_realised h hr
  · exact IndependentCube.gaps_realised h hr

/-- The two consistent hypotheses give opposite answers for every profile in the list. -/
theorem strict_independence_gapRanks {r : Rank8} (hr : r ∈ gapRanks) :
    (aleph.{0} 6 < (𝔠 : Cardinal.{0}) →
      ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
        denseRank8 (classicEightVec X) = r) ∧
    ((𝔠 : Cardinal.{0}) = aleph 1 →
      ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
        denseRank8 (classicEightVec X) ≠ r) :=
  ⟨fun h ↦ gapRanks_realised h hr,
    fun hCH X _ _ _ ↦ gapProfile_not_realised_of_ch hCH (gapRanks_not_ch hr) X⟩

assert_standard_axioms gapRanks_length
assert_standard_axioms gapRanks_nodup
assert_standard_axioms strict_independence_gapRanks

end TopologyByExample.Cardinals

end

end _Consolidated_003

-- Source: TopologyByExample.Cardinals.JointGapIndependence
section _Consolidated_004

/-!
# Opposite answers under certified hypotheses for 1010 profiles

The same pair of hypotheses works for every member of `gapRanks`. Under
ℵ_ω ≤ 𝔠 each has an infinite Hausdorff witness. Under CH none does.

Each hypothesis has a closed first-order sentence, a proof of its
equivalence to that hypothesis in the ambient universe of sets, and a
countable transitive model of ZFC satisfying the sentence. The implications
for realisation are Lean theorems. The package `SplitByConsistentHypotheses`
makes no assertion of first-order independence for a sentence expressing
realisation itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal TopologyByExample.Forcing

namespace TopologyByExample.Cardinals.Coverage

/-- The two certified hypotheses give opposite answers for this profile. -/
def gapRankSplit {r : Rank8} (hr : r ∈ gapRanks) :
    SplitByConsistentHypotheses (Realised r) where
  pos := aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0})
  neg := (𝔠 : Cardinal.{0}) = aleph 1
  posConsistent := continuumGeAlephOmegaIndependentOfZFC.toConsistentWithZFC
  negConsistent := chIndependentOfZFC.toConsistentWithZFC
  of_pos h := gapRanks_realised (lt_of_lt_of_le
    (aleph_lt_aleph.mpr (by exact_mod_cast Ordinal.natCast_lt_omega0 6)) h) hr
  not_of_neg h := by
    rintro ⟨X, t, hi, ht, hrank⟩
    exact (strict_independence_gapRanks hr).2 h X hrank

/-- The entire list is realised under one hypothesis and omitted under the other. -/
theorem gapRanks_all_or_none :
    (aleph.{0} Ordinal.omega0 ≤ (𝔠 : Cardinal.{0}) → ∀ r ∈ gapRanks, Realised r) ∧
      ((𝔠 : Cardinal.{0}) = aleph 1 → ∀ r ∈ gapRanks, ¬ Realised r) :=
  ⟨fun h _ hr ↦ (gapRankSplit hr).of_pos h, fun h _ hr ↦ (gapRankSplit hr).not_of_neg h⟩

assert_standard_axioms gapRankSplit
assert_standard_axioms gapRanks_all_or_none

end TopologyByExample.Cardinals.Coverage

end

end _Consolidated_004

-- Source: TopologyByExample.Cardinals.RankSums
section _Consolidated_005

/-!
# A simultaneous lower bound when the continuum is large

The unconditional ranks have no intermediate cardinal between ℵ₀ and
the continuum. They therefore contribute in full in addition to the
1012 profiles with such an intermediate cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Cardinals.Coverage

/-- At least 1315 profiles occur together when the continuum exceeds ℵ₆. -/
theorem large_continuum_lower (h : aleph 6 < (𝔠 : Cardinal.{0})) :
    1315 ≤ realisedRows.ncard := by
  have hd : (zfc ++ gapRanks).Nodup := by
    refine List.nodup_append.mpr ⟨zfc_nodup, gapRanks_nodup, ?_⟩
    intro x hx y hy e
    subst y
    exact Bool.noConfusion ((zfc_isChRule hx).symm.trans (gapRanks_not_ch hy))
  have hl : (zfc ++ gapRanks).length = 1315 := by
    rw [List.length_append, zfc_length, gapRanks_length]
  rw [← hl]
  refine length_le_realisedRows_ncard _ hd fun r hr ↦ ?_
  rcases List.mem_append.mp hr with hr | hr
  · exact zfc_realised hr
  · exact gapRanks_realised h hr

assert_standard_axioms large_continuum_lower

end TopologyByExample.Cardinals.Coverage

end

end _Consolidated_005

-- Source: TopologyByExample.Cardinals.PowerCoverage
section _Consolidated_006

/-!
# Simultaneous realisations with two gaps in the power function

Cardinals between the continuum and its power set provide 319 profiles
that meet the CH rule but fail the GCH rule. The two gaps together
provide another 207 profiles outside the CH list.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal TopologyByExample.Forcing

namespace TopologyByExample.Cardinals.Coverage

/-- Arithmetic needed by the simultaneous constructions. -/
abbrev TwoGaps : Prop := aleph.{0} 6 < (𝔠 : Cardinal.{0}) ∧ LargePower.Hyp

/-- The model with continuum ℵ₇ and at least ℵ_ω subsets of the reals suffices. -/
theorem twoGaps_of_model (h : (𝔠 : Cardinal.{0}) = aleph 7 ∧
    aleph.{0} Ordinal.omega0 ≤ 2 ^ (𝔠 : Cardinal.{0})) : TwoGaps := by
  refine ⟨by rw [h.1]; exact aleph_lt_aleph.mpr (by exact_mod_cast (by decide : (6 : ℕ) < 7)),
    lt_of_lt_of_le ?_ h.2⟩
  rw [h.1]
  have he (n : ℕ) : (Order.succ^[n]) (aleph.{0} 7) = aleph (7 + n : ℕ) := by
    induction n with
    | zero => simp only [Function.iterate_zero, id_eq, add_zero, Nat.cast_ofNat]
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih, Cardinal.succ_aleph]
      simp only [Nat.cast_add, Nat.cast_ofNat, add_assoc, Nat.cast_one]
  rw [he]
  exact aleph_lt_aleph.mpr (Ordinal.natCast_lt_omega0 _)

theorem mixed (h : TwoGaps) : LargePower.MixedHyp :=
  ⟨lt_trans (aleph_lt_aleph.mpr (by exact_mod_cast (by decide : (3 : ℕ) < 6))) h.1, h.2⟩

private theorem power_nodup : (zfc ++ largePowerRanks).Nodup := by
  refine List.nodup_append.mpr ⟨zfc_nodup, largePowerRanks_nodup, ?_⟩
  intro x hx y hy e
  subst y
  exact Bool.noConfusion ((zfc_isGchRule hx).symm.trans (largePowerRanks_rules hy).2)

private theorem power_realised (h : LargePower.Hyp) {r : Rank8}
    (hr : r ∈ zfc ++ largePowerRanks) : Realised r :=
  (List.mem_append.mp hr).elim zfc_realised (largePowerRanks_realised h)

/-- A large second power alone suffices for 622 orders from the CH list. -/
theorem large_power_lower (h : LargePower.Hyp) : 622 ≤ realisedRows.ncard := by
  have hl : (zfc ++ largePowerRanks).length = 622 := by
    rw [List.length_append, zfc_length, largePowerRanks_length]
  rw [← hl]
  exact length_le_realisedRows_ncard _ power_nodup (fun _ hr ↦ power_realised h hr)

/-- Count profiles under a common hypothesis on both powers. -/
theorem two_gaps_lower (h : TwoGaps) : 1841 ≤ realisedRows.ncard := by
  let l := (zfc ++ largePowerRanks) ++ (mixedPowerRanks ++ gapRanks)
  have hl : l.length = 1841 := by
    simp only [l, List.length_append, zfc_length, largePowerRanks_length,
      mixedPowerRanks_length, gapRanks_length]
  have hd : l.Nodup := by
    refine List.nodup_append.mpr ⟨power_nodup, mixed_append_gapRanks_nodup, ?_⟩
    intro x hx y hy e
    subst y
    have ht := (List.mem_append.mp hx).elim zfc_isChRule (fun hp ↦ (largePowerRanks_rules hp).1)
    have hf := (List.mem_append.mp hy).elim mixedPowerRanks_not_ch gapRanks_not_ch
    exact Bool.noConfusion (ht.symm.trans hf)
  rw [← hl]
  refine length_le_realisedRows_ncard _ hd fun r hr ↦ ?_
  rcases List.mem_append.mp hr with hr | hr
  · exact power_realised h.2 hr
  exact (List.mem_append.mp hr).elim (mixedPowerRanks_realised (mixed h)) (gapRanks_realised h.1)

/-- The power gap witnesses already occur under a certified hypothesis extending CH. -/
def largePowerRankSplit {r : Rank8} (hr : r ∈ largePowerRanks) :
    SplitByConsistentHypotheses (Realised r) where
  pos := (𝔠 : Cardinal.{0}) = aleph 1 ∧ aleph.{0} Ordinal.omega0 ≤ 2 ^ (𝔠 : Cardinal.{0})
  neg := GCH.{0}
  posConsistent := chAndLargeContinuumPowerConsistentWithZFC
  negConsistent := gchConsistentWithZFC
  of_pos h := largePowerRanks_realised (LargePower.of_ch_and_large_power h) hr
  not_of_neg h := by
    rintro ⟨X, t, hi, ht, he⟩
    exact (strict_independence_largePowerRanks hr).2 h X he

/-- The constructions with both gaps also have certified opposing hypotheses. -/
def mixedPowerRankSplit {r : Rank8} (hr : r ∈ mixedPowerRanks) :
    SplitByConsistentHypotheses (Realised r) where
  pos := (𝔠 : Cardinal.{0}) = aleph 7 ∧ aleph.{0} Ordinal.omega0 ≤ 2 ^ (𝔠 : Cardinal.{0})
  neg := (𝔠 : Cardinal.{0}) = aleph 1
  posConsistent := twoGapsConsistentWithZFC
  negConsistent := chIndependentOfZFC.toConsistentWithZFC
  of_pos h := mixedPowerRanks_realised (mixed (twoGaps_of_model h)) hr
  not_of_neg h := by
    rintro ⟨X, t, hi, ht, he⟩
    exact (strict_independence_mixedPowerRanks hr).2 h X he

assert_standard_axioms large_power_lower
assert_standard_axioms two_gaps_lower
assert_standard_axioms twoGaps_of_model
assert_standard_axioms largePowerRankSplit
assert_standard_axioms mixedPowerRankSplit

end TopologyByExample.Cardinals.Coverage

end

end _Consolidated_006

-- Source: TopologyByExample.Cardinals.PlateauCoverage
section _Consolidated_007

/-!
# Simultaneous witnesses when the power set of ℵ₁ is large

There are 303 unconditional profiles. Of the additional 2456 profiles,
345 pass the CH test, while 2111 have at least one strictly intermediate
cardinal between ℵ₀ and the continuum. Each of these 2456 profiles is
impossible under GCH.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal TopologyByExample.Forcing

namespace TopologyByExample.Cardinals.Coverage

/-- Enough intermediate cardinals follow from the two values in the model. -/
theorem plateau_of_model (h : (𝔠 : Cardinal.{0}) = aleph 7 ∧
    aleph.{0} Ordinal.omega0 ≤ 2 ^ (ℵ₁ : Cardinal.{0})) : Plateau.Hyp := by
  refine ⟨by rw [h.1]; exact aleph_lt_aleph.mpr (by exact_mod_cast (by decide : (6 : ℕ) < 7)),
    lt_of_lt_of_le ?_ h.2⟩
  rw [h.1]
  have he (n : ℕ) : (Order.succ^[n]) (aleph.{0} 7) = aleph (7 + n : ℕ) := by
    induction n with
    | zero => simp only [Function.iterate_zero, id_eq, add_zero, Nat.cast_ofNat]
    | succ n ih =>
      rw [Function.iterate_succ_apply', ih, Cardinal.succ_aleph]
      simp only [Nat.cast_add, Nat.cast_ofNat, add_assoc, Nat.cast_one]
  rw [he]
  exact aleph_lt_aleph.mpr (Ordinal.natCast_lt_omega0 _)

theorem twoGaps_of_plateau (h : Plateau.Hyp) : TwoGaps :=
  ⟨h.1, h.2.trans_le (power_le_power_left two_ne_zero aleph_one_le_continuum)⟩

/-- The two collections of examples exploiting the power set of ℵ₁. -/
def additional := peakRanks ++ plateauRanks

theorem additional_realised (h : Plateau.Hyp) {r : Rank8} (hr : r ∈ additional) :
    Realised r :=
  (List.mem_append.mp hr).elim (peakRanks_realised h) (plateauRanks_realised h)

/-- All additional orders have a hypothesis realising them and an opposing GCH model. -/
def plateauRankSplit {r : Rank8} (hr : r ∈ additional) :
    SplitByConsistentHypotheses (Realised r) where
  pos := (𝔠 : Cardinal.{0}) = aleph 7 ∧ aleph.{0} Ordinal.omega0 ≤ 2 ^ (ℵ₁ : Cardinal.{0})
  neg := GCH.{0}
  posConsistent := twoGapsAtAlephOneConsistentWithZFC
  negConsistent := gchConsistentWithZFC
  of_pos h := additional_realised (plateau_of_model h) hr
  not_of_neg h := by
    rintro ⟨X, t, hi, ht, he⟩
    have hf := (List.mem_append.mp hr).elim peakRanks_not_gch plateauRanks_not_gch
    exact nonGchProfile_not_realised_of_gch h hf X he

/-- All orders witnessed under the common hypothesis. -/
def plateauList := (zfc ++ (peakChRanks ++ (plateauChRanks ++ largePowerRanks))) ++
  (peakGapRanks ++ (plateauGapRanks ++ (mixedPowerRanks ++ gapRanks)))

theorem plateauList_nodup : plateauList.Nodup := by
  have h := all19_nodup
  have hsplit : [zfcWitnessRanks, newRanks, peakChRanks, plateauChRanks, largePowerRanks,
      peakGapRanks, plateauGapRanks, mixedPowerRanks, condWitnessRanks, gapSums,
      RankedCube.gaps, branchGaps, successorGaps, topGaps, IndependentCube.gaps,
      [smallDegree], peakApexRanks, peakConeRanks, singularGaps].flatten =
      plateauList ++ ([smallDegree] ++ peakApexRanks ++ peakConeRanks ++ singularGaps) := by
    simp only [plateauList, zfc, gapRanks, List.flatten_cons, List.flatten_nil,
      List.append_nil, List.cons_append, List.nil_append, List.append_assoc]
  rw [hsplit] at h
  exact h.of_append_left

theorem plateauList_length : plateauList.length = 2759 := by
  simp only [plateauList, List.length_append, zfc_length, peakChRanks_length,
    peakGapRanks_length, plateauChRanks_length,
    largePowerRanks_length, plateauGapRanks_length, mixedPowerRanks_length, gapRanks_length]

theorem plateauList_realised (h : Plateau.Hyp) {r : Rank8} (hr : r ∈ plateauList) :
    Realised r := by
  have hg := twoGaps_of_plateau h
  simp only [plateauList, List.mem_append] at hr
  rcases hr with (hr | hr | hr | hr) | hr | hr | hr | hr
  · exact zfc_realised hr
  · exact peakRanks_realised h (List.mem_append_left _ hr)
  · exact plateauRanks_realised h (List.mem_append_left _ hr)
  · exact largePowerRanks_realised hg.2 hr
  · exact peakRanks_realised h (List.mem_append_right _ hr)
  · exact plateauRanks_realised h (List.mem_append_right _ hr)
  · exact mixedPowerRanks_realised (mixed hg) hr
  · exact gapRanks_realised h.1 hr

/-- A common arithmetic hypothesis suffices for all 2759 orders. -/
theorem plateau_lower (h : Plateau.Hyp) : 2759 ≤ realisedRows.ncard := by
  rw [← plateauList_length]
  exact length_le_realisedRows_ncard _ plateauList_nodup (fun _ hr ↦ plateauList_realised h hr)

assert_standard_axioms plateauRankSplit
assert_standard_axioms plateau_lower

end TopologyByExample.Cardinals.Coverage

end

end _Consolidated_007

-- Source: TopologyByExample.Cardinals.SpectrumLists
section _Consolidated_008

/-!
# Counting the profiles that pass the countable power test

The kernel verifies disjointness from the earlier 2759 constructions and
checks the arithmetic test on the entire list.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal
open scoped Ordinal

namespace TopologyByExample.Cardinals.Coverage

/-- Further witnesses excluded by GCH. -/
def further : List Rank8 := peakApexRanks ++ peakConeRanks ++ singularGaps

/-- All witnesses under the joint hypothesis. -/
def spectrum : List Rank8 := plateauList ++ (smallDegree :: further)

theorem spectrum_length : spectrum.length = 2822 := by
  rw [spectrum, List.length_append, plateauList_length, List.length_cons, further,
    List.length_append, List.length_append, peakApexRanks_length, peakConeRanks_length,
    singularGaps_length]

private theorem spectrum_keys_nodup : (spectrum.map Rank8.key).Nodup := by
  have hflat : spectrum = [zfcWitnessRanks, newRanks, peakChRanks, plateauChRanks,
      largePowerRanks, peakGapRanks, plateauGapRanks, mixedPowerRanks, condWitnessRanks, gapSums,
      RankedCube.gaps, branchGaps, successorGaps, topGaps, IndependentCube.gaps,
      [smallDegree], peakApexRanks, peakConeRanks, singularGaps].flatten := by
    simp only [spectrum, plateauList, zfc, further, gapRanks, List.flatten_cons, List.flatten_nil,
      List.append_nil, List.cons_append, List.nil_append, List.append_assoc]
  rw [hflat, List.map_flatten]
  exact all19_keys_nodup

theorem spectrum_nodup : spectrum.Nodup :=
  List.Nodup.of_map Rank8.key spectrum_keys_nodup

-- Derive the countable power test on all 2822 keys directly from `all19_no_sch`.
theorem spectrum_test : (spectrum.all fun r ↦ !r.violatesSch) = true := by
  have hflat : spectrum = [zfcWitnessRanks, newRanks, peakChRanks, plateauChRanks,
      largePowerRanks, peakGapRanks, plateauGapRanks, mixedPowerRanks, condWitnessRanks, gapSums,
      RankedCube.gaps, branchGaps, successorGaps, topGaps, IndependentCube.gaps,
      [smallDegree], peakApexRanks, peakConeRanks, singularGaps].flatten := by
    simp only [spectrum, plateauList, zfc, further, gapRanks, List.flatten_cons, List.flatten_nil,
      List.append_nil, List.cons_append, List.nil_append, List.append_assoc]
  rw [hflat]
  simpa only [violatesSchFast_eq] using all19_no_sch

assert_standard_axioms spectrum_nodup
assert_standard_axioms spectrum_test

end TopologyByExample.Cardinals.Coverage

end

end _Consolidated_008

-- Source: TopologyByExample.Cardinals.SpectrumCoverage
section _Consolidated_009

/-!
# A common hypothesis for the 2822 orders passing the countable power test

The large power at ℵ₁, the strict increase at the continuum and the branch
family hold together in the forcing construction. All orders compatible with
the countable power bound have witnesses under this one hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal TopologyByExample.Forcing
open scoped Ordinal

namespace TopologyByExample.Cardinals.Coverage

/-- The joint hypothesis certified by the three forcing steps. -/
abbrev SpectrumHyp : Prop :=
  (𝔠 : Cardinal.{0}) = aleph 7 ∧ Order.succ (Order.succ (aleph.{0} ω)) ≤ 2 ^ (ℵ₁ : Cardinal.{0}) ∧
    (2 : Cardinal.{0}) ^ ℵ₁ < (2 : Cardinal.{0}) ^ 𝔠 ∧ Nonempty (SingularTests.Family (aleph ω))

theorem of_spectrum (h : SpectrumHyp) :
    Plateau.Hyp ∧ PeakApex.Hyp ∧ ScaleCone.Hyp ∧
      aleph 6 < (𝔠 : Cardinal.{0}) ∧ 𝔠 < aleph.{0} ω := by
  have hlo : aleph.{0} ω ≤ 2 ^ (ℵ₁ : Cardinal.{0}) :=
    (Order.le_succ _).trans ((Order.le_succ _).trans h.2.1)
  have hp := plateau_of_model ⟨h.1, hlo⟩
  have hlt : (𝔠 : Cardinal.{0}) < aleph ω := by
    rw [h.1]
    exact aleph_lt_aleph.mpr (by exact_mod_cast Ordinal.natCast_lt_omega0 7)
  have h₂ : aleph.{0} 2 < 𝔠 := by
    rw [h.1]
    exact aleph_lt_aleph.mpr (by exact_mod_cast (by decide : (2 : ℕ) < 7))
  exact ⟨hp, ⟨h₂, hlt.trans_le hlo, h.2.2.1⟩,
    ⟨hlt, (h.2.1.trans_lt h.2.2.1).trans_le (power_le_power_left two_ne_zero hlt.le)⟩,
    hp.1, hlt⟩

theorem further_realised (h : SpectrumHyp) {r : Rank8} (hr : r ∈ further) : Realised r := by
  obtain ⟨_, ha, hc, hs⟩ := of_spectrum h
  simp only [further, List.mem_append] at hr
  rcases hr with (hr | hr) | hr
  · exact peakApexRanks_realised ha hr
  · exact peakConeRanks_realised hc hr
  · exact singularGaps_realised h.2.2.2.some hs hr

theorem spectrum_realised (h : SpectrumHyp) {r : Rank8} (hr : r ∈ spectrum) : Realised r := by
  rcases List.mem_append.mp hr with hr | hr
  · exact plateauList_realised (of_spectrum h).1 hr
  rcases List.mem_cons.mp hr with rfl | hr
  · exact smallDegree_of_singular h.2.2.2.some (of_spectrum h).2.2.2
  · exact further_realised h hr

/-- Positive and negative hypotheses with separate model certificates. -/
def furtherSplit {r : Rank8} (hr : r ∈ further) :
    SplitByConsistentHypotheses (Realised r) where
  pos := SpectrumHyp
  neg := GCH.{0}
  posConsistent := Singular.singularFamilyPeakConsistentWithZFC
  negConsistent := gchConsistentWithZFC
  of_pos h := further_realised h hr
  not_of_neg h := by
    rintro ⟨X, t, hi, ht, he⟩
    have hf := (List.mem_append.mp hr).elim (fun h ↦
      (List.mem_append.mp h).elim peakApexRanks_not_gch (fun h ↦ (peakConeRanks_rules h).2))
      singularGaps_not_gch
    exact nonGchProfile_not_realised_of_gch h hf X he

/-- Every candidate passing the countable power test occurs. -/
theorem spectrum_complete (h : SpectrumHyp) {r : Rank8} (hr : r ∈ schCandidates) : Realised r := by
  have hsub : spectrum ⊆ schCandidates := by
    intro v hv
    refine List.mem_filter.mpr ⟨?_, List.all_eq_true.mp spectrum_test v hv⟩
    obtain ⟨X, t, hi, ht, rfl⟩ := spectrum_realised h hv
    exact denseRank8_mem_zfcCandidates X
  have he := (List.subperm_of_subset spectrum_nodup hsub).perm_of_length_le
    (by rw [spectrum_length, schCandidates_length])
  exact spectrum_realised h (he.mem_iff.mpr hr)

theorem spectrum_lower (h : SpectrumHyp) : 2822 ≤ realisedRows.ncard := by
  rw [← spectrum_length]
  exact length_le_realisedRows_ncard _ spectrum_nodup (fun _ hr ↦ spectrum_realised h hr)

/-- With the countable power bound as well, the list is exact. -/
theorem spectrum_exact (h : SpectrumHyp) (hb : CountablePowerBound.{0}) :
    realisedRows.ncard = 2822 ∧ ∀ r : Rank8, Realised r ↔ r ∈ schCandidates := by
  refine ⟨le_antisymm ?_ (spectrum_lower h), fun r ↦ ⟨?_, spectrum_complete h⟩⟩
  · calc
      realisedRows.ncard ≤ ((schCandidates.map Rank8.row).toFinset : Set (Fin 40 → Bool)).ncard :=
        Set.ncard_le_ncard
          (realisedRows_subset_list schCandidates fun X ↦ denseRank8_mem_schCandidates hb X)
          (Finset.finite_toSet _)
      _ = (schCandidates.map Rank8.row).toFinset.card := Set.ncard_coe_finset _
      _ ≤ (schCandidates.map Rank8.row).length := List.toFinset_card_le _
      _ = 2822 := by rw [List.length_map, schCandidates_length]
  · rintro ⟨X, t, hi, ht, rfl⟩
    exact denseRank8_mem_schCandidates hb X

assert_standard_axioms furtherSplit
assert_standard_axioms spectrum_exact

end TopologyByExample.Cardinals.Coverage

end

end _Consolidated_009

-- Source: TopologyByExample.Cardinals.SpectrumFull
section _Consolidated_010

/-!
# Exact simultaneous spectra, conditional on cardinal arithmetic and a splitting family

A single joint hypothesis realizes every profile consistent with the countable
power bound. The bound itself makes this an exact list. In the other direction
a high countable power at ℵ_ω gives another 28 or all 32 further profiles.
The statements about high powers are implications. The model input needed
for their relative consistency is separate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal TopologyByExample.Forcing
open scoped Ordinal

namespace TopologyByExample.Cardinals.Coverage

/-- A joint model of both hypotheses in the exact count of 2822. -/
def exactSpectrum : ConsistentWithZFC (SpectrumHyp ∧ CountablePowerBound.{0}) :=
  Singular.exactSpectrumConsistentWithZFC

/-- An initial model with CH, the local GCH at ℵ₁ and at least ℵ_(ω+n+1)
sequences of elements of ℵ_ω yields the joint hypothesis with a gap of
n successors. In particular n = 2 suffices for the full classification. -/
def spectrumGap (n : ℕ)
    (h : ∃ M : CTM.{0}, CHIn M.carrier ∧ PowerOneLeTwoIn M.carrier ∧
      Singular.CountablePowerIn M.carrier (n + 1)) :
    ConsistentWithZFC (SpectrumHyp ∧ Order.succ^[n] (aleph.{0} ω) < (aleph.{0} ω) ^ ℵ₀) :=
  (Singular.singularFamilyPeakGapConsistentWithZFC n h).congr (by
    unfold SpectrumHyp
    simp only [and_assoc])

private theorem enlarged (h : SpectrumHyp) (l : List Rank8) (hn : l.Nodup)
    (hs : l ⊆ schObstructions) (hr : ∀ r ∈ l, Realised r) :
    2822 + l.length ≤ realisedRows.ncard := by
  rw [← spectrum_length, ← List.length_append]
  apply length_le_realisedRows_ncard
  · refine List.nodup_append.mpr ⟨spectrum_nodup, hn, ?_⟩
    rintro x hx _ hy rfl
    have ha := List.all_eq_true.mp spectrum_test x hx
    have hb := (List.mem_filter.mp (hs hy)).2
    simp only [hb, Bool.not_true, Bool.false_eq_true] at ha
  intro r hv
  exact (List.mem_append.mp hv).elim (spectrum_realised h) (hr r)

/-- With one intermediate cardinal at least 2850 profiles are simultaneous. -/
theorem one_step_lower (h : SpectrumHyp)
    (hg : Order.succ (aleph.{0} ω) < (aleph.{0} ω) ^ ℵ₀) : 2850 ≤ realisedRows.ncard := by
  have hn := (List.nodup_append.mp
    (schObstructions_partition.nodup_iff.mp schObstructions_nodup)).1
  have he := enlarged h _ hn singleSuccObstructions_subset
    (fun _ ↦ singleSuccObstructions_realised h.2.2.2.some (continuum_interval_of_seven h.1) hg)
  rw [singleSuccObstructions_length] at he
  exact he

/-- With two intermediate cardinals all 2854 profiles are simultaneous. -/
theorem full_classification (h : SpectrumHyp)
    (hg : Order.succ (Order.succ (aleph.{0} ω)) < (aleph.{0} ω) ^ ℵ₀) :
    realisedRows.ncard = 2854 ∧ ∀ r : Rank8, Realised r ↔ r ∈ zfcCandidates := by
  have hr : ∀ r ∈ schObstructions, Realised r :=
    fun _ ↦ schObstructions_realised h.2.2.2.some (continuum_interval_of_seven h.1) hg
  have he := enlarged h _ schObstructions_nodup (fun _ ha ↦ ha) hr
  rw [schObstructions_length] at he
  refine ⟨le_antisymm realisedRows_ncard_le_zfc he, fun r ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨X, t, hi, ht, rfl⟩
    exact denseRank8_mem_zfcCandidates X
  intro ha
  by_cases hb : r.violatesSch = true
  · exact hr r (List.mem_filter.mpr ⟨ha, hb⟩)
  exact spectrum_complete h (List.mem_filter.mpr ⟨ha, by simp only [hb, Bool.not_false]⟩)

assert_standard_axioms exactSpectrum
assert_standard_axioms spectrumGap
assert_standard_axioms one_step_lower
assert_standard_axioms full_classification

end TopologyByExample.Cardinals.Coverage

end

end _Consolidated_010

-- Source: TopologyByExample.Cardinals.SpectrumOne
section _Consolidated_011

/-!
# Exactly one intermediate cardinal above the singular density

Bounding countable powers above the continuum by the second successor
rules out the four first-countable orders with two distinct levels
strictly between density and cardinality. If the bound is attained at
ℵ_ω and the simultaneous construction is available, every other candidate
is realised.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal
open scoped Ordinal

namespace TopologyByExample.Cardinals

universe u

/-- Above the continuum, countable powers are at most double successors. -/
def DoubleCountablePowerBound : Prop :=
  ∀ κ : Cardinal.{u}, 𝔠 < κ → κ ^ ℵ₀ ≤ Order.succ (Order.succ κ)

namespace Coverage

/-- Any one of these four orders requires a countable power strictly
greater than the second successor of its density. -/
theorem doubleSuccObstructions_gap {r : Rank8} (hr : r ∈ doubleSuccObstructions)
    (X : Type) [TopologicalSpace X] [T2Space X] (he : denseRank8 (classicEightVec X) = r) :
    𝔠 < density X ∧ Order.succ (Order.succ (density X)) < density X ^ ℵ₀ := by
  subst r
  let v := classicEightVec X
  obtain ⟨hχ, hd, -⟩ := of_decide_eq_true (List.mem_filter.mp
    (doubleSuccObstructions_subset hr)).2
  have hχ' : character X = ℵ₀ := (denseRankCoord_eq_iff v 6 0).mp hχ
  have hd' : 𝔠 < density X := (denseRankCoord_lt_iff v 1 3).mp hd
  have hgap : doubleSuccObstructions.all (fun r ↦ decide (r.d + 2 < r.card)) = true := by
    decide +kernel
  have hg : denseRankCoord v 3 + 2 < denseRankCoord v 7 :=
    of_decide_eq_true (List.all_eq_true.mp hgap _ hr)
  obtain ⟨i, hi⟩ := denseRankCoord_surj_below v _ 7 rfl
    (show denseRankCoord v 3 + 1 < denseRankCoord v 7 from by omega)
  obtain ⟨j, hj⟩ := denseRankCoord_surj_below v _ 7 rfl hg
  have h₁ : density X < v i := (denseRankCoord_lt_iff v 3 i).mp (by omega)
  have h₂ : v i < v j := (denseRankCoord_lt_iff v i j).mp (by omega)
  have h₃ : v j < card X := (denseRankCoord_lt_iff v j 7).mp (by omega)
  have hcard := card_le_density_pow_character X
  rw [hχ'] at hcard
  exact ⟨hd', (Order.succ_le_of_lt ((Order.succ_le_of_lt h₁).trans_lt h₂)).trans_lt
    (h₃.trans_le hcard)⟩

theorem doubleSuccObstructions_not_realised (h : DoubleCountablePowerBound.{0}) {r : Rank8}
    (hr : r ∈ doubleSuccObstructions) : ¬ Realised r := by
  rintro ⟨X, _, _, _, he⟩
  obtain ⟨hd, hg⟩ := doubleSuccObstructions_gap hr X he
  exact hg.not_ge (h _ hd)

private theorem remaining {r : Rank8} (ha : r ∈ zfcCandidates)
    (hn : r ∉ doubleSuccObstructions) : r ∈ schCandidates ++ singleSuccObstructions := by
  apply List.mem_append.mpr
  by_cases hb : r.violatesSch = true
  · have hr : r ∈ schObstructions := List.mem_filter.mpr ⟨ha, hb⟩
    exact Or.inr ((List.mem_append.mp (schObstructions_partition.mem_iff.mp hr)).resolve_right hn)
  exact Or.inl (List.mem_filter.mpr ⟨ha, by simp only [hb, Bool.not_false]⟩)

/-- The second-successor bound permits at most 2850 orders. -/
theorem one_step_upper (h : DoubleCountablePowerBound.{0}) : realisedRows.ncard ≤ 2850 := by
  let l := schCandidates ++ singleSuccObstructions
  have hmem (X : Type) [TopologicalSpace X] [T2Space X] : denseRank8 (classicEightVec X) ∈ l := by
    refine remaining (denseRank8_mem_zfcCandidates X) ?_
    intro hr
    obtain ⟨hd, hg⟩ := doubleSuccObstructions_gap hr X rfl
    exact hg.not_ge (h _ hd)
  calc
    realisedRows.ncard ≤ ((l.map Rank8.row).toFinset : Set (Fin 40 → Bool)).ncard :=
      Set.ncard_le_ncard (realisedRows_subset_list l (fun X ↦ hmem X)) (Finset.finite_toSet _)
    _ = (l.map Rank8.row).toFinset.card := Set.ncard_coe_finset _
    _ ≤ (l.map Rank8.row).length := List.toFinset_card_le _
    _ = 2850 := by
      rw [List.length_map, List.length_append, schCandidates_length, singleSuccObstructions_length]

/-- A countable power at ℵ_ω strictly above its successor and the uniform
double-successor bound give the exact intermediate count. -/
theorem one_step_classification (h : SpectrumHyp)
    (hg : Order.succ (aleph.{0} ω) < (aleph.{0} ω) ^ ℵ₀)
    (hb : DoubleCountablePowerBound.{0}) :
    realisedRows.ncard = 2850 ∧ ∀ r : Rank8, Realised r ↔
      r ∈ zfcCandidates ∧ r ∉ doubleSuccObstructions := by
  refine ⟨le_antisymm (one_step_upper hb) (one_step_lower h hg), fun r ↦ ⟨?_, ?_⟩⟩
  · intro hr
    refine ⟨?_, fun hx ↦ doubleSuccObstructions_not_realised hb hx hr⟩
    obtain ⟨X, _, _, _, rfl⟩ := hr
    exact denseRank8_mem_zfcCandidates X
  rintro ⟨hv, hn⟩
  rcases List.mem_append.mp (remaining hv hn) with hr | hr
  · exact spectrum_complete h hr
  exact singleSuccObstructions_realised h.2.2.2.some (continuum_interval_of_seven h.1) hg hr

assert_standard_axioms doubleSuccObstructions_gap
assert_standard_axioms one_step_upper
assert_standard_axioms one_step_classification

end Coverage
end TopologyByExample.Cardinals

end

end _Consolidated_011

-- Source: TopologyByExample.Cardinals.SpectrumOneModel
section _Consolidated_012

/-!
# Relative model for the exact intermediate count

Assume a countable transitive ground with CH and 2^ℵ₁ = ℵ₂ in which every
uncountable cardinal has countable power at most its second successor,
with equality at ℵ_ω. The upper bound survives the two countably closed
extensions. In the final ccc extension it survives above the new continuum.
The initial supply of countable sequences in ℵ_ω remains a lower bound.
Together these give a relative certificate for the intermediate count.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

/-- In the initial model and both closed extensions, all uncountable
cardinals have countable power bounded by their double successor. -/
def OldDoubleBound (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, IsCardinalIn M κ → ZFSet.omega ∈ κ →
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ)
      (cardSuccIn M (cardSuccIn M κ))

private theorem old_double_subset {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (hMN : M ⊆ N) {κ : ZFSet.{u}} (hκ : κ ∈ M) :
    cardSuccIn M (cardSuccIn M κ) ⊆ cardSuccIn N (cardSuccIn N κ) := by
  have hm := cardSuccIn_mem hκ
  have hn := cardSuccIn_mem (hMN hκ)
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn hm)
      (isOrdinal_cardSuccIn hn) with h | he | h
  · exact (isOrdinal_cardSuccIn hn).isTransitive _ h
  · rw [he]
  have hi := (hasInjectionIn_of_mem_cardSuccIn hm h).in_larger_model hMN
  exact (not_hasInjectionIn_cardSuccIn hn (hasInjectionIn_trans (cardSuccIn_mem hn) (hMN hm)
    hn hi (hasInjectionIn_of_subset (hMN hm) (cardSuccIn_subset_of_subset hMN hκ)))).elim

private theorem old_double_extension {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (ho : OldDoubleBound M) (hMN : M ⊆ N) {κ : ZFSet.{u}} (hκ : κ ∈ M)
    (hc : IsCardinalIn N κ) (hw : ZFSet.omega ∈ κ) :
    HasInjectionIn N (TransitiveModel.funsIn M ZFSet.omega κ) (cardSuccIn N (cardSuccIn N κ)) := by
  have hc' : IsCardinalIn M κ := ⟨hc.1, fun α ha hi ↦ hc.2 α ha (hi.in_larger_model hMN)⟩
  have hd := hMN (cardSuccIn_mem (cardSuccIn_mem hκ))
  exact hasInjectionIn_trans (hMN (TransitiveModel.funsIn_mem TransitiveModel.omega_mem hκ))
    hd (cardSuccIn_mem (cardSuccIn_mem (hMN hκ))) ((ho κ hκ hc' hw).in_larger_model hMN)
    (hasInjectionIn_of_subset hd (old_double_subset hMN hκ))

theorem oldDoubleBound_closed (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : IsCountablyClosedIn M.carrier P) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (ho : OldDoubleBound M.carrier) :
    OldDoubleBound (M.extend P hG).carrier := by
  intro κ hκ hcard hω
  have hκM := (isOrdinal_mem_genericExtension_iff hG hcard.1).mp hκ
  have hF := TransitiveModel.funsIn_mem TransitiveModel.omega_mem hκ
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  refine hasInjectionIn_trans hF (hMN (TransitiveModel.funsIn_mem TransitiveModel.omega_mem hκM))
    (cardSuccIn_mem (cardSuccIn_mem hκ)) (hasInjectionIn_of_subset hF ?_)
    (old_double_extension ho hMN hκM hcard hω)
  intro f hf
  exact (TransitiveModel.mem_funsIn TransitiveModel.omega_mem hκM).mpr
    ⟨countablyClosed_no_new_funs_omega M P hc hG hκM _ hf,
      ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem hκ).mp hf).2⟩

theorem doubleBound_ccc (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (ho : OldDoubleBound M.carrier) : IterBound (M.extend P hG).carrier 2 := by
  intro κ hκ hk hω hR _
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hκM := (isOrdinal_mem_genericExtension_iff hG hk.1).mp hκ
  have hs := cardSuccIn_mem hκ
  have hd := cardSuccIn_mem hs
  have hc' := isCardinalIn_cardSuccIn hs
  have h₁ := (isOrdinal_cardSuccIn hκ).isTransitive _ (mem_cardSuccIn_of_isOrdinal hκ hk.1)
  have h₂ := hc'.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hs (isOrdinal_cardSuccIn hκ))
  exact ccc_count_sequences M P hc hG hκM hd hc'
    (fun _ hz ↦ h₂ (h₁ (hk.1.isTransitive _ hω hz)))
    (hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hκ hd
      hR (hasInjectionIn_of_subset hκ fun _ hx ↦ h₂ (h₁ hx)))
    (old_double_extension ho hMN hκM hk hω)

assert_standard_axioms oldDoubleBound_closed
assert_standard_axioms doubleBound_ccc

end TopologyByExample.Forcing.Singular

namespace TopologyByExample.Cardinals.Coverage

open Cardinal TopologyByExample.Forcing TopologyByExample.Forcing.Singular
open scoped Ordinal

/-- From an initial model with the specified countable powers, jointly
obtain the hypotheses for exactly 2850 profiles. -/
def oneStepConsistentWithZFC
    (h : ∃ M : CTM.{0}, CHIn M.carrier ∧ PowerOneLeTwoIn M.carrier ∧
      CountablePowerIn M.carrier 2 ∧ OldDoubleBound M.carrier) :
    ConsistentWithZFC (SpectrumHyp ∧ Order.succ (aleph.{0} ω) < aleph ω ^ ℵ₀ ∧
      ∀ κ : Cardinal.{0}, 𝔠 < κ → κ ^ ℵ₀ ≤ Order.succ (Order.succ κ)) where
  sentence := singularFamilyPeakConsistentWithZFC.sentence.and
    ((countablePowerSentence 2).and (iterBoundSentence 2))
  isSentence := rfl
  faithful := and_congr singularFamilyPeakConsistentWithZFC.faithful
    (and_congr (satisfies_countablePowerSentence_univ_iff 1)
      (satisfies_iterBoundSentence_univ_iff 2))
  model := by
    obtain ⟨M, hch, hp, hlo, hup⟩ := h
    obtain ⟨N, hc, h₂, hlt, hf, hl, hu⟩ := exists_ctm_singular_peak_gap_with 4 2 M hch hp hlo
      (fun N ↦ OldDoubleBound N.carrier) (fun E ↦ Satisfies E (iterBoundSentence 2)) hup
      oldDoubleBound_closed (fun A P hcc _ hG ho ↦ (satisfies_iterBoundSentence_iff 2).mpr
        (doubleBound_ccc A P hcc hG ho))
    exact ⟨N, ⟨hc, h₂, hlt, hf⟩, hl, hu⟩

assert_standard_axioms oneStepConsistentWithZFC

end TopologyByExample.Cardinals.Coverage

end

end _Consolidated_012
