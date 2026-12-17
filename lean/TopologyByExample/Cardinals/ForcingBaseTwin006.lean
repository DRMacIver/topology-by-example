/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ClassicSix
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.ForcingBaseTwin006`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.LargePowerNodes
section _Consolidated_001

/-!
# Accumulation nodes for infinite families of branches

Take a well-ordered set of coordinates and binary branches. At each step
retain an infinite half at the first coordinate where the current family
splits. The successive common prefixes give a node. The original family
approximates that node arbitrarily well even after excluding all branches
that extend the node.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Cardinals.NodeTree

/-- A binary map on a countably generated nonempty initial segment, padded
by zeros. Neither the generating sequence nor any extension is part of its data. -/
@[ext]
structure Node (I : Type) [LinearOrder I] where
  /-- The initial segment. -/
  dom : Set I
  /-- The padded binary map. -/
  bits : I → Bool
  /-- Countably many principal initial segments exhaust the domain. -/
  generated : ∃ s : ℕ → I, ∀ i, i ∈ dom ↔ ∃ n, i ≤ s n
  /-- The values outside the domain are fixed. -/
  pad : ∀ i, i ∉ dom → bits i = false

variable {I : Type} [LinearOrder I]

/-- Choose countably many cutoffs generating the node's domain. -/
def Node.cut (p : Node I) : ℕ → I := p.generated.choose

theorem Node.mem_iff (p : Node I) (i : I) : i ∈ p.dom ↔ ∃ n, i ≤ p.cut n :=
  p.generated.choose_spec i

theorem Node.cut_mem (p : Node I) (n : ℕ) : p.cut n ∈ p.dom :=
  (p.mem_iff _).mpr ⟨n, le_rfl⟩

theorem Node.mem_of_le (p : Node I) {i j : I} (hi : i ∈ p.dom) (hj : j ≤ i) : j ∈ p.dom := by
  obtain ⟨n, hn⟩ := (p.mem_iff _).mp hi
  exact (p.mem_iff _).mpr ⟨n, hj.trans hn⟩

/-- A branch agreeing through the indicated cutoff but failing to extend the node. -/
def Near (p : Node I) (i : I) (b : I → Bool) : Prop :=
  (∀ j ≤ i, b j = p.bits j) ∧ ∃ j ∈ p.dom, b j ≠ p.bits j

theorem Near.mono {p : Node I} {i j : I} {b : I → Bool} (h : Near p i b)
    (hj : j ≤ i) : Near p j b :=
  ⟨fun a ha ↦ h.1 a (ha.trans hj), h.2⟩

section Splitting

variable [WellFoundedLT I]

private abbrev Family (I : Type) := {S : Set (I → Bool) // S.Infinite}

/-- Retain an infinite subfamily agreeing through the first splitting coordinate. -/
private theorem exists_step (S : Family I) :
    ∃ (i : I) (T : Family I), T.val ⊆ S.val ∧
      (∀ x ∈ T.val, ∀ y ∈ T.val, ∀ j ≤ i, x j = y j) ∧
      ∃ x ∈ S.val, ∃ y ∈ S.val, x i ≠ y i := by
  let R := {i : I | ∃ x ∈ S.val, ∃ y ∈ S.val, x i ≠ y i}
  have hn : R.Nonempty := by
    obtain ⟨x, hx, y, hy, hxy⟩ := S.property.nontrivial
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hxy
    exact ⟨i, x, hx, y, hy, hi⟩
  let i := WellFounded.min wellFounded_lt R hn
  have h : ∃ v : Bool, {x ∈ S.val | x i = v}.Infinite := by
    have he : S.val = {x ∈ S.val | x i = true} ∪ {x ∈ S.val | x i = false} := by
      ext x
      cases hx : x i <;> simp [hx]
    rcases infinite_union.mp (he ▸ S.property : (_ ∪ _ : Set (I → Bool)).Infinite) with h | h
    · exact ⟨true, h⟩
    · exact ⟨false, h⟩
  obtain ⟨v, hv⟩ := h
  refine ⟨i, ⟨_, hv⟩, fun _ hx ↦ hx.1, ?_, WellFounded.min_mem wellFounded_lt R hn⟩
  intro x hx y hy j hj
  rcases hj.eq_or_lt with rfl | hj
  · exact hx.2.trans hy.2.symm
  · exact of_not_not fun hne ↦
      WellFounded.not_lt_min wellFounded_lt R (show j ∈ R from ⟨x, hx.1, y, hy.1, hne⟩) hj

/-- Every infinite set of full branches meets every basic neighbourhood of some node. -/
theorem exists_accumulation_node {S : Set (I → Bool)} (hS : S.Infinite) :
    ∃ p : Node I, ∀ i ∈ p.dom, ∃ b ∈ S, Near p i b := by
  classical
  choose idx next hsub hagree hsplit using exists_step (I := I)
  let T : ℕ → Family I := Nat.rec ⟨S, hS⟩ fun _ t ↦ next t
  let s (n : ℕ) := idx (T n)
  have hdec : Antitone (fun n ↦ (T n).val) :=
    antitone_nat_of_succ_le fun n ↦ hsub (T n)
  have hbits (i : I) : ∃ v : Bool, ∀ n, i ≤ s n → ∀ b ∈ (T (n + 1)).val, b i = v := by
    by_cases hi : ∃ n, i ≤ s n
    · obtain ⟨n, hin⟩ := hi
      obtain ⟨x, hx⟩ := (T (n + 1)).property.nonempty
      refine ⟨x i, fun m him b hb ↦ ?_⟩
      rcases le_total n m with h | h
      · exact hagree (T n) b (hdec (Nat.succ_le_succ h) hb) x hx i hin
      · exact hagree (T m) b hb x (hdec (Nat.succ_le_succ h) hx) i him
    · exact ⟨false, fun n hin ↦ (hi ⟨n, hin⟩).elim⟩
  choose bits hbits' using hbits
  let R := {i | ∃ n, i ≤ s n}
  let p : Node I := ⟨R, fun i ↦ if i ∈ R then bits i else false, ⟨s, fun _ ↦ Iff.rfl⟩,
    fun _ hi ↦ ite_eq_right hi⟩
  refine ⟨p, ?_⟩
  rintro i ⟨n, hin⟩
  have hnear (b) (hb : b ∈ (T (n + 1)).val) : ∀ j ≤ i, b j = p.bits j := by
    intro j hji
    have hj : j ∈ R := ⟨n, hji.trans hin⟩
    exact (hbits' j n (hji.trans hin) b hb).trans (ite_eq_left hj).symm
  obtain ⟨x, hx, y, hy, hne⟩ := hsplit (T (n + 1))
  have hmem : s (n + 1) ∈ p.dom := ⟨n + 1, le_rfl⟩
  have hsubS : (T (n + 1)).val ⊆ S := hdec (Nat.zero_le (n + 1))
  by_cases h : x (s (n + 1)) = p.bits (s (n + 1))
  · exact ⟨y, hsubS hy, hnear y hy, _, hmem, fun he ↦ hne (h.trans he.symm)⟩
  · exact ⟨x, hsubS hx, hnear x hx, _, hmem, h⟩

end Splitting

assert_standard_axioms exists_accumulation_node

end TopologyByExample.Cardinals.NodeTree

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.LargePowerSingularSCH
section _Consolidated_002

/-!
# First countability and singular cardinal arithmetic

Under the Singular Cardinals Hypothesis, a first-countable Hausdorff
space of density d greater than the continuum has size at most d⁺.
The proof only uses the case of countable cofinality. By Pospíšil's bound
it suffices to count sequences, and at uncountable cofinality these are
all bounded in the initial ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.Cardinals

universe u

/-- The Singular Cardinals Hypothesis in the cofinality formulation. -/
def SCH : Prop :=
  ∀ κ : Cardinal.{u}, ℵ₀ ≤ κ → 2 ^ κ.ord.cof < κ → κ ^ κ.ord.cof = Order.succ κ

/-- The precise countable power bound used for first-countable spaces. -/
def CountablePowerBound : Prop :=
  ∀ κ : Cardinal.{u}, 𝔠 < κ → κ ^ (ℵ₀ : Cardinal.{u}) ≤ Order.succ κ

theorem sch_of_gch (h : GCH.{u}) : SCH.{u} := by
  intro κ hk _
  refine le_antisymm ?_ (Order.succ_le_of_lt (Cardinal.lt_power_cof_ord hk))
  calc
    κ ^ κ.ord.cof ≤ κ ^ κ := power_le_power_left (aleph0_pos.trans_le hk).ne'
      (Ordinal.cof_ord_le κ)
    _ ≤ (2 ^ κ) ^ κ := power_le_power_right (cantor κ).le
    _ = Order.succ κ := by rw [← Cardinal.power_mul, Cardinal.mul_eq_self hk, h κ hk]

/-- Countable sequences in an initial ordinal of uncountable cofinality
all belong to a smaller initial segment. -/
theorem countable_power_le_of_bounded {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ)
    (hcof : ℵ₀ < κ.ord.cof) (h : ∀ μ : Cardinal.{0}, μ < κ → μ ^ ℵ₀ ≤ κ) :
    κ ^ ℵ₀ ≤ κ := by
  let I := κ.ord.ToType
  have hI : #I = κ := mk_ord_toType κ
  let f (i : I) (x : ℕ → Iio i) (n : ℕ) := (x n).val
  have hc : (⋃ i, range (f i)) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    have hn : ¬ IsCofinal (range x) := by
      intro h'
      have hle : Order.cof I ≤ ℵ₀ := (Order.cof_le h').trans (mk_range_le.trans mk_nat.le)
      exact hcof.not_ge ((Ordinal.cof_toType κ.ord).ge.trans hle)
    obtain ⟨i, hi⟩ := not_isCofinal_iff.mp hn
    exact mem_iUnion.mpr ⟨i, fun n ↦ ⟨x n, hi _ (mem_range_self n)⟩, rfl⟩
  have hs (i : I) : #(range (f i)) ≤ κ := by
    refine mk_range_le.trans ?_
    rw [mk_arrow, lift_id, lift_id, mk_nat]
    apply h
    exact (mk_Iio_lt i (by rw [hI]; exact (Ordinal.type_toType _).symm)).trans_eq hI
  have hm : #(ℕ → I) ≤ κ := by
    rw [← mk_univ, ← hc]
    refine (mk_iUnion_le _).trans ?_
    rw [hI]
    exact (mul_le_mul' le_rfl (ciSup_le' hs)).trans (Cardinal.mul_eq_self hk).le
  rwa [mk_arrow, lift_id, lift_id, mk_nat, hI] at hm

/-- A failure of the countable power bound at κ above the continuum
already occurs at some cardinal of countable cofinality at most κ. -/
theorem countable_power_le_of_singular {κ : Cardinal.{0}} (hk : 𝔠 < κ)
    (h : ∀ μ : Cardinal.{0}, 𝔠 < μ → μ ≤ κ → μ.ord.cof = ℵ₀ → μ ^ ℵ₀ ≤ Order.succ μ) :
    κ ^ ℵ₀ ≤ Order.succ κ ∧ (ℵ₀ < κ.ord.cof → κ ^ ℵ₀ ≤ κ) := by
  induction κ using WellFoundedLT.induction with
  | ind κ ih =>
    have hω := aleph0_le_continuum.trans hk.le
    have hc : ℵ₀ ≤ κ.ord.cof := Ordinal.aleph0_le_cof_iff.mpr
      (Ordinal.one_lt_cof_iff.mpr (Cardinal.isSuccLimit_ord hω))
    rcases hc.eq_or_lt with he | hl
    · exact ⟨h κ hk le_rfl he.symm, fun hlt ↦ absurd he hlt.ne⟩
    have hb : κ ^ ℵ₀ ≤ κ := by
      apply countable_power_le_of_bounded hω hl
      intro μ hm
      rcases le_or_gt μ 𝔠 with hμ | hμ
      · exact (power_le_power_right hμ).trans (continuum_power_aleph0.le.trans hk.le)
      · have h' := ih μ hm hμ (fun ν hv hvμ ↦ h ν hv (hvμ.trans hm.le))
        exact h'.1.trans (Order.succ_le_of_lt hm)
    exact ⟨hb.trans (Order.le_succ κ), fun _ ↦ hb⟩

theorem countablePowerBound_of_sch (h : SCH.{0}) : CountablePowerBound.{0} := by
  intro κ hk
  refine (countable_power_le_of_singular hk ?_).1
  intro μ hμ _ he
  have hs : 2 ^ μ.ord.cof < μ := by rw [he, two_power_aleph0]; exact hμ
  rw [← he, h μ (aleph0_le_continuum.trans hμ.le) hs]


/-- The strict intermediate rank violates the countable power bound. -/
def Rank8.violatesSch (r : Rank8) : Bool :=
  decide (r.chi = r.a0 ∧ r.cont < r.d ∧ r.d + 1 < r.card)

/-- Profiles excluded by the countable power bound. -/
def schObstructions : List Rank8 := zfcCandidates.filter Rank8.violatesSch

/-- Profiles passing the test. -/
def schCandidates : List Rank8 := zfcCandidates.filter (fun r ↦ !r.violatesSch)

theorem sch_counts :
    schObstructions.length = 32 ∧ schObstructions.Nodup ∧ schCandidates.length = 2822 := by
  decide +kernel

theorem schObstructions_length : schObstructions.length = 32 := sch_counts.1

theorem schObstructions_nodup : schObstructions.Nodup := sch_counts.2.1

theorem schCandidates_length : schCandidates.length = 2822 := sch_counts.2.2

/-- Realising any such profile yields a singular cardinal μ above the continuum
and at most the density with μ^ω > μ⁺. -/
theorem exists_countable_power_gap_of_violatesSch (X : Type) [TopologicalSpace X] [T2Space X]
    (hr : (denseRank8 (classicEightVec X)).violatesSch = true) :
    ∃ μ : Cardinal.{0}, 𝔠 < μ ∧ μ ≤ density X ∧ μ.ord.cof = ℵ₀ ∧ Order.succ μ < μ ^ ℵ₀ := by
  let v := classicEightVec X
  obtain ⟨hχ, hd, hj⟩ := of_decide_eq_true hr
  have hχ' : character X = ℵ₀ := (denseRankCoord_eq_iff v 6 0).mp hχ
  have hd' : 𝔠 < density X := (denseRankCoord_lt_iff v 1 3).mp hd
  obtain ⟨j, he⟩ := denseRankCoord_surj_below v _ 7 rfl
    (show denseRankCoord v 3 + 1 < denseRankCoord v 7 from hj)
  have h₁ : density X < v j := (denseRankCoord_lt_iff v 3 j).mp
    (he.symm ▸ Nat.lt_succ_self _)
  have h₂ : v j < card X := (denseRankCoord_lt_iff v j 7).mp (he.symm ▸ hj)
  by_contra! hf
  have hle := (countable_power_le_of_singular hd' hf).1
  have hcard := card_le_density_pow_character X
  rw [hχ'] at hcard
  exact h₂.not_ge (hcard.trans (hle.trans (Order.succ_le_of_lt h₁)))

/-- The 32 obstructions require failure of the countable power bound. -/
theorem schObstructions_not_realised (h : CountablePowerBound.{0}) {r : Rank8}
    (hr : r ∈ schObstructions) (X : Type) [TopologicalSpace X] [T2Space X] :
    denseRank8 (classicEightVec X) ≠ r := by
  rintro rfl
  obtain ⟨μ, hμ, -, -, hg⟩ := exists_countable_power_gap_of_violatesSch X
    (List.mem_filter.mp hr).2
  exact hg.not_ge (h μ hμ)

/-- Under SCH these 32 profiles cannot occur. -/
theorem not_realised_of_sch (h : SCH.{0}) {r : Rank8}
    (hr : r ∈ schObstructions) (X : Type) [TopologicalSpace X] [T2Space X] :
    denseRank8 (classicEightVec X) ≠ r :=
  schObstructions_not_realised (countablePowerBound_of_sch h) hr X

theorem denseRank8_mem_schCandidates (h : CountablePowerBound.{0}) (X : Type)
    [TopologicalSpace X] [T2Space X] : denseRank8 (classicEightVec X) ∈ schCandidates := by
  have hx := denseRank8_mem_zfcCandidates X
  refine List.mem_filter.mpr ⟨hx, ?_⟩
  cases he : (denseRank8 (classicEightVec X)).violatesSch with
  | false => rfl
  | true => exact (schObstructions_not_realised h (List.mem_filter.mpr ⟨hx, he⟩) X rfl).elim

/-- Under SCH at most 2822 profiles are realised. -/
theorem realisedRows_ncard_le_sch (h : SCH.{0}) : realisedRows.ncard ≤ 2822 := by
  calc
    realisedRows.ncard ≤ ((schCandidates.map Rank8.row).toFinset : Set (Fin 40 → Bool)).ncard :=
      Set.ncard_le_ncard
        (realisedRows_subset_list schCandidates fun X ↦
          denseRank8_mem_schCandidates (countablePowerBound_of_sch h) X)
        (Finset.finite_toSet _)
    _ = (schCandidates.map Rank8.row).toFinset.card := Set.ncard_coe_finset _
    _ ≤ (schCandidates.map Rank8.row).length := List.toFinset_card_le _
    _ = 2822 := by rw [List.length_map, schCandidates_length]

assert_standard_axioms exists_countable_power_gap_of_violatesSch
assert_standard_axioms not_realised_of_sch
assert_standard_axioms realisedRows_ncard_le_sch

end TopologyByExample.Cardinals

end
end _Consolidated_002
