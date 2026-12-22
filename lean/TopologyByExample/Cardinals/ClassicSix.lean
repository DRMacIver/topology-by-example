/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities

/-!
# The Classic Six binary classification framework and ZFC / CH / GCH upper bounds

This module formalizes the 40-property binary order classification of the Classic Six cardinal
functions `(c, d, w, L, χ, |X|)` together with the two benchmark cardinals `(ℵ₀, 𝔠)` on infinite
Hausdorff spaces (`X : Type`).

## Main definitions

* `classicEightVec X`: the 8-tuple `![ℵ₀, 𝔠, c(X), d(X), w(X), L(X), χ(X), |X|]`.
* `classicSixPairs`: the exact 40 ordered pairs `(i, j) : Fin 8 × Fin 8` that are not resolved
  by the ZFC Hasse order (`ℵ₀ ≤ ·`, `ℵ₀ < 𝔠`, `c ≤ d ≤ w`, `L ≤ w`, `χ ≤ w`, `d ≤ |X|`, `L ≤ |X|`).
* `classicSixProp k X` and `classicSixRow X`: the 40 binary `a ≤ b` properties and the resulting
  40-bit profile of a topological space `X`.
* `Rank8`, `denseRank8`: the canonical dense weak-order rank vector of an 8-tuple of cardinals.
* `zfcCandidates`, `chCandidates`, `gchCandidates`: computable lists of all ZFC-valid (`2854`),
  CH-valid (`699`), and GCH-valid (`304`) Classic Six weak-order profiles.

## Main statements

* `zfcCandidates_length` (`2854`), `chCandidates_length` (`699`), `gchCandidates_length` (`304`),
  `gapCandidates_length` (`2155`), `nonGchCandidates_length` (`2550`).
* `row_injective_of_valid`: the 40-bit binary row uniquely determines a valid dense weak-order
  rank vector.
* `denseRank8_mem_zfcCandidates`: every infinite `T₂` space lies in `zfcCandidates`.
* `denseRank8_mem_chCandidates`: under `CH`, every infinite `T₂` space lies in `chCandidates`,
  refuting all `2155` gap profiles (`gapProfile_not_realised_of_ch`).
* `denseRank8_mem_gchCandidates`: under `GCH`, every infinite `T₂` space lies in `gchCandidates`,
  refuting all `2550` non-GCH profiles (`nonGchProfile_not_realised_of_gch`).
* `realisedRows_ncard_le_zfc` (`≤ 2854`), `realisedRows_ncard_le_ch` (`≤ 699`),
  `realisedRows_ncard_le_gch` (`≤ 304`).

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology Cardinal

namespace TopologyByExample.Cardinals

/-! ### The 8-tuple of cardinals and the 40 binary `a ≤ b` properties -/

/-- The 8 benchmark and Classic Six cardinals of a space `X : Type`, indexed in order
`0 = ℵ₀, 1 = 𝔠, 2 = c, 3 = d, 4 = w, 5 = L, 6 = χ, 7 = |X|`. -/
noncomputable def classicEightVec (X : Type) [TopologicalSpace X] : Fin 8 → Cardinal.{0} :=
  ![(ℵ₀ : Cardinal.{0}), (𝔠 : Cardinal.{0}),
    cellularity X, density X, weight X, lindelofDegree X, character X, card X]

/-- Ordered pairs `(i, j)` of indices in `Fin 8` whose inequality `v i ≤ v j` is always forced
by the ZFC Hasse poset (including reflexivity `i = j`). -/
def isHasseForcedTrue (i j : Nat) : Bool :=
  i == j || i == 0 ||
  (i == 2 && (j == 3 || j == 4 || j == 7)) ||
  (i == 3 && (j == 4 || j == 7)) ||
  (i == 5 && (j == 4 || j == 7)) ||
  (i == 6 && j == 4)

/-- The single ordered pair `(1, 0)` (`𝔠 ≤ ℵ₀`) that is always false in ZFC. -/
def isHasseForcedFalse (i j : Nat) : Bool :=
  i == 1 && j == 0

/-- The canonical list of all 40 unresolved ordered pairs `(i, j)` for `a ≤ b`. -/
def classicSixPairsList : List (Fin 8 × Fin 8) :=
  (List.finRange 8).flatMap fun i ↦
    (List.finRange 8).filterMap fun j ↦
      if isHasseForcedTrue i.val j.val || isHasseForcedFalse i.val j.val then none
      else some (i, j)

theorem classicSixPairsList_length : classicSixPairsList.length = 40 := by decide

/-- The 40 unresolved binary comparison pairs `(i, j) : Fin 8 × Fin 8`. -/
def classicSixPairs (k : Fin 40) : Fin 8 × Fin 8 :=
  classicSixPairsList.get ⟨k.val, classicSixPairsList_length.symm ▸ k.isLt⟩

theorem mem_classicSixPairs_of_unresolved (i j : Fin 8)
    (h1 : isHasseForcedTrue i.val j.val = false)
    (h2 : isHasseForcedFalse i.val j.val = false) :
    ∃ k : Fin 40, classicSixPairs k = (i, j) := by
  have hmem : (i, j) ∈ classicSixPairsList := by
    unfold classicSixPairsList
    rw [List.mem_flatMap]
    refine ⟨i, List.mem_finRange i, ?_⟩
    rw [List.mem_filterMap]
    refine ⟨j, List.mem_finRange j, ?_⟩
    simp only [h1, h2, Bool.or_self, Bool.false_eq_true, ↓reduceIte]
  obtain ⟨idx, hidx⟩ := List.get_of_mem hmem
  exact ⟨⟨idx.val, classicSixPairsList_length ▸ idx.isLt⟩, hidx⟩

/-- The `k`-th binary `a ≤ b` property in the Classic Six framework. -/
def classicSixProp (k : Fin 40) (X : Type) [TopologicalSpace X] : Prop :=
  classicEightVec X (classicSixPairs k).1 ≤ classicEightVec X (classicSixPairs k).2

/-- The 40-bit Boolean profile of `X` over the Classic Six binary properties. -/
noncomputable def classicSixRow (X : Type) [TopologicalSpace X] : Fin 40 → Bool :=
  fun k ↦ Classical.propDecidable (classicSixProp k X) |>.decide

/-! ### Dense weak-order ranks on 8 elements -/

/-- A rank vector assigning natural-number levels to the 8 quantities
`(ℵ₀, 𝔠, c, d, w, L, χ, |X|)`. -/
structure Rank8 where
  /-- Rank of `ℵ₀`. -/
  a0 : Nat
  /-- Rank of `𝔠 = 2 ^ ℵ₀`. -/
  cont : Nat
  /-- Rank of cellularity `c(X)`. -/
  c : Nat
  /-- Rank of density `d(X)`. -/
  d : Nat
  /-- Rank of weight `w(X)`. -/
  w : Nat
  /-- Rank of Lindelöf degree `L(X)`. -/
  L : Nat
  /-- Rank of character `χ(X)`. -/
  chi : Nat
  /-- Rank of cardinality `|X|`. -/
  card : Nat
  deriving DecidableEq, Repr

namespace Rank8

/-- Coordinate accessor `Fin 8 → Nat`. -/
def get (r : Rank8) : Fin 8 → Nat
  | ⟨0, _⟩ => r.a0
  | ⟨1, _⟩ => r.cont
  | ⟨2, _⟩ => r.c
  | ⟨3, _⟩ => r.d
  | ⟨4, _⟩ => r.w
  | ⟨5, _⟩ => r.L
  | ⟨6, _⟩ => r.chi
  | ⟨7, _⟩ => r.card

@[ext]
theorem ext_get {r₁ r₂ : Rank8} (h : ∀ i : Fin 8, r₁.get i = r₂.get i) : r₁ = r₂ := by
  cases r₁; cases r₂
  congr 1
  · exact h 0
  · exact h 1
  · exact h 2
  · exact h 3
  · exact h 4
  · exact h 5
  · exact h 6
  · exact h 7

/-- All 8 rank values as a list. -/
def toList (r : Rank8) : List Nat :=
  [r.a0, r.cont, r.c, r.d, r.w, r.L, r.chi, r.card]

theorem mem_toList_iff (r : Rank8) (n : Nat) :
    n ∈ r.toList ↔ ∃ i : Fin 8, r.get i = n := by
  simp only [toList, List.mem_cons, List.not_mem_nil, or_false]
  constructor
  · rintro (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    · exact ⟨0, rfl⟩
    · exact ⟨1, rfl⟩
    · exact ⟨2, rfl⟩
    · exact ⟨3, rfl⟩
    · exact ⟨4, rfl⟩
    · exact ⟨5, rfl⟩
    · exact ⟨6, rfl⟩
    · exact ⟨7, rfl⟩
  · rintro ⟨i, rfl⟩
    fin_cases i <;> simp [get]

/-- The 40-bit Boolean profile induced by a `Rank8`. -/
def row (r : Rank8) : Fin 40 → Bool :=
  fun k ↦ decide (r.get (classicSixPairs k).1 ≤ r.get (classicSixPairs k).2)

/-- Number of strict gap levels strictly between `ℵ₀` and `𝔠`. -/
def gapCount (r : Rank8) : Nat := r.cont - r.a0 - 1

/-- Check that `r` is a dense rank vector (its set of values is `{0, ..., m}` for some `m ≤ 7`). -/
def isDense (r : Rank8) : Bool :=
  r.toList.all fun x ↦ x < 8 && (List.range x).all fun y ↦ r.toList.contains y

/-- The ZFC Hasse + join + 6 exponential rules at `ℵ₀` on a `Rank8`. -/
def isZfcCore (r : Rank8) : Bool :=
  r.a0 == 0 && 1 ≤ r.cont &&
  r.c ≤ r.d && r.d ≤ r.w && r.L ≤ r.w && r.chi ≤ r.w &&
  r.d ≤ r.card && r.L ≤ r.card &&
  r.w ≤ max r.card r.chi &&
  !(r.w == 0 && r.cont < r.card) &&
  !(r.card == 0 && r.cont < r.w) &&
  !(r.d ≤ r.cont && r.chi == 0 && r.cont < r.card) &&
  !(r.chi == 0 && r.L == 0 && r.cont < r.card) &&
  !(r.c == 0 && r.chi == 0 && r.cont < r.card) &&
  !(r.c == 0 && r.L == 0 && r.chi ≤ r.cont && r.cont < r.d)

/-- `CH` condition on a dense rank vector: no invariant lies strictly between `ℵ₀` and `𝔠`. -/
def isChRule (r : Rank8) : Bool :=
  r.cont == 1

/-- `GCH` condition on a dense rank vector: `CH` plus no strict intermediate cardinal inside
`|X| ≤ 2^w`, `w ≤ 2^|X|`, `|X| ≤ 2^(c·χ)`, `|X| ≤ 2^(L·χ)`, and no pair `u < v` inside
Pospíšil's `|X| ≤ 2^(2^d)` or the network bound `w ≤ 2^(2^(d·L))`. -/
def isGchRule (r : Rank8) : Bool :=
  r.cont == 1 &&
  !(r.toList.any fun u ↦ r.w < u && u < r.card) &&
  !(r.toList.any fun u ↦ r.card < u && u < r.w) &&
  !(r.toList.any fun u ↦ max r.c r.chi < u && u < r.card) &&
  !(r.toList.any fun u ↦ max r.L r.chi < u && u < r.card) &&
  !(r.toList.any fun u ↦ r.toList.any fun v ↦ r.d < u && u < v && v < r.card) &&
  !(r.toList.any fun u ↦ r.toList.any fun v ↦ max r.d r.L < u && u < v && v < r.w)

/-- If two dense `Rank8` vectors induce the same preorder on `Fin 8`, they are equal. -/
theorem eq_of_le_iff {r₁ r₂ : Rank8} (hd₁ : r₁.isDense = true) (hd₂ : r₂.isDense = true)
    (hle : ∀ i j : Fin 8, r₁.get i ≤ r₁.get j ↔ r₂.get i ≤ r₂.get j) : r₁ = r₂ := by
  have hlt : ∀ i j : Fin 8, r₁.get i < r₁.get j ↔ r₂.get i < r₂.get j := fun i j ↦ by
    rw [← not_le, ← not_le, hle]
  have hdense : ∀ {r : Rank8}, r.isDense = true → ∀ (i : Fin 8) (y : Nat),
      y < r.get i → ∃ j : Fin 8, r.get j = y := by
    intro r hd i y hy
    simp only [isDense, List.all_eq_true, Bool.and_eq_true, decide_eq_true_eq,
      List.contains_eq_mem, List.mem_range] at hd
    have hi : r.get i ∈ r.toList := (mem_toList_iff r _).mpr ⟨i, rfl⟩
    exact (mem_toList_iff r y).mp ((hd (r.get i) hi).2 y hy)
  have hbound : ∀ k : Nat, ∀ i : Fin 8, r₁.get i ≤ k → r₂.get i ≤ k := by
    intro k
    induction k with
    | zero =>
      intro i hi
      by_contra hpos
      have h0lt : 0 < r₂.get i := Nat.pos_of_ne_zero (by omega)
      obtain ⟨j, hj⟩ := hdense hd₂ i 0 h0lt
      have hlt2 : r₂.get j < r₂.get i := by omega
      have hlt1 : r₁.get j < r₁.get i := (hlt j i).mpr hlt2
      omega
    | succ k ih =>
      intro i hi
      by_contra hgt
      have hlt2 : k + 1 < r₂.get i := Nat.lt_of_not_ge hgt
      obtain ⟨j, hj⟩ := hdense hd₂ i (k + 1) hlt2
      have hlt1 : r₁.get j < r₁.get i := (hlt j i).mpr (by omega)
      have hj1 : r₁.get j ≤ k := by omega
      have hj2 : r₂.get j ≤ k := ih j hj1
      omega
  have hbound' : ∀ k : Nat, ∀ i : Fin 8, r₂.get i ≤ k → r₁.get i ≤ k := by
    intro k
    induction k with
    | zero =>
      intro i hi
      by_contra hpos
      have h0lt : 0 < r₁.get i := Nat.pos_of_ne_zero (by omega)
      obtain ⟨j, hj⟩ := hdense hd₁ i 0 h0lt
      have hlt1 : r₁.get j < r₁.get i := by omega
      have hlt2 : r₂.get j < r₂.get i := (hlt j i).mp hlt1
      omega
    | succ k ih =>
      intro i hi
      by_contra hgt
      have hlt1 : k + 1 < r₁.get i := Nat.lt_of_not_ge hgt
      obtain ⟨j, hj⟩ := hdense hd₁ i (k + 1) hlt1
      have hlt2 : r₂.get j < r₂.get i := (hlt j i).mp (by omega)
      have hj2 : r₂.get j ≤ k := by omega
      have hj1 : r₁.get j ≤ k := ih j hj2
      omega
  exact ext_get fun i ↦ le_antisymm (hbound' (r₂.get i) i le_rfl) (hbound (r₁.get i) i le_rfl)

/-- Every valid ZFC `Rank8` satisfies the forced Hasse inequalities. -/
theorem hasse_of_isZfcCore {r : Rank8} (hz : r.isZfcCore = true) :
    (∀ i j : Fin 8, isHasseForcedTrue i.val j.val = true → r.get i ≤ r.get j) ∧
    (∀ i j : Fin 8, isHasseForcedFalse i.val j.val = true → ¬ r.get i ≤ r.get j) := by
  simp only [isZfcCore, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hz
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨ha0, hcont⟩, hcd⟩, hdw⟩, hLw⟩, hchiw⟩, hdcard⟩, hLcard⟩, _⟩,
    _⟩, _⟩, _⟩, _⟩, _⟩ := hz
  constructor
  · intro i j h
    fin_cases i <;> fin_cases j <;> simp [isHasseForcedTrue, get] at h ⊢ <;> omega
  · intro i j h
    fin_cases i <;> fin_cases j <;> simp [isHasseForcedFalse, get] at h ⊢; omega

/-- **Injectivity of the 40-bit encoding**: on valid dense ZFC profiles, `Rank8.row` is
injective, so the 40 binary `a ≤ b` properties determine the weak order uniquely. -/
theorem row_injective_of_valid {r₁ r₂ : Rank8}
    (hd₁ : r₁.isDense = true) (hz₁ : r₁.isZfcCore = true)
    (hd₂ : r₂.isDense = true) (hz₂ : r₂.isZfcCore = true)
    (hrow : r₁.row = r₂.row) : r₁ = r₂ := by
  refine eq_of_le_iff hd₁ hd₂ fun i j ↦ ?_
  by_cases ht : isHasseForcedTrue i.val j.val = true
  · exact iff_of_true ((hasse_of_isZfcCore hz₁).1 i j ht) ((hasse_of_isZfcCore hz₂).1 i j ht)
  · by_cases hf : isHasseForcedFalse i.val j.val = true
    · exact iff_of_false ((hasse_of_isZfcCore hz₁).2 i j hf) ((hasse_of_isZfcCore hz₂).2 i j hf)
    · have ht' : isHasseForcedTrue i.val j.val = false := Bool.eq_false_iff.mpr ht
      have hf' : isHasseForcedFalse i.val j.val = false := Bool.eq_false_iff.mpr hf
      obtain ⟨k, hk⟩ := mem_classicSixPairs_of_unresolved i j ht' hf'
      have hfun := congrFun hrow k
      simp only [row, hk] at hfun
      simpa only [decide_eq_decide] using hfun

end Rank8

/-! ### Dense rank of an arbitrary 8-tuple of cardinals -/

/-- The dense rank of coordinate `i` in `v : Fin 8 → Cardinal.{0}`: the number of distinct
values of `v` strictly smaller than `v i`. -/
noncomputable def denseRankCoord (v : Fin 8 → Cardinal.{0}) (i : Fin 8) : Nat :=
  ({x ∈ range v | x < v i}).ncard

theorem finite_below_range (v : Fin 8 → Cardinal.{0}) (i : Fin 8) :
    ({x ∈ range v | x < v i}).Finite :=
  (Set.finite_range v).subset fun _ hx ↦ hx.1

theorem denseRankCoord_le_iff (v : Fin 8 → Cardinal.{0}) (i j : Fin 8) :
    denseRankCoord v i ≤ denseRankCoord v j ↔ v i ≤ v j := by
  unfold denseRankCoord
  constructor
  · intro hle
    by_contra hnot
    have hlt : v j < v i := not_le.mp hnot
    have hssub : {x ∈ range v | x < v j} ⊂ {x ∈ range v | x < v i} := by
      refine ⟨fun x hx ↦ ⟨hx.1, hx.2.trans hlt⟩, fun hsub ↦ ?_⟩
      exact lt_irrefl _ (hsub ⟨⟨j, rfl⟩, hlt⟩).2
    exact not_lt.mpr hle (Set.ncard_lt_ncard hssub (finite_below_range v i))
  · intro hle
    exact Set.ncard_le_ncard (fun _ hx ↦ ⟨hx.1, lt_of_lt_of_le hx.2 hle⟩)
      (finite_below_range v j)

theorem denseRankCoord_lt_iff (v : Fin 8 → Cardinal.{0}) (i j : Fin 8) :
    denseRankCoord v i < denseRankCoord v j ↔ v i < v j := by
  rw [← not_le, ← not_le, denseRankCoord_le_iff]

theorem denseRankCoord_eq_iff (v : Fin 8 → Cardinal.{0}) (i j : Fin 8) :
    denseRankCoord v i = denseRankCoord v j ↔ v i = v j := by
  rw [le_antisymm_iff, le_antisymm_iff, denseRankCoord_le_iff, denseRankCoord_le_iff]

theorem denseRankCoord_lt_eight (v : Fin 8 → Cardinal.{0}) (i : Fin 8) :
    denseRankCoord v i < 8 := by
  unfold denseRankCoord
  have hssub : {x ∈ range v | x < v i} ⊂ range v := by
    refine ⟨fun _ hx ↦ hx.1, fun hsub ↦ ?_⟩
    exact lt_irrefl _ (hsub ⟨i, rfl⟩).2
  calc
    ({x ∈ range v | x < v i}).ncard < (range v).ncard :=
      Set.ncard_lt_ncard hssub (Set.finite_range v)
    _ ≤ (Set.univ : Set (Fin 8)).ncard := by
      rw [← image_univ]; exact Set.ncard_image_le (Set.finite_univ)
    _ = 8 := by simp only [ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin]

theorem denseRankCoord_surj_below (v : Fin 8 → Cardinal.{0}) :
    ∀ (k : Nat) (i : Fin 8), denseRankCoord v i = k → ∀ {m : Nat}, m < k →
      ∃ j : Fin 8, denseRankCoord v j = m := by
  intro k
  induction k with
  | zero => intro _ _ _ hm; exact absurd hm (Nat.not_lt_zero _)
  | succ k ih =>
    intro i hi m hm
    set M : Set Cardinal.{0} := {x ∈ range v | x < v i}
    have hMfin : M.Finite := finite_below_range v i
    have hMcard : M.ncard = k + 1 := hi
    have hMne : M.Nonempty := Set.nonempty_of_ncard_ne_zero (by omega)
    let MF : Finset Cardinal.{0} := hMfin.toFinset
    have hMFne : MF.Nonempty := hMfin.toFinset_nonempty.mpr hMne
    let y := MF.max' hMFne
    have hyM : y ∈ M := hMfin.mem_toFinset.mp (Finset.max'_mem MF hMFne)
    obtain ⟨j, hjy⟩ := hyM.1
    have hfilt : {x ∈ range v | x < v j} = M \ {y} := by
      ext x
      simp only [mem_ofPred_eq, mem_sdiff, mem_singleton_iff, hjy, M]
      constructor
      · rintro ⟨hxR, hxy⟩
        exact ⟨⟨hxR, hxy.trans hyM.2⟩, hxy.ne⟩
      · rintro ⟨⟨hxR, hxvi⟩, hne⟩
        have hle : x ≤ y := Finset.le_max' MF x (hMfin.mem_toFinset.mpr ⟨hxR, hxvi⟩)
        exact ⟨hxR, lt_of_le_of_ne hle hne⟩
    have hjrank : denseRankCoord v j = k := by
      unfold denseRankCoord
      rw [hfilt, Set.ncard_sdiff_singleton_of_mem hyM, hMcard]
      exact Nat.add_sub_cancel k 1
    rcases Nat.lt_succ_iff_lt_or_eq.mp hm with hlt | rfl
    · exact ih j hjrank hlt
    · exact ⟨j, hjrank⟩

/-- The canonical dense `Rank8` of an 8-tuple of cardinals. -/
noncomputable def denseRank8 (v : Fin 8 → Cardinal.{0}) : Rank8 where
  a0 := denseRankCoord v 0
  cont := denseRankCoord v 1
  c := denseRankCoord v 2
  d := denseRankCoord v 3
  w := denseRankCoord v 4
  L := denseRankCoord v 5
  chi := denseRankCoord v 6
  card := denseRankCoord v 7

theorem denseRank8_get (v : Fin 8 → Cardinal.{0}) (i : Fin 8) :
    (denseRank8 v).get i = denseRankCoord v i := by
  fin_cases i <;> rfl

theorem denseRank8_isDense (v : Fin 8 → Cardinal.{0}) : (denseRank8 v).isDense = true := by
  simp only [Rank8.isDense, List.all_eq_true, Bool.and_eq_true, decide_eq_true_eq,
    List.contains_eq_mem, List.mem_range]
  intro x hx
  obtain ⟨i, rfl⟩ := (Rank8.mem_toList_iff _ _).mp hx
  rw [denseRank8_get]
  refine ⟨denseRankCoord_lt_eight v i, fun y hy ↦ ?_⟩
  obtain ⟨j, hj⟩ := denseRankCoord_surj_below v (denseRankCoord v i) i rfl hy
  exact (Rank8.mem_toList_iff _ _).mpr ⟨j, by rw [denseRank8_get, hj]⟩

theorem classicSixRow_eq_rank_row (X : Type) [TopologicalSpace X] :
    classicSixRow X = (denseRank8 (classicEightVec X)).row := by
  funext k
  simp only [classicSixRow, classicSixProp, Rank8.row, denseRank8_get]
  by_cases h : classicEightVec X (classicSixPairs k).1 ≤ classicEightVec X (classicSixPairs k).2
  · have h' : denseRankCoord (classicEightVec X) (classicSixPairs k).1 ≤
        denseRankCoord (classicEightVec X) (classicSixPairs k).2 :=
      (denseRankCoord_le_iff _ _ _).mpr h
    simp only [h, decide_true, h']
  · have h' : ¬ denseRankCoord (classicEightVec X) (classicSixPairs k).1 ≤
        denseRankCoord (classicEightVec X) (classicSixPairs k).2 := by
      rwa [denseRankCoord_le_iff]
    simp only [h, decide_false, h']

/-! ### Exact enumeration of all 2862 ZFC, 703 CH, and 306 GCH profiles -/

/-- A 6-tuple of dense ranks for `(c, d, w, L, χ, |X|)` relative to `ℵ₀ = 0` (without `𝔠`). -/
structure Rank6 where
  /-- Rank of `c(X)`. -/
  c : Nat
  /-- Rank of `d(X)`. -/
  d : Nat
  /-- Rank of `w(X)`. -/
  w : Nat
  /-- Rank of `L(X)`. -/
  L : Nat
  /-- Rank of `χ(X)`. -/
  chi : Nat
  /-- Rank of `|X|`. -/
  card : Nat
  deriving DecidableEq, Repr

namespace Rank6

/-- List of values `{0, c, d, w, L, χ, |X|}`. -/
def toList (s : Rank6) : List Nat :=
  [0, s.c, s.d, s.w, s.L, s.chi, s.card]

/-- Maximum rank value attained in `s`. -/
def maxVal (s : Rank6) : Nat :=
  max s.c (max s.d (max s.w (max s.L (max s.chi s.card))))

/-- Check that `{0, c, d, w, L, χ, |X|}` is a dense initial segment `{0, ..., m}` with `m ≤ 6`. -/
def isDense (s : Rank6) : Bool :=
  s.toList.all fun x ↦ x < 7 && (List.range x).all fun y ↦ s.toList.contains y

/-- Check the dense initial segment once, at its largest value. -/
def isDenseFast (s : Rank6) : Bool :=
  s.maxVal < 7 && (List.range (s.maxVal + 1)).all fun y ↦ s.toList.contains y

/-- The faster density test checks exactly the original condition. -/
theorem isDenseFast_eq (s : Rank6) : s.isDenseFast = s.isDense := by
  have hmax : s.maxVal ∈ s.toList := by
    simp only [maxVal, toList, List.mem_cons, List.not_mem_nil, or_false]
    omega
  have hle : ∀ x ∈ s.toList, x ≤ s.maxVal := by
    intro x hx
    simp only [toList, List.mem_cons, List.not_mem_nil, or_false] at hx
    simp only [maxVal]
    omega
  apply Bool.eq_iff_iff.mpr
  simp only [isDenseFast, isDense, List.all_eq_true, Bool.and_eq_true,
    decide_eq_true_eq, List.contains_eq_mem, List.mem_range]
  constructor
  · rintro ⟨hb, hd⟩ x hx
    exact ⟨(hle x hx).trans_lt hb, fun y hy ↦ hd y (by have := hle x hx; omega)⟩
  · intro h
    refine ⟨(h _ hmax).1, fun y hy ↦ ?_⟩
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hy) with hlt | rfl
    · exact (h _ hmax).2 y hlt
    · exact hmax

/-- Insert `cont` at an existing level `1 ≤ cont ≤ s.maxVal`. -/
def insertShared (s : Rank6) (cont : Nat) : Rank8 :=
  ⟨0, cont, s.c, s.d, s.w, s.L, s.chi, s.card⟩

/-- Insert `cont = k + 1` as a new level strictly above `k`, shifting values `> k` up by `1`. -/
def insertUnique (s : Rank6) (k : Nat) : Rank8 :=
  let sh (x : Nat) : Nat := if k < x then x + 1 else x
  ⟨0, k + 1, sh s.c, sh s.d, sh s.w, sh s.L, sh s.chi, sh s.card⟩

end Rank6

/-- Closed interval `[lo, hi]` as a list of natural numbers (empty when `hi < lo`). -/
def natRange (lo hi : Nat) : List Nat :=
  (List.range (hi + 1 - lo)).map (· + lo)

theorem mem_natRange {lo hi x : Nat} : x ∈ natRange lo hi ↔ lo ≤ x ∧ x ≤ hi := by
  unfold natRange
  rw [List.mem_map]
  constructor
  · rintro ⟨k, hk, rfl⟩
    have hlt := List.mem_range.mp hk
    omega
  · rintro ⟨h1, h2⟩
    refine ⟨x - lo, List.mem_range.mpr (by omega), by omega⟩

/-- Computable list of all `384` dense Hasse + join-law 6-tuples `(c, d, w, L, χ, |X|)`. -/
def dense6List : List Rank6 :=
  (natRange 0 6).flatMap fun c ↦
    (natRange c 6).flatMap fun d ↦
      (natRange 0 6).flatMap fun L ↦
        (natRange 0 6).flatMap fun chi ↦
          (natRange (max d L) 6).flatMap fun card ↦
            (natRange (max d (max L chi)) (min 6 (max card chi))).filterMap fun w ↦
              let s : Rank6 := ⟨c, d, w, L, chi, card⟩
              if Rank6.isDenseFast s then some s else none

theorem mem_dense6List_of_valid (s : Rank6)
    (hc : s.c < 7) (hd : s.d < 7) (hw : s.w < 7) (hL : s.L < 7) (hchi : s.chi < 7)
    (hcard : s.card < 7) (hcd : s.c ≤ s.d) (hdcard : s.d ≤ s.card) (hLcard : s.L ≤ s.card)
    (hdw : s.d ≤ s.w) (hLw : s.L ≤ s.w) (hchiw : s.chi ≤ s.w)
    (hjoin : s.w ≤ max s.card s.chi) (hdense : s.isDense = true) :
    s ∈ dense6List := by
  rcases s with ⟨c, d, w, L, chi, card⟩
  dsimp only at *
  unfold dense6List
  rw [List.mem_flatMap]
  refine ⟨c, mem_natRange.mpr ⟨Nat.zero_le _, by omega⟩, ?_⟩
  rw [List.mem_flatMap]
  refine ⟨d, mem_natRange.mpr ⟨hcd, by omega⟩, ?_⟩
  rw [List.mem_flatMap]
  refine ⟨L, mem_natRange.mpr ⟨Nat.zero_le _, by omega⟩, ?_⟩
  rw [List.mem_flatMap]
  refine ⟨chi, mem_natRange.mpr ⟨Nat.zero_le _, by omega⟩, ?_⟩
  rw [List.mem_flatMap]
  refine ⟨card, mem_natRange.mpr ⟨max_le hdcard hLcard, by omega⟩, ?_⟩
  rw [List.mem_filterMap]
  refine ⟨w, mem_natRange.mpr ⟨max_le hdw (max_le hLw hchiw), le_min (by omega) hjoin⟩, ?_⟩
  simp only [Rank6.isDenseFast_eq, hdense, ↓reduceIte]

/-- All `2854` ZFC-valid Classic Six dense weak-order profiles. -/
def zfcCandidates : List Rank8 :=
  dense6List.flatMap fun s ↦
    let m := s.maxVal
    let shared := (List.range m).filterMap fun i ↦
      let r := s.insertShared (i + 1)
      if r.isZfcCore then some r else none
    let unique := (List.range (m + 1)).filterMap fun k ↦
      let r := s.insertUnique k
      if r.isZfcCore then some r else none
    shared ++ unique

/-- All `699` CH-valid (0-gap) Classic Six dense weak-order profiles. -/
def chCandidates : List Rank8 :=
  zfcCandidates.filter Rank8.isChRule

/-- All `304` GCH-valid Classic Six dense weak-order profiles. -/
def gchCandidates : List Rank8 :=
  zfcCandidates.filter Rank8.isGchRule

private def countRank8s : List Rank8 → Nat × Nat × Nat × Nat × Nat
  | [] => (0, 0, 0, 0, 0)
  | r :: rs =>
    match countRank8s rs with
    | (n, c, g, nc, ng) =>
      (n + 1,
        c + (if r.isChRule then 1 else 0),
        g + (if r.isGchRule then 1 else 0),
        nc + (if !r.isChRule then 1 else 0),
        ng + (if !r.isGchRule then 1 else 0))

private theorem countRank8s_eq (l : List Rank8) :
    countRank8s l = (l.length, (l.filter Rank8.isChRule).length,
      (l.filter Rank8.isGchRule).length,
      (l.filter fun r ↦ !r.isChRule).length,
      (l.filter fun r ↦ !r.isGchRule).length) := by
  induction l with
  | nil => rfl
  | cons r rs ih =>
    simp only [countRank8s, ih, List.length_cons, List.filter_cons]
    cases r.isChRule <;> cases r.isGchRule <;> simp

private def countAllFromDense6 (f : Rank6 → List Rank8) :
    List Rank6 → Nat × Nat × Nat × Nat × Nat × Nat
  | [] => (0, 0, 0, 0, 0, 0)
  | s :: ss =>
    match countRank8s (f s), countAllFromDense6 f ss with
    | (n, c, g, nc, ng), (d, n', c', g', nc', ng') =>
      (d + 1, n + n', c + c', g + g', nc + nc', ng + ng')

private theorem countAllFromDense6_eq (f : Rank6 → List Rank8) (ss : List Rank6) :
    countAllFromDense6 f ss =
      (ss.length, (ss.flatMap f).length,
        ((ss.flatMap f).filter Rank8.isChRule).length,
        ((ss.flatMap f).filter Rank8.isGchRule).length,
        ((ss.flatMap f).filter fun r ↦ !r.isChRule).length,
        ((ss.flatMap f).filter fun r ↦ !r.isGchRule).length) := by
  induction ss with
  | nil => rfl
  | cons s ss ih =>
    simp only [countAllFromDense6, countRank8s_eq, ih, List.length_cons, List.flatMap_cons,
      List.length_append, List.filter_append]

private theorem dense6_and_candidates_counts :
    dense6List.length = 384 ∧
    zfcCandidates.length = 2854 ∧
    chCandidates.length = 699 ∧
    gchCandidates.length = 304 ∧
    (zfcCandidates.filter fun r ↦ !r.isChRule).length = 2155 ∧
    (zfcCandidates.filter fun r ↦ !r.isGchRule).length = 2550 := by
  let f : Rank6 → List Rank8 := fun s ↦
    let m := s.maxVal
    let shared := (List.range m).filterMap fun i ↦
      let r := s.insertShared (i + 1)
      if r.isZfcCore then some r else none
    let unique := (List.range (m + 1)).filterMap fun k ↦
      let r := s.insertUnique k
      if r.isZfcCore then some r else none
    shared ++ unique
  have h : countAllFromDense6 f dense6List = (384, 2854, 699, 304, 2155, 2550) := by
    decide +kernel
  rw [countAllFromDense6_eq] at h
  simp only [Prod.mk.injEq] at h
  exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩

theorem dense6List_length : dense6List.length = 384 := dense6_and_candidates_counts.1

/-- Joint summary of all 5 exact candidate counts, from one kernel pass over `dense6List`. -/
theorem candidates_counts :
    zfcCandidates.length = 2854 ∧
    chCandidates.length = 699 ∧
    gchCandidates.length = 304 ∧
    (zfcCandidates.filter fun r ↦ !r.isChRule).length = 2155 ∧
    (zfcCandidates.filter fun r ↦ !r.isGchRule).length = 2550 :=
  dense6_and_candidates_counts.2

/-- Exact count of ZFC-valid Classic Six profiles: `2854`. -/
theorem zfcCandidates_length : zfcCandidates.length = 2854 := candidates_counts.1

/-- Exact count of CH-valid (0-gap) Classic Six profiles: `699`. -/
theorem chCandidates_length : chCandidates.length = 699 := candidates_counts.2.1

/-- Exact count of GCH-valid Classic Six profiles: `304`. -/
theorem gchCandidates_length : gchCandidates.length = 304 := candidates_counts.2.2.1

/-- Exact count of gap profiles (`cont > 1`) refuted by `CH`: `2155`. -/
theorem gapCandidates_length :
    (zfcCandidates.filter fun r ↦ !r.isChRule).length = 2155 := candidates_counts.2.2.2.1

/-- Exact count of non-GCH profiles refuted by `GCH`: `2550`. -/
theorem nonGchCandidates_length :
    (zfcCandidates.filter fun r ↦ !r.isGchRule).length = 2550 := candidates_counts.2.2.2.2

/-- Every dense `Rank8` satisfying `isZfcCore` belongs to `zfcCandidates`. -/
theorem mem_zfcCandidates_of_valid (r : Rank8) (hdense : r.isDense = true)
    (hzfc : r.isZfcCore = true) : r ∈ zfcCandidates := by
  have hz := hzfc
  simp only [Rank8.isZfcCore, Bool.and_eq_true, Bool.not_eq_true', Bool.and_eq_false_iff,
    beq_iff_eq, decide_eq_true_eq, decide_eq_false_iff_not] at hz
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨ha0, hcont1⟩, hcd⟩, hdw⟩, hLw⟩, hchiw⟩, hdcard⟩, hLcard⟩, hjoin⟩,
    _⟩, _⟩, _⟩, _⟩, _⟩, _⟩ := hz
  have hdense' : ∀ x ∈ r.toList, x < 8 ∧ ∀ y < x, y ∈ r.toList := by
    simp only [Rank8.isDense, List.all_eq_true, Bool.and_eq_true, decide_eq_true_eq,
      List.contains_eq_mem, List.mem_range] at hdense
    exact hdense
  rcases Bool.eq_false_or_eq_true ([r.c, r.d, r.w, r.L, r.chi, r.card].contains r.cont) with
    hshared | hunique
  swap
  · -- Case 1: `r.cont` does NOT appear among `{c, d, w, L, chi, card}`.
    have hcont_not6 : r.cont ∉ [r.c, r.d, r.w, r.L, r.chi, r.card] := by
      simpa only [List.mem_cons, List.not_mem_nil, or_false, not_or, List.contains_eq_mem,
          Bool.decide_or, Bool.or_eq_false_iff, decide_eq_false_iff_not] using hunique
    let dec (x : Nat) : Nat := if r.cont < x then x - 1 else x
    let s : Rank6 := ⟨dec r.c, dec r.d, dec r.w, dec r.L, dec r.chi, dec r.card⟩
    have hdec_mono : ∀ {a b : Nat}, a ≤ b → dec a ≤ dec b := by
      intro a b hab; dsimp only [dec]; split_ifs <;> omega
    have hdec_max : ∀ a b : Nat, dec (max a b) = max (dec a) (dec b) := by
      intro a b; dsimp only [dec]; split_ifs <;> omega
    have hdec_sh : ∀ x : Nat, x ≠ r.cont →
        (if r.cont - 1 < dec x then dec x + 1 else dec x) = x := by
      intro x hne; dsimp only [dec]; split_ifs <;> omega
    have hne6 : r.c ≠ r.cont ∧ r.d ≠ r.cont ∧ r.w ≠ r.cont ∧
        r.L ≠ r.cont ∧ r.chi ≠ r.cont ∧ r.card ≠ r.cont := by
      simp only [List.mem_cons, List.not_mem_nil, or_false, not_or] at hcont_not6
      refine ⟨Ne.symm hcont_not6.1, Ne.symm hcont_not6.2.1, Ne.symm hcont_not6.2.2.1,
        Ne.symm hcont_not6.2.2.2.1, Ne.symm hcont_not6.2.2.2.2.1, Ne.symm hcont_not6.2.2.2.2.2⟩
    have hr_eq : s.insertUnique (r.cont - 1) = r := by
      cases r
      simp only [Rank6.insertUnique, s] at *
      congr 1
      · exact ha0.symm
      · omega
      · exact hdec_sh _ hne6.1
      · exact hdec_sh _ hne6.2.1
      · exact hdec_sh _ hne6.2.2.1
      · exact hdec_sh _ hne6.2.2.2.1
      · exact hdec_sh _ hne6.2.2.2.2.1
      · exact hdec_sh _ hne6.2.2.2.2.2
    have hdec_lt7 : ∀ x ∈ [r.c, r.d, r.w, r.L, r.chi, r.card], dec x < 7 := by
      intro x hx
      have hx8 : x < 8 := (hdense' x (by
        simp only [Rank8.toList, List.mem_cons] at hx ⊢
        exact Or.inr (Or.inr hx))).1
      have hxne : x ≠ r.cont := fun h ↦ hcont_not6 (h ▸ hx)
      have hcont8 : r.cont < 8 := (hdense' r.cont (by simp [Rank8.toList])).1
      dsimp only [dec]
      split_ifs <;> omega
    have hmem_s : ∀ x ∈ s.toList, x < 7 ∧ ∀ y < x, y ∈ s.toList := by
      intro x hx
      have h0 : dec 0 = 0 := by dsimp only [dec]; split_ifs <;> omega
      have hmem_orig : ∃ z ∈ [0, r.c, r.d, r.w, r.L, r.chi, r.card], dec z = x := by
        simp only [Rank6.toList, s, List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact ⟨0, by simp only [List.mem_cons, List.not_mem_nil, or_false, true_or], h0⟩
        · exact ⟨r.c, by simp, rfl⟩
        · exact ⟨r.d, by simp, rfl⟩
        · exact ⟨r.w, by simp, rfl⟩
        · exact ⟨r.L, by simp, rfl⟩
        · exact ⟨r.chi, by simp, rfl⟩
        · exact ⟨r.card, by simp only [List.mem_cons, List.not_mem_nil, or_false, or_true], rfl⟩
      obtain ⟨z, hz, rfl⟩ := hmem_orig
      have hz_lt7 : dec z < 7 := by
        rcases List.mem_cons.mp hz with rfl | hz6
        · rw [h0]; omega
        · exact hdec_lt7 z hz6
      refine ⟨hz_lt7, fun y hy ↦ ?_⟩
      let z' : Nat := if y < r.cont then y else y + 1
      have hz'_lt : z' < z := by
        have hzne : z ≠ r.cont := by
          rcases List.mem_cons.mp hz with rfl | hz6
          · omega
          · exact fun h ↦ hcont_not6 (h ▸ hz6)
        dsimp only [z', dec] at hy ⊢
        split_ifs at hy ⊢ <;> omega
      have hz'_in_r : z' ∈ r.toList := by
        have hz_in_r : z ∈ r.toList := by
          simp only [Rank8.toList, ha0, List.mem_cons] at hz ⊢
          rcases hz with rfl | hz6
          · exact Or.inl rfl
          · exact Or.inr (Or.inr hz6)
        exact (hdense' z hz_in_r).2 z' hz'_lt
      have hz'_ne : z' ≠ r.cont := by dsimp only [z']; split_ifs <;> omega
      have hdec_z' : dec z' = y := by dsimp only [dec, z']; split_ifs <;> omega
      rw [← hdec_z']
      simp only [Rank8.toList, ha0, List.mem_cons, List.not_mem_nil, or_false] at hz'_in_r
      simp only [Rank6.toList, s, List.mem_cons, List.not_mem_nil, or_false]
      rcases hz'_in_r with h | h | h | h | h | h | h | h
      · exact Or.inl (by rw [h, h0])
      · exact absurd h hz'_ne
      · exact Or.inr (Or.inl (congrArg dec h))
      · exact Or.inr (Or.inr (Or.inl (congrArg dec h)))
      · exact Or.inr (Or.inr (Or.inr (Or.inl (congrArg dec h))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (congrArg dec h)))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl (congrArg dec h))))))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (congrArg dec h))))))
    have hs_dense : s.isDense = true := by
      simp only [Rank6.isDense, List.all_eq_true, Bool.and_eq_true, decide_eq_true_eq,
        List.contains_eq_mem, List.mem_range]
      exact hmem_s
    have hs_mem : s ∈ dense6List :=
      mem_dense6List_of_valid s
        (hdec_lt7 _ (by simp)) (hdec_lt7 _ (by simp)) (hdec_lt7 _ (by simp))
        (hdec_lt7 _ (by simp)) (hdec_lt7 _ (by simp)) (hdec_lt7 _ (by simp))
        (hdec_mono hcd) (hdec_mono hdcard) (hdec_mono hLcard)
        (hdec_mono hdw) (hdec_mono hLw) (hdec_mono hchiw)
        (by rw [← hdec_max]; exact hdec_mono hjoin) hs_dense
    have hk_le : r.cont - 1 ≤ s.maxVal := by
      have hprev : r.cont - 1 ∈ r.toList :=
        (hdense' r.cont (by simp [Rank8.toList])).2 (r.cont - 1) (by omega)
      simp only [Rank8.toList, ha0, List.mem_cons, List.not_mem_nil, or_false] at hprev
      have hdec_prev : dec (r.cont - 1) = r.cont - 1 := by
        dsimp only [dec]; split_ifs <;> omega
      simp only [Rank6.maxVal, s]
      rcases hprev with h | h | h | h | h | h | h | h
      · omega
      · omega
      · rw [← h, hdec_prev]; omega
      · rw [← h, hdec_prev]; omega
      · rw [← h, hdec_prev]; omega
      · rw [← h, hdec_prev]; omega
      · rw [← h, hdec_prev]; omega
      · rw [← h, hdec_prev]; omega
    unfold zfcCandidates
    rw [List.mem_flatMap]
    refine ⟨s, hs_mem, List.mem_append_right _ ?_⟩
    rw [List.mem_filterMap]
    refine ⟨r.cont - 1, List.mem_range.mpr (by omega), ?_⟩
    rw [hr_eq, ite_eq_left hzfc]
  · -- Case 2: `r.cont` appears among `{c, d, w, L, chi, card}`.
    let s : Rank6 := ⟨r.c, r.d, r.w, r.L, r.chi, r.card⟩
    have hcont_in_6 : r.cont ∈ [r.c, r.d, r.w, r.L, r.chi, r.card] := by
      simpa only [List.mem_cons, List.not_mem_nil, or_false, List.contains_eq_mem, Bool.decide_or,
          Bool.or_eq_true, decide_eq_true_eq] using hshared
    have htoList_eq : ∀ x, x ∈ r.toList ↔ x ∈ s.toList := by
      intro x
      simp only [Rank8.toList, Rank6.toList, s, ha0, List.mem_cons, List.not_mem_nil, or_false]
      constructor
      · rintro (rfl | rfl | hrest)
        · exact Or.inl rfl
        · right; simpa only [List.mem_cons, List.not_mem_nil, or_false] using hcont_in_6
        · exact Or.inr hrest
      · rintro (rfl | hrest)
        · exact Or.inl rfl
        · exact Or.inr (Or.inr hrest)
    have hmax_lt7 : ∀ x ∈ s.toList, x < 7 := by
      intro x hx
      have hsub : ∀ y < x + 1, y ∈ s.toList := by
        intro y hy
        rcases Nat.lt_succ_iff_lt_or_eq.mp hy with hlt | rfl
        · exact (htoList_eq y).mp ((hdense' x ((htoList_eq x).mpr hx)).2 y hlt)
        · exact hx
      have hcard : (List.range (x + 1)).length ≤ s.toList.length := by
        have hnd : (List.range (x + 1)).Nodup := List.nodup_range
        have hfin := Finset.card_le_card
          (show (List.range (x + 1)).toFinset ⊆ s.toList.toFinset by
            intro y hy
            rw [List.mem_toFinset] at hy ⊢
            exact hsub y (List.mem_range.mp hy))
        rw [List.toFinset_card_of_nodup hnd] at hfin
        exact hfin.trans (List.toFinset_card_le s.toList)
      simp only [List.length_range, Rank6.toList, List.length_cons, List.length_nil] at hcard
      omega
    have hs_dense : s.isDense = true := by
      simp only [Rank6.isDense, List.all_eq_true, Bool.and_eq_true, decide_eq_true_eq,
        List.contains_eq_mem, List.mem_range]
      intro x hx
      refine ⟨hmax_lt7 x hx,
        fun y hy ↦ (htoList_eq y).mp ((hdense' x ((htoList_eq x).mpr hx)).2 y hy)⟩
    have hs_mem : s ∈ dense6List :=
      mem_dense6List_of_valid s
        (hmax_lt7 _ (by simp [Rank6.toList, s])) (hmax_lt7 _ (by simp [Rank6.toList, s]))
        (hmax_lt7 _ (by simp [Rank6.toList, s])) (hmax_lt7 _ (by simp [Rank6.toList, s]))
        (hmax_lt7 _ (by simp [Rank6.toList, s])) (hmax_lt7 _ (by simp [Rank6.toList, s]))
        hcd hdcard hLcard hdw hLw hchiw hjoin hs_dense
    have hcont_le_max : r.cont ≤ s.maxVal := by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hcont_in_6
      simp only [Rank6.maxVal, s]
      rcases hcont_in_6 with h | h | h | h | h | h <;> rw [h] <;> omega
    have hr_eq : s.insertShared (r.cont - 1 + 1) = r := by
      cases r
      simp only [Rank6.insertShared, s] at *
      congr 1 <;> omega
    unfold zfcCandidates
    rw [List.mem_flatMap]
    refine ⟨s, hs_mem, List.mem_append_left _ ?_⟩
    rw [List.mem_filterMap]
    refine ⟨r.cont - 1, List.mem_range.mpr (by omega), ?_⟩
    rw [hr_eq, ite_eq_left hzfc]

/-! ### ZFC, CH, and GCH cover theorems for infinite Hausdorff spaces -/

/-- Every Hausdorff space `X` satisfies all ZFC Classic Six rank rules (with the `ℵ₀`-floor). -/
theorem denseRank8_isZfcCore (X : Type) [TopologicalSpace X] [T2Space X] :
    (denseRank8 (classicEightVec X)).isZfcCore = true := by
  let v := classicEightVec X
  have ha0_min : ∀ i : Fin 8, v 0 ≤ v i := by
    intro i; fin_cases i
    · exact le_rfl
    · exact Cardinal.aleph0_lt_continuum.le
    · exact aleph0_le_cellularity X
    · exact aleph0_le_density X
    · exact aleph0_le_weight X
    · exact aleph0_le_lindelofDegree X
    · exact aleph0_le_character X
    · exact aleph0_le_card X
  have ha0 : denseRankCoord v 0 = 0 := by
    unfold denseRankCoord
    have hemp : {x ∈ range v | x < v 0} = ∅ := by
      ext x
      simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
      rintro ⟨i, rfl⟩
      exact not_lt.mpr (ha0_min i)
    rw [hemp, Set.ncard_empty]
  have hcont : 1 ≤ denseRankCoord v 1 := by
    have hlt : denseRankCoord v 0 < denseRankCoord v 1 :=
      (denseRankCoord_lt_iff v 0 1).mpr Cardinal.aleph0_lt_continuum
    omega
  have hcd : denseRankCoord v 2 ≤ denseRankCoord v 3 :=
    (denseRankCoord_le_iff v 2 3).mpr (cellularity_le_density X)
  have hdw : denseRankCoord v 3 ≤ denseRankCoord v 4 :=
    (denseRankCoord_le_iff v 3 4).mpr (density_le_weight X)
  have hLw : denseRankCoord v 5 ≤ denseRankCoord v 4 :=
    (denseRankCoord_le_iff v 5 4).mpr (lindelofDegree_le_weight X)
  have hchiw : denseRankCoord v 6 ≤ denseRankCoord v 4 :=
    (denseRankCoord_le_iff v 6 4).mpr (character_le_weight X)
  have hdcard : denseRankCoord v 3 ≤ denseRankCoord v 7 :=
    (denseRankCoord_le_iff v 3 7).mpr (density_le_card X)
  have hLcard : denseRankCoord v 5 ≤ denseRankCoord v 7 :=
    (denseRankCoord_le_iff v 5 7).mpr (lindelofDegree_le_card X)
  have hjoin : denseRankCoord v 4 ≤ max (denseRankCoord v 7) (denseRankCoord v 6) := by
    rcases le_max_iff.mp (weight_le_max_card_character X) with h1 | h2
    · exact le_max_of_le_left ((denseRankCoord_le_iff v 4 7).mpr h1)
    · exact le_max_of_le_right ((denseRankCoord_le_iff v 4 6).mpr h2)
  have hexp1 : ¬ (denseRankCoord v 4 = 0 ∧ denseRankCoord v 1 < denseRankCoord v 7) := by
    rintro ⟨hw0, hgt⟩
    have hw : weight X ≤ (ℵ₀ : Cardinal.{0}) :=
      ((denseRankCoord_eq_iff v 4 0).mp (hw0.trans ha0.symm)).le
    have hle : card X ≤ (𝔠 : Cardinal.{0}) := card_le_continuum_of_weight_le_aleph0 hw
    exact not_le.mpr ((denseRankCoord_lt_iff v 1 7).mp hgt) hle
  have hexp2 : ¬ (denseRankCoord v 7 = 0 ∧ denseRankCoord v 1 < denseRankCoord v 4) := by
    rintro ⟨hc0, hgt⟩
    have hc : card X ≤ (ℵ₀ : Cardinal.{0}) :=
      ((denseRankCoord_eq_iff v 7 0).mp (hc0.trans ha0.symm)).le
    have hle : weight X ≤ (𝔠 : Cardinal.{0}) := weight_le_continuum_of_card_le_aleph0 hc
    exact not_le.mpr ((denseRankCoord_lt_iff v 1 4).mp hgt) hle
  have hexp3 : ¬ (denseRankCoord v 3 ≤ denseRankCoord v 1 ∧ denseRankCoord v 6 = 0 ∧
      denseRankCoord v 1 < denseRankCoord v 7) := by
    rintro ⟨hd, hchi0, hgt⟩
    have hd' : density X ≤ (𝔠 : Cardinal.{0}) := (denseRankCoord_le_iff v 3 1).mp hd
    have hchi' : character X ≤ (ℵ₀ : Cardinal.{0}) :=
      ((denseRankCoord_eq_iff v 6 0).mp (hchi0.trans ha0.symm)).le
    have hle : card X ≤ (𝔠 : Cardinal.{0}) :=
      card_le_continuum_of_density_le_continuum_of_character_le_aleph0 hd' hchi'
    exact not_le.mpr ((denseRankCoord_lt_iff v 1 7).mp hgt) hle
  have hexp4 : ¬ (denseRankCoord v 6 = 0 ∧ denseRankCoord v 5 = 0 ∧
      denseRankCoord v 1 < denseRankCoord v 7) := by
    rintro ⟨hchi0, hL0, hgt⟩
    have hchi' : character X ≤ (ℵ₀ : Cardinal.{0}) :=
      ((denseRankCoord_eq_iff v 6 0).mp (hchi0.trans ha0.symm)).le
    have hL' : lindelofDegree X ≤ (ℵ₀ : Cardinal.{0}) :=
      ((denseRankCoord_eq_iff v 5 0).mp (hL0.trans ha0.symm)).le
    have hle : card X ≤ (𝔠 : Cardinal.{0}) :=
      card_le_continuum_of_character_le_aleph0_of_lindelofDegree_le_aleph0 hchi' hL'
    exact not_le.mpr ((denseRankCoord_lt_iff v 1 7).mp hgt) hle
  have hexp5 : ¬ (denseRankCoord v 2 = 0 ∧ denseRankCoord v 6 = 0 ∧
      denseRankCoord v 1 < denseRankCoord v 7) := by
    rintro ⟨hc0, hchi0, hgt⟩
    have hc' : cellularity X ≤ (ℵ₀ : Cardinal.{0}) :=
      ((denseRankCoord_eq_iff v 2 0).mp (hc0.trans ha0.symm)).le
    have hchi' : character X ≤ (ℵ₀ : Cardinal.{0}) :=
      ((denseRankCoord_eq_iff v 6 0).mp (hchi0.trans ha0.symm)).le
    have hle : card X ≤ (𝔠 : Cardinal.{0}) :=
      card_le_continuum_of_cellularity_le_aleph0_of_character_le_aleph0 hc' hchi'
    exact not_le.mpr ((denseRankCoord_lt_iff v 1 7).mp hgt) hle
  have hexp6 : ¬ (denseRankCoord v 2 = 0 ∧ denseRankCoord v 5 = 0 ∧
      denseRankCoord v 6 ≤ denseRankCoord v 1 ∧ denseRankCoord v 1 < denseRankCoord v 3) := by
    rintro ⟨hc0, hL0, hchi, hgt⟩
    have hc' : cellularity X ≤ (ℵ₀ : Cardinal.{0}) :=
      ((denseRankCoord_eq_iff v 2 0).mp (hc0.trans ha0.symm)).le
    have hL' : lindelofDegree X ≤ (ℵ₀ : Cardinal.{0}) :=
      ((denseRankCoord_eq_iff v 5 0).mp (hL0.trans ha0.symm)).le
    have hchi' : character X ≤ (𝔠 : Cardinal.{0}) := (denseRankCoord_le_iff v 6 1).mp hchi
    have hle : density X ≤ (𝔠 : Cardinal.{0}) :=
      density_le_continuum_of_ccc_lindelof_character_le_continuum hc' hL' hchi'
    exact not_le.mpr ((denseRankCoord_lt_iff v 1 3).mp hgt) hle
  simp only [Rank8.isZfcCore, denseRank8, Bool.and_eq_true, Bool.not_eq_true',
    Bool.and_eq_false_iff, beq_iff_eq, beq_eq_false_iff_ne]
  refine ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨ha0, decide_eq_true hcont⟩, decide_eq_true hcd⟩, decide_eq_true hdw⟩,
    decide_eq_true hLw⟩, decide_eq_true hchiw⟩, decide_eq_true hdcard⟩, decide_eq_true hLcard⟩,
    decide_eq_true hjoin⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩, ?_⟩
  · by_cases h : denseRankCoord v 4 = 0
    · exact Or.inr (decide_eq_false fun hgt ↦ hexp1 ⟨h, hgt⟩)
    · exact Or.inl h
  · by_cases h : denseRankCoord v 7 = 0
    · exact Or.inr (decide_eq_false fun hgt ↦ hexp2 ⟨h, hgt⟩)
    · exact Or.inl h
  · by_cases h1 : denseRankCoord v 3 ≤ denseRankCoord v 1
    · by_cases h2 : denseRankCoord v 6 = 0
      · exact Or.inr (decide_eq_false fun hgt ↦ hexp3 ⟨h1, h2, hgt⟩)
      · exact Or.inl (Or.inr h2)
    · exact Or.inl (Or.inl (decide_eq_false h1))
  · by_cases h1 : denseRankCoord v 6 = 0
    · by_cases h2 : denseRankCoord v 5 = 0
      · exact Or.inr (decide_eq_false fun hgt ↦ hexp4 ⟨h1, h2, hgt⟩)
      · exact Or.inl (Or.inr h2)
    · exact Or.inl (Or.inl h1)
  · by_cases h1 : denseRankCoord v 2 = 0
    · by_cases h2 : denseRankCoord v 6 = 0
      · exact Or.inr (decide_eq_false fun hgt ↦ hexp5 ⟨h1, h2, hgt⟩)
      · exact Or.inl (Or.inr h2)
    · exact Or.inl (Or.inl h1)
  · by_cases h1 : denseRankCoord v 2 = 0
    · by_cases h2 : denseRankCoord v 5 = 0
      · by_cases h3 : denseRankCoord v 6 ≤ denseRankCoord v 1
        · exact Or.inr (decide_eq_false fun hgt ↦ hexp6 ⟨h1, h2, h3, hgt⟩)
        · exact Or.inl (Or.inr (decide_eq_false h3))
      · exact Or.inl (Or.inl (Or.inr h2))
    · exact Or.inl (Or.inl (Or.inl h1))

/-- **ZFC upper-bound cover theorem**: every Hausdorff space has its Classic Six rank
in the `2854`-element list `zfcCandidates`. -/
theorem denseRank8_mem_zfcCandidates (X : Type) [TopologicalSpace X] [T2Space X] :
    denseRank8 (classicEightVec X) ∈ zfcCandidates :=
  mem_zfcCandidates_of_valid _ (denseRank8_isDense _) (denseRank8_isZfcCore X)

/-- Under `CH` (`𝔠 = ℵ₁`), every Hausdorff space has `cont = 1` (zero gap levels),
hence belongs to the `699`-element list `chCandidates`. -/
theorem denseRank8_mem_chCandidates (X : Type) [TopologicalSpace X] [T2Space X]
    (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph 1) :
    denseRank8 (classicEightVec X) ∈ chCandidates := by
  rw [chCandidates, List.mem_filter]
  refine ⟨denseRank8_mem_zfcCandidates X, ?_⟩
  simp only [Rank8.isChRule, beq_iff_eq, denseRank8]
  let v := classicEightVec X
  have h1 : 1 ≤ denseRankCoord v 1 := by
    have hlt : denseRankCoord v 0 < denseRankCoord v 1 :=
      (denseRankCoord_lt_iff v 0 1).mpr Cardinal.aleph0_lt_continuum
    omega
  by_contra hne
  have hgt : 1 < denseRankCoord v 1 := lt_of_le_of_ne h1 (Ne.symm hne)
  obtain ⟨j, hj⟩ := denseRankCoord_surj_below v (denseRankCoord v 1) 1 rfl hgt
  have ha0 : denseRankCoord v 0 = 0 := by
    have hz := denseRank8_isZfcCore X
    simp only [Rank8.isZfcCore, Bool.and_eq_true, beq_iff_eq, denseRank8] at hz
    exact hz.1.1.1.1.1.1.1.1.1.1.1.1.1.1
  have hlt1 : v 0 < v j := (denseRankCoord_lt_iff v 0 j).mp (by omega)
  have hlt2 : v j < v 1 := (denseRankCoord_lt_iff v j 1).mp (by omega)
  exact not_strict_between_aleph0_continuum_of_ch hCH hlt1 hlt2

/-- Every one of the `2155` gap profiles is formally impossible under `CH`. -/
theorem gapProfile_not_realised_of_ch (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph 1)
    {r : Rank8} (hgap : r.isChRule = false) (X : Type) [TopologicalSpace X] [T2Space X] :
    denseRank8 (classicEightVec X) ≠ r := by
  intro hEq
  have hmem := denseRank8_mem_chCandidates X hCH
  rw [hEq, chCandidates, List.mem_filter] at hmem
  rw [hgap] at hmem
  exact Bool.false_ne_true hmem.2

/-- Under `GCH`, every Hausdorff space belongs to the `304`-element list
`gchCandidates`. -/
theorem denseRank8_mem_gchCandidates (X : Type) [TopologicalSpace X] [T2Space X]
    (hGCH : GCH.{0}) :
    denseRank8 (classicEightVec X) ∈ gchCandidates := by
  rw [gchCandidates, List.mem_filter]
  refine ⟨denseRank8_mem_zfcCandidates X, ?_⟩
  have hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph 1 := ch_of_gch hGCH
  have hch_mem := denseRank8_mem_chCandidates X hCH
  rw [chCandidates, List.mem_filter] at hch_mem
  have hcont1 : (denseRank8 (classicEightVec X)).cont = 1 := by
    simpa only [Rank8.isChRule, beq_iff_eq] using hch_mem.2
  let v := classicEightVec X
  have hno_between : ∀ (a b : Fin 8), (ℵ₀ : Cardinal.{0}) ≤ v a → v b ≤ (2 : Cardinal.{0}) ^ v a →
      ∀ u ∈ (denseRank8 v).toList, ¬ ((denseRank8 v).get a < u ∧ u < (denseRank8 v).get b) := by
    intro a b ha hle u hu ⟨h1, h2⟩
    obtain ⟨j, rfl⟩ := (Rank8.mem_toList_iff _ _).mp hu
    rw [denseRank8_get, denseRank8_get] at h1 h2
    have hlt1 : v a < v j := (denseRankCoord_lt_iff v a j).mp h1
    have hlt2 : v j < v b := (denseRankCoord_lt_iff v j b).mp h2
    exact not_strict_between_of_gch hGCH ha hlt1 (lt_of_lt_of_le hlt2 hle)
  have hno1 : ∀ u ∈ (denseRank8 v).toList,
      ¬ ((denseRank8 v).w < u ∧ u < (denseRank8 v).card) :=
    hno_between 4 7 (aleph0_le_weight X) (card_le_two_pow_weight X)
  have hno2 : ∀ u ∈ (denseRank8 v).toList,
      ¬ ((denseRank8 v).card < u ∧ u < (denseRank8 v).w) :=
    hno_between 7 4 (aleph0_le_card X) (weight_le_two_pow_card X)
  have hno3 : ∀ u ∈ (denseRank8 v).toList,
      ¬ (max (denseRank8 v).c (denseRank8 v).chi < u ∧ u < (denseRank8 v).card) := by
    intro u hu ⟨h1, h2⟩
    obtain ⟨j, rfl⟩ := (Rank8.mem_toList_iff _ _).mp hu
    rw [denseRank8_get] at h1 h2
    have hlt1 : max (cellularity X) (character X) < v j :=
      max_lt ((denseRankCoord_lt_iff v 2 j).mp (lt_of_le_of_lt (le_max_left _ _) h1))
        ((denseRankCoord_lt_iff v 6 j).mp (lt_of_le_of_lt (le_max_right _ _) h1))
    have hlt2 : v j < card X := (denseRankCoord_lt_iff v j 7).mp h2
    have hbound : card X ≤ (2 : Cardinal.{0}) ^ max (cellularity X) (character X) := by
      calc
        card X ≤ (2 : Cardinal.{0}) ^ (cellularity X * character X) :=
          card_le_two_pow_cellularity_mul_character X
        _ = (2 : Cardinal.{0}) ^ max (cellularity X) (character X) := by
          rw [Cardinal.mul_eq_max (aleph0_le_cellularity X) (aleph0_le_character X)]
    exact not_strict_between_of_gch hGCH ((aleph0_le_cellularity X).trans (le_max_left _ _))
      hlt1 (lt_of_lt_of_le hlt2 hbound)
  have hno4 : ∀ u ∈ (denseRank8 v).toList,
      ¬ (max (denseRank8 v).L (denseRank8 v).chi < u ∧ u < (denseRank8 v).card) := by
    intro u hu ⟨h1, h2⟩
    obtain ⟨j, rfl⟩ := (Rank8.mem_toList_iff _ _).mp hu
    rw [denseRank8_get] at h1 h2
    have hlt1 : max (lindelofDegree X) (character X) < v j :=
      max_lt ((denseRankCoord_lt_iff v 5 j).mp (lt_of_le_of_lt (le_max_left _ _) h1))
        ((denseRankCoord_lt_iff v 6 j).mp (lt_of_le_of_lt (le_max_right _ _) h1))
    have hlt2 : v j < card X := (denseRankCoord_lt_iff v j 7).mp h2
    have hbound : card X ≤ (2 : Cardinal.{0}) ^ max (lindelofDegree X) (character X) := by
      calc
        card X ≤ (2 : Cardinal.{0}) ^ (character X * lindelofDegree X) :=
          card_le_two_pow_character_mul_lindelofDegree X
        _ = (2 : Cardinal.{0}) ^ max (lindelofDegree X) (character X) := by
          rw [Cardinal.mul_eq_max (aleph0_le_character X) (aleph0_le_lindelofDegree X), max_comm]
    exact not_strict_between_of_gch hGCH ((aleph0_le_lindelofDegree X).trans (le_max_left _ _))
      hlt1 (lt_of_lt_of_le hlt2 hbound)
  have hno5 : ∀ u ∈ (denseRank8 v).toList, ∀ w ∈ (denseRank8 v).toList,
      ¬ ((denseRank8 v).d < u ∧ u < w ∧ w < (denseRank8 v).card) := by
    intro u hu w hw ⟨hdu, huw, hwcard⟩
    obtain ⟨i, rfl⟩ := (Rank8.mem_toList_iff _ _).mp hu
    obtain ⟨j, rfl⟩ := (Rank8.mem_toList_iff _ _).mp hw
    rw [denseRank8_get] at hdu huw hwcard
    rw [denseRank8_get] at huw
    have h1 : density X < v i := (denseRankCoord_lt_iff v 3 i).mp hdu
    have h2 : v i < v j := (denseRankCoord_lt_iff v i j).mp huw
    have h3 : v j < card X := (denseRankCoord_lt_iff v j 7).mp hwcard
    have h2d_le_vi : (2 : Cardinal.{0}) ^ density X ≤ v i := by
      by_contra hnot
      exact not_strict_between_of_gch hGCH (aleph0_le_density X) h1 (not_le.mp hnot)
    have h2vi_le_vj : (2 : Cardinal.{0}) ^ v i ≤ v j := by
      by_contra hnot
      exact not_strict_between_of_gch hGCH ((aleph0_le_density X).trans h1.le) h2 (not_le.mp hnot)
    have h22d_le_vj : (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ density X) ≤ v j :=
      (Cardinal.power_le_power_left (by norm_num) h2d_le_vi).trans h2vi_le_vj
    exact not_le.mpr (lt_of_le_of_lt h22d_le_vj h3) (card_le_two_pow_two_pow_density X)
  have hno6 : ∀ u ∈ (denseRank8 v).toList, ∀ w ∈ (denseRank8 v).toList,
      ¬ (max (denseRank8 v).d (denseRank8 v).L < u ∧ u < w ∧ w < (denseRank8 v).w) := by
    intro u hu w hw ⟨hdLu, huw, hww⟩
    obtain ⟨i, rfl⟩ := (Rank8.mem_toList_iff _ _).mp hu
    obtain ⟨j, rfl⟩ := (Rank8.mem_toList_iff _ _).mp hw
    rw [denseRank8_get] at hdLu huw hww
    rw [denseRank8_get] at huw
    have h1 : max (density X) (lindelofDegree X) < v i :=
      max_lt ((denseRankCoord_lt_iff v 3 i).mp (lt_of_le_of_lt (le_max_left _ _) hdLu))
        ((denseRankCoord_lt_iff v 5 i).mp (lt_of_le_of_lt (le_max_right _ _) hdLu))
    have h2 : v i < v j := (denseRankCoord_lt_iff v i j).mp huw
    have h3 : v j < weight X := (denseRankCoord_lt_iff v j 4).mp hww
    have hdL_inf : (ℵ₀ : Cardinal.{0}) ≤ max (density X) (lindelofDegree X) :=
      (aleph0_le_density X).trans (le_max_left _ _)
    have h2dL_le_vi : (2 : Cardinal.{0}) ^ max (density X) (lindelofDegree X) ≤ v i := by
      by_contra hnot
      exact not_strict_between_of_gch hGCH hdL_inf h1 (not_le.mp hnot)
    have h2vi_le_vj : (2 : Cardinal.{0}) ^ v i ≤ v j := by
      by_contra hnot
      exact not_strict_between_of_gch hGCH (hdL_inf.trans h1.le) h2 (not_le.mp hnot)
    have h22dL_le_vj :
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ (density X * lindelofDegree X)) ≤ v j := by
      rw [Cardinal.mul_eq_max (aleph0_le_density X) (aleph0_le_lindelofDegree X)]
      exact (Cardinal.power_le_power_left (by norm_num) h2dL_le_vi).trans h2vi_le_vj
    exact not_le.mpr (lt_of_le_of_lt h22dL_le_vj h3)
      (weight_le_two_pow_two_pow_density_mul_lindelofDegree X)
  simp only [Rank8.isGchRule, Bool.and_eq_true, Bool.not_eq_true', List.any_eq_false,
    beq_iff_eq, decide_eq_true_eq]
  refine ⟨⟨⟨⟨⟨⟨hcont1, hno1⟩, hno2⟩, hno3⟩, hno4⟩, ?_⟩, ?_⟩
  · intro u hu hne
    rcases List.any_eq_true.mp hne with ⟨w, hw, hpred⟩
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hpred
    exact hno5 u hu w hw ⟨hpred.1.1, hpred.1.2, hpred.2⟩
  · intro u hu hne
    rcases List.any_eq_true.mp hne with ⟨w, hw, hpred⟩
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hpred
    exact hno6 u hu w hw ⟨hpred.1.1, hpred.1.2, hpred.2⟩

/-- Every one of the `2550` non-GCH profiles is formally impossible under `GCH`. -/
theorem nonGchProfile_not_realised_of_gch (hGCH : GCH.{0})
    {r : Rank8} (hng : r.isGchRule = false) (X : Type) [TopologicalSpace X] [T2Space X] :
    denseRank8 (classicEightVec X) ≠ r := by
  intro hEq
  have hmem := denseRank8_mem_gchCandidates X hGCH
  rw [hEq, gchCandidates, List.mem_filter] at hmem
  rw [hng] at hmem
  exact Bool.false_ne_true hmem.2

/-! ### Exact `Set.ncard` upper bounds on realised 40-bit rows -/

/-- The set of all 40-bit Classic Six binary profiles realised by some infinite Hausdorff space. -/
def realisedRows : Set (Fin 40 → Bool) :=
  {row | ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧ classicSixRow X = row}

theorem realisedRows_subset_list (L : List Rank8)
    (hcover : ∀ (X : Type) [TopologicalSpace X] [Infinite X] [T2Space X],
      denseRank8 (classicEightVec X) ∈ L) :
    realisedRows ⊆ (L.map Rank8.row).toFinset := by
  rintro row ⟨X, tX, hinf, ht2, rfl⟩
  rw [Finset.mem_coe, List.mem_toFinset, classicSixRow_eq_rank_row]
  exact List.mem_map_of_mem (hcover X)

/-- **ZFC cardinality upper bound**: at most `2854` of the `2^40` binary profiles can be realised
by an infinite Hausdorff space. -/
theorem realisedRows_ncard_le_zfc : realisedRows.ncard ≤ 2854 := by
  calc
    realisedRows.ncard ≤ ((zfcCandidates.map Rank8.row).toFinset : Set (Fin 40 → Bool)).ncard :=
      Set.ncard_le_ncard
        (realisedRows_subset_list zfcCandidates fun X ↦ denseRank8_mem_zfcCandidates X)
        (Finset.finite_toSet _)
    _ = (zfcCandidates.map Rank8.row).toFinset.card := Set.ncard_coe_finset _
    _ ≤ (zfcCandidates.map Rank8.row).length := List.toFinset_card_le _
    _ = 2854 := by rw [List.length_map, zfcCandidates_length]

/-- **CH cardinality upper bound**: under `CH`, at most `699` profiles are realised. -/
theorem realisedRows_ncard_le_ch (hCH : (𝔠 : Cardinal.{0}) = Cardinal.aleph 1) :
    realisedRows.ncard ≤ 699 := by
  calc
    realisedRows.ncard ≤ ((chCandidates.map Rank8.row).toFinset : Set (Fin 40 → Bool)).ncard :=
      Set.ncard_le_ncard
        (realisedRows_subset_list chCandidates fun X ↦ denseRank8_mem_chCandidates X hCH)
        (Finset.finite_toSet _)
    _ = (chCandidates.map Rank8.row).toFinset.card := Set.ncard_coe_finset _
    _ ≤ (chCandidates.map Rank8.row).length := List.toFinset_card_le _
    _ = 699 := by rw [List.length_map, chCandidates_length]

/-- **GCH cardinality upper bound**: under `GCH`, at most `304` profiles are realised. -/
theorem realisedRows_ncard_le_gch (hGCH : GCH.{0}) :
    realisedRows.ncard ≤ 304 := by
  calc
    realisedRows.ncard ≤ ((gchCandidates.map Rank8.row).toFinset : Set (Fin 40 → Bool)).ncard :=
      Set.ncard_le_ncard
        (realisedRows_subset_list gchCandidates fun X ↦ denseRank8_mem_gchCandidates X hGCH)
        (Finset.finite_toSet _)
    _ = (gchCandidates.map Rank8.row).toFinset.card := Set.ncard_coe_finset _
    _ ≤ (gchCandidates.map Rank8.row).length := List.toFinset_card_le _
    _ = 304 := by rw [List.length_map, gchCandidates_length]

end TopologyByExample.Cardinals
