/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ConsolidatedPart01
public import TopologyByExample.Cardinals.ConsolidatedPart02
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.ConsolidatedPart03`

Consolidated from 6 module(s) to reduce build overhead.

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

-- Source: TopologyByExample.Cardinals.LargePowerSingularFamily
section _Consolidated_002

/-!
# Binary branch families with small levels and simultaneous high splits

Use branches of length ω₁. The prefixes present at each countable level
number at most ℵ₁ even when the continuum is larger. On every large
family of finite tuples two members have high first splits wherever
their branches differ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Set

namespace TopologyByExample.Cardinals.SingularTests

/-- The levels of the binary tree. -/
abbrev I := (aleph.{0} 1).ord.ToType

/-- A complete binary branch. -/
abbrev Branch := I → Bool

/-- Equal branches or a first split whose color reaches the given level. -/
def High (color : I → ℕ) (n : ℕ) (x y : Branch) : Prop :=
  ∀ i : I, (∀ j < i, x j = y j) → x i ≠ y i → n ≤ color i

/-- A family of branches with small levels and simultaneous high splits. -/
structure Family (μ : Cardinal.{0}) where
  /-- The coloring of the levels. -/
  color : I → ℕ
  /-- The selected branches. -/
  B : Set Branch
  /-- The size of the family. -/
  mk_B : #B = μ
  /-- Smallness of the levels. -/
  prefixes : ∀ i : I, #(range (fun x : B ↦ fun j : Iic i ↦ x.val j.val)) ≤ aleph 1
  /-- A simultaneous high split for each differing position in two tuples. -/
  rich : ∀ {J : Type} [Finite J] (E : Set (J → B)), aleph 1 < #E → ∀ n : ℕ,
    ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, High color n (x j).val (y j).val

end TopologyByExample.Cardinals.SingularTests

end

end _Consolidated_002

-- Source: TopologyByExample.Cardinals.LargePowerSingularSCH
section _Consolidated_003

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

end _Consolidated_003

-- Source: TopologyByExample.Cardinals.LargePowerSingularArithmetic
section _Consolidated_004

/-!
# Density at the first singular cardinal

Below ℵ_ω every uncountable cardinal is regular. The bounded sequence
argument therefore applies without extra cardinal arithmetic. A
first-countable Hausdorff space of size above the continuum and at most
ℵ_ω has density equal to its cardinality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal Set

namespace TopologyByExample.Cardinals

/-- All countable powers below a cardinal in this range stay below it. -/
theorem countable_power_lt_of_le_alephOmega {μ : Cardinal.{0}} (hc : 𝔠 < μ)
    (hm : μ ≤ aleph.{0} Ordinal.omega0) {κ : Cardinal.{0}} (hk : κ < μ) :
    κ ^ ℵ₀ < μ := by
  rcases le_or_gt κ 𝔠 with h | h
  · exact lt_of_le_of_lt ((power_le_power_right h).trans_eq continuum_power_aleph0) hc
  have hr {ν : Cardinal.{0}} (hn : 𝔠 < ν) (hnk : ν ≤ κ) : ℵ₀ < ν.ord.cof := by
    have hreg : ν.IsRegular := IsRegular.of_not_isSingular (aleph0_le_continuum.trans hn.le)
      (fun hs ↦ (hnk.trans_lt hk).not_ge (hm.trans hs.aleph_omega0_le))
    rw [hreg.cof_ord]
    exact aleph0_lt_continuum.trans hn
  exact lt_of_le_of_lt ((countable_power_le_of_singular h
    (fun _ hn hnk he ↦ ((hr hn hnk).ne' he).elim)).2 (hr h le_rfl)) hk

theorem countable_power_lt_alephOmega (hc : (𝔠 : Cardinal.{0}) < aleph.{0} Ordinal.omega0)
    {κ : Cardinal.{0}} (hk : κ < aleph.{0} Ordinal.omega0) :
    κ ^ ℵ₀ < aleph.{0} Ordinal.omega0 :=
  countable_power_lt_of_le_alephOmega hc le_rfl hk

/-- In this range Pospíšil's bound determines density exactly. -/
theorem density_eq_card_of_le_alephOmega (X : Type) [TopologicalSpace X] [T2Space X]
    (hχ : character X = ℵ₀) (hc : 𝔠 < card X) (hm : card X ≤ aleph.{0} Ordinal.omega0) :
    density X = card X := by
  refine le_antisymm (density_le_card X) (le_of_not_gt fun hd ↦ ?_)
  have hs := card_le_density_pow_character X
  rw [hχ] at hs
  exact (countable_power_lt_of_le_alephOmega hc hm hd).not_ge hs

/-- Simultaneous high splits and the level bounds persist upon restriction. -/
theorem SingularTests.Family.restrict {ν μ : Cardinal.{0}} (f : SingularTests.Family ν)
    (hm : μ ≤ ν) : Nonempty (SingularTests.Family μ) := by
  obtain ⟨S, hS⟩ := le_mk_iff_exists_set.mp (hm.trans_eq f.mk_B.symm)
  let B := Subtype.val '' S
  have hs : B ⊆ f.B := image_subset_iff.mpr (fun b _ ↦ b.property)
  let e : B ↪ f.B := Set.embeddingOfSubset _ _ hs
  refine ⟨f.color, B, (mk_image_eq_of_injOn _ _ Subtype.val_injective.injOn).trans hS, ?_, ?_⟩
  · intro i
    refine le_trans (mk_le_mk_of_subset ?_) (f.prefixes i)
    rintro _ ⟨b, rfl⟩
    exact ⟨e b, rfl⟩
  · intro J _ E hE n
    let g (x : J → B) : J → f.B := fun j ↦ e (x j)
    have hi : Function.Injective g := fun _ _ h ↦ funext (fun j ↦ e.injective (congrFun h j))
    have hlarge : aleph 1 < #(g '' E) := by rwa [mk_image_eq_of_injOn _ _ hi.injOn]
    obtain ⟨_, ⟨x, hx, rfl⟩, _, ⟨y, hy, rfl⟩, hne, hh⟩ := f.rich _ hlarge n
    exact ⟨x, hx, y, hy, fun h ↦ hne (congrArg g h), hh⟩

assert_standard_axioms density_eq_card_of_le_alephOmega
assert_standard_axioms SingularTests.Family.restrict

end TopologyByExample.Cardinals

end

end _Consolidated_004

-- Source: TopologyByExample.Cardinals.SpacesFrontier
section _Consolidated_005

/-!
# Frontier Parameterized Hausdorff Families for the Classic Six

This module extends `TopologyByExample.Cardinals.SpacesAdvanced` with five pure-ZFC
constructions that expand the realised Classic Six frontier from `114` to `174` profiles in the
GCH core (and from `630` to `677` strict ZFC-independence pairs under `ℵ_ω ≤ 𝔠`):

1. **`PixleyRoy.character_eq_aleph0`**: `PixleyRoy X` preserves first-countability (`χ = ℵ₀`).
2. **`StarFan Y`**: the sequential fan compactification-refinement `Option (ℕ × Y)` of any
   uncountable Hausdorff Lindelöf space `Y` with `χ(Y) ≤ card Y` and `(card Y) ^ ℵ₀ = card Y`.
   It preserves `c`, `d`, `L = ℵ₀`, and `card`, while raising both `χ` and `w` to `card Y`.
   Applied to `SigmaZero κ × CantorCube μ` (`μ = κ` and `μ = 2 ^ κ`), this yields exact Classic
   Six vectors `(ℵ₀, κ, 2 ^ κ, ℵ₀, 2 ^ κ, 2 ^ κ)` and
   `(ℵ₀, κ, 2 ^ (2 ^ κ), ℵ₀, 2 ^ (2 ^ κ), 2 ^ (2 ^ κ))`.
3. **`KatetovDenseSig κ`**: the Katětov-on-dense refinement of `SigmaZero κ × CantorCube (2 ^ κ)`
   along a dense subset `D` of size `≤ κ`, realizing
   `(ℵ₀, κ, 2 ^ (2 ^ κ), 2 ^ (2 ^ κ), 2 ^ κ, 2 ^ (2 ^ κ))`.
4. **`SepFilterSig κ`**: the higher-cardinal generalization of `SeparableFilterSpace` built on a
   dense subset `D` of `SigmaZero κ × CantorCube (2 ^ κ)` and the indicator discrete family in
   `CantorCube (2 ^ κ)`, realizing `(ℵ₀, κ, 2 ^ (2 ^ κ), 2 ^ κ, 2 ^ (2 ^ κ), 2 ^ κ)`.
5. **Singular-cofinality Baire family (`BaireSpace κ`, `SorgenfreyBaire κ`, `TreeSpace κ`)** at
   `bethOmega = Cardinal.sum bethSeq` (where `bethOmega < bethOmega ^ ℵ₀` by König/Cantor
   diagonalization): first-countable (`χ = ℵ₀`) spaces realizing
   `(κ, κ, κ, κ, ℵ₀, κ ^ ℵ₀)`, `(κ, κ, κ ^ ℵ₀, κ, ℵ₀, κ ^ ℵ₀)`,
   `(κ, κ, κ ^ ℵ₀, κ ^ ℵ₀, ℵ₀, κ ^ ℵ₀)`, and via `AlexandroffDup` and `PixleyRoy`,
   `(κ ^ ℵ₀, κ ^ ℵ₀, κ ^ ℵ₀, κ, ℵ₀, κ ^ ℵ₀)` and `(κ, κ ^ ℵ₀, κ ^ ℵ₀, κ ^ ℵ₀, ℵ₀, κ ^ ℵ₀)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Cardinal
open scoped Cardinal Topology

namespace TopologyByExample.Cardinals

/-! ### Helper: `PixleyRoy` preserves first-countability (`character = ℵ₀`) -/

/-- If `X` is first-countable (`character X = ℵ₀`), then `PixleyRoy X` is also first-countable. -/
theorem PixleyRoy.character_eq_aleph0 {X : Type} [TopologicalSpace X]
    (hchi : character X = (ℵ₀ : Cardinal.{0})) :
    character (PixleyRoy X) = (ℵ₀ : Cardinal.{0}) := by
  refine le_antisymm ?_ (aleph0_le_character _)
  rw [character_le_iff le_rfl]
  intro F
  have hfc : ∀ x : X, ∃ B : ℕ → Set X, (∀ n, IsOpen (B n) ∧ x ∈ B n) ∧
      ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, B n ⊆ U := by
    intro x
    obtain ⟨ℬ, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter (X := X) x
    have hle : #ℬ ≤ (ℵ₀ : Cardinal.{0}) := by
      rw [hcard]; exact (localCharacter_le_character x).trans hchi.le
    have hne : ℬ.Nonempty := by
      obtain ⟨b, hb, _⟩ := hbase Set.univ isOpen_univ trivial
      exact ⟨b, hb⟩
    have : Countable ℬ := Cardinal.mk_le_aleph0_iff.mp hle
    have : Nonempty ℬ := hne.to_subtype
    obtain ⟨f, hf⟩ := exists_surjective_nat ℬ
    refine ⟨fun n ↦ (f n).val, fun n ↦ hopen (f n).val (f n).property, fun U hU hxU ↦ ?_⟩
    obtain ⟨b, hb, hbU⟩ := hbase U hU hxU
    obtain ⟨n, hn⟩ := hf ⟨b, hb⟩
    exact ⟨n, by simpa [hn] using hbU⟩
  choose B hBopen hBbase using hfc
  let U : ℕ → Set X := fun n ↦ ⋃ x ∈ F.toFinset, ⋂ k ≤ n, B x k
  have hUopen : ∀ n, IsOpen (U n) := fun n ↦
    isOpen_biUnion fun x _ ↦
      (Set.finite_le_nat n).isOpen_biInter fun k _ ↦ (hBopen x k).1
  have hUF : ∀ n, (F.toFinset : Set X) ⊆ U n := fun n x hx ↦
    mem_biUnion hx (mem_iInter₂.mpr fun k _ ↦ (hBopen x k).2)
  let ℬF : Set (Set (PixleyRoy X)) := range fun n : ℕ ↦ PixleyRoy.interval F.toFinset (U n)
  have hopen : ∀ W ∈ ℬF, IsOpen W ∧ F ∈ W := by
    rintro _ ⟨n, rfl⟩
    exact ⟨PixleyRoy.isOpen_interval F.toFinset (hUopen n), ⟨Subset.rfl, hUF n⟩⟩
  have hbase : ∀ W : Set (PixleyRoy X), IsOpen W → F ∈ W → ∃ V ∈ ℬF, V ⊆ W := by
    intro W hW hFW
    obtain ⟨V, hV, hFV, hI⟩ := PixleyRoy.isOpen_iff.mp hW F hFW
    have hex : ∀ x : F.toFinset, ∃ n : ℕ, B x.val n ⊆ V :=
      fun x ↦ hBbase x.val V hV (hFV x.property)
    choose idx hidx using hex
    classical
    let N : ℕ := F.toFinset.attach.sup idx
    refine ⟨PixleyRoy.interval F.toFinset (U N), ⟨N, rfl⟩, fun G hG ↦ hI ⟨hG.1, ?_⟩⟩
    refine hG.2.trans ?_
    intro y hy
    rcases mem_iUnion₂.mp hy with ⟨x, hxF, hyx⟩
    have hle : idx ⟨x, hxF⟩ ≤ N :=
      Finset.le_sup (f := idx) (Finset.mem_attach _ ⟨x, hxF⟩)
    exact hidx ⟨x, hxF⟩ (mem_iInter₂.mp hyx (idx ⟨x, hxF⟩) hle)
  have hcard : #ℬF ≤ (ℵ₀ : Cardinal.{0}) := by
    calc
      #ℬF ≤ #ℕ := Cardinal.mk_range_le
      _ = (ℵ₀ : Cardinal.{0}) := Cardinal.mk_nat
  exact ⟨ℬF, hopen, hbase, hcard⟩

/-! ### Family 15: The Sequential Star-Fan Operator (`StarFan Y`) -/

/-- Given a space `Y`, `StarFan Y` is `Option (ℕ × Y)` with the open-slice topology on `ℕ × Y`
and basic neighbourhoods of `none` containing all but finitely many points of slice `n` for all
sufficiently large `n`. -/
structure StarFan (Y : Type) : Type where
  /-- The underlying point in `Option (ℕ × Y)`. -/
  toOption : Option (ℕ × Y)

namespace StarFan

/-- The apex point of `StarFan Y`. -/
def apex {Y : Type} : StarFan Y := ⟨none⟩

/-- Embedding of `(n, y) ∈ ℕ × Y` into `StarFan Y`. -/
def ofPair {Y : Type} (p : ℕ × Y) : StarFan Y := ⟨some p⟩

theorem ofPair_injective {Y : Type} : Injective (ofPair (Y := Y)) := fun _ _ h ↦
  Option.some_injective _ (congrArg toOption h)

theorem apex_ne_ofPair {Y : Type} (p : ℕ × Y) : apex ≠ ofPair p := by
  intro h; cases congrArg toOption h

theorem infinite {Y : Type} [Nonempty Y] : Infinite (StarFan Y) := by
  obtain ⟨y₀⟩ := ‹Nonempty Y›
  exact Infinite.of_injective (fun n : ℕ ↦ ofPair (n, y₀)) fun _ _ h ↦
    congrArg Prod.fst (ofPair_injective h)

theorem card_eq {Y : Type} [Infinite Y] : card (StarFan Y) = card Y := by
  have : Infinite (StarFan Y) := infinite
  rw [card_eq_mk, card_eq_mk]
  have e : StarFan Y ≃ Option (ℕ × Y) := ⟨toOption, StarFan.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_prod, Cardinal.mk_nat,
    Cardinal.lift_uzero, Cardinal.lift_id, Cardinal.mul_eq_max le_rfl (Cardinal.aleph0_le_mk Y),
    max_eq_right (Cardinal.aleph0_le_mk Y), Cardinal.add_eq_max (Cardinal.aleph0_le_mk Y),
    max_eq_left (one_le_aleph0.trans (Cardinal.aleph0_le_mk Y))]

variable {Y : Type} [TopologicalSpace Y]

instance : TopologicalSpace (StarFan Y) where
  IsOpen U :=
    (∀ n : ℕ, IsOpen {y : Y | ofPair (n, y) ∈ U}) ∧
      (apex ∈ U → ∃ N : ℕ, ∀ n ≥ N, {y : Y | ofPair (n, y) ∉ U}.Finite)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦ ⟨0, fun _ _ ↦ by simp⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun n ↦ (hU.1 n).inter (hV.1 n), fun hmem ↦ ?_⟩
    obtain ⟨N₁, hN₁⟩ := hU.2 hmem.1
    obtain ⟨N₂, hN₂⟩ := hV.2 hmem.2
    refine ⟨max N₁ N₂, fun n hn ↦ ?_⟩
    have hsub : {y : Y | ofPair (n, y) ∉ U ∩ V} ⊆
        {y : Y | ofPair (n, y) ∉ U} ∪ {y : Y | ofPair (n, y) ∉ V} := by
      intro y hy
      rcases not_and_or.mp hy with h | h
      · exact Or.inl h
      · exact Or.inr h
    exact ((hN₁ n (le_of_max_le_left hn)).union (hN₂ n (le_of_max_le_right hn))).subset hsub
  isOpen_sUnion S hS := by
    refine ⟨fun n ↦ ?_, fun hmem ↦ ?_⟩
    · have heq : {y : Y | ofPair (n, y) ∈ ⋃₀ S} = ⋃ U ∈ S, {y : Y | ofPair (n, y) ∈ U} := by
        ext y; simp
      rw [heq]
      exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1 n
    · rcases mem_sUnion.mp hmem with ⟨U, hUS, hUapex⟩
      obtain ⟨N, hN⟩ := (hS U hUS).2 hUapex
      exact ⟨N, fun n hn ↦ (hN n hn).subset fun y hy hyU ↦ hy (mem_sUnion.mpr ⟨U, hUS, hyU⟩)⟩

theorem isOpen_iff {U : Set (StarFan Y)} :
    IsOpen U ↔ (∀ n : ℕ, IsOpen {y : Y | ofPair (n, y) ∈ U}) ∧
      (apex ∈ U → ∃ N : ℕ, ∀ n ≥ N, {y : Y | ofPair (n, y) ∉ U}.Finite) := Iff.rfl

theorem isOpen_slice (n : ℕ) {V : Set Y} (hV : IsOpen V) :
    IsOpen ((fun y ↦ ofPair (n, y)) '' V) := by
  rw [isOpen_iff]
  refine ⟨fun m ↦ ?_, fun h ↦ ?_⟩
  · by_cases hmn : m = n
    · subst hmn
      have heq : {y : Y | ofPair (m, y) ∈ (fun y ↦ ofPair (m, y)) '' V} = V := by
        ext y
        simp only [mem_ofPred_eq, mem_image]
        exact ⟨fun ⟨z, hzV, hEq⟩ ↦ by
          have hzy : z = y := congrArg Prod.snd (ofPair_injective hEq)
          exact hzy ▸ hzV,
          fun hyV ↦ ⟨y, hyV, rfl⟩⟩
      rwa [heq]
    · have heq : {y : Y | ofPair (m, y) ∈ (fun y ↦ ofPair (n, y)) '' V} = ∅ := by
        ext y
        simp only [mem_ofPred_eq, mem_image, mem_empty_iff_false, iff_false]
        rintro ⟨z, _, hEq⟩
        exact hmn (congrArg Prod.fst (ofPair_injective hEq)).symm
      rw [heq]; exact isOpen_empty
  · rcases h with ⟨y, _, hEq⟩
    exact absurd hEq.symm (apex_ne_ofPair _)

instance [T2Space Y] : T2Space (StarFan Y) where
  t2 p q hne := by
    rcases p with ⟨_ | ⟨n₁, y₁⟩⟩ <;> rcases q with ⟨_ | ⟨n₂, y₂⟩⟩
    · exact absurd rfl hne
    · refine ⟨{x | x = apex ∨ ∃ m ≥ n₂ + 1, ∃ y : Y, x = ofPair (m, y)},
        (fun y ↦ ofPair (n₂, y)) '' Set.univ, ?_, isOpen_slice n₂ isOpen_univ,
        Or.inl rfl, ⟨y₂, trivial, rfl⟩, ?_⟩
      · rw [isOpen_iff]
        refine ⟨fun m ↦ ?_, fun _ ↦ ⟨n₂ + 1, fun m hm ↦ ?_⟩⟩
        · by_cases hm : m ≥ n₂ + 1
          · have heq : {y : Y | ofPair (m, y) ∈
                {x | x = apex ∨ ∃ k ≥ n₂ + 1, ∃ z : Y, x = ofPair (k, z)}} = Set.univ := by
              ext y; simp only [mem_ofPred_eq, mem_univ, iff_true]; exact Or.inr ⟨m, hm, y, rfl⟩
            rw [heq]; exact isOpen_univ
          · have heq : {y : Y | ofPair (m, y) ∈
                {x | x = apex ∨ ∃ k ≥ n₂ + 1, ∃ z : Y, x = ofPair (k, z)}} = ∅ := by
              ext y; simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false]
              rintro (h | ⟨k, hk, z, hEq⟩)
              · exact apex_ne_ofPair _ h.symm
              · have : m = k := congrArg Prod.fst (ofPair_injective hEq); omega
            rw [heq]; exact isOpen_empty
        · have heq : {y : Y | ofPair (m, y) ∉
              {x | x = apex ∨ ∃ k ≥ n₂ + 1, ∃ z : Y, x = ofPair (k, z)}} = ∅ := by
            ext y; simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false]
            intro hnot; exact hnot (Or.inr ⟨m, hm, y, rfl⟩)
          rw [heq]; exact Set.finite_empty
      · rw [Set.disjoint_left]
        rintro _ (rfl | ⟨m, hm, y, rfl⟩) ⟨z, _, hEq⟩
        · exact apex_ne_ofPair _ hEq.symm
        · have : n₂ = m := congrArg Prod.fst (ofPair_injective hEq)
          omega
    · refine ⟨(fun y ↦ ofPair (n₁, y)) '' Set.univ,
        {x | x = apex ∨ ∃ m ≥ n₁ + 1, ∃ y : Y, x = ofPair (m, y)},
        isOpen_slice n₁ isOpen_univ, ?_, ⟨y₁, trivial, rfl⟩, Or.inl rfl, ?_⟩
      · rw [isOpen_iff]
        refine ⟨fun m ↦ ?_, fun _ ↦ ⟨n₁ + 1, fun m hm ↦ ?_⟩⟩
        · by_cases hm : m ≥ n₁ + 1
          · have heq : {y : Y | ofPair (m, y) ∈
                {x | x = apex ∨ ∃ k ≥ n₁ + 1, ∃ z : Y, x = ofPair (k, z)}} = Set.univ := by
              ext y; simp only [mem_ofPred_eq, mem_univ, iff_true]; exact Or.inr ⟨m, hm, y, rfl⟩
            rw [heq]; exact isOpen_univ
          · have heq : {y : Y | ofPair (m, y) ∈
                {x | x = apex ∨ ∃ k ≥ n₁ + 1, ∃ z : Y, x = ofPair (k, z)}} = ∅ := by
              ext y; simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false]
              rintro (h | ⟨k, hk, z, hEq⟩)
              · exact apex_ne_ofPair _ h.symm
              · have : m = k := congrArg Prod.fst (ofPair_injective hEq); omega
            rw [heq]; exact isOpen_empty
        · have heq : {y : Y | ofPair (m, y) ∉
              {x | x = apex ∨ ∃ k ≥ n₁ + 1, ∃ z : Y, x = ofPair (k, z)}} = ∅ := by
            ext y; simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false]
            intro hnot; exact hnot (Or.inr ⟨m, hm, y, rfl⟩)
          rw [heq]; exact Set.finite_empty
      · rw [Set.disjoint_left]
        rintro _ ⟨z, _, hEq⟩ (h | ⟨m, hm, y, hEq2⟩)
        · exact apex_ne_ofPair _ (hEq.trans h).symm
        · have : n₁ = m := congrArg Prod.fst (ofPair_injective (hEq.trans hEq2))
          omega
    · by_cases hn : n₁ = n₂
      · subst hn
        have hy : y₁ ≠ y₂ := fun h ↦ hne (by subst h; rfl)
        obtain ⟨U₁, U₂, hU₁, hU₂, hy₁, hy₂, hdisj⟩ := t2_separation hy
        refine ⟨(fun y ↦ ofPair (n₁, y)) '' U₁, (fun y ↦ ofPair (n₁, y)) '' U₂,
          isOpen_slice n₁ hU₁, isOpen_slice n₁ hU₂, ⟨y₁, hy₁, rfl⟩, ⟨y₂, hy₂, rfl⟩, ?_⟩
        rw [Set.disjoint_left]
        rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hEq⟩
        have hab : b = a := congrArg Prod.snd (ofPair_injective hEq)
        exact Set.disjoint_left.mp hdisj ha (hab ▸ hb)
      · refine ⟨(fun y ↦ ofPair (n₁, y)) '' Set.univ, (fun y ↦ ofPair (n₂, y)) '' Set.univ,
          isOpen_slice n₁ isOpen_univ, isOpen_slice n₂ isOpen_univ,
          ⟨y₁, trivial, rfl⟩, ⟨y₂, trivial, rfl⟩, ?_⟩
        rw [Set.disjoint_left]
        rintro _ ⟨a, _, rfl⟩ ⟨b, _, hEq⟩
        exact hn (congrArg Prod.fst (ofPair_injective hEq)).symm

/-- Homeomorphism from `ℕ × Y` (with discrete `ℕ`) onto the open dense subset `range ofPair`. -/
noncomputable def rangeOfPairHomeomorph :
    (ℕ × Y) ≃ₜ range (ofPair (Y := Y)) where
  toFun p := ⟨ofPair p, ⟨p, rfl⟩⟩
  invFun q := Classical.choose q.property
  left_inv p := ofPair_injective (Classical.choose_spec (⟨p, rfl⟩ : ofPair p ∈ range ofPair))
  right_inv q := Subtype.ext (Classical.choose_spec q.property)
  continuous_toFun := by
    rw [continuous_induced_rng, continuous_def]
    intro U hU
    rw [isOpen_prod_iff]
    intro n y hny
    refine ⟨{n}, {z : Y | ofPair (n, z) ∈ U}, isOpen_discrete {n},
      (isOpen_iff.mp hU).1 n, rfl, hny, ?_⟩
    rintro ⟨m, z⟩ ⟨hm, hz⟩
    have : m = n := mem_singleton_iff.mp hm
    subst this; exact hz
  continuous_invFun := by
    rw [continuous_def]
    intro W hW
    rw [isOpen_induced_iff]
    refine ⟨ofPair '' W, ?_, ?_⟩
    · rw [isOpen_iff]
      refine ⟨fun n ↦ ?_, fun h ↦ ?_⟩
      · have heq : {y : Y | ofPair (n, y) ∈ ofPair '' W} = {y : Y | (n, y) ∈ W} := by
          ext y; simp only [mem_ofPred_eq, mem_image]
          exact ⟨fun ⟨p, hpW, hEq⟩ ↦ (ofPair_injective hEq) ▸ hpW,
      fun hyW ↦ ⟨(n, y), hyW, rfl⟩⟩
        rw [heq]
        exact hW.preimage (continuous_const.prodMk continuous_id)
      · rcases h with ⟨p, _, hEq⟩; exact absurd hEq.symm (apex_ne_ofPair p)
    · ext ⟨x, hx⟩
      simp only [mem_preimage, mem_image]
      have hspec := Classical.choose_spec hx
      constructor
      · rintro ⟨p, hpW, hEq⟩
        have : Classical.choose hx = p := ofPair_injective (hspec.trans hEq.symm)
        rwa [this]
      · intro hW0; exact ⟨Classical.choose hx, hW0, hspec⟩

theorem dense_range_ofPair [Infinite Y] : Dense (range (ofPair (Y := Y))) := by
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hxU⟩
  rcases x with ⟨_ | ⟨n, y⟩⟩
  · obtain ⟨N, hN⟩ := (isOpen_iff.mp hU).2 hxU
    obtain ⟨y, _, hy⟩ := (Set.infinite_univ.sdiff (hN N le_rfl)).nonempty
    have hyU : ofPair (N, y) ∈ U := by simpa using hy
    exact ⟨ofPair (N, y), hyU, ⟨(N, y), rfl⟩⟩
  · exact ⟨ofPair (n, y), hxU, ⟨(n, y), rfl⟩⟩

theorem cellularity_eq [Infinite Y] : cellularity (StarFan Y) = cellularity Y := by
  rw [← cellularity_dense_subtype (dense_range_ofPair (Y := Y)),
    ← cellularity_homeomorph (rangeOfPairHomeomorph (Y := Y)),
    cellularity_prod_discrete_left ℕ Y, card_eq_mk, Cardinal.mk_nat,
    max_eq_right (aleph0_le_cellularity Y)]

theorem density_eq [Infinite Y] [T1Space Y] : density (StarFan Y) = density Y := by
  refine le_antisymm ?_ ?_
  · obtain ⟨D, hDdense, hDmk⟩ := exists_dense_mk_le_density Y
    have hDinf : D.Infinite := by
      by_contra hfin
      rw [Set.not_infinite] at hfin
      have hcl : IsClosed D := hfin.isClosed
      have huniv : D = Set.univ := by rw [← hcl.closure_eq, hDdense.closure_eq]
      exact Set.infinite_univ (huniv ▸ hfin)
    let E : Set (StarFan Y) := ofPair '' (Set.univ ×ˢ D)
    have hEdense : Dense E := by
      rw [dense_iff_inter_open]
      intro U hU ⟨x, hxU⟩
      rcases x with ⟨_ | ⟨n, y⟩⟩
      · obtain ⟨N, hN⟩ := (isOpen_iff.mp hU).2 hxU
        obtain ⟨d, hdD, hdnot⟩ := (hDinf.sdiff (hN N le_rfl)).nonempty
        have hdU : ofPair (N, d) ∈ U := by simpa using hdnot
        exact ⟨ofPair (N, d), hdU, ⟨(N, d), ⟨trivial, hdD⟩, rfl⟩⟩
      · have hopenY : IsOpen {z : Y | ofPair (n, z) ∈ U} := (isOpen_iff.mp hU).1 n
        obtain ⟨d, hdU, hdD⟩ := dense_iff_inter_open.mp hDdense _ hopenY ⟨y, hxU⟩
        exact ⟨ofPair (n, d), hdU, ⟨(n, d), ⟨trivial, hdD⟩, rfl⟩⟩
    have hEmk : #E ≤ density Y := by
      calc
        #E ≤ #(Set.univ ×ˢ D : Set (ℕ × Y)) := Cardinal.mk_image_le
        _ = #ℕ * #D := by
          rw [Cardinal.mk_congr (Equiv.Set.prod (Set.univ : Set ℕ) D), Cardinal.mk_prod,
            Cardinal.mk_univ, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ (ℵ₀ : Cardinal.{0}) * density Y := by
          rw [Cardinal.mk_nat]; exact mul_le_mul' le_rfl hDmk
        _ = density Y := (Cardinal.mul_eq_max le_rfl (aleph0_le_density Y)).trans
          (max_eq_right (aleph0_le_density Y))
    exact (density_le_of_dense hEdense).trans (max_le (aleph0_le_density Y) hEmk)
  · obtain ⟨S, hSdense, hSmk⟩ := exists_dense_mk_le_density (StarFan Y)
    let T : Set Y := {y : Y | ofPair (0, y) ∈ S}
    have hTdense : Dense T := by
      rw [dense_iff_inter_open]
      intro V hV ⟨y, hyV⟩
      obtain ⟨x, hxV, hxS⟩ := dense_iff_inter_open.mp hSdense _ (isOpen_slice 0 hV)
        ⟨ofPair (0, y), ⟨y, hyV, rfl⟩⟩
      rcases hxV with ⟨z, hzV, rfl⟩
      exact ⟨z, hzV, hxS⟩
    have hTmk : #T ≤ #S :=
      Cardinal.mk_le_of_injective
        (f := fun z : T ↦ (⟨ofPair (0, z.val), z.property⟩ : S)) fun _ _ h ↦
        Subtype.ext (congrArg Prod.snd (ofPair_injective (congrArg Subtype.val h)))
    exact (density_le_of_dense hTdense).trans
      (max_le (aleph0_le_density (StarFan Y)) (hTmk.trans hSmk))

theorem lindelofDegree_eq_aleph0 (hL : lindelofDegree Y = (ℵ₀ : Cardinal.{0})) :
    lindelofDegree (StarFan Y) = (ℵ₀ : Cardinal.{0}) := by
  refine le_antisymm ?_ (aleph0_le_lindelofDegree _)
  rw [lindelofDegree_le_iff le_rfl]
  intro 𝒰 hUopen hUcov
  have hcov : ∀ x : StarFan Y, ∃ u ∈ 𝒰, x ∈ u := fun x ↦ by
    have : x ∈ ⋃₀ 𝒰 := hUcov.symm ▸ mem_univ x
    exact mem_sUnion.mp this
  obtain ⟨u₀, hu₀, hapex⟩ := hcov apex
  obtain ⟨N, hN⟩ := (isOpen_iff.mp (hUopen u₀ hu₀)).2 hapex
  have hslice : ∀ n : Fin N, ∃ 𝒱 : Set (Set (StarFan Y)), 𝒱 ⊆ 𝒰 ∧ #𝒱 ≤ (ℵ₀ : Cardinal.{0}) ∧
      ∀ y : Y, ∃ u ∈ 𝒱, ofPair (n.val, y) ∈ u := by
    intro n
    let V : 𝒰 → Set Y := fun u ↦ {y : Y | ofPair (n.val, y) ∈ u.val}
    have hVopen : ∀ u : 𝒰, IsOpen (V u) := fun u ↦ (hUopen u.val u.property).1 n.val
    have hVcov : (⋃ u : 𝒰, V u) = Set.univ := by
      ext y; simp only [mem_iUnion, mem_univ, iff_true]
      obtain ⟨u, hu, hmem⟩ := hcov (ofPair (n.val, y))
      exact ⟨⟨u, hu⟩, hmem⟩
    obtain ⟨J, hJmk, hJcov⟩ :=
      exists_indexed_subcover_of_lindelofDegree_le (X := Y) hL.le hVopen hVcov
    refine ⟨Subtype.val '' J, fun _ ⟨u, _, hEq⟩ ↦ hEq ▸ u.property,
      Cardinal.mk_image_le.trans (by simpa using hJmk), fun y ↦ ?_⟩
    have hy : y ∈ ⋃ u ∈ J, V u := hJcov.symm ▸ mem_univ y
    rcases mem_iUnion₂.mp hy with ⟨u, huJ, hyu⟩
    exact ⟨u.val, ⟨u, huJ, rfl⟩, hyu⟩
  choose Vs hVssub hVsmk hVscov using hslice
  let M : Set (ℕ × Y) := {p | N ≤ p.1 ∧ ofPair p ∉ u₀}
  have hMct : #M ≤ (ℵ₀ : Cardinal.{0}) := by
    have hsub : M ⊆ ⋃ n : ℕ, (fun y ↦ (n + N, y)) '' {y : Y | ofPair (n + N, y) ∉ u₀} := by
      rintro ⟨n, y⟩ ⟨hn, hnot⟩
      refine mem_iUnion.mpr ⟨n - N, y, ?_, by simp [Nat.sub_add_cancel hn]⟩
      simpa [Nat.sub_add_cancel hn] using hnot
    calc
      #M ≤ #(⋃ n : ℕ, (fun y ↦ (n + N, y)) '' {y : Y | ofPair (n + N, y) ∉ u₀}) :=
        Cardinal.mk_le_mk_of_subset hsub
      _ ≤ Cardinal.sum (fun n : ℕ ↦
          #((fun y ↦ (n + N, y)) '' {y : Y | ofPair (n + N, y) ∉ u₀})) :=
        Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : ℕ ↦ (ℵ₀ : Cardinal.{0})) := by
        refine Cardinal.sum_le_sum _ _ fun n ↦ ?_
        have : Finite {y : Y | ofPair (n + N, y) ∉ u₀} :=
          (hN (n + N) (Nat.le_add_left N n)).to_subtype
        exact Cardinal.mk_image_le.trans (Cardinal.lt_aleph0_of_finite _).le
      _ = (ℵ₀ : Cardinal.{0}) := by
        rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat,
          Cardinal.mul_eq_max le_rfl le_rfl, max_self]
  have hMpick : ∀ p : M, ∃ u ∈ 𝒰, ofPair p.val ∈ u := fun p ↦ hcov (ofPair p.val)
  choose idxM hidxM_mem hidxM using hMpick
  let 𝒱 : Set (Set (StarFan Y)) := insert u₀ ((⋃ n : Fin N, Vs n) ∪ range idxM)
  refine ⟨𝒱, ?_, ?_, ?_⟩
  · refine Set.insert_subset hu₀ (Set.union_subset ?_ ?_)
    · exact Set.iUnion_subset hVssub
    · rintro _ ⟨p, rfl⟩; exact hidxM_mem p
  · have h1 : #(⋃ n : Fin N, Vs n) ≤ (ℵ₀ : Cardinal.{0}) := by
      calc
        #(⋃ n : Fin N, Vs n) ≤ Cardinal.sum (fun n : Fin N ↦ #(Vs n)) :=
          Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _ : Fin N ↦ (ℵ₀ : Cardinal.{0})) :=
          Cardinal.sum_le_sum _ _ hVsmk
        _ = (N : Cardinal.{0}) * (ℵ₀ : Cardinal.{0}) := by
          rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_fintype,
            Fintype.card_fin]
        _ ≤ (ℵ₀ : Cardinal.{0}) * (ℵ₀ : Cardinal.{0}) :=
          mul_le_mul' (Cardinal.natCast_lt_aleph0.le) le_rfl
        _ = (ℵ₀ : Cardinal.{0}) := by rw [Cardinal.mul_eq_max le_rfl le_rfl, max_self]
    have h2 : #(range idxM) ≤ (ℵ₀ : Cardinal.{0}) := Cardinal.mk_range_le.trans hMct
    have h3 : #(((⋃ n : Fin N, Vs n) ∪ range idxM : Set (Set (StarFan Y)))) ≤ (ℵ₀ : Cardinal.{0}) :=
      (Cardinal.mk_union_le _ _).trans
        ((add_le_add h1 h2).trans (by rw [Cardinal.add_eq_max le_rfl, max_self]))
    exact (Cardinal.mk_insert_le).trans
      ((add_le_add h3 le_rfl).trans (by
        rw [Cardinal.add_eq_max le_rfl, max_eq_left one_le_aleph0]))
  · ext x; simp only [mem_sUnion, mem_univ, iff_true]
    rcases x with ⟨_ | ⟨n, y⟩⟩
    · exact ⟨u₀, mem_insert _ _, hapex⟩
    · by_cases hn : n < N
      · obtain ⟨u, hu, hmem⟩ := hVscov ⟨n, hn⟩ y
        exact ⟨u, mem_insert_of_mem _ (Or.inl (mem_iUnion.mpr ⟨⟨n, hn⟩, hu⟩)), hmem⟩
      · by_cases h0 : ofPair (n, y) ∈ u₀
        · exact ⟨u₀, mem_insert _ _, h0⟩
        · have hp : (n, y) ∈ M := ⟨Nat.le_of_not_lt hn, h0⟩
          exact ⟨idxM ⟨(n, y), hp⟩,
            mem_insert_of_mem _ (Or.inr ⟨⟨(n, y), hp⟩, rfl⟩), hidxM ⟨(n, y), hp⟩⟩

theorem character_eq [Infinite Y] [T1Space Y]
    (hunc : (ℵ₀ : Cardinal.{0}) < #Y)
    (hchi : character Y ≤ card Y)
    (hpow : (card Y) ^ (ℵ₀ : Cardinal.{0}) = card Y) :
    character (StarFan Y) = card Y := by
  have hcardY : card Y = #Y := card_eq_mk Y
  refine le_antisymm ?_ ?_
  · rw [character_le_iff (aleph0_le_card Y)]
    intro x
    rcases x with ⟨_ | ⟨n, y⟩⟩
    · -- Basis at `apex`: indexed by `(N : ℕ, g : ℕ → Finset Y)`.
      let baseFn : ℕ × (ℕ → Finset Y) → Set (StarFan Y) := fun ⟨N, g⟩ ↦
        insert apex {p | ∃ m ≥ N, ∃ z : Y, z ∉ g m ∧ p = ofPair (m, z)}
      let ℬ : Set (Set (StarFan Y)) := range baseFn
      have hopen : ∀ W ∈ ℬ, IsOpen W ∧ apex ∈ W := by
        rintro _ ⟨⟨N, g⟩, rfl⟩
        refine ⟨?_, mem_insert _ _⟩
        rw [isOpen_iff]
        refine ⟨fun m ↦ ?_, fun _ ↦ ⟨N, fun m hm ↦ ?_⟩⟩
        · by_cases hm : m ≥ N
          · have heq : {z : Y | ofPair (m, z) ∈ baseFn (N, g)} = (g m : Set Y)ᶜ := by
              ext z
              simp only [baseFn, mem_ofPred_eq, mem_insert_iff, mem_compl_iff, Finset.mem_coe]
              constructor
              · rintro (h | ⟨k, _, w, hw, hEq⟩)
                · exact absurd h.symm (apex_ne_ofPair _)
                · have hpair := ofPair_injective hEq
                  have hmk : m = k := congrArg Prod.fst hpair
                  have hzw : z = w := congrArg Prod.snd hpair
                  subst hmk; subst hzw; exact hw
              · intro hz; exact Or.inr ⟨m, hm, z, hz, rfl⟩
            rw [heq]; exact (g m).finite_toSet.isClosed.isOpen_compl
          · have heq : {z : Y | ofPair (m, z) ∈ baseFn (N, g)} = ∅ := by
              ext z; simp only [baseFn, mem_ofPred_eq, mem_insert_iff, mem_empty_iff_false,
                iff_false]
              rintro (h | ⟨k, hk, w, _, hEq⟩)
              · exact apex_ne_ofPair _ h.symm
              · have : m = k := congrArg Prod.fst (ofPair_injective hEq)
                omega
            rw [heq]; exact isOpen_empty
        · refine (g m).finite_toSet.subset fun z hz ↦ ?_
          by_contra hnot
          exact hz (Or.inr ⟨m, hm, z, hnot, rfl⟩)
      have hbase : ∀ W : Set (StarFan Y), IsOpen W → apex ∈ W → ∃ B ∈ ℬ, B ⊆ W := by
        intro W hW hapex
        obtain ⟨N, hN⟩ := (isOpen_iff.mp hW).2 hapex
        classical
        let g : ℕ → Finset Y := fun m ↦
          if hm : m ≥ N then (hN m hm).toFinset else ∅
        refine ⟨baseFn (N, g), ⟨(N, g), rfl⟩, ?_⟩
        rintro p (rfl | ⟨m, hm, z, hz, rfl⟩)
        · exact hapex
        · by_contra hnot
          have hmem : z ∈ (hN m hm).toFinset := (Set.Finite.mem_toFinset _).mpr hnot
          exact hz (by simp [g, hm, hmem])
      have hcardB : #ℬ ≤ card Y := by
        have hfin : #(Finset Y) = #Y := Cardinal.mk_finset_of_infinite Y
        calc
          #ℬ ≤ #(ℕ × (ℕ → Finset Y)) := Cardinal.mk_range_le
          _ = #ℕ * (#(Finset Y)) ^ #ℕ := by
            simp [Cardinal.mk_prod, Cardinal.mk_pi, Cardinal.prod_const]
          _ = (ℵ₀ : Cardinal.{0}) * (card Y) ^ (ℵ₀ : Cardinal.{0}) := by
            rw [Cardinal.mk_nat, hfin, hcardY]
          _ = (ℵ₀ : Cardinal.{0}) * card Y := by rw [hpow]
          _ = card Y := (Cardinal.mul_eq_max le_rfl (aleph0_le_card Y)).trans
            (max_eq_right (aleph0_le_card Y))
      exact ⟨ℬ, hopen, hbase, hcardB⟩
    · -- At `ofPair (n, y)`, `localCharacter` equals `localCharacter y Y ≤ card Y`.
      obtain ⟨ℬ, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter (X := Y) y
      let ℬ' : Set (Set (StarFan Y)) := (fun V ↦ (fun z ↦ ofPair (n, z)) '' V) '' ℬ
      have hopen' : ∀ W ∈ ℬ', IsOpen W ∧ ofPair (n, y) ∈ W := by
        rintro _ ⟨V, hV, rfl⟩
        exact ⟨isOpen_slice n (hopen V hV).1, ⟨y, (hopen V hV).2, rfl⟩⟩
      have hbase' : ∀ W : Set (StarFan Y), IsOpen W → ofPair (n, y) ∈ W → ∃ B ∈ ℬ', B ⊆ W := by
        intro W hW hmem
        obtain ⟨V, hVℬ, hVW⟩ := hbase _ (isOpen_iff.mp hW |>.1 n) hmem
        refine ⟨(fun z ↦ ofPair (n, z)) '' V, ⟨V, hVℬ, rfl⟩, ?_⟩
        rintro _ ⟨z, hzV, rfl⟩
        exact hVW hzV
      refine ⟨ℬ', hopen', hbase', ?_⟩
      calc
        #ℬ' ≤ #ℬ := Cardinal.mk_image_le
        _ = localCharacter Y y := hcard
        _ ≤ character Y := localCharacter_le_character y
        _ ≤ card Y := hchi
  · -- Diagonalization lower bound: `#Y ≤ localCharacter apex (StarFan Y)`.
    rw [hcardY]
    obtain ⟨ℬ, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter (X := StarFan Y) apex
    by_contra hlt
    have hBlt : #ℬ < #Y := by
      have : localCharacter (StarFan Y) apex < #Y :=
        lt_of_le_of_lt (localCharacter_le_character apex) (not_le.mp hlt)
      rwa [← hcard] at this
    choose N hN using fun b : ℬ ↦
      (isOpen_iff.mp (hopen b.val b.property).1).2 (hopen b.val b.property).2
    have hex_f : ∀ n : ℕ, ∃ y : Y, ∀ b : ℬ, N b ≤ n → ofPair (n, y) ∈ b.val := by
      intro n
      let F : ℬ → Set Y := fun b ↦ if N b ≤ n then {y : Y | ofPair (n, y) ∉ b.val} else ∅
      let S : Set Y := ⋃ b : ℬ, F b
      have hSlt : #S < #Y := by
        have hle : #S ≤ #ℬ * (ℵ₀ : Cardinal.{0}) := by
          calc
            #S ≤ Cardinal.sum (fun b : ℬ ↦ #(F b)) := Cardinal.mk_iUnion_le_sum_mk
            _ ≤ Cardinal.sum (fun _ : ℬ ↦ (ℵ₀ : Cardinal.{0})) := by
              refine Cardinal.sum_le_sum _ _ fun b ↦ ?_
              dsimp only [F]
              split_ifs with h
              · have : Finite {y : Y | ofPair (n, y) ∉ b.val} := (hN b n h).to_subtype
                exact (Cardinal.lt_aleph0_of_finite _).le
              · simp
            _ = #ℬ * (ℵ₀ : Cardinal.{0}) := by
              rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
        by_cases hBinf : (ℵ₀ : Cardinal.{0}) ≤ #ℬ
        · calc
            #S ≤ #ℬ * (ℵ₀ : Cardinal.{0}) := hle
            _ = #ℬ := (Cardinal.mul_eq_max hBinf le_rfl).trans (max_eq_left hBinf)
            _ < #Y := hBlt
        · calc
            #S ≤ #ℬ * (ℵ₀ : Cardinal.{0}) := hle
            _ ≤ (ℵ₀ : Cardinal.{0}) * (ℵ₀ : Cardinal.{0}) :=
              mul_le_mul' (not_le.mp hBinf).le le_rfl
            _ = (ℵ₀ : Cardinal.{0}) := by rw [Cardinal.mul_eq_max le_rfl le_rfl, max_self]
            _ < #Y := hunc
      have hne : (Sᶜ : Set Y).Nonempty := by
        by_contra hemp
        rw [Set.not_nonempty_iff_eq_empty, Set.compl_empty_iff] at hemp
        exact absurd (hemp ▸ hSlt) (by simp)
      obtain ⟨y, hy⟩ := hne
      refine ⟨y, fun b hbn ↦ ?_⟩
      by_contra hnot
      exact hy (mem_iUnion.mpr ⟨b, by simp [F, hbn, hnot]⟩)
    choose f hf using hex_f
    let W : Set (StarFan Y) := insert apex {p | ∃ n : ℕ, ∃ y : Y, y ≠ f n ∧ p = ofPair (n, y)}
    have hWopen : IsOpen W := by
      rw [isOpen_iff]
      refine ⟨fun n ↦ ?_, fun _ ↦ ⟨0, fun n _ ↦ ?_⟩⟩
      · have heq : {y : Y | ofPair (n, y) ∈ W} = ({f n} : Set Y)ᶜ := by
          ext y
          simp only [W, mem_ofPred_eq, mem_insert_iff, mem_compl_iff, mem_singleton_iff]
          constructor
          · rintro (h | ⟨m, z, hz, hEq⟩)
            · exact absurd h.symm (apex_ne_ofPair _)
            · have hpair := ofPair_injective hEq
              have hnm : n = m := congrArg Prod.fst hpair
              have hyz : y = z := congrArg Prod.snd hpair
              subst hnm; subst hyz; exact hz
          · intro hy; exact Or.inr ⟨n, y, hy, rfl⟩
        rw [heq]; exact isClosed_singleton.isOpen_compl
      · refine (Set.finite_singleton (f n)).subset fun y hy ↦ ?_
        by_contra hne
        exact hy (Or.inr ⟨n, y, hne, rfl⟩)
    obtain ⟨b, hbℬ, hbW⟩ := hbase W hWopen (mem_insert _ _)
    have hmem : ofPair (N ⟨b, hbℬ⟩, f (N ⟨b, hbℬ⟩)) ∈ b := hf (N ⟨b, hbℬ⟩) ⟨b, hbℬ⟩ le_rfl
    rcases hbW hmem with h | ⟨m, z, hz, hEq⟩
    · exact apex_ne_ofPair _ h.symm
    · have hpair := ofPair_injective hEq
      have hm : N ⟨b, hbℬ⟩ = m := congrArg Prod.fst hpair
      have hz' : f (N ⟨b, hbℬ⟩) = z := congrArg Prod.snd hpair
      exact hz (hm ▸ hz'.symm)

theorem weight_eq [Infinite Y] [T1Space Y]
    (hunc : (ℵ₀ : Cardinal.{0}) < #Y)
    (hchi : character Y ≤ card Y)
    (hpow : (card Y) ^ (ℵ₀ : Cardinal.{0}) = card Y) :
    weight (StarFan Y) = card Y := by
  refine le_antisymm ?_ ?_
  · calc
      weight (StarFan Y) ≤ max (card (StarFan Y)) (character (StarFan Y)) :=
        weight_le_max_card_character _
      _ = card Y := by rw [card_eq, character_eq hunc hchi hpow, max_self]
  · exact (character_eq hunc hchi hpow).ge.trans (character_le_weight _)

end StarFan

/-- `StarFan (SigmaZero κ × CantorCube μ)` for `ℵ₀ ≤ κ ≤ μ ≤ 2 ^ κ` has exact Classic Six vector
`![ℵ₀, κ, 2 ^ μ, ℵ₀, 2 ^ μ, 2 ^ μ]`. -/
theorem classicSixVec_starFan_sigmaZero_prod_cantor {κ μ : Cardinal.{0}}
    (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) (hκμ : κ ≤ μ) (hμ : μ ≤ (2 : Cardinal.{0}) ^ κ) :
    classicSixVec (StarFan (SigmaZero κ × CantorCube μ)) =
      ![(ℵ₀ : Cardinal.{0}), κ, (2 : Cardinal.{0}) ^ μ, (ℵ₀ : Cardinal.{0}),
        (2 : Cardinal.{0}) ^ μ, (2 : Cardinal.{0}) ^ μ] := by
  have hμ0 : (ℵ₀ : Cardinal.{0}) ≤ μ := hκ.trans hκμ
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
  have : Infinite (CantorCube μ) := CantorCube.infinite hμ0
  have hSC := classicSixVec_sigmaZero_prod_cantor hκ hκμ hμ
  have hc : cellularity (SigmaZero κ × CantorCube μ) = (ℵ₀ : Cardinal.{0}) := congrFun hSC 0
  have hd : density (SigmaZero κ × CantorCube μ) = κ := congrFun hSC 1
  have hL : lindelofDegree (SigmaZero κ × CantorCube μ) = (ℵ₀ : Cardinal.{0}) := congrFun hSC 3
  have hχ : character (SigmaZero κ × CantorCube μ) = μ := congrFun hSC 4
  have hcard : card (SigmaZero κ × CantorCube μ) = (2 : Cardinal.{0}) ^ μ := congrFun hSC 5
  have hunc : (ℵ₀ : Cardinal.{0}) < #(SigmaZero κ × CantorCube μ) := by
    rw [← card_eq_mk, hcard]
    exact lt_of_le_of_lt hμ0 (Cardinal.cantor μ)
  have hchi_le : character (SigmaZero κ × CantorCube μ) ≤ card (SigmaZero κ × CantorCube μ) := by
    rw [hχ, hcard]; exact (Cardinal.cantor μ).le
  have hpow : (card (SigmaZero κ × CantorCube μ)) ^ (ℵ₀ : Cardinal.{0}) =
      card (SigmaZero κ × CantorCube μ) := by
    rw [hcard, ← Cardinal.power_mul, Cardinal.mul_eq_max hμ0 le_rfl, max_eq_left hμ0]
  ext i; fin_cases i <;>
    simp [classicSixVec, StarFan.cellularity_eq, StarFan.density_eq,
      StarFan.weight_eq hunc hchi_le hpow, StarFan.lindelofDegree_eq_aleph0 hL,
      StarFan.character_eq hunc hchi_le hpow, StarFan.card_eq, hc, hd, hcard]

/-! ### Family 16: Katětov-on-Dense Refinement (`KatetovDenseSig κ`) -/

/-- Pick a dense subset `D ⊆ SigmaZero κ × CantorCube (2 ^ κ)` of cardinality `≤ κ`. -/
noncomputable def sigCantDenseSet (κ : Cardinal.{0}) :
    Set (SigmaZero κ × CantorCube ((2 : Cardinal.{0}) ^ κ)) :=
  Classical.choose (exists_dense_mk_le_density (SigmaZero κ × CantorCube ((2 : Cardinal.{0}) ^ κ)))

theorem sigCantDenseSet_dense (κ : Cardinal.{0}) : Dense (sigCantDenseSet κ) :=
  (Classical.choose_spec
    (exists_dense_mk_le_density (SigmaZero κ × CantorCube ((2 : Cardinal.{0}) ^ κ)))).1

theorem sigCantDenseSet_mk_le {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    #(sigCantDenseSet κ) ≤ κ := by
  have h := (Classical.choose_spec
    (exists_dense_mk_le_density (SigmaZero κ × CantorCube ((2 : Cardinal.{0}) ^ κ)))).2
  have hd : density (SigmaZero κ × CantorCube ((2 : Cardinal.{0}) ^ κ)) = κ :=
    congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 1
  exact h.trans hd.le

/-- `KatetovDenseSig κ` refines `Y = SigmaZero κ × CantorCube (2 ^ κ)` by keeping `D` open with
its subspace topology and dispersing `Y \ D` into a closed discrete set with neighbourhoods
`{y} ∪ (V ∩ D)`. It realizes `(ℵ₀, κ, 2 ^ (2 ^ κ), 2 ^ (2 ^ κ), 2 ^ κ, 2 ^ (2 ^ κ))`. -/
structure KatetovDenseSig (κ : Cardinal.{0}) : Type where
  /-- The underlying point in `SigmaZero κ × CantorCube (2 ^ κ)`. -/
  toProd : SigmaZero κ × CantorCube ((2 : Cardinal.{0}) ^ κ)

namespace KatetovDenseSig

/-- Underlying base product `SigmaZero κ × CantorCube (2 ^ κ)` of `KatetovDenseSig κ`. -/
abbrev Base (κ : Cardinal.{0}) := SigmaZero κ × CantorCube ((2 : Cardinal.{0}) ^ κ)

theorem toProd_injective {κ : Cardinal.{0}} : Injective (toProd (κ := κ)) := by
  rintro ⟨a⟩ ⟨b⟩ h; cases h; rfl

theorem infinite {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    Infinite (KatetovDenseSig κ) := by
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
  have : Infinite (CantorCube ((2 : Cardinal.{0}) ^ κ)) :=
    CantorCube.infinite (hκ.trans (Cardinal.cantor κ).le)
  exact Infinite.of_injective KatetovDenseSig.mk fun _ _ h ↦ congrArg toProd h

instance (κ : Cardinal.{0}) : TopologicalSpace (KatetovDenseSig κ) where
  IsOpen U :=
    IsOpen (((Subtype.val : sigCantDenseSet κ → Base κ)) ⁻¹' (KatetovDenseSig.mk ⁻¹' U)) ∧
      ∀ y ∈ KatetovDenseSig.mk ⁻¹' U, y ∉ sigCantDenseSet κ →
        ∃ V : Set (Base κ), IsOpen V ∧ y ∈ V ∧ V ∩ sigCantDenseSet κ ⊆ KatetovDenseSig.mk ⁻¹' U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ ⟨Set.univ, isOpen_univ, trivial, subset_univ _⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨h₁.1.inter h₂.1, fun y hy hyD ↦ ?_⟩
    obtain ⟨V₁, hV₁, hy₁, hsub₁⟩ := h₁.2 y hy.1 hyD
    obtain ⟨V₂, hV₂, hy₂, hsub₂⟩ := h₂.2 y hy.2 hyD
    exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hy₁, hy₂⟩, fun z hz ↦
      ⟨hsub₁ ⟨hz.1.1, hz.2⟩, hsub₂ ⟨hz.1.2, hz.2⟩⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun y hy hyD ↦ ?_⟩
    · have heq : (Subtype.val : sigCantDenseSet κ → Base κ) ⁻¹' (KatetovDenseSig.mk ⁻¹' ⋃₀ S) =
          ⋃ U ∈ S, (Subtype.val : sigCantDenseSet κ → Base κ) ⁻¹' (KatetovDenseSig.mk ⁻¹' U) := by
        ext x; simp
      rw [heq]
      exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1
    · rcases mem_sUnion.mp hy with ⟨U, hUS, hyU⟩
      obtain ⟨V, hV, hyV, hsub⟩ := (hS U hUS).2 y hyU hyD
      exact ⟨V, hV, hyV, hsub.trans (preimage_mono (subset_sUnion_of_mem hUS))⟩

theorem isOpen_iff {κ : Cardinal.{0}} {U : Set (KatetovDenseSig κ)} :
    IsOpen U ↔
      IsOpen (((Subtype.val : sigCantDenseSet κ → Base κ)) ⁻¹' (KatetovDenseSig.mk ⁻¹' U)) ∧
      ∀ y ∈ KatetovDenseSig.mk ⁻¹' U, y ∉ sigCantDenseSet κ →
        ∃ V : Set (Base κ), IsOpen V ∧ y ∈ V ∧ V ∩ sigCantDenseSet κ ⊆ KatetovDenseSig.mk ⁻¹' U :=
  Iff.rfl

theorem continuous_toProd (κ : Cardinal.{0}) :
    Continuous (toProd (κ := κ)) := by
  rw [continuous_def]
  intro V hV
  rw [isOpen_iff]
  exact ⟨hV.preimage continuous_subtypeVal, fun y hy _ ↦ ⟨V, hV, hy, inter_subset_left⟩⟩

instance (κ : Cardinal.{0}) : T2Space (KatetovDenseSig κ) where
  t2 a b hne := by
    have hne' : a.toProd ≠ b.toProd := fun h ↦ hne (toProd_injective h)
    obtain ⟨U, V, hU, hV, ha, hb, hdisj⟩ := t2_separation hne'
    exact ⟨toProd ⁻¹' U, toProd ⁻¹' V, hU.preimage (continuous_toProd κ),
      hV.preimage (continuous_toProd κ), ha, hb, hdisj.preimage toProd⟩

theorem card_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    card (KatetovDenseSig κ) = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) := by
  have e : KatetovDenseSig κ ≃ Base κ := ⟨toProd, KatetovDenseSig.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [card_congr e]
  exact congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 5

/-- Homeomorphism from `sigCantDenseSet κ` (subspace of `Base κ`) onto `mk '' sigCantDenseSet κ`. -/
noncomputable def denseHomeomorph (κ : Cardinal.{0}) :
    sigCantDenseSet κ ≃ₜ (KatetovDenseSig.mk '' sigCantDenseSet κ) where
  toFun d := ⟨⟨d.val⟩, ⟨d.val, d.property, rfl⟩⟩
  invFun q := ⟨q.val.toProd, by
    rcases q.property with ⟨y, hy, hEq⟩; exact (congrArg toProd hEq) ▸ hy⟩
  left_inv _ := rfl
  right_inv _ := by rcases ‹_› with ⟨⟨_⟩, _⟩; rfl
  continuous_toFun := by
    rw [continuous_induced_rng, continuous_def]
    intro U hU
    exact (isOpen_iff.mp hU).1
  continuous_invFun := by
    rw [continuous_induced_rng, continuous_def]
    intro V hV
    rw [isOpen_induced_iff]
    refine ⟨KatetovDenseSig.mk '' (V ∩ sigCantDenseSet κ), ?_, ?_⟩
    · rw [isOpen_iff]
      refine ⟨?_, fun y hy hyD ↦ ?_⟩
      · have heq : (Subtype.val : sigCantDenseSet κ → Base κ) ⁻¹'
            (KatetovDenseSig.mk ⁻¹' (KatetovDenseSig.mk '' (V ∩ sigCantDenseSet κ))) =
            Subtype.val ⁻¹' V := by
          ext ⟨x, hx⟩
          simp only [mem_preimage, mem_image, mem_inter_iff]
          exact ⟨fun ⟨z, ⟨hzV, _⟩, hEq⟩ ↦ by
            have hzx : z = x := congrArg toProd hEq; exact hzx ▸ hzV,
            fun hxV ↦ ⟨x, ⟨hxV, hx⟩, rfl⟩⟩
        rw [heq]; exact hV.preimage continuous_subtypeVal
      · rcases hy with ⟨z, ⟨_, hzD⟩, hEq⟩
        have hzy : z = y := congrArg toProd hEq; exact absurd (hzy ▸ hzD) hyD
    · ext ⟨x, hx⟩
      rcases hx with ⟨z, hzD, rfl⟩
      simp only [mem_preimage, mem_image, mem_inter_iff]
      exact ⟨fun ⟨w, ⟨hwV, _⟩, hEq2⟩ ↦ by
        have hwz : w = z := congrArg toProd hEq2; exact hwz ▸ hwV,
        fun hyV ↦ ⟨z, ⟨hyV, hzD⟩, rfl⟩⟩

theorem dense_mk_denseSet (κ : Cardinal.{0}) :
    Dense (KatetovDenseSig.mk '' sigCantDenseSet κ) := by
  rw [dense_iff_inter_open]
  intro U hU ⟨⟨y⟩, hyU⟩
  by_cases hyD : y ∈ sigCantDenseSet κ
  · exact ⟨⟨y⟩, hyU, ⟨y, hyD, rfl⟩⟩
  · obtain ⟨V, hV, hyV, hsub⟩ := (isOpen_iff.mp hU).2 y hyU hyD
    obtain ⟨z, hzV, hzD⟩ := dense_iff_inter_open.mp (sigCantDenseSet_dense κ) V hV ⟨y, hyV⟩
    exact ⟨⟨z⟩, hsub ⟨hzV, hzD⟩, ⟨z, hzD, rfl⟩⟩

theorem cellularity_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    cellularity (KatetovDenseSig κ) = (ℵ₀ : Cardinal.{0}) := by
  rw [← cellularity_dense_subtype (dense_mk_denseSet κ),
    ← cellularity_homeomorph (denseHomeomorph κ),
    cellularity_dense_subtype (sigCantDenseSet_dense κ)]
  exact congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 0

theorem density_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    density (KatetovDenseSig κ) = κ := by
  refine le_antisymm ?_ ?_
  · have hmk : #(KatetovDenseSig.mk '' sigCantDenseSet κ) ≤ κ :=
      Cardinal.mk_image_le.trans (sigCantDenseSet_mk_le hκ)
    exact (density_le_of_dense (dense_mk_denseSet κ)).trans (max_le hκ hmk)
  · have hsurj : Surjective (toProd (κ := κ)) := fun y ↦ ⟨⟨y⟩, rfl⟩
    have hd : density (Base κ) = κ :=
      congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 1
    exact hd.ge.trans (density_le_of_continuous_surjective (continuous_toProd κ) hsurj)

theorem lindelofDegree_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    lindelofDegree (KatetovDenseSig κ) = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) := by
  refine le_antisymm ((lindelofDegree_le_card _).trans (card_eq hκ).le) ?_
  let E : Set (KatetovDenseSig κ) := KatetovDenseSig.mk '' (sigCantDenseSet κ)ᶜ
  -- Open cover: `D` plus `{mk y} ∪ D` for each `y ∉ D`.
  let U : Option ((sigCantDenseSet κ)ᶜ : Set (Base κ)) → Set (KatetovDenseSig κ)
    | none => KatetovDenseSig.mk '' sigCantDenseSet κ
    | some y => insert ⟨y.val⟩ (KatetovDenseSig.mk '' sigCantDenseSet κ)
  have hUopen : ∀ i, IsOpen (U i) := by
    rintro (_ | ⟨y, hyD⟩)
    · rw [isOpen_iff]
      refine ⟨by
        have heq : (Subtype.val : sigCantDenseSet κ → Base κ) ⁻¹'
            (KatetovDenseSig.mk ⁻¹' U none) = Set.univ := by ext ⟨z, hz⟩; simp [U, hz]
        rw [heq]; exact isOpen_univ, fun z hz hzD ↦ ?_⟩
      rcases hz with ⟨w, hwD, hEq⟩
      have hwz : w = z := congrArg toProd hEq
      exact absurd (hwz ▸ hwD) hzD
    · rw [isOpen_iff]
      refine ⟨by
        have heq : (Subtype.val : sigCantDenseSet κ → Base κ) ⁻¹'
            (KatetovDenseSig.mk ⁻¹' U (some ⟨y, hyD⟩)) = Set.univ := by ext ⟨z, hz⟩; simp [U, hz]
        rw [heq]; exact isOpen_univ, fun z hz hzD ↦ ?_⟩
      exact ⟨Set.univ, isOpen_univ, trivial, fun w hw ↦ Or.inr ⟨w, hw.2, rfl⟩⟩
  have hUcov : (⋃ i, U i) = Set.univ := by
    ext ⟨y⟩; simp only [mem_iUnion, mem_univ, iff_true]
    by_cases hyD : y ∈ sigCantDenseSet κ
    · exact ⟨none, ⟨y, hyD, rfl⟩⟩
    · exact ⟨some ⟨y, hyD⟩, mem_insert _ _⟩
  obtain ⟨J, hJmk, hJcov⟩ :=
    exists_indexed_subcover_of_lindelofDegree_le le_rfl hUopen hUcov
  have hinj : ∀ y : ((sigCantDenseSet κ)ᶜ : Set (Base κ)), some y ∈ J := by
    intro y
    have hy : (⟨y.val⟩ : KatetovDenseSig κ) ∈ ⋃ j ∈ J, U j := hJcov.symm ▸ mem_univ _
    obtain ⟨j, hjJ, hjmem⟩ := mem_iUnion₂.mp hy
    rcases j with _ | z
    · rcases hjmem with ⟨w, hwD, hEq⟩
      have hw : w = y.val := congrArg toProd hEq
      exact absurd (hw ▸ hwD) y.property
    · rcases hjmem with hEq | ⟨w, hwD, hEq⟩
      · have : y = z := Subtype.ext (congrArg toProd hEq)
        rwa [this]
      · have hw : w = y.val := congrArg toProd hEq
        exact absurd (hw ▸ hwD) y.property
  have hEle : #((sigCantDenseSet κ)ᶜ : Set (Base κ)) ≤ #J :=
    Cardinal.mk_le_of_injective
      (f := fun y : ((sigCantDenseSet κ)ᶜ : Set (Base κ)) ↦ (⟨some y, hinj y⟩ : J))
      fun _ _ h ↦ Option.some_injective _ (congrArg Subtype.val h)
  have hEeq : #((sigCantDenseSet κ)ᶜ : Set (Base κ)) =
      (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) := by
    have hBase : #(Base κ) = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) := by
      have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
      have : Infinite (CantorCube ((2 : Cardinal.{0}) ^ κ)) :=
        CantorCube.infinite (hκ.trans (Cardinal.cantor κ).le)
      rw [← card_eq_mk]
      exact congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 5
    have hDlt : #(sigCantDenseSet κ) < #(Base κ) := by
      rw [hBase]
      exact lt_of_le_of_lt (sigCantDenseSet_mk_le hκ)
        ((Cardinal.cantor κ).trans (Cardinal.cantor _))
    have hadd : #(sigCantDenseSet κ) + #((sigCantDenseSet κ)ᶜ : Set (Base κ)) = #(Base κ) := by
      rw [← Cardinal.mk_union_of_disjoint disjoint_compl_right, union_compl_self, Cardinal.mk_univ]
    by_contra hne
    have hle : #((sigCantDenseSet κ)ᶜ : Set (Base κ)) ≤ #(Base κ) := Cardinal.mk_subtype_le _
    have hlt : #((sigCantDenseSet κ)ᶜ : Set (Base κ)) < #(Base κ) :=
      lt_of_le_of_ne hle (by rwa [hBase])
    have hmax : max #(sigCantDenseSet κ) #((sigCantDenseSet κ)ᶜ : Set (Base κ)) < #(Base κ) :=
      max_lt hDlt hlt
    have hinfBase : (ℵ₀ : Cardinal.{0}) ≤ #(Base κ) := by
      rw [hBase]; exact hκ.trans ((Cardinal.cantor κ).le.trans (Cardinal.cantor _).le)
    by_cases hfin : max #(sigCantDenseSet κ) #((sigCantDenseSet κ)ᶜ : Set (Base κ)) <
        (ℵ₀ : Cardinal.{0})
    · have : #(sigCantDenseSet κ) + #((sigCantDenseSet κ)ᶜ : Set (Base κ)) < (ℵ₀ : Cardinal.{0}) :=
        Cardinal.add_lt_aleph0 (lt_of_le_of_lt (le_max_left _ _) hfin)
          (lt_of_le_of_lt (le_max_right _ _) hfin)
      exact not_lt.mpr hinfBase (hadd ▸ this)
    · have hge := not_lt.mp hfin
      have : #(sigCantDenseSet κ) + #((sigCantDenseSet κ)ᶜ : Set (Base κ)) ≤
          max #(sigCantDenseSet κ) #((sigCantDenseSet κ)ᶜ : Set (Base κ)) := by
        calc
          #(sigCantDenseSet κ) + #((sigCantDenseSet κ)ᶜ : Set (Base κ))
              ≤ max #(sigCantDenseSet κ) #((sigCantDenseSet κ)ᶜ : Set (Base κ)) +
                max #(sigCantDenseSet κ) #((sigCantDenseSet κ)ᶜ : Set (Base κ)) :=
            add_le_add (le_max_left _ _) (le_max_right _ _)
          _ = max #(sigCantDenseSet κ) #((sigCantDenseSet κ)ᶜ : Set (Base κ)) := by
            rw [Cardinal.add_eq_max hge, max_self]
      exact not_lt.mpr (hadd ▸ this) hmax
  exact (hEeq ▸ hEle).trans (by simpa using hJmk)

theorem character_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    character (KatetovDenseSig κ) = (2 : Cardinal.{0}) ^ κ := by
  have h2κ : (ℵ₀ : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ κ := hκ.trans (Cardinal.cantor κ).le
  have hχBase : character (Base κ) = (2 : Cardinal.{0}) ^ κ :=
    congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 4
  refine le_antisymm ?_ ?_
  · rw [character_le_iff h2κ]
    rintro ⟨y⟩
    obtain ⟨ℬ, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter (X := Base κ) y
    have hℬle : #ℬ ≤ (2 : Cardinal.{0}) ^ κ :=
      hcard.symm ▸ (localCharacter_le_character y).trans hχBase.le
    by_cases hyD : y ∈ sigCantDenseSet κ
    · let ℬ' : Set (Set (KatetovDenseSig κ)) :=
        (fun V ↦ KatetovDenseSig.mk '' (V ∩ sigCantDenseSet κ)) '' ℬ
      have hopen' : ∀ W ∈ ℬ', IsOpen W ∧ (⟨y⟩ : KatetovDenseSig κ) ∈ W := by
        rintro _ ⟨V, hV, rfl⟩
        refine ⟨?_, ⟨y, ⟨(hopen V hV).2, hyD⟩, rfl⟩⟩
        rw [isOpen_iff]
        refine ⟨?_, fun z hz hzD ↦ ?_⟩
        · have heq : (Subtype.val : sigCantDenseSet κ → Base κ) ⁻¹'
              (KatetovDenseSig.mk ⁻¹' (KatetovDenseSig.mk '' (V ∩ sigCantDenseSet κ))) =
              Subtype.val ⁻¹' V := by
            ext ⟨w, hw⟩; simp only [mem_preimage, mem_image, mem_inter_iff]
            exact ⟨fun ⟨u, ⟨huV, _⟩, hEq⟩ ↦ by
          have huw : u = w := congrArg toProd hEq; exact huw ▸ huV,
              fun hwV ↦ ⟨w, ⟨hwV, hw⟩, rfl⟩⟩
          rw [heq]; exact (hopen V hV).1.preimage continuous_subtypeVal
        · rcases hz with ⟨w, ⟨_, hwD⟩, hEq⟩
          have hwz : w = z := congrArg toProd hEq; exact absurd (hwz ▸ hwD) hzD
      have hbase' : ∀ W : Set (KatetovDenseSig κ), IsOpen W → (⟨y⟩ : KatetovDenseSig κ) ∈ W →
          ∃ B ∈ ℬ', B ⊆ W := by
        intro W hW hyW
        obtain ⟨U, hUopen, hUeq⟩ := isOpen_induced_iff.mp (isOpen_iff.mp hW).1
        have hyU : y ∈ U := by
          have : (⟨y, hyD⟩ : sigCantDenseSet κ) ∈ Subtype.val ⁻¹' U := hUeq.symm ▸ hyW
          exact this
        obtain ⟨V, hVℬ, hVU⟩ := hbase U hUopen hyU
        refine ⟨KatetovDenseSig.mk '' (V ∩ sigCantDenseSet κ), ⟨V, hVℬ, rfl⟩, ?_⟩
        rintro _ ⟨w, ⟨hwV, hwD⟩, rfl⟩
        have hwU : (⟨w, hwD⟩ : sigCantDenseSet κ) ∈ Subtype.val ⁻¹' U := hVU hwV
        rw [hUeq] at hwU; exact hwU
      exact ⟨ℬ', hopen', hbase', Cardinal.mk_image_le.trans hℬle⟩
    · let ℬ' : Set (Set (KatetovDenseSig κ)) :=
        (fun V ↦ insert ⟨y⟩ (KatetovDenseSig.mk '' (V ∩ sigCantDenseSet κ))) '' ℬ
      have hopen' : ∀ W ∈ ℬ', IsOpen W ∧ (⟨y⟩ : KatetovDenseSig κ) ∈ W := by
        rintro _ ⟨V, hV, rfl⟩
        refine ⟨?_, mem_insert _ _⟩
        rw [isOpen_iff]
        refine ⟨?_, fun z hz hzD ↦ ?_⟩
        · have heq : (Subtype.val : sigCantDenseSet κ → Base κ) ⁻¹'
              (KatetovDenseSig.mk ⁻¹' insert ⟨y⟩ (KatetovDenseSig.mk '' (V ∩ sigCantDenseSet κ))) =
              Subtype.val ⁻¹' V := by
            ext ⟨w, hw⟩; simp only [mem_preimage, mem_insert_iff, mem_image, mem_inter_iff]
            constructor
            · rintro (hEq | ⟨u, ⟨huV, _⟩, hEq⟩)
              · have hwy : w = y := congrArg toProd hEq; exact absurd (hwy ▸ hw) hyD
              · have huw : u = w := congrArg toProd hEq; exact huw ▸ huV
            · intro hwV; exact Or.inr ⟨w, ⟨hwV, hw⟩, rfl⟩
          rw [heq]; exact (hopen V hV).1.preimage continuous_subtypeVal
        · rcases hz with hEq | ⟨u, ⟨_, huD⟩, hEq⟩
          · have hzy : z = y := congrArg toProd hEq
            subst hzy
            exact ⟨V, (hopen V hV).1, (hopen V hV).2, fun w hw ↦ Or.inr ⟨w, hw, rfl⟩⟩
          · have huz : u = z := congrArg toProd hEq; exact absurd (huz ▸ huD) hzD
      have hbase' : ∀ W : Set (KatetovDenseSig κ), IsOpen W → (⟨y⟩ : KatetovDenseSig κ) ∈ W →
          ∃ B ∈ ℬ', B ⊆ W := by
        intro W hW hyW
        obtain ⟨U, hUopen, hyU, hUsub⟩ := (isOpen_iff.mp hW).2 y hyW hyD
        obtain ⟨V, hVℬ, hVU⟩ := hbase U hUopen hyU
        refine ⟨insert ⟨y⟩ (KatetovDenseSig.mk '' (V ∩ sigCantDenseSet κ)), ⟨V, hVℬ, rfl⟩, ?_⟩
        rintro _ (rfl | ⟨w, ⟨hwV, hwD⟩, rfl⟩)
        · exact hyW
        · exact hUsub ⟨hVU hwV, hwD⟩
      exact ⟨ℬ', hopen', hbase', Cardinal.mk_image_le.trans hℬle⟩
  · -- Lower bound: pick any `d ∈ sigCantDenseSet κ`; `D` is open and regular-dense in `Base κ`,
    -- so `localCharacter ⟨d⟩ (KatetovDenseSig κ) = localCharacter d (Base κ) ≥ 2 ^ κ`.
    have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
    have : Infinite (CantorCube ((2 : Cardinal.{0}) ^ κ)) := CantorCube.infinite h2κ
    obtain ⟨d, hdD⟩ := (sigCantDenseSet_dense κ).nonempty
    have hDopen : IsOpen (KatetovDenseSig.mk '' sigCantDenseSet κ) := by
      rw [isOpen_iff]
      refine ⟨by
        have heq : (Subtype.val : sigCantDenseSet κ → Base κ) ⁻¹'
            (KatetovDenseSig.mk ⁻¹' (KatetovDenseSig.mk '' sigCantDenseSet κ)) = Set.univ := by
          ext ⟨z, hz⟩; simp [hz]
        rw [heq]; exact isOpen_univ, fun z hz hzD ↦ ?_⟩
      rcases hz with ⟨w, hwD, hEq⟩
      have hwz : w = z := congrArg toProd hEq
      exact absurd (hwz ▸ hwD) hzD
    have : RegularSpace (CantorCube κ) := inferInstanceAs (RegularSpace (κ.out → Bool))
    have : RegularSpace (CantorCube ((2 : Cardinal.{0}) ^ κ)) :=
      inferInstanceAs (RegularSpace (((2 : Cardinal.{0}) ^ κ).out → Bool))
    have : RegularSpace (SigmaZero κ) :=
      inferInstanceAs (RegularSpace {f : CantorCube κ // ({i : κ.out | f i = true}).Finite})
    have : RegularSpace (Base κ) := inferInstance
    have hloc1 : localCharacter (Base κ) d =
        localCharacter (sigCantDenseSet κ) ⟨d, hdD⟩ :=
      (localCharacter_dense_subtype (sigCantDenseSet_dense κ) ⟨d, hdD⟩).symm
    have hloc_cant : (2 : Cardinal.{0}) ^ κ ≤ localCharacter (Base κ) d := by
      obtain ⟨ℬ, hopen, hbase, hcard⟩ := exists_nhds_basis_mk_eq_localCharacter (X := Base κ) d
      let ℬ₂ : Set (Set (CantorCube ((2 : Cardinal.{0}) ^ κ))) := (fun U ↦ Prod.snd '' U) '' ℬ
      have hopen₂ : ∀ W ∈ ℬ₂, IsOpen W ∧ d.2 ∈ W := by
        rintro _ ⟨U, hU, rfl⟩
        exact ⟨isOpenMap_snd _ (hopen U hU).1, ⟨d, (hopen U hU).2, rfl⟩⟩
      have hbase₂ : ∀ W : Set (CantorCube ((2 : Cardinal.{0}) ^ κ)), IsOpen W → d.2 ∈ W →
          ∃ B ∈ ℬ₂, B ⊆ W := by
        intro W hW hdW
        obtain ⟨U, hUℬ, hUW⟩ := hbase (Prod.snd ⁻¹' W) (hW.preimage continuous_snd) hdW
        refine ⟨Prod.snd '' U, ⟨U, hUℬ, rfl⟩, ?_⟩
        rintro _ ⟨z, hzU, rfl⟩; exact hUW hzU
      calc
        (2 : Cardinal.{0}) ^ κ = localCharacter (CantorCube ((2 : Cardinal.{0}) ^ κ)) d.2 :=
          (CantorCube.localCharacter_eq h2κ d.2).symm
        _ ≤ #ℬ₂ := localCharacter_le_of_basis hopen₂ hbase₂
        _ ≤ #ℬ := Cardinal.mk_image_le
        _ = localCharacter (Base κ) d := hcard
    have hloc2 : localCharacter (sigCantDenseSet κ) ⟨d, hdD⟩ ≤
        localCharacter (KatetovDenseSig κ) ⟨d⟩ := by
      rw [localCharacter_homeomorph (denseHomeomorph κ) ⟨d, hdD⟩]
      obtain ⟨ℬ, hopen, hbase, hcard⟩ :=
        exists_nhds_basis_mk_eq_localCharacter (X := KatetovDenseSig κ) ⟨d⟩
      let S : Set (KatetovDenseSig κ) := KatetovDenseSig.mk '' sigCantDenseSet κ
      let ptS : S := denseHomeomorph κ ⟨d, hdD⟩
      let ℬS : Set (Set S) := (fun U ↦ Subtype.val ⁻¹' U) '' ℬ
      have hopenS : ∀ W ∈ ℬS, IsOpen W ∧ ptS ∈ W := by
        rintro _ ⟨U, hU, rfl⟩
        exact ⟨(hopen U hU).1.preimage continuous_subtypeVal, (hopen U hU).2⟩
      have hbaseS : ∀ W : Set S, IsOpen W → ptS ∈ W → ∃ B ∈ ℬS, B ⊆ W := by
        intro W hW hptW
        obtain ⟨U, hUopen, hUeq⟩ := isOpen_induced_iff.mp hW
        have hdU : (⟨d⟩ : KatetovDenseSig κ) ∈ U := by rw [← hUeq] at hptW; exact hptW
        obtain ⟨B, hBℬ, hBU⟩ := hbase (U ∩ S) (hUopen.inter hDopen) ⟨hdU, ⟨d, hdD, rfl⟩⟩
        refine ⟨Subtype.val ⁻¹' B, ⟨B, hBℬ, rfl⟩, fun x hx ↦ ?_⟩
        have hxU : x.val ∈ U := (hBU hx).1
        rw [← hUeq]; exact hxU
      calc
        localCharacter S ptS ≤ #ℬS := localCharacter_le_of_basis hopenS hbaseS
        _ ≤ #ℬ := Cardinal.mk_image_le
        _ = localCharacter (KatetovDenseSig κ) ⟨d⟩ := hcard
    exact (hloc_cant.trans (hloc1.le.trans hloc2)).trans (localCharacter_le_character _)

theorem weight_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    weight (KatetovDenseSig κ) = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) := by
  refine le_antisymm ?_ ((lindelofDegree_eq hκ).ge.trans (lindelofDegree_le_weight _))
  calc
    weight (KatetovDenseSig κ) ≤ max (card (KatetovDenseSig κ)) (character (KatetovDenseSig κ)) :=
      weight_le_max_card_character _
    _ = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) := by
      rw [card_eq hκ, character_eq hκ, max_eq_left (Cardinal.cantor _).le]

end KatetovDenseSig

/-- `KatetovDenseSig κ` for `ℵ₀ ≤ κ` has exact Classic Six vector
`![ℵ₀, κ, 2 ^ (2 ^ κ), 2 ^ (2 ^ κ), 2 ^ κ, 2 ^ (2 ^ κ)]`. -/
theorem classicSixVec_katetovDenseSig {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    classicSixVec (KatetovDenseSig κ) =
      ![(ℵ₀ : Cardinal.{0}), κ, (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ),
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ), (2 : Cardinal.{0}) ^ κ,
        (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ)] := by
  ext i; fin_cases i <;>
    simp [classicSixVec, KatetovDenseSig.cellularity_eq hκ, KatetovDenseSig.density_eq hκ,
      KatetovDenseSig.weight_eq hκ, KatetovDenseSig.lindelofDegree_eq hκ,
      KatetovDenseSig.character_eq hκ, KatetovDenseSig.card_eq hκ]

/-! ### Family 17: Higher-Cardinal Separable Filter Space (`SepFilterSig κ`) -/

/-- `SepFilterSig κ` generalizes `SeparableFilterSpace` to arbitrary `κ ≥ ℵ₀`:
`Option ((sigCantDenseSet κ × ℕ) ⊕ IndepCarrier ((2 ^ κ).out))`, where the `2 ^ κ` indicator points
lie at the limit slice of `sigCantDenseSet κ × ℕ` and the apex `pt` carries the independent
cofinite filter of character `2 ^ (2 ^ κ)`.
Exact Classic Six vector: `(ℵ₀, κ, 2 ^ (2 ^ κ), 2 ^ κ, 2 ^ (2 ^ κ), 2 ^ κ)`. -/
structure SepFilterSig (κ : Cardinal.{0}) : Type where
  /-- The underlying point. -/
  toOption : Option ((sigCantDenseSet κ × ℕ) ⊕ IndepCarrier ((2 : Cardinal.{0}) ^ κ).out)

namespace SepFilterSig

/-- Underlying base product `SigmaZero κ × CantorCube (2 ^ κ)` of `SepFilterSig κ`. -/
abbrev Base (κ : Cardinal.{0}) := SigmaZero κ × CantorCube ((2 : Cardinal.{0}) ^ κ)

/-- The non-regular high-character apex point. -/
def pt {κ : Cardinal.{0}} : SepFilterSig κ := ⟨none⟩

/-- Embedding of the open dense subspace `sigCantDenseSet κ × ℕ`. -/
def ofD {κ : Cardinal.{0}} (p : sigCantDenseSet κ × ℕ) : SepFilterSig κ := ⟨some (Sum.inl p)⟩

/-- Embedding of the `2 ^ κ`-sized indicator axis `IndepCarrier (2 ^ κ).out`. -/
def ofE {κ : Cardinal.{0}} (i : IndepCarrier ((2 : Cardinal.{0}) ^ κ).out) : SepFilterSig κ :=
  ⟨some (Sum.inr i)⟩

theorem ofD_injective {κ : Cardinal.{0}} : Injective (ofD (κ := κ)) := fun _ _ h ↦
  Sum.inl_injective (Option.some_injective _ (congrArg toOption h))

theorem ofE_injective {κ : Cardinal.{0}} : Injective (ofE (κ := κ)) := fun _ _ h ↦
  Sum.inr_injective (Option.some_injective _ (congrArg toOption h))

theorem pt_ne_ofD {κ : Cardinal.{0}} (p : sigCantDenseSet κ × ℕ) : pt ≠ ofD p := by
  intro h; cases congrArg toOption h

theorem pt_ne_ofE {κ : Cardinal.{0}} (i : IndepCarrier ((2 : Cardinal.{0}) ^ κ).out) :
    pt ≠ ofE i := by
  intro h; cases congrArg toOption h

theorem ofD_ne_ofE {κ : Cardinal.{0}} (p : sigCantDenseSet κ × ℕ)
    (i : IndepCarrier ((2 : Cardinal.{0}) ^ κ).out) : ofD p ≠ ofE i := by
  intro h; cases congrArg toOption h

/-- Fixed equivalence between `IndepCarrier (2 ^ κ).out` and `(2 ^ κ).out` (for infinite `κ`). -/
noncomputable def axisEquiv {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    IndepCarrier ((2 : Cardinal.{0}) ^ κ).out ≃ ((2 : Cardinal.{0}) ^ κ).out := by
  have : Infinite ((2 : Cardinal.{0}) ^ κ).out := by
    rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]
    exact hκ.trans (Cardinal.cantor κ).le
  exact Classical.choice (Cardinal.eq.mp (mk_indepCarrier))

/-- Indicator point in `CantorCube (2 ^ κ)` associated to `i : IndepCarrier (2 ^ κ).out`. -/
noncomputable def indPoint {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (i : IndepCarrier ((2 : Cardinal.{0}) ^ κ).out) : CantorCube ((2 : Cardinal.{0}) ^ κ) := by
  classical
  exact fun j ↦ decide (j = axisEquiv hκ i)

/-- Coordinate map used to define the topology cleanly without a hypothesis parameter. -/
noncomputable def coordOf (κ : Cardinal.{0}) :
    IndepCarrier ((2 : Cardinal.{0}) ^ κ).out → ((2 : Cardinal.{0}) ^ κ).out :=
  if h : (ℵ₀ : Cardinal.{0}) ≤ κ then axisEquiv h
  else fun _ ↦ Classical.choice (by
    have hpos : (0 : Cardinal.{0}) < (2 : Cardinal.{0}) ^ κ := by
      have : (1 : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ κ := by
        calc (1 : Cardinal.{0}) = (2 : Cardinal.{0}) ^ (0 : Cardinal.{0}) := by simp
          _ ≤ (2 : Cardinal.{0}) ^ κ := Cardinal.power_le_power_left (by norm_num) bot_le
      exact lt_of_lt_of_le zero_lt_one this
    exact Cardinal.mk_ne_zero_iff.mp (by rw [Cardinal.mk_out]; exact hpos.ne'))

theorem coordOf_injective {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    Injective (coordOf κ) := by
  simp only [coordOf, hκ, ↓reduceDIte]
  exact (axisEquiv hκ).injective

/-- Indicator point in `CantorCube (2 ^ κ)` for `coordOf κ i`. -/
noncomputable def indPt (κ : Cardinal.{0}) (i : IndepCarrier ((2 : Cardinal.{0}) ^ κ).out) :
    CantorCube ((2 : Cardinal.{0}) ^ κ) := by
  classical
  exact fun j ↦ decide (j = coordOf κ i)

instance (κ : Cardinal.{0}) : TopologicalSpace (SepFilterSig κ) where
  IsOpen U :=
    (∀ n : ℕ, IsOpen {d : sigCantDenseSet κ | ofD (d, n) ∈ U}) ∧
      (∀ i, ofE i ∈ U → ∃ V : Set (CantorCube ((2 : Cardinal.{0}) ^ κ)),
        IsOpen V ∧ indPt κ i ∈ V ∧ ∃ N : ℕ, ∀ (d : sigCantDenseSet κ) (n : ℕ),
          N ≤ n → d.val.2 ∈ V → ofD (d, n) ∈ U) ∧
      (pt ∈ U → InIndepFilter (ofE ⁻¹' U))
  isOpen_univ := ⟨fun _ ↦ isOpen_univ,
    fun _ _ ↦ ⟨Set.univ, isOpen_univ, trivial, 0, fun _ _ _ _ ↦ trivial⟩,
    fun _ ↦ ⟨∅, ∅, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨fun n ↦ (h₁.1 n).inter (h₂.1 n), fun i hi ↦ ?_, fun hpt ↦ ?_⟩
    · obtain ⟨V₁, hV₁, hi₁, N₁, hN₁⟩ := h₁.2.1 i hi.1
      obtain ⟨V₂, hV₂, hi₂, N₂, hN₂⟩ := h₂.2.1 i hi.2
      exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hi₁, hi₂⟩, max N₁ N₂, fun d n hn hd ↦
        ⟨hN₁ d n (le_of_max_le_left hn) hd.1, hN₂ d n (le_of_max_le_right hn) hd.2⟩⟩
    · obtain ⟨P₁, E₁, hPE₁⟩ := h₁.2.2 hpt.1
      obtain ⟨P₂, E₂, hPE₂⟩ := h₂.2.2 hpt.2
      classical
      refine ⟨P₁ ∪ P₂, E₁ ∪ E₂, fun p hp ↦ ?_⟩
      have hp₁ : p ∈ (⋂ s ∈ P₁, indepSet s) \ (E₁ : Set _) :=
        ⟨mem_iInter₂.mpr fun s hs ↦ mem_iInter₂.mp hp.1 s (Finset.mem_union_left P₂ hs),
          fun hE ↦ hp.2 (Finset.mem_union_left E₂ hE)⟩
      have hp₂ : p ∈ (⋂ s ∈ P₂, indepSet s) \ (E₂ : Set _) :=
        ⟨mem_iInter₂.mpr fun s hs ↦ mem_iInter₂.mp hp.1 s (Finset.mem_union_right P₁ hs),
          fun hE ↦ hp.2 (Finset.mem_union_right E₁ hE)⟩
      exact ⟨hPE₁ hp₁, hPE₂ hp₂⟩
  isOpen_sUnion S hS := by
    refine ⟨fun n ↦ ?_, fun i hi ↦ ?_, fun hpt ↦ ?_⟩
    · have heq : {d : sigCantDenseSet κ | ofD (d, n) ∈ ⋃₀ S} =
          ⋃ U ∈ S, {d : sigCantDenseSet κ | ofD (d, n) ∈ U} := by ext d; simp
      rw [heq]; exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1 n
    · rcases mem_sUnion.mp hi with ⟨U, hUS, hiU⟩
      obtain ⟨V, hV, hiV, N, hN⟩ := (hS U hUS).2.1 i hiU
      exact ⟨V, hV, hiV, N, fun d n hn hd ↦ mem_sUnion.mpr ⟨U, hUS, hN d n hn hd⟩⟩
    · rcases mem_sUnion.mp hpt with ⟨U, hUS, hptU⟩
      obtain ⟨P, E, hPE⟩ := (hS U hUS).2.2 hptU
      exact ⟨P, E, hPE.trans (preimage_mono (subset_sUnion_of_mem hUS))⟩

theorem isOpen_iff {κ : Cardinal.{0}} {U : Set (SepFilterSig κ)} :
    IsOpen U ↔
      (∀ n : ℕ, IsOpen {d : sigCantDenseSet κ | ofD (d, n) ∈ U}) ∧
      (∀ i, ofE i ∈ U → ∃ V : Set (CantorCube ((2 : Cardinal.{0}) ^ κ)),
        IsOpen V ∧ indPt κ i ∈ V ∧ ∃ N : ℕ, ∀ (d : sigCantDenseSet κ) (n : ℕ),
          N ≤ n → d.val.2 ∈ V → ofD (d, n) ∈ U) ∧
      (pt ∈ U → InIndepFilter (ofE ⁻¹' U)) := Iff.rfl

theorem isOpen_sliceD {κ : Cardinal.{0}} (n : ℕ) {V : Set (sigCantDenseSet κ)} (hV : IsOpen V) :
    IsOpen ((fun d ↦ ofD (d, n)) '' V) := by
  rw [isOpen_iff]
  refine ⟨fun m ↦ ?_, fun i hi ↦ ?_, fun hpt ↦ ?_⟩
  · by_cases hmn : m = n
    · subst hmn
      have heq : {d : sigCantDenseSet κ | ofD (d, m) ∈ (fun d ↦ ofD (d, m)) '' V} = V := by
        ext d; simp only [mem_ofPred_eq, mem_image]
        exact ⟨fun ⟨e, heV, hEq⟩ ↦ by
          have hed : e = d := congrArg Prod.fst (ofD_injective hEq); exact hed ▸ heV,
          fun hdV ↦ ⟨d, hdV, rfl⟩⟩
      rwa [heq]
    · have heq : {d : sigCantDenseSet κ | ofD (d, m) ∈ (fun d ↦ ofD (d, n)) '' V} = ∅ := by
        ext d; simp only [mem_ofPred_eq, mem_image, mem_empty_iff_false, iff_false]
        rintro ⟨e, _, hEq⟩
        exact hmn (congrArg Prod.snd (ofD_injective hEq)).symm
      rw [heq]; exact isOpen_empty
  · rcases hi with ⟨d, _, hEq⟩; exact absurd hEq (ofD_ne_ofE _ _)
  · rcases hpt with ⟨d, _, hEq⟩; exact absurd hEq.symm (pt_ne_ofD _)

/-- Clopen cylinder in `CantorCube (2 ^ κ)` isolating `indPt κ i`. -/
noncomputable def coordCyl (κ : Cardinal.{0}) (i : IndepCarrier ((2 : Cardinal.{0}) ^ κ).out) :
    Set (CantorCube ((2 : Cardinal.{0}) ^ κ)) :=
  {f | f (coordOf κ i) = true}

theorem isOpen_coordCyl (κ : Cardinal.{0}) (i : IndepCarrier ((2 : Cardinal.{0}) ^ κ).out) :
    IsOpen (coordCyl κ i) :=
  (isOpen_discrete ({true} : Set Bool)).preimage
    (show Continuous (fun f : CantorCube ((2 : Cardinal.{0}) ^ κ) ↦ f (coordOf κ i)) from
      continuous_apply (coordOf κ i))

theorem isOpen_coordCyl_compl (κ : Cardinal.{0}) (i : IndepCarrier ((2 : Cardinal.{0}) ^ κ).out) :
    IsOpen (coordCyl κ i)ᶜ := by
  have heq : (coordCyl κ i)ᶜ = (fun f : CantorCube ((2 : Cardinal.{0}) ^ κ) ↦ f (coordOf κ i)) ⁻¹'
      ({false} : Set Bool) := by
    ext f; simp [coordCyl]
  rw [heq]
  exact (isOpen_discrete ({false} : Set Bool)).preimage
    (show Continuous (fun f : CantorCube ((2 : Cardinal.{0}) ^ κ) ↦ f (coordOf κ i)) from
      continuous_apply (coordOf κ i))

theorem isOpen_ofE_cyl {κ : Cardinal.{0}} (i : IndepCarrier ((2 : Cardinal.{0}) ^ κ).out) :
    IsOpen (insert (ofE i) {p | ∃ d n, d.val.2 ∈ coordCyl κ i ∧ p = ofD (d, n)}) := by
  rw [isOpen_iff]
  refine ⟨fun n ↦ ?_, fun j hj ↦ ?_, fun hpt ↦ ?_⟩
  · have heq : {d : sigCantDenseSet κ | ofD (d, n) ∈
        insert (ofE i) {p | ∃ e m, e.val.2 ∈ coordCyl κ i ∧ p = ofD (e, m)}} =
        {d : sigCantDenseSet κ | d.val.2 ∈ coordCyl κ i} := by
      ext d; simp only [mem_ofPred_eq, mem_insert_iff]
      constructor
      · rintro (h | ⟨e, m, he, hEq⟩)
        · exact absurd h (ofD_ne_ofE _ _)
        · have : d = e := congrArg Prod.fst (ofD_injective hEq)
          rwa [this]
      · intro hd; exact Or.inr ⟨d, n, hd, rfl⟩
    rw [heq]
    exact (isOpen_coordCyl κ i).preimage (continuous_snd.comp continuous_subtypeVal)
  · rcases hj with hEq | ⟨d, n, _, hEq⟩
    · have hji : j = i := ofE_injective hEq
      subst hji
      exact ⟨coordCyl κ j, isOpen_coordCyl κ j, by simp [coordCyl, indPt], 0,
        fun d n _ hd ↦ Or.inr ⟨d, n, hd, rfl⟩⟩
    · exact absurd hEq.symm (ofD_ne_ofE _ _)
  · rcases hpt with h | ⟨d, n, _, h⟩
    · exact absurd h (pt_ne_ofE _)
    · exact absurd h (pt_ne_ofD _)

/-- Tail neighbourhood of `pt` and all `ofE i` avoiding slices `< n₀ + 1`. -/
private def ptTail (κ : Cardinal.{0}) (n₀ : ℕ) : Set (SepFilterSig κ) :=
  insert pt ({p | ∃ i, p = ofE i} ∪ {p | ∃ d m, n₀ + 1 ≤ m ∧ p = ofD (d, m)})

private theorem isOpen_ptTail (κ : Cardinal.{0}) (n₀ : ℕ) : IsOpen (ptTail κ n₀) := by
  rw [isOpen_iff]
  refine ⟨fun m ↦ ?_, fun i _ ↦ ⟨Set.univ, isOpen_univ, trivial, n₀ + 1,
    fun d m hm _ ↦ Or.inr (Or.inr ⟨d, m, hm, rfl⟩)⟩, fun _ ↦ ⟨∅, ∅, fun j _ ↦
    Or.inr (Or.inl ⟨j, rfl⟩)⟩⟩
  by_cases hm : n₀ + 1 ≤ m
  · have heq : {d : sigCantDenseSet κ | ofD (d, m) ∈ ptTail κ n₀} = Set.univ := by
      ext d; simp only [ptTail, mem_ofPred_eq, mem_univ, iff_true]
      exact Or.inr (Or.inr ⟨d, m, hm, rfl⟩)
    rw [heq]; exact isOpen_univ
  · have heq : {d : sigCantDenseSet κ | ofD (d, m) ∈ ptTail κ n₀} = ∅ := by
      ext d; simp only [ptTail, mem_ofPred_eq, mem_empty_iff_false, iff_false]
      rintro (h | ⟨i, h⟩ | ⟨e, k, hk, hEq⟩)
      · exact pt_ne_ofD _ h.symm
      · exact ofD_ne_ofE _ _ h
      · have : m = k := congrArg Prod.snd (ofD_injective hEq); omega
    rw [heq]; exact isOpen_empty

/-- Neighbourhood of `ofE i` avoiding slices `< n₀ + 1`. -/
private def ofETail (κ : Cardinal.{0}) (i : IndepCarrier ((2 : Cardinal.{0}) ^ κ).out) (n₀ : ℕ) :
    Set (SepFilterSig κ) :=
  insert (ofE i) {p | ∃ d m, n₀ + 1 ≤ m ∧ p = ofD (d, m)}

private theorem isOpen_ofETail (κ : Cardinal.{0})
    (i : IndepCarrier ((2 : Cardinal.{0}) ^ κ).out) (n₀ : ℕ) : IsOpen (ofETail κ i n₀) := by
  rw [isOpen_iff]
  refine ⟨fun m ↦ ?_, fun j hj ↦ ?_, fun hpt ↦ ?_⟩
  · by_cases hm : n₀ + 1 ≤ m
    · have heq : {d : sigCantDenseSet κ | ofD (d, m) ∈ ofETail κ i n₀} = Set.univ := by
        ext d; simp only [ofETail, mem_ofPred_eq, mem_univ, iff_true]; exact Or.inr ⟨d, m, hm, rfl⟩
      rw [heq]; exact isOpen_univ
    · have heq : {d : sigCantDenseSet κ | ofD (d, m) ∈ ofETail κ i n₀} = ∅ := by
        ext d; simp only [ofETail, mem_ofPred_eq, mem_empty_iff_false, iff_false]
        rintro (h | ⟨e, k, hk, hEq⟩)
        · exact ofD_ne_ofE _ _ h
        · have : m = k := congrArg Prod.snd (ofD_injective hEq); omega
      rw [heq]; exact isOpen_empty
  · rcases hj with h | ⟨d, m, _, h⟩
    · exact ⟨Set.univ, isOpen_univ, trivial, n₀ + 1, fun d m hm _ ↦ Or.inr ⟨d, m, hm, rfl⟩⟩
    · exact absurd h.symm (ofD_ne_ofE _ _)
  · rcases hpt with h | ⟨d, m, _, h⟩
    · exact absurd h (pt_ne_ofE _)
    · exact absurd h (pt_ne_ofD _)

/-- Neighbourhood of `pt` avoiding `ofE i` and its isolating cylinder. -/
private def ptComplCyl (κ : Cardinal.{0}) (i : IndepCarrier ((2 : Cardinal.{0}) ^ κ).out) :
    Set (SepFilterSig κ) :=
  insert pt ({p | ∃ j, j ≠ i ∧ p = ofE j} ∪
    {p | ∃ d n, d.val.2 ∈ (coordCyl κ i)ᶜ ∧ p = ofD (d, n)})

private theorem isOpen_ptComplCyl {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (i : IndepCarrier ((2 : Cardinal.{0}) ^ κ).out) : IsOpen (ptComplCyl κ i) := by
  rw [isOpen_iff]
  refine ⟨fun n ↦ ?_, fun j hj ↦ ?_, fun _ ↦ ?_⟩
  · have heq : {d : sigCantDenseSet κ | ofD (d, n) ∈ ptComplCyl κ i} =
        {d : sigCantDenseSet κ | d.val.2 ∈ (coordCyl κ i)ᶜ} := by
      ext d; simp only [ptComplCyl, mem_ofPred_eq, mem_insert_iff, mem_union]
      constructor
      · rintro (h | ⟨j, _, h⟩ | ⟨e, m, he, hEq⟩)
        · exact absurd h.symm (pt_ne_ofD _)
        · exact absurd h (ofD_ne_ofE _ _)
        · have : d = e := congrArg Prod.fst (ofD_injective hEq)
          rwa [this]
      · intro hd; exact Or.inr (Or.inr ⟨d, n, hd, rfl⟩)
    rw [heq]
    exact (isOpen_coordCyl_compl κ i).preimage (continuous_snd.comp continuous_subtypeVal)
  · rcases hj with h | ⟨k, hkne, hEq⟩ | ⟨d, n, _, h⟩
    · exact absurd h.symm (pt_ne_ofE _)
    · have hjk : j = k := ofE_injective hEq
      subst hjk
      have hind : indPt κ j ∈ (coordCyl κ i)ᶜ := by
        simp only [coordCyl, indPt, mem_compl_iff, mem_ofPred_eq, decide_eq_true_eq]
        exact fun hEqc ↦ hkne (coordOf_injective hκ hEqc.symm)
      exact ⟨(coordCyl κ i)ᶜ, isOpen_coordCyl_compl κ i, hind, 0,
        fun d n _ hd ↦ Or.inr (Or.inr ⟨d, n, hd, rfl⟩)⟩
    · exact absurd h.symm (ofD_ne_ofE _ _)
  · refine ⟨∅, {i}, fun j hj ↦ ?_⟩
    have hjne : j ≠ i := by simpa using hj.2
    exact Or.inr (Or.inl ⟨j, hjne, rfl⟩)

theorem t2Space {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) : T2Space (SepFilterSig κ) := by
  refine ⟨fun x y hne ↦ ?_⟩
  rcases x with ⟨_ | (⟨d₁, n₁⟩ | i₁)⟩ <;> rcases y with ⟨_ | (⟨d₂, n₂⟩ | i₂)⟩
  · exact absurd rfl hne
  · refine ⟨ptTail κ n₂, (fun d ↦ ofD (d, n₂)) '' Set.univ, isOpen_ptTail κ n₂,
      isOpen_sliceD n₂ isOpen_univ, mem_insert _ _, ⟨d₂, trivial, rfl⟩, ?_⟩
    rw [Set.disjoint_left]
    rintro _ (rfl | ⟨i, rfl⟩ | ⟨d, m, hm, rfl⟩) ⟨e, _, hEq⟩
    · exact pt_ne_ofD _ hEq.symm
    · exact ofD_ne_ofE _ _ hEq
    · have : n₂ = m := congrArg Prod.snd (ofD_injective hEq); omega
  · refine ⟨ptComplCyl κ i₂, insert (ofE i₂) {p | ∃ d n, d.val.2 ∈ coordCyl κ i₂ ∧ p = ofD (d, n)},
      isOpen_ptComplCyl hκ i₂, isOpen_ofE_cyl i₂, mem_insert _ _, mem_insert _ _, ?_⟩
    rw [Set.disjoint_left]
    rintro _ (rfl | ⟨j, hjne, rfl⟩ | ⟨d, n, hd, rfl⟩) (hEq | ⟨e, m, he, hEq⟩)
    · exact pt_ne_ofE _ hEq
    · exact pt_ne_ofD _ hEq
    · exact hjne (ofE_injective hEq)
    · exact ofD_ne_ofE _ _ hEq.symm
    · exact ofD_ne_ofE _ _ hEq
    · have : d = e := congrArg Prod.fst (ofD_injective hEq); exact hd (this ▸ he)
  · refine ⟨(fun d ↦ ofD (d, n₁)) '' Set.univ, ptTail κ n₁, isOpen_sliceD n₁ isOpen_univ,
      isOpen_ptTail κ n₁, ⟨d₁, trivial, rfl⟩, mem_insert _ _, ?_⟩
    rw [Set.disjoint_left]
    rintro _ ⟨e, _, hEq⟩ (h | ⟨i, h⟩ | ⟨d, m, hm, h⟩)
    · exact pt_ne_ofD _ (hEq.trans h).symm
    · exact ofD_ne_ofE _ _ (hEq.trans h)
    · have : n₁ = m := congrArg Prod.snd (ofD_injective (hEq.trans h)); omega
  · by_cases hn : n₁ = n₂
    · subst hn
      have hd : d₁ ≠ d₂ := fun h ↦ hne (by subst h; rfl)
      obtain ⟨U₁, U₂, hU₁, hU₂, hd₁, hd₂, hdisj⟩ := t2_separation hd
      refine ⟨(fun d ↦ ofD (d, n₁)) '' U₁, (fun d ↦ ofD (d, n₁)) '' U₂,
        isOpen_sliceD n₁ hU₁, isOpen_sliceD n₁ hU₂, ⟨d₁, hd₁, rfl⟩, ⟨d₂, hd₂, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hEq⟩
      have hab : b = a := congrArg Prod.fst (ofD_injective hEq)
      exact Set.disjoint_left.mp hdisj ha (hab ▸ hb)
    · refine ⟨(fun d ↦ ofD (d, n₁)) '' Set.univ, (fun d ↦ ofD (d, n₂)) '' Set.univ,
        isOpen_sliceD n₁ isOpen_univ, isOpen_sliceD n₂ isOpen_univ,
        ⟨d₁, trivial, rfl⟩, ⟨d₂, trivial, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro _ ⟨a, _, rfl⟩ ⟨b, _, hEq⟩
      exact hn (congrArg Prod.snd (ofD_injective hEq)).symm
  · refine ⟨(fun d ↦ ofD (d, n₁)) '' Set.univ, ofETail κ i₂ n₁, isOpen_sliceD n₁ isOpen_univ,
      isOpen_ofETail κ i₂ n₁, ⟨d₁, trivial, rfl⟩, mem_insert _ _, ?_⟩
    rw [Set.disjoint_left]
    rintro _ ⟨a, _, hEq⟩ (h | ⟨d, m, hm, h⟩)
    · exact ofD_ne_ofE _ _ (hEq.trans h)
    · have : n₁ = m := congrArg Prod.snd (ofD_injective (hEq.trans h)); omega
  · refine ⟨insert (ofE i₁) {p | ∃ d n, d.val.2 ∈ coordCyl κ i₁ ∧ p = ofD (d, n)},
      ptComplCyl κ i₁, isOpen_ofE_cyl i₁, isOpen_ptComplCyl hκ i₁,
      mem_insert _ _, mem_insert _ _, ?_⟩
    rw [Set.disjoint_left]
    rintro _ (rfl | ⟨e, m, he, rfl⟩) (h | ⟨j, hjne, h⟩ | ⟨d, n, hd, h⟩)
    · exact pt_ne_ofE _ h.symm
    · exact hjne (ofE_injective h).symm
    · exact ofD_ne_ofE _ _ h.symm
    · exact pt_ne_ofD _ h.symm
    · exact ofD_ne_ofE _ _ h
    · have : e = d := congrArg Prod.fst (ofD_injective h); exact hd (this ▸ he)
  · refine ⟨ofETail κ i₁ n₂, (fun d ↦ ofD (d, n₂)) '' Set.univ, isOpen_ofETail κ i₁ n₂,
      isOpen_sliceD n₂ isOpen_univ, mem_insert _ _, ⟨d₂, trivial, rfl⟩, ?_⟩
    rw [Set.disjoint_left]
    rintro _ (rfl | ⟨d, m, hm, rfl⟩) ⟨a, _, hEq⟩
    · exact ofD_ne_ofE _ _ hEq
    · have : n₂ = m := congrArg Prod.snd (ofD_injective hEq); omega
  · have hi : i₁ ≠ i₂ := fun h ↦ hne (by subst h; rfl)
    refine ⟨insert (ofE i₁) {p | ∃ d n, d.val.2 ∈ coordCyl κ i₁ ∧ p = ofD (d, n)},
      insert (ofE i₂) {p | ∃ d n, d.val.2 ∈ (coordCyl κ i₁)ᶜ ∧ p = ofD (d, n)},
      isOpen_ofE_cyl i₁, ?_, mem_insert _ _, mem_insert _ _, ?_⟩
    · rw [isOpen_iff]
      refine ⟨fun n ↦ ?_, fun j hj ↦ ?_, fun hpt ↦ ?_⟩
      · have heq : {d : sigCantDenseSet κ | ofD (d, n) ∈
            insert (ofE i₂) {p | ∃ e m, e.val.2 ∈ (coordCyl κ i₁)ᶜ ∧ p = ofD (e, m)}} =
            {d : sigCantDenseSet κ | d.val.2 ∈ (coordCyl κ i₁)ᶜ} := by
          ext d; simp only [mem_ofPred_eq, mem_insert_iff]
          constructor
          · rintro (h | ⟨e, m, he, hEq⟩)
            · exact absurd h (ofD_ne_ofE _ _)
            · have : d = e := congrArg Prod.fst (ofD_injective hEq); rwa [this]
          · intro hd; exact Or.inr ⟨d, n, hd, rfl⟩
        rw [heq]
        exact (isOpen_coordCyl_compl κ i₁).preimage (continuous_snd.comp continuous_subtypeVal)
      · rcases hj with h | ⟨d, n, _, h⟩
        · have hj2 : j = i₂ := ofE_injective h; subst hj2
          have hind : indPt κ j ∈ (coordCyl κ i₁)ᶜ := by
            simp only [coordCyl, indPt, mem_compl_iff, mem_ofPred_eq, decide_eq_true_eq]
            exact fun hEqc ↦ hi (coordOf_injective hκ hEqc)
          exact ⟨(coordCyl κ i₁)ᶜ, isOpen_coordCyl_compl κ i₁, hind, 0,
            fun d n _ hd ↦ Or.inr ⟨d, n, hd, rfl⟩⟩
        · exact absurd h.symm (ofD_ne_ofE _ _)
      · rcases hpt with h | ⟨d, n, _, h⟩
        · exact absurd h (pt_ne_ofE _)
        · exact absurd h (pt_ne_ofD _)
    · rw [Set.disjoint_left]
      rintro _ (rfl | ⟨d, n, hd, rfl⟩) (h | ⟨e, m, he, h⟩)
      · exact hi (ofE_injective h)
      · exact ofD_ne_ofE _ _ h.symm
      · exact ofD_ne_ofE _ _ h
      · have : d = e := congrArg Prod.fst (ofD_injective h); exact he (this ▸ hd)

theorem infinite {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    Infinite (SepFilterSig κ) := by
  have : Infinite ((2 : Cardinal.{0}) ^ κ).out := by
    rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]
    exact hκ.trans (Cardinal.cantor κ).le
  have : Infinite (IndepCarrier ((2 : Cardinal.{0}) ^ κ).out) := by
    rw [← Cardinal.aleph0_le_mk_iff, mk_indepCarrier, Cardinal.mk_out]
    exact hκ.trans (Cardinal.cantor κ).le
  exact Infinite.of_injective (ofE (κ := κ)) ofE_injective

theorem card_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    card (SepFilterSig κ) = (2 : Cardinal.{0}) ^ κ := by
  have h2κ : (ℵ₀ : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ κ := hκ.trans (Cardinal.cantor κ).le
  have : Infinite ((2 : Cardinal.{0}) ^ κ).out := by
    rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact h2κ
  have : Infinite (SepFilterSig κ) := infinite hκ
  rw [card_eq_mk]
  have e : SepFilterSig κ ≃ Option ((sigCantDenseSet κ × ℕ) ⊕
      IndepCarrier ((2 : Cardinal.{0}) ^ κ).out) :=
    ⟨toOption, SepFilterSig.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id,
    Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat, mk_indepCarrier,
    Cardinal.mk_out]
  have hD : #(sigCantDenseSet κ) * (ℵ₀ : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ κ := by
    calc
      #(sigCantDenseSet κ) * (ℵ₀ : Cardinal.{0}) ≤ κ * (ℵ₀ : Cardinal.{0}) :=
        mul_le_mul' (sigCantDenseSet_mk_le hκ) le_rfl
      _ = κ := (Cardinal.mul_eq_max hκ le_rfl).trans (max_eq_left hκ)
      _ ≤ (2 : Cardinal.{0}) ^ κ := (Cardinal.cantor κ).le
  refine le_antisymm ?_ ?_
  · calc
      #(sigCantDenseSet κ) * (ℵ₀ : Cardinal.{0}) + (2 : Cardinal.{0}) ^ κ + 1
          ≤ (2 : Cardinal.{0}) ^ κ + (2 : Cardinal.{0}) ^ κ + (2 : Cardinal.{0}) ^ κ :=
        add_le_add (add_le_add hD le_rfl) (one_le_aleph0.trans h2κ)
      _ = (2 : Cardinal.{0}) ^ κ := by
        rw [Cardinal.add_eq_max h2κ, max_self, Cardinal.add_eq_max h2κ, max_self]
  · exact le_trans (le_add_of_nonneg_left bot_le) (le_add_of_nonneg_right bot_le)

theorem dense_range_ofD {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    Dense (range (ofD (κ := κ))) := by
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
  have : Infinite ((2 : Cardinal.{0}) ^ κ).out := by
    rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ.trans (Cardinal.cantor κ).le
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hxU⟩
  rcases x with ⟨_ | (⟨d, n⟩ | i)⟩
  · obtain ⟨P, E, hPE⟩ := (isOpen_iff.mp hU).2.2 hxU
    have hinf := indepSet_bool_comb_infinite P ∅ (Finset.disjoint_empty_right P)
    obtain ⟨i, ⟨hiP, _⟩, hiE⟩ := (hinf.sdiff E.finite_toSet).nonempty
    have hiU : ofE i ∈ U := hPE ⟨hiP, hiE⟩
    obtain ⟨V, hV, hiV, N, hN⟩ := (isOpen_iff.mp hU).2.1 i hiU
    obtain ⟨y, hyV, hyD⟩ := dense_iff_inter_open.mp (sigCantDenseSet_dense κ)
      (Set.univ ×ˢ V) (isOpen_univ.prod hV)
      ⟨(⟨fun _ ↦ false, by simp⟩, indPt κ i), ⟨trivial, hiV⟩⟩
    exact ⟨ofD (⟨y, hyD⟩, N), hN ⟨y, hyD⟩ N le_rfl hyV.2, ⟨(⟨y, hyD⟩, N), rfl⟩⟩
  · exact ⟨ofD (d, n), hxU, ⟨(d, n), rfl⟩⟩
  · obtain ⟨V, hV, hiV, N, hN⟩ := (isOpen_iff.mp hU).2.1 i hxU
    obtain ⟨y, hyV, hyD⟩ := dense_iff_inter_open.mp (sigCantDenseSet_dense κ)
      (Set.univ ×ˢ V) (isOpen_univ.prod hV)
      ⟨(⟨fun _ ↦ false, by simp⟩, indPt κ i), ⟨trivial, hiV⟩⟩
    exact ⟨ofD (⟨y, hyD⟩, N), hN ⟨y, hyD⟩ N le_rfl hyV.2, ⟨(⟨y, hyD⟩, N), rfl⟩⟩

/-- Homeomorphism from `ℕ × sigCantDenseSet κ` onto `range ofD`. -/
noncomputable def rangeOfDHomeomorph (κ : Cardinal.{0}) :
    (ℕ × sigCantDenseSet κ) ≃ₜ range (ofD (κ := κ)) where
  toFun p := ⟨ofD (p.2, p.1), ⟨(p.2, p.1), rfl⟩⟩
  invFun q := ((Classical.choose q.property).2, (Classical.choose q.property).1)
  left_inv p := by
    dsimp
    have hp := ofD_injective
      (Classical.choose_spec (⟨(p.2, p.1), rfl⟩ : ofD (p.2, p.1) ∈ range ofD))
    exact Prod.ext (congrArg Prod.snd hp) (congrArg Prod.fst hp)
  right_inv q := Subtype.ext (Classical.choose_spec q.property)
  continuous_toFun := by
    rw [continuous_induced_rng, continuous_def]
    intro U hU
    rw [isOpen_prod_iff]
    intro n d hnd
    refine ⟨{n}, {e : sigCantDenseSet κ | ofD (e, n) ∈ U}, isOpen_discrete {n},
      (isOpen_iff.mp hU).1 n, rfl, hnd, ?_⟩
    rintro ⟨m, e⟩ ⟨hm, he⟩
    have : m = n := mem_singleton_iff.mp hm
    subst this; exact he
  continuous_invFun := by
    rw [continuous_def]
    intro W hW
    rw [isOpen_induced_iff]
    refine ⟨ofD '' ((fun p : ℕ × sigCantDenseSet κ ↦ (p.2, p.1)) '' W), ?_, ?_⟩
    · rw [isOpen_iff]
      refine ⟨fun n ↦ ?_, fun i hi ↦ ?_, fun hpt ↦ ?_⟩
      · have heq : {d : sigCantDenseSet κ | ofD (d, n) ∈
            ofD '' ((fun p : ℕ × sigCantDenseSet κ ↦ (p.2, p.1)) '' W)} =
            {d : sigCantDenseSet κ | (n, d) ∈ W} := by
          ext d; simp only [mem_ofPred_eq, mem_image]
          constructor
          · rintro ⟨_, ⟨⟨m, e⟩, hWme, rfl⟩, hEq⟩
            have hpair := ofD_injective hEq
            have hed : e = d := congrArg Prod.fst hpair
            have hmn : m = n := congrArg Prod.snd hpair
            subst hed; subst hmn; exact hWme
          · intro hd; exact ⟨(d, n), ⟨(n, d), hd, rfl⟩, rfl⟩
        rw [heq]
        exact hW.preimage (continuous_const.prodMk continuous_id)
      · rcases hi with ⟨p, _, hEq⟩; exact absurd hEq (ofD_ne_ofE _ _)
      · rcases hpt with ⟨p, _, hEq⟩; exact absurd hEq.symm (pt_ne_ofD _)
    · ext ⟨x, hx⟩
      simp only [mem_preimage, mem_image]
      have hspec := Classical.choose_spec hx
      constructor
      · rintro ⟨_, ⟨⟨m, e⟩, hWme, rfl⟩, hEq⟩
        have hpair := ofD_injective (hspec.trans hEq.symm)
        have h1 : (Classical.choose hx).1 = e := congrArg Prod.fst hpair
        have h2 : (Classical.choose hx).2 = m := congrArg Prod.snd hpair
        simpa [h1, h2] using hWme
      · intro hW0
        exact ⟨Classical.choose hx,
          ⟨((Classical.choose hx).2, (Classical.choose hx).1), hW0, rfl⟩, hspec⟩

theorem cellularity_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    cellularity (SepFilterSig κ) = (ℵ₀ : Cardinal.{0}) := by
  have : Infinite (SigmaZero κ) := SigmaZero.infinite hκ
  have : Infinite (CantorCube ((2 : Cardinal.{0}) ^ κ)) :=
    CantorCube.infinite (hκ.trans (Cardinal.cantor κ).le)
  have hcD : cellularity (sigCantDenseSet κ) = (ℵ₀ : Cardinal.{0}) := by
    rw [cellularity_dense_subtype (sigCantDenseSet_dense κ)]
    exact congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 0
  have : Nonempty (sigCantDenseSet κ) := (sigCantDenseSet_dense κ).nonempty.to_subtype
  rw [← cellularity_dense_subtype (dense_range_ofD hκ),
    ← cellularity_homeomorph (rangeOfDHomeomorph κ),
    cellularity_prod_discrete_left ℕ (sigCantDenseSet κ),
    card_eq_mk, Cardinal.mk_nat, hcD, max_self]

theorem density_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    density (SepFilterSig κ) = κ := by
  refine le_antisymm ?_ ?_
  · have hmk : #(range (ofD (κ := κ))) ≤ κ := by
      calc
        #(range (ofD (κ := κ))) ≤ #(sigCantDenseSet κ × ℕ) := Cardinal.mk_range_le
        _ = #(sigCantDenseSet κ) * (ℵ₀ : Cardinal.{0}) := by
          rw [Cardinal.mk_prod, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ κ * (ℵ₀ : Cardinal.{0}) := mul_le_mul' (sigCantDenseSet_mk_le hκ) le_rfl
        _ = κ := (Cardinal.mul_eq_max hκ le_rfl).trans (max_eq_left hκ)
    exact (density_le_of_dense (dense_range_ofD hκ)).trans (max_le hκ hmk)
  · obtain ⟨S, hSdense, hSmk⟩ := exists_dense_mk_le_density (SepFilterSig κ)
    let T : Set (Base κ) := Subtype.val '' {d : sigCantDenseSet κ | ofD (d, 0) ∈ S}
    have hTdense : Dense T := by
      rw [dense_iff_inter_open]
      intro V hV ⟨y, hyV⟩
      obtain ⟨z, hzV, hzD⟩ := dense_iff_inter_open.mp (sigCantDenseSet_dense κ) V hV ⟨y, hyV⟩
      have hopenD : IsOpen ((fun d : sigCantDenseSet κ ↦ ofD (d, 0)) '' (Subtype.val ⁻¹' V)) :=
        isOpen_sliceD 0 (hV.preimage continuous_subtypeVal)
      obtain ⟨p, hpV, hpS⟩ := dense_iff_inter_open.mp hSdense _ hopenD
        ⟨ofD (⟨z, hzD⟩, 0), ⟨⟨z, hzD⟩, hzV, rfl⟩⟩
      rcases hpV with ⟨d, hdV, rfl⟩
      exact ⟨d.val, hdV, ⟨d, hpS, rfl⟩⟩
    have hTmk : #T ≤ #S := by
      calc
        #T ≤ #{d : sigCantDenseSet κ | ofD (d, 0) ∈ S} := Cardinal.mk_image_le
        _ ≤ #S := Cardinal.mk_le_of_injective
          (f := fun d : {d : sigCantDenseSet κ | ofD (d, 0) ∈ S} ↦
            (⟨ofD (d.val, 0), d.property⟩ : S))
          fun _ _ h ↦ Subtype.ext (congrArg Prod.fst (ofD_injective (congrArg Subtype.val h)))
    have hdBase : density (Base κ) = κ :=
      congrFun (classicSixVec_sigmaZero_prod_cantor hκ (Cardinal.cantor κ).le le_rfl) 1
    exact hdBase.ge.trans ((density_le_of_dense hTdense).trans
      (max_le (aleph0_le_density (SepFilterSig κ)) (hTmk.trans hSmk)))

theorem isOpen_indep_nbhd {κ : Cardinal.{0}} (s : Set ((2 : Cardinal.{0}) ^ κ).out) :
    IsOpen (insert (pt (κ := κ)) (ofE '' indepSet s ∪ range ofD)) := by
  rw [isOpen_iff]
  refine ⟨fun n ↦ ?_, fun i _ ↦ ⟨Set.univ, isOpen_univ, trivial, 0,
    fun d n _ _ ↦ Or.inr (Or.inr ⟨(d, n), rfl⟩)⟩, fun _ ↦ ?_⟩
  · have heq : {d : sigCantDenseSet κ | ofD (d, n) ∈
        insert (pt (κ := κ)) (ofE '' indepSet s ∪ range ofD)} = Set.univ := by
      ext d; simp only [mem_ofPred_eq, mem_univ, iff_true]; exact Or.inr (Or.inr ⟨(d, n), rfl⟩)
    rw [heq]; exact isOpen_univ
  · refine ⟨{s}, ∅, fun i hi ↦ ?_⟩
    exact Or.inr (Or.inl ⟨i, mem_iInter₂.mp hi.1 s (Finset.mem_singleton_self s), rfl⟩)

theorem lindelofDegree_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    lindelofDegree (SepFilterSig κ) = (2 : Cardinal.{0}) ^ κ := by
  have h2κ : (ℵ₀ : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ κ := hκ.trans (Cardinal.cantor κ).le
  have : Infinite ((2 : Cardinal.{0}) ^ κ).out := by
    rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact h2κ
  refine le_antisymm ((lindelofDegree_le_card _).trans (card_eq hκ).le) ?_
  -- Cover `SepFilterSig κ` by `W_∅` plus `ofE_cyl i` for all `i ∉ indepSet ∅`.
  let W0 : Set (SepFilterSig κ) :=
    insert pt (ofE '' indepSet (∅ : Set ((2 : Cardinal.{0}) ^ κ).out) ∪ range ofD)
  let U : Option ((indepSet (∅ : Set ((2 : Cardinal.{0}) ^ κ).out))ᶜ : Set _) → Set (SepFilterSig κ)
    | none => W0
    | some i => insert (ofE i.val) {p | ∃ d n, d.val.2 ∈ coordCyl κ i.val ∧ p = ofD (d, n)}
  have hUopen : ∀ j, IsOpen (U j) := by
    rintro (_ | ⟨i, _⟩)
    · exact isOpen_indep_nbhd ∅
    · exact isOpen_ofE_cyl i
  have hUcov : (⋃ j, U j) = Set.univ := by
    ext x; simp only [mem_iUnion, mem_univ, iff_true]
    rcases x with ⟨_ | (⟨d, n⟩ | i)⟩
    · exact ⟨none, mem_insert _ _⟩
    · exact ⟨none, Or.inr (Or.inr ⟨(d, n), rfl⟩)⟩
    · by_cases hi : i ∈ indepSet (∅ : Set ((2 : Cardinal.{0}) ^ κ).out)
      · exact ⟨none, Or.inr (Or.inl ⟨i, hi, rfl⟩)⟩
      · exact ⟨some ⟨i, hi⟩, mem_insert _ _⟩
  obtain ⟨J, hJmk, hJcov⟩ :=
    exists_indexed_subcover_of_lindelofDegree_le le_rfl hUopen hUcov
  have hmust : ∀ i : ((indepSet (∅ : Set ((2 : Cardinal.{0}) ^ κ).out))ᶜ : Set _), some i ∈ J := by
    intro i
    have hi : ofE i.val ∈ ⋃ j ∈ J, U j := hJcov.symm ▸ mem_univ _
    obtain ⟨j, hjJ, hjmem⟩ := mem_iUnion₂.mp hi
    rcases j with _ | k
    · rcases hjmem with h | ⟨q, hq, hEq⟩ | ⟨p, hEq⟩
      · exact absurd h.symm (pt_ne_ofE _)
      · have hqi : q = i.val := ofE_injective hEq
        exact absurd (hqi ▸ hq) i.property
      · exact absurd hEq (ofD_ne_ofE _ _)
    · rcases hjmem with hEq | ⟨d, n, _, hEq⟩
      · have : i = k := Subtype.ext (ofE_injective hEq)
        rwa [this]
      · exact absurd hEq.symm (ofD_ne_ofE _ _)
  -- `#((indepSet ∅)ᶜ) ≥ 2 ^ κ` via `x ↦ ({x}, ∅)` (since `∅ ∉ (∅ : Finset _)`).
  have hcomp : (2 : Cardinal.{0}) ^ κ ≤
      #((indepSet (∅ : Set ((2 : Cardinal.{0}) ^ κ).out))ᶜ : Set _) := by
    let emb : ((2 : Cardinal.{0}) ^ κ).out →
        ((indepSet (∅ : Set ((2 : Cardinal.{0}) ^ κ).out))ᶜ : Set _) :=
      fun x ↦ ⟨(({x}, ∅), ULift.up 0), by simp [indepSet]⟩
    have hinj : Injective emb := fun x y h ↦
      Finset.singleton_injective (congrArg (fun p ↦ p.1.1) (congrArg Subtype.val h))
    calc
      (2 : Cardinal.{0}) ^ κ = #((2 : Cardinal.{0}) ^ κ).out := (Cardinal.mk_out _).symm
      _ ≤ _ := Cardinal.mk_le_of_injective hinj
  have hleJ : #((indepSet (∅ : Set ((2 : Cardinal.{0}) ^ κ).out))ᶜ : Set _) ≤ #J :=
    Cardinal.mk_le_of_injective (f := fun i ↦ (⟨some i, hmust i⟩ : J)) fun _ _ h ↦
      Option.some_injective _ (congrArg Subtype.val h)
  exact (hcomp.trans hleJ).trans (by simpa using hJmk)

theorem character_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    character (SepFilterSig κ) = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) := by
  have h2κ : (ℵ₀ : Cardinal.{0}) ≤ (2 : Cardinal.{0}) ^ κ := hκ.trans (Cardinal.cantor κ).le
  have : Infinite ((2 : Cardinal.{0}) ^ κ).out := by
    rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact h2κ
  refine le_antisymm ((character_le_weight _).trans ((weight_le_two_pow_card _).trans
    (Cardinal.power_le_power_left (by norm_num) (card_eq hκ).le))) ?_
  obtain ⟨ℬ, hopen, hbase, hcard⟩ :=
    exists_nhds_basis_mk_eq_localCharacter (X := SepFilterSig κ) (pt (κ := κ))
  choose P E hPE using fun b : ℬ ↦
    (isOpen_iff.mp (hopen b.val b.property).1).2.2 (hopen b.val b.property).2
  have hcov : (Set.univ : Set (Set ((2 : Cardinal.{0}) ^ κ).out)) ⊆
      ⋃ b : ℬ, (P b : Set (Set ((2 : Cardinal.{0}) ^ κ).out)) := by
    intro s _
    obtain ⟨b, hbℬ, hbU⟩ := hbase _ (isOpen_indep_nbhd s) (mem_insert _ _)
    refine mem_iUnion.mpr ⟨⟨b, hbℬ⟩, ?_⟩
    by_contra hsnot
    classical
    have hdisj : Disjoint (P ⟨b, hbℬ⟩) {s} := by
      rw [Finset.disjoint_singleton_right]; exact hsnot
    have hinf := indepSet_bool_comb_infinite (P ⟨b, hbℬ⟩) {s} hdisj
    obtain ⟨p, ⟨hpP, hpN⟩, hpE⟩ := (hinf.sdiff (E ⟨b, hbℬ⟩).finite_toSet).nonempty
    have hpb : ofE p ∈ b := hPE ⟨b, hbℬ⟩ ⟨hpP, hpE⟩
    rcases hbU hpb with hpt | ⟨q, hqs, hqp⟩ | ⟨d, hd⟩
    · exact pt_ne_ofE _ hpt.symm
    · have hps : p ∈ indepSet s := (ofE_injective hqp) ▸ hqs
      exact mem_iInter₂.mp hpN s (Finset.mem_singleton_self s) hps
    · exact ofD_ne_ofE _ _ hd
  have hle : (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) ≤ #ℬ * (ℵ₀ : Cardinal.{0}) := by
    calc
      (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) = #(Set ((2 : Cardinal.{0}) ^ κ).out) := by
        rw [Cardinal.mk_set, Cardinal.mk_out]
      _ = #(Set.univ : Set (Set ((2 : Cardinal.{0}) ^ κ).out)) := Cardinal.mk_univ.symm
      _ ≤ #(⋃ b : ℬ, (P b : Set (Set ((2 : Cardinal.{0}) ^ κ).out))) :=
        Cardinal.mk_le_mk_of_subset hcov
      _ ≤ Cardinal.sum (fun b : ℬ ↦ #(P b : Set (Set ((2 : Cardinal.{0}) ^ κ).out))) :=
        Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : ℬ ↦ (ℵ₀ : Cardinal.{0})) :=
        Cardinal.sum_le_sum _ _ fun b ↦ (Cardinal.lt_aleph0_of_finite _).le
      _ = #ℬ * (ℵ₀ : Cardinal.{0}) := by
        rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
  calc
    (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) ≤ #ℬ * (ℵ₀ : Cardinal.{0}) := hle
    _ ≤ character (SepFilterSig κ) * (ℵ₀ : Cardinal.{0}) :=
      mul_le_mul' (hcard.symm ▸ localCharacter_le_character (pt (κ := κ))) le_rfl
    _ = character (SepFilterSig κ) :=
      (Cardinal.mul_eq_max (aleph0_le_character _) le_rfl).trans
        (max_eq_left (aleph0_le_character _))

theorem weight_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    weight (SepFilterSig κ) = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) :=
  le_antisymm ((weight_le_two_pow_card _).trans
      (Cardinal.power_le_power_left (by norm_num) (card_eq hκ).le))
    ((character_eq hκ).ge.trans (character_le_weight _))

end SepFilterSig

/-- `SepFilterSig κ` for `ℵ₀ ≤ κ` has exact Classic Six vector
`![ℵ₀, κ, 2 ^ (2 ^ κ), 2 ^ κ, 2 ^ (2 ^ κ), 2 ^ κ]`. -/
theorem classicSixVec_sepFilterSig {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    classicSixVec (SepFilterSig κ) =
      ![(ℵ₀ : Cardinal.{0}), κ, (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ),
        (2 : Cardinal.{0}) ^ κ, (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ),
        (2 : Cardinal.{0}) ^ κ] := by
  ext i; fin_cases i <;>
    simp [classicSixVec, SepFilterSig.cellularity_eq hκ, SepFilterSig.density_eq hκ,
      SepFilterSig.weight_eq hκ, SepFilterSig.lindelofDegree_eq hκ,
      SepFilterSig.character_eq hκ, SepFilterSig.card_eq hκ]

/-! ### Singular Cardinal `bethOmega` (`cf = ℵ₀`, `bethOmega < bethOmega ^ ℵ₀`) -/

/-- The Beth sequence `bethSeq n = ℶ_n` starting from `ℶ_0 = ℵ₀`. -/
noncomputable def bethSeq : ℕ → Cardinal.{0}
  | 0 => (ℵ₀ : Cardinal.{0})
  | n + 1 => (2 : Cardinal.{0}) ^ bethSeq n

theorem bethSeq_strictMono : StrictMono bethSeq :=
  strictMono_nat_of_lt_succ fun n ↦ Cardinal.cantor (bethSeq n)

theorem aleph0_le_bethSeq (n : ℕ) : (ℵ₀ : Cardinal.{0}) ≤ bethSeq n := by
  induction n with
  | zero => exact le_rfl
  | succ n ih => exact ih.trans (Cardinal.cantor _).le

/-- The singular strong-limit cardinal `ℶ_ω = ∑ n : ℕ, ℶ_n`. -/
noncomputable def bethOmega : Cardinal.{0} := Cardinal.sum bethSeq

theorem bethSeq_lt_bethOmega (n : ℕ) : bethSeq n < bethOmega :=
  lt_of_lt_of_le (bethSeq_strictMono (Nat.lt_succ_self n)) (Cardinal.le_sum bethSeq (n + 1))

theorem aleph0_le_bethOmega : (ℵ₀ : Cardinal.{0}) ≤ bethOmega :=
  (bethSeq_lt_bethOmega 0).le

/-- König's theorem at `ℶ_ω`: `ℶ_ω < ℶ_ω ^ ℵ₀` by direct Cantor diagonalization. -/
theorem bethOmega_lt_pow_aleph0 : bethOmega < bethOmega ^ (ℵ₀ : Cardinal.{0}) := by
  let S := Σ n : ℕ, (bethSeq n).out
  have hSmk : #S = bethOmega := by
    rw [Cardinal.mk_sigma]
    unfold bethOmega
    congr 1; funext n; exact Cardinal.mk_out (bethSeq n)
  have hpowmk : #(ℕ → S) = bethOmega ^ (ℵ₀ : Cardinal.{0}) := by
    rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.mk_nat, hSmk]
  rw [← hpowmk, ← hSmk]
  by_contra hnot
  have hle : #(ℕ → S) ≤ #S := not_lt.mp hnot
  have : Nonempty (ℕ → S) := ⟨fun _ ↦ ⟨0, Classical.choice (Cardinal.mk_ne_zero_iff.mp
    (by rw [Cardinal.mk_out]; exact Cardinal.aleph0_ne_zero))⟩⟩
  obtain ⟨T, hTmk⟩ := Cardinal.le_mk_iff_exists_set.mp hle
  obtain ⟨e⟩ := Cardinal.eq.mp hTmk
  classical
  let f₀ : ℕ → S := Classical.choice ‹Nonempty (ℕ → S)›
  let g : S → (ℕ → S) := fun s ↦ if h : s ∈ T then e ⟨s, h⟩ else f₀
  have hg : Surjective g := fun f ↦
    ⟨(e.symm f).val, by simp [g, (e.symm f).property]⟩
  -- At each coordinate `k`, `{ (g ⟨k, x⟩) k | x : (bethSeq k).out }` has cardinality
  -- `≤ bethSeq k < bethSeq (k + 1) ≤ #S`, so we can pick `f k` outside it.
  have hex : ∀ k : ℕ, ∃ y : S, ∀ x : (bethSeq k).out, g ⟨k, x⟩ k ≠ y := by
    intro k
    let A : Set S := range fun x : (bethSeq k).out ↦ g ⟨k, x⟩ k
    have hAlt : #A < #S := by
      calc
        #A ≤ #(bethSeq k).out := Cardinal.mk_range_le
        _ = bethSeq k := Cardinal.mk_out _
        _ < bethOmega := bethSeq_lt_bethOmega k
        _ = #S := hSmk.symm
    have hne : (Aᶜ : Set S).Nonempty := by
      by_contra hemp
      rw [Set.not_nonempty_iff_eq_empty, Set.compl_empty_iff] at hemp
      exact absurd (hemp ▸ hAlt) (by simp)
    obtain ⟨y, hy⟩ := hne
    exact ⟨y, fun x hEq ↦ hy ⟨x, hEq⟩⟩
  choose f hf using hex
  obtain ⟨⟨k, x⟩, hgx⟩ := hg f
  exact hf k x (congrFun hgx k)

/-! ### Family 18: Baire Space (`BaireSpace κ = ℕ → κ.out`) -/

/-- The Baire space `BaireSpace κ = (ℕ → κ.out)` with the product of discrete topologies.
First-countable (`χ = ℵ₀`) with `c = d = w = L = κ` and `card = κ ^ ℵ₀`. -/
structure BaireSpace (κ : Cardinal.{0}) : Type where
  /-- The underlying `ℕ`-sequence in `κ.out`. -/
  toSeq : ℕ → κ.out

namespace BaireSpace

theorem toSeq_injective {κ : Cardinal.{0}} : Injective (toSeq (κ := κ)) := by
  rintro ⟨f⟩ ⟨g⟩ h; cases h; rfl

/-- Basic cylinder `{g | ∀ i < n, g i = f i}` in `BaireSpace κ`. -/
def cyl {κ : Cardinal.{0}} (f : BaireSpace κ) (n : ℕ) : Set (BaireSpace κ) :=
  {g | ∀ i < n, g.toSeq i = f.toSeq i}

instance (κ : Cardinal.{0}) : TopologicalSpace (BaireSpace κ) where
  IsOpen U := ∀ f ∈ U, ∃ n : ℕ, cyl f n ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter U₁ U₂ h₁ h₂ f hf := by
    obtain ⟨n₁, hn₁⟩ := h₁ f hf.1
    obtain ⟨n₂, hn₂⟩ := h₂ f hf.2
    exact ⟨max n₁ n₂, fun g hg ↦
      ⟨hn₁ fun i hi ↦ hg i (lt_of_lt_of_le hi (le_max_left _ _)),
       hn₂ fun i hi ↦ hg i (lt_of_lt_of_le hi (le_max_right _ _))⟩⟩
  isOpen_sUnion S hS f hf := by
    rcases mem_sUnion.mp hf with ⟨U, hUS, hfU⟩
    obtain ⟨n, hn⟩ := hS U hUS f hfU
    exact ⟨n, hn.trans (subset_sUnion_of_mem hUS)⟩

theorem isOpen_iff {κ : Cardinal.{0}} {U : Set (BaireSpace κ)} :
    IsOpen U ↔ ∀ f ∈ U, ∃ n : ℕ, cyl f n ⊆ U := Iff.rfl

theorem isOpen_cyl {κ : Cardinal.{0}} (f : BaireSpace κ) (n : ℕ) : IsOpen (cyl f n) := by
  rw [isOpen_iff]
  intro g hg
  exact ⟨n, fun h hh i hi ↦ (hh i hi).trans (hg i hi)⟩

instance (κ : Cardinal.{0}) : T2Space (BaireSpace κ) where
  t2 f g hne := by
    have hex : ∃ n : ℕ, f.toSeq n ≠ g.toSeq n := by
      by_contra hall; push Not at hall
      exact hne (toSeq_injective (funext hall))
    obtain ⟨n, hn⟩ := hex
    refine ⟨cyl f (n + 1), cyl g (n + 1), isOpen_cyl f (n + 1), isOpen_cyl g (n + 1),
      fun _ _ ↦ rfl, fun _ _ ↦ rfl, ?_⟩
    rw [Set.disjoint_left]
    intro h hf hg
    exact hn ((hf n (Nat.lt_succ_self n)).symm.trans (hg n (Nat.lt_succ_self n)))

theorem infinite {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    Infinite (BaireSpace κ) := by
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  exact Infinite.of_injective (fun a : κ.out ↦ ⟨fun _ ↦ a⟩) fun _ _ h ↦
    congrFun (congrArg toSeq h) 0

theorem card_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    card (BaireSpace κ) = κ ^ (ℵ₀ : Cardinal.{0}) := by
  have : Infinite (BaireSpace κ) := infinite hκ
  rw [card_eq_mk]
  have e : BaireSpace κ ≃ (ℕ → κ.out) := ⟨toSeq, BaireSpace.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id,
    Cardinal.mk_out, Cardinal.mk_nat]

theorem character_eq {κ : Cardinal.{0}} : character (BaireSpace κ) = (ℵ₀ : Cardinal.{0}) := by
  refine le_antisymm ?_ (aleph0_le_character _)
  rw [character_le_iff le_rfl]
  intro f
  let ℬ : Set (Set (BaireSpace κ)) := range (cyl f)
  have hopen : ∀ W ∈ ℬ, IsOpen W ∧ f ∈ W := by
    rintro _ ⟨n, rfl⟩; exact ⟨isOpen_cyl f n, fun _ _ ↦ rfl⟩
  have hbase : ∀ W : Set (BaireSpace κ), IsOpen W → f ∈ W → ∃ B ∈ ℬ, B ⊆ W := by
    intro W hW hfW
    obtain ⟨n, hn⟩ := isOpen_iff.mp hW f hfW
    exact ⟨cyl f n, ⟨n, rfl⟩, hn⟩
  have hcard : #ℬ ≤ (ℵ₀ : Cardinal.{0}) := Cardinal.mk_range_le.trans (by rw [Cardinal.mk_nat])
  exact ⟨ℬ, hopen, hbase, hcard⟩

theorem weight_le {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    weight (BaireSpace κ) ≤ κ := by
  let prefixCyl : (Σ n : ℕ, Fin n → κ.out) → Set (BaireSpace κ) :=
    fun ⟨n, p⟩ ↦ {g | ∀ i : Fin n, g.toSeq i.val = p i}
  let ℬ : Set (Set (BaireSpace κ)) := range prefixCyl
  have hbasis : TopologicalSpace.IsTopologicalBasis ℬ := by
    refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨⟨n, p⟩, rfl⟩
      rw [isOpen_iff]
      intro f hf
      exact ⟨n, fun g hg i ↦ (hg i.val i.isLt).trans (hf i)⟩
    · intro f U hfU hU
      obtain ⟨n, hn⟩ := isOpen_iff.mp hU f hfU
      refine ⟨prefixCyl ⟨n, fun i ↦ f.toSeq i.val⟩, ⟨⟨n, fun i ↦ f.toSeq i.val⟩, rfl⟩,
        fun _ ↦ rfl, fun g hg ↦ hn fun i hi ↦ hg ⟨i, hi⟩⟩
  have hℬmk : #ℬ ≤ κ := by
    calc
      #ℬ ≤ #(Σ n : ℕ, Fin n → κ.out) := Cardinal.mk_range_le
      _ = Cardinal.sum (fun n : ℕ ↦ #(Fin n → κ.out)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : ℕ ↦ κ) := by
        refine Cardinal.sum_le_sum _ _ fun n ↦ ?_
        rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id,
          Cardinal.mk_out, Cardinal.mk_fintype, Fintype.card_fin]
        exact Cardinal.power_nat_le hκ
      _ = (ℵ₀ : Cardinal.{0}) * κ := by
        rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
      _ = κ := (Cardinal.mul_eq_max le_rfl hκ).trans (max_eq_right hκ)
  exact (weight_le_of_isTopologicalBasis hbasis).trans (max_le hκ hℬmk)

theorem cellularity_ge {κ : Cardinal.{0}} : 
    κ ≤ cellularity (BaireSpace κ) := by
  let φ : κ.out → Set (BaireSpace κ) := fun a ↦ {g | g.toSeq 0 = a}
  have hopen : ∀ u ∈ range φ, IsOpen u ∧ u.Nonempty := by
    rintro _ ⟨a, rfl⟩
    refine ⟨?_, ⟨⟨fun _ ↦ a⟩, rfl⟩⟩
    rw [isOpen_iff]
    intro f hf
    exact ⟨1, fun g hg ↦ (hg 0 Nat.zero_lt_one).trans hf⟩
  have hpw : (range φ).PairwiseDisjoint id := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
    rw [Function.onFun, id_eq, id_eq, Set.disjoint_left]
    intro g ha hb
    exact hne (by rw [show a = b from ha.symm.trans hb])
  have hinj : Injective φ := fun a b h ↦ by
    have : (⟨fun _ ↦ a⟩ : BaireSpace κ) ∈ φ b := h ▸ rfl
    exact this
  calc
    κ = #κ.out := (Cardinal.mk_out κ).symm
    _ = #(range φ) := (Cardinal.mk_range_eq φ hinj).symm
    _ ≤ cellularity (BaireSpace κ) := mk_le_cellularity hopen hpw

theorem cellularity_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    cellularity (BaireSpace κ) = κ :=
  le_antisymm (((cellularity_le_density _).trans (density_le_weight _)).trans (weight_le hκ))
    (cellularity_ge (κ := κ))

theorem density_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    density (BaireSpace κ) = κ :=
  le_antisymm ((density_le_weight _).trans (weight_le hκ))
    ((cellularity_ge (κ := κ)).trans (cellularity_le_density _))

theorem weight_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    weight (BaireSpace κ) = κ :=
  le_antisymm (weight_le hκ) ((density_eq hκ).ge.trans (density_le_weight _))

theorem lindelofDegree_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    lindelofDegree (BaireSpace κ) = κ := by
  refine le_antisymm ((lindelofDegree_le_weight _).trans (weight_le hκ)) ?_
  let U : κ.out → Set (BaireSpace κ) := fun a ↦ {g | g.toSeq 0 = a}
  have hUopen : ∀ a, IsOpen (U a) := fun a ↦ by
    rw [isOpen_iff]; intro f hf; exact ⟨1, fun g hg ↦ (hg 0 Nat.zero_lt_one).trans hf⟩
  have hUcov : (⋃ a, U a) = Set.univ := by
    ext f; simp only [mem_iUnion, mem_univ, iff_true]; exact ⟨f.toSeq 0, rfl⟩
  obtain ⟨J, hJmk, hJcov⟩ :=
    exists_indexed_subcover_of_lindelofDegree_le le_rfl hUopen hUcov
  have hJuniv : J = Set.univ := by
    ext a; simp only [mem_univ, iff_true]
    have ha : (⟨fun _ ↦ a⟩ : BaireSpace κ) ∈ ⋃ b ∈ J, U b := hJcov.symm ▸ mem_univ _
    obtain ⟨b, hbJ, hbmem⟩ := mem_iUnion₂.mp ha
    have : a = b := hbmem
    rwa [this]
  calc
    κ = #κ.out := (Cardinal.mk_out κ).symm
    _ = #J := by rw [hJuniv, Cardinal.mk_univ]
    _ ≤ lindelofDegree (BaireSpace κ) := by simpa using hJmk

end BaireSpace

/-- `BaireSpace κ` for `ℵ₀ ≤ κ` has exact Classic Six vector `![κ, κ, κ, κ, ℵ₀, κ ^ ℵ₀]`. -/
theorem classicSixVec_baireSpace {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    classicSixVec (BaireSpace κ) = ![κ, κ, κ, κ, (ℵ₀ : Cardinal.{0}), κ ^ (ℵ₀ : Cardinal.{0})] := by
  ext i; fin_cases i <;>
    simp [classicSixVec, BaireSpace.cellularity_eq hκ, BaireSpace.density_eq hκ,
      BaireSpace.weight_eq hκ, BaireSpace.lindelofDegree_eq hκ,
      BaireSpace.character_eq, BaireSpace.card_eq hκ]

/-- `AlexandroffDup (BaireSpace κ)` has exact Classic Six vector
`![κ ^ ℵ₀, κ ^ ℵ₀, κ ^ ℵ₀, κ, ℵ₀, κ ^ ℵ₀]`. -/
theorem classicSixVec_alexandroffDup_baireSpace {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    classicSixVec (AlexandroffDup (BaireSpace κ)) =
      ![κ ^ (ℵ₀ : Cardinal.{0}), κ ^ (ℵ₀ : Cardinal.{0}), κ ^ (ℵ₀ : Cardinal.{0}),
        κ, (ℵ₀ : Cardinal.{0}), κ ^ (ℵ₀ : Cardinal.{0})] := by
  have : Infinite (BaireSpace κ) := BaireSpace.infinite hκ
  have hle : κ ≤ κ ^ (ℵ₀ : Cardinal.{0}) := by
    calc κ = κ ^ (1 : Cardinal.{0}) := (Cardinal.power_one κ).symm
      _ ≤ κ ^ (ℵ₀ : Cardinal.{0}) :=
        Cardinal.power_le_power_left (lt_of_lt_of_le Cardinal.aleph0_pos hκ).ne' one_le_aleph0
  have hwAD : weight (AlexandroffDup (BaireSpace κ)) = κ ^ (ℵ₀ : Cardinal.{0}) := by
    rw [AlexandroffDup.weight_eq, BaireSpace.card_eq hκ, BaireSpace.weight_eq hκ, max_eq_left hle]
  ext i; fin_cases i <;>
    simp [classicSixVec, AlexandroffDup.cellularity_eq, AlexandroffDup.density_eq,
      hwAD, AlexandroffDup.lindelofDegree_eq,
      AlexandroffDup.character_eq, AlexandroffDup.card_eq,
      BaireSpace.card_eq hκ, BaireSpace.lindelofDegree_eq hκ, BaireSpace.character_eq]

/-- `PixleyRoy (BaireSpace κ) ⊕ DiscreteCard κ` has exact Classic Six vector
`![κ, κ ^ ℵ₀, κ ^ ℵ₀, κ ^ ℵ₀, ℵ₀, κ ^ ℵ₀]`. -/
theorem classicSixVec_pixleyRoy_baireSpace_sum_discrete {κ : Cardinal.{0}}
    (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    classicSixVec (PixleyRoy (BaireSpace κ) ⊕ DiscreteCard κ) =
      ![κ, κ ^ (ℵ₀ : Cardinal.{0}), κ ^ (ℵ₀ : Cardinal.{0}),
        κ ^ (ℵ₀ : Cardinal.{0}), (ℵ₀ : Cardinal.{0}), κ ^ (ℵ₀ : Cardinal.{0})] := by
  have : Infinite (BaireSpace κ) := BaireSpace.infinite hκ
  have : Infinite (PixleyRoy (BaireSpace κ)) := PixleyRoy.infinite
  have : Infinite (DiscreteCard κ) := DiscreteCard.infinite hκ
  have hle : κ ≤ κ ^ (ℵ₀ : Cardinal.{0}) := by
    calc κ = κ ^ (1 : Cardinal.{0}) := (Cardinal.power_one κ).symm
      _ ≤ κ ^ (ℵ₀ : Cardinal.{0}) :=
        Cardinal.power_le_power_left (lt_of_lt_of_le Cardinal.aleph0_pos hκ).ne' one_le_aleph0
  have hcPR : cellularity (PixleyRoy (BaireSpace κ)) ≤ κ :=
    (PixleyRoy.cellularity_le (X := BaireSpace κ)).trans (BaireSpace.weight_eq hκ).le
  have hwPR : weight (PixleyRoy (BaireSpace κ)) = κ ^ (ℵ₀ : Cardinal.{0}) := by
    rw [PixleyRoy.weight_eq_of_weight_le_card
        (by rw [BaireSpace.weight_eq hκ, BaireSpace.card_eq hκ]; exact hle),
      BaireSpace.card_eq hκ]
  have hχPR : character (PixleyRoy (BaireSpace κ)) = (ℵ₀ : Cardinal.{0}) :=
    PixleyRoy.character_eq_aleph0 BaireSpace.character_eq
  ext i; rw [classicSixVec_sum]; fin_cases i <;>
    simp [classicSixVec, PixleyRoy.density_eq, PixleyRoy.lindelofDegree_eq, PixleyRoy.card_eq,
      hwPR, hχPR, BaireSpace.card_eq hκ, DiscreteCard.cellularity_eq hκ,
      DiscreteCard.density_eq hκ, DiscreteCard.weight_eq hκ, DiscreteCard.lindelofDegree_eq hκ,
      DiscreteCard.character_eq, DiscreteCard.card_eq hκ, max_eq_right hcPR, max_eq_left hle]

/-! ### Family 19: Tree Space (`TreeSpace κ`, higher-cardinal Niemytzki/Mrówka–Isbell) -/

/-- `TreeSpace κ` has isolated finite-prefix nodes `Σ n : ℕ, Fin n → κ.out` and closed discrete
infinite branches `ℕ → κ.out` whose neighbourhoods contain tails of their prefixes.
First-countable (`χ = ℵ₀`) with `c = d = κ` and `w = L = card = κ ^ ℵ₀`. -/
structure TreeSpace (κ : Cardinal.{0}) : Type where
  /-- Either a finite node or an infinite branch. -/
  toSum : (Σ n : ℕ, Fin n → κ.out) ⊕ (ℕ → κ.out)

namespace TreeSpace

/-- A finite-prefix isolated node. -/
def node {κ : Cardinal.{0}} (p : Σ n : ℕ, Fin n → κ.out) : TreeSpace κ := ⟨Sum.inl p⟩

/-- An infinite branch point. -/
def branch {κ : Cardinal.{0}} (f : ℕ → κ.out) : TreeSpace κ := ⟨Sum.inr f⟩

theorem node_injective {κ : Cardinal.{0}} : Injective (node (κ := κ)) := fun _ _ h ↦
  Sum.inl_injective (congrArg toSum h)

theorem branch_injective {κ : Cardinal.{0}} : Injective (branch (κ := κ)) := fun _ _ h ↦
  Sum.inr_injective (congrArg toSum h)

theorem node_ne_branch {κ : Cardinal.{0}} (p : Σ n : ℕ, Fin n → κ.out) (f : ℕ → κ.out) :
    node p ≠ branch f := by
  intro h; cases congrArg toSum h

/-- The `n`-th tail neighbourhood of a branch `f`. -/
def tail {κ : Cardinal.{0}} (f : ℕ → κ.out) (n : ℕ) : Set (TreeSpace κ) :=
  insert (branch f) {x | ∃ k ≥ n, x = node ⟨k, fun i ↦ f i.val⟩}

instance (κ : Cardinal.{0}) : TopologicalSpace (TreeSpace κ) where
  IsOpen U := ∀ f : ℕ → κ.out, branch f ∈ U → ∃ n : ℕ, tail f n ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter U₁ U₂ h₁ h₂ f hf := by
    obtain ⟨n₁, hn₁⟩ := h₁ f hf.1
    obtain ⟨n₂, hn₂⟩ := h₂ f hf.2
    refine ⟨max n₁ n₂, fun x hx ↦ ?_⟩
    rcases hx with rfl | ⟨k, hk, rfl⟩
    · exact hf
    · exact ⟨hn₁ (Or.inr ⟨k, le_of_max_le_left hk, rfl⟩),
        hn₂ (Or.inr ⟨k, le_of_max_le_right hk, rfl⟩)⟩
  isOpen_sUnion S hS f hf := by
    rcases mem_sUnion.mp hf with ⟨U, hUS, hfU⟩
    obtain ⟨n, hn⟩ := hS U hUS f hfU
    exact ⟨n, hn.trans (subset_sUnion_of_mem hUS)⟩

theorem isOpen_iff {κ : Cardinal.{0}} {U : Set (TreeSpace κ)} :
    IsOpen U ↔ ∀ f : ℕ → κ.out, branch f ∈ U → ∃ n : ℕ, tail f n ⊆ U := Iff.rfl

theorem isOpen_singleton_node {κ : Cardinal.{0}} (p : Σ n : ℕ, Fin n → κ.out) :
    IsOpen ({node p} : Set (TreeSpace κ)) := by
  rw [isOpen_iff]; intro f hf; exact absurd (mem_singleton_iff.mp hf).symm (node_ne_branch _ _)

theorem isOpen_tail {κ : Cardinal.{0}} (f : ℕ → κ.out) (n : ℕ) : IsOpen (tail f n) := by
  rw [isOpen_iff]
  intro g hg
  rcases hg with hEq | ⟨k, _, hEq⟩
  · have : g = f := branch_injective hEq
    subst this; exact ⟨n, Subset.rfl⟩
  · exact absurd hEq.symm (node_ne_branch _ _)

instance (κ : Cardinal.{0}) : T2Space (TreeSpace κ) where
  t2 x y hne := by
    rcases x with ⟨p₁ | f₁⟩ <;> rcases y with ⟨p₂ | f₂⟩
    · exact ⟨{node p₁}, {node p₂}, isOpen_singleton_node p₁, isOpen_singleton_node p₂, rfl, rfl,
        Set.disjoint_singleton.mpr hne⟩
    · refine ⟨{node p₁}, tail f₂ (p₁.1 + 1), isOpen_singleton_node p₁, isOpen_tail f₂ (p₁.1 + 1),
        rfl, mem_insert _ _, ?_⟩
      rw [Set.disjoint_singleton_left]
      rintro (h | ⟨k, hk, hEq⟩)
      · exact node_ne_branch _ _ h
      · have : p₁.1 = k := congrArg Sigma.fst (node_injective hEq)
        omega
    · refine ⟨tail f₁ (p₂.1 + 1), {node p₂}, isOpen_tail f₁ (p₂.1 + 1), isOpen_singleton_node p₂,
        mem_insert _ _, rfl, ?_⟩
      rw [Set.disjoint_singleton_right]
      rintro (h | ⟨k, hk, hEq⟩)
      · exact node_ne_branch _ _ h
      · have : p₂.1 = k := congrArg Sigma.fst (node_injective hEq)
        omega
    · have hex : ∃ m : ℕ, f₁ m ≠ f₂ m := by
        by_contra hall; push Not at hall
        exact hne (by congr 1; exact congrArg Sum.inr (funext hall))
      obtain ⟨m, hm⟩ := hex
      refine ⟨tail f₁ (m + 1), tail f₂ (m + 1), isOpen_tail f₁ (m + 1), isOpen_tail f₂ (m + 1),
        mem_insert _ _, mem_insert _ _, ?_⟩
      rw [Set.disjoint_left]
      rintro _ (rfl | ⟨k₁, hk₁, rfl⟩) (h | ⟨k₂, hk₂, hEq⟩)
      · exact hne h
      · exact node_ne_branch _ _ hEq.symm
      · exact node_ne_branch _ _ h
      · have hsig := node_injective hEq
        have hk : k₁ = k₂ := congrArg Sigma.fst hsig
        subst hk
        have hfun : (fun i : Fin k₁ ↦ f₁ i.val) = (fun i : Fin k₁ ↦ f₂ i.val) :=
          eq_of_heq (Sigma.ext_iff.mp hsig).2
        exact hm (congrFun hfun ⟨m, hk₁⟩)

theorem infinite {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) : Infinite (TreeSpace κ) := by
  have : Infinite κ.out := by rw [← Cardinal.aleph0_le_mk_iff, Cardinal.mk_out]; exact hκ
  exact Infinite.of_injective (fun a : κ.out ↦ branch fun _ ↦ a) fun _ _ h ↦
    congrFun (branch_injective h) 0

theorem mk_nodes {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    #(Σ n : ℕ, Fin n → κ.out) = κ := by
  refine le_antisymm ?_ ?_
  · calc
      #(Σ n : ℕ, Fin n → κ.out) = Cardinal.sum (fun n : ℕ ↦ #(Fin n → κ.out)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : ℕ ↦ κ) := by
        refine Cardinal.sum_le_sum _ _ fun n ↦ ?_
        rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id,
          Cardinal.mk_out, Cardinal.mk_fintype, Fintype.card_fin]
        exact Cardinal.power_nat_le hκ
      _ = (ℵ₀ : Cardinal.{0}) * κ := by
        rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
      _ = κ := (Cardinal.mul_eq_max le_rfl hκ).trans (max_eq_right hκ)
  · calc
      κ = #κ.out := (Cardinal.mk_out κ).symm
      _ ≤ #(Σ n : ℕ, Fin n → κ.out) :=
        Cardinal.mk_le_of_injective (f := fun a : κ.out ↦ (⟨1, fun _ ↦ a⟩ : Σ n : ℕ, Fin n → κ.out))
          fun a b h ↦ by
            have := eq_of_heq (Sigma.ext_iff.mp h).2
            exact congrFun this ⟨0, Nat.zero_lt_one⟩

theorem card_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    card (TreeSpace κ) = κ ^ (ℵ₀ : Cardinal.{0}) := by
  have : Infinite (TreeSpace κ) := infinite hκ
  have hle : κ ≤ κ ^ (ℵ₀ : Cardinal.{0}) := by
    calc κ = κ ^ (1 : Cardinal.{0}) := (Cardinal.power_one κ).symm
      _ ≤ κ ^ (ℵ₀ : Cardinal.{0}) :=
        Cardinal.power_le_power_left (lt_of_lt_of_le Cardinal.aleph0_pos hκ).ne' one_le_aleph0
  have hpowInf : (ℵ₀ : Cardinal.{0}) ≤ κ ^ (ℵ₀ : Cardinal.{0}) := hκ.trans hle
  rw [card_eq_mk]
  have e : TreeSpace κ ≃ (Σ n : ℕ, Fin n → κ.out) ⊕ (ℕ → κ.out) :=
    ⟨toSum, TreeSpace.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, mk_nodes hκ,
    Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id,
    Cardinal.mk_out, Cardinal.mk_nat, Cardinal.add_eq_max hκ, max_eq_right hle]

theorem dense_nodes (κ : Cardinal.{0}) : Dense (range (node (κ := κ))) := by
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hxU⟩
  rcases x with ⟨p | f⟩
  · exact ⟨node p, hxU, ⟨p, rfl⟩⟩
  · obtain ⟨n, hn⟩ := isOpen_iff.mp hU f hxU
    exact ⟨node ⟨n, fun i ↦ f i.val⟩, hn (Or.inr ⟨n, le_rfl, rfl⟩), ⟨⟨n, fun i ↦ f i.val⟩, rfl⟩⟩

theorem cellularity_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    cellularity (TreeSpace κ) = κ := by
  have hd : density (TreeSpace κ) ≤ κ := by
    have hmk : #(range (node (κ := κ))) = κ := by
      rw [Cardinal.mk_range_eq _ node_injective, mk_nodes hκ]
    exact (density_le_of_dense (dense_nodes κ)).trans (by rw [hmk, max_eq_right hκ])
  refine le_antisymm ((cellularity_le_density _).trans hd) ?_
  let φ : (Σ n : ℕ, Fin n → κ.out) → Set (TreeSpace κ) := fun p ↦ {node p}
  have hopen : ∀ u ∈ range φ, IsOpen u ∧ u.Nonempty := by
    rintro _ ⟨p, rfl⟩; exact ⟨isOpen_singleton_node p, ⟨node p, rfl⟩⟩
  have hpw : (range φ).PairwiseDisjoint id := by
    rintro _ ⟨p, rfl⟩ _ ⟨q, rfl⟩ hne
    rw [Function.onFun, id_eq, id_eq, Set.disjoint_singleton]
    exact fun h ↦ hne (by rw [node_injective h])
  have hinj : Injective φ := fun _ _ h ↦ node_injective (Set.singleton_eq_singleton_iff.mp h)
  calc
    κ = #(Σ n : ℕ, Fin n → κ.out) := (mk_nodes hκ).symm
    _ = #(range φ) := (Cardinal.mk_range_eq φ hinj).symm
    _ ≤ cellularity (TreeSpace κ) := mk_le_cellularity hopen hpw

theorem density_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    density (TreeSpace κ) = κ := by
  have hmk : #(range (node (κ := κ))) = κ := by
    rw [Cardinal.mk_range_eq _ node_injective, mk_nodes hκ]
  exact le_antisymm
    ((density_le_of_dense (dense_nodes κ)).trans (by rw [hmk, max_eq_right hκ]))
    ((cellularity_eq hκ).ge.trans (cellularity_le_density _))

theorem character_eq {κ : Cardinal.{0}} : character (TreeSpace κ) = (ℵ₀ : Cardinal.{0}) := by
  refine le_antisymm ?_ (aleph0_le_character _)
  rw [character_le_iff le_rfl]
  rintro ⟨p | f⟩
  · have hopen : ∀ W ∈ ({({node p} : Set (TreeSpace κ))} : Set _), IsOpen W ∧ node p ∈ W := by
      rintro _ rfl; exact ⟨isOpen_singleton_node p, rfl⟩
    have hbase : ∀ W : Set (TreeSpace κ), IsOpen W → node p ∈ W →
        ∃ B ∈ ({({node p} : Set (TreeSpace κ))} : Set _), B ⊆ W :=
      fun W _ hmem ↦ ⟨{node p}, rfl, Set.singleton_subset_iff.mpr hmem⟩
    exact ⟨{({node p} : Set (TreeSpace κ))}, hopen, hbase,
      by rw [Cardinal.mk_singleton]; exact one_le_aleph0⟩
  · let ℬ : Set (Set (TreeSpace κ)) := range (tail f)
    have hopen : ∀ W ∈ ℬ, IsOpen W ∧ branch f ∈ W := by
      rintro _ ⟨n, rfl⟩; exact ⟨isOpen_tail f n, mem_insert _ _⟩
    have hbase : ∀ W : Set (TreeSpace κ), IsOpen W → branch f ∈ W → ∃ B ∈ ℬ, B ⊆ W := by
      intro W hW hfW
      obtain ⟨n, hn⟩ := isOpen_iff.mp hW f hfW
      exact ⟨tail f n, ⟨n, rfl⟩, hn⟩
    exact ⟨ℬ, hopen, hbase, Cardinal.mk_range_le.trans (by rw [Cardinal.mk_nat])⟩

theorem lindelofDegree_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    lindelofDegree (TreeSpace κ) = κ ^ (ℵ₀ : Cardinal.{0}) := by
  refine le_antisymm ((lindelofDegree_le_card _).trans (card_eq hκ).le) ?_
  let U : Option (ℕ → κ.out) → Set (TreeSpace κ)
    | none => range node
    | some f => tail f 0
  have hUopen : ∀ i, IsOpen (U i) := by
    rintro (_ | f)
    · rw [isOpen_iff]; rintro g ⟨p, hEq⟩; exact absurd hEq (node_ne_branch _ _)
    · exact isOpen_tail f 0
  have hUcov : (⋃ i, U i) = Set.univ := by
    ext x; simp only [mem_iUnion, mem_univ, iff_true]
    rcases x with ⟨p | f⟩
    · exact ⟨none, ⟨p, rfl⟩⟩
    · exact ⟨some f, mem_insert _ _⟩
  obtain ⟨J, hJmk, hJcov⟩ :=
    exists_indexed_subcover_of_lindelofDegree_le le_rfl hUopen hUcov
  have hmust : ∀ f : ℕ → κ.out, some f ∈ J := by
    intro f
    have hf : branch f ∈ ⋃ j ∈ J, U j := hJcov.symm ▸ mem_univ _
    obtain ⟨j, hjJ, hjmem⟩ := mem_iUnion₂.mp hf
    rcases j with _ | g
    · rcases hjmem with ⟨p, hEq⟩; exact absurd hEq (node_ne_branch _ _)
    · rcases hjmem with hEq | ⟨k, _, hEq⟩
      · have : f = g := branch_injective hEq
        rwa [this]
      · exact absurd hEq.symm (node_ne_branch _ _)
  calc
    κ ^ (ℵ₀ : Cardinal.{0}) = #(ℕ → κ.out) := by
      rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.mk_out, Cardinal.mk_nat]
    _ ≤ #J := Cardinal.mk_le_of_injective (f := fun f ↦ (⟨some f, hmust f⟩ : J)) fun _ _ h ↦
      Option.some_injective _ (congrArg Subtype.val h)
    _ ≤ lindelofDegree (TreeSpace κ) := by simpa using hJmk

theorem weight_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    weight (TreeSpace κ) = κ ^ (ℵ₀ : Cardinal.{0}) := by
  have hpowInf : (ℵ₀ : Cardinal.{0}) ≤ κ ^ (ℵ₀ : Cardinal.{0}) := by
    calc (ℵ₀ : Cardinal.{0}) ≤ κ := hκ
      _ = κ ^ (1 : Cardinal.{0}) := (Cardinal.power_one κ).symm
      _ ≤ κ ^ (ℵ₀ : Cardinal.{0}) :=
        Cardinal.power_le_power_left (lt_of_lt_of_le Cardinal.aleph0_pos hκ).ne' one_le_aleph0
  refine le_antisymm ?_ ((lindelofDegree_eq hκ).ge.trans (lindelofDegree_le_weight _))
  calc
    weight (TreeSpace κ) ≤ max (card (TreeSpace κ)) (character (TreeSpace κ)) :=
      weight_le_max_card_character _
    _ = κ ^ (ℵ₀ : Cardinal.{0}) := by
      rw [card_eq hκ, character_eq, max_eq_left hpowInf]

end TreeSpace

/-- `TreeSpace κ` for `ℵ₀ ≤ κ` has exact Classic Six vector
`![κ, κ, κ ^ ℵ₀, κ ^ ℵ₀, ℵ₀, κ ^ ℵ₀]`. -/
theorem classicSixVec_treeSpace {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    classicSixVec (TreeSpace κ) =
      ![κ, κ, κ ^ (ℵ₀ : Cardinal.{0}), κ ^ (ℵ₀ : Cardinal.{0}),
        (ℵ₀ : Cardinal.{0}), κ ^ (ℵ₀ : Cardinal.{0})] := by
  ext i; fin_cases i <;>
    simp [classicSixVec, TreeSpace.cellularity_eq hκ, TreeSpace.density_eq hκ,
      TreeSpace.weight_eq hκ, TreeSpace.lindelofDegree_eq hκ,
      TreeSpace.character_eq, TreeSpace.card_eq hκ]

/-! ### Family 20: Sorgenfrey–Baire Space (`SorgenfreyBaire κ`) -/

/-- Well-ordered coordinate type `κ.out × ℕ` with lexicographic order from `WellOrderingRel`
on `κ.out` and `<` on `ℕ`. Has cardinality `κ` (for `ℵ₀ ≤ κ`), is well-founded, and has no
maximum element (`(a, n) < (a, n + 1)`). -/
structure SorgCoord (κ : Cardinal.{0}) : Type where
  /-- First coordinate in `κ.out`. -/
  fst : κ.out
  /-- Second coordinate in `ℕ`. -/
  snd : ℕ

namespace SorgCoord

/-- Strict lexicographic well-order on `SorgCoord κ`. -/
def lt {κ : Cardinal.{0}} (x y : SorgCoord κ) : Prop :=
  WellOrderingRel x.fst y.fst ∨ (x.fst = y.fst ∧ x.snd < y.snd)

/-- Non-strict lexicographic well-order on `SorgCoord κ`. -/
def le {κ : Cardinal.{0}} (x y : SorgCoord κ) : Prop :=
  x = y ∨ lt x y

theorem lt_irrefl' {κ : Cardinal.{0}} (x : SorgCoord κ) : ¬ lt x x := by
  rintro (h | ⟨_, h⟩)
  · exact irrefl x.fst h
  · exact Nat.lt_irrefl _ h

theorem lt_trans' {κ : Cardinal.{0}} {x y z : SorgCoord κ} (h1 : lt x y) (h2 : lt y z) :
    lt x z := by
  rcases h1 with h1 | ⟨he1, hlt1⟩
  · rcases h2 with h2 | ⟨he2, _⟩
    · exact Or.inl (_root_.trans h1 h2)
    · exact Or.inl (he2 ▸ h1)
  · rcases h2 with h2 | ⟨he2, hlt2⟩
    · exact Or.inl (he1.symm ▸ h2)
    · exact Or.inr ⟨he1.trans he2, hlt1.trans hlt2⟩

theorem lt_trichotomy' {κ : Cardinal.{0}} (x y : SorgCoord κ) : lt x y ∨ x = y ∨ lt y x := by
  rcases trichotomous (r := WellOrderingRel) x.fst y.fst with h | he | h
  · exact Or.inl (Or.inl h)
  · rcases lt_trichotomy x.snd y.snd with h2 | he2 | h2
    · exact Or.inl (Or.inr ⟨he, h2⟩)
    · refine Or.inr (Or.inl ?_)
      cases x; cases y; simp only at he he2; subst he; subst he2; rfl
    · exact Or.inr (Or.inr (Or.inr ⟨he.symm, h2⟩))
  · exact Or.inr (Or.inr (Or.inl h))

noncomputable instance (κ : Cardinal.{0}) : LinearOrder (SorgCoord κ) := by
  classical
  refine
    { le := le
      lt := lt
      le_refl := fun _ ↦ Or.inl rfl
      le_trans := fun _ _ _ h1 h2 ↦ by
        rcases h1 with rfl | h1
        · exact h2
        · rcases h2 with rfl | h2
          · exact Or.inr h1
          · exact Or.inr (lt_trans' h1 h2)
      lt_iff_le_not_ge := fun x y ↦ by
        constructor
        · intro h; refine ⟨Or.inr h, ?_⟩
          rintro (rfl | h2)
          · exact lt_irrefl' y h
          · exact lt_irrefl' x (lt_trans' h h2)
        · rintro ⟨rfl | h, hnot⟩
          · exact absurd (Or.inl rfl) hnot
          · exact h
      le_antisymm := fun x y h1 h2 ↦ by
        rcases h1 with rfl | h1
        · rfl
        · rcases h2 with rfl | h2
          · rfl
          · exact absurd (lt_trans' h1 h2) (lt_irrefl' x)
      le_total := fun x y ↦ by
        rcases lt_trichotomy' x y with h | rfl | h
        · exact Or.inl (Or.inr h)
        · exact Or.inl (Or.inl rfl)
        · exact Or.inr (Or.inr h)
      toDecidableLE := Classical.decRel _ }

theorem wellFounded_lt {κ : Cardinal.{0}} : WellFounded (lt (κ := κ)) := by
  have hwf1 : WellFounded (WellOrderingRel (α := κ.out)) :=
    (inferInstance : IsWellOrder κ.out WellOrderingRel).wf
  have hwf : WellFounded (Prod.Lex (WellOrderingRel (α := κ.out)) (· < ·)) :=
    WellFounded.prod_lex hwf1 Nat.lt_wfRel.wf
  refine Subrelation.wf (r := InvImage (Prod.Lex (WellOrderingRel (α := κ.out)) (· < ·))
      (fun x : SorgCoord κ ↦ (x.fst, x.snd))) ?_ (InvImage.wf _ hwf)
  rintro ⟨a₁, n₁⟩ ⟨a₂, n₂⟩ (h | ⟨he, hlt⟩)
  · exact Prod.Lex.left _ _ h
  · dsimp only at he hlt; subst he
    exact Prod.Lex.right _ hlt

instance (κ : Cardinal.{0}) : WellFoundedLT (SorgCoord κ) :=
  ⟨(wellFounded_lt (κ := κ)).apply⟩

theorem exists_gt {κ : Cardinal.{0}} (x : SorgCoord κ) : ∃ y : SorgCoord κ, x < y :=
  ⟨⟨x.fst, x.snd + 1⟩, Or.inr ⟨rfl, Nat.lt_succ_self x.snd⟩⟩

theorem mk_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) : #(SorgCoord κ) = κ := by
  have e : SorgCoord κ ≃ κ.out × ℕ :=
    ⟨fun x ↦ (x.fst, x.snd), fun p ↦ ⟨p.1, p.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
    Cardinal.mk_out, Cardinal.mk_nat, Cardinal.mul_eq_max hκ le_rfl, max_eq_left hκ]

end SorgCoord

/-- `SorgenfreyBaire κ` is `ℕ → SorgCoord κ` with the lexicographic right-half-open topology:
basic neighbourhoods of `f` are `{g | (∀ i < n, g i = f i) ∧ f ≤_lex g}`.
First-countable (`χ = ℵ₀`) with `c = d = L = κ` and `w = card = κ ^ ℵ₀`. -/
structure SorgenfreyBaire (κ : Cardinal.{0}) : Type where
  /-- The underlying `ℕ`-sequence into `SorgCoord κ`. -/
  toSeq : ℕ → SorgCoord κ

namespace SorgenfreyBaire

theorem toSeq_injective {κ : Cardinal.{0}} : Injective (toSeq (κ := κ)) := by
  rintro ⟨f⟩ ⟨g⟩ h; cases h; rfl

/-- Strict lexicographic order on `ℕ → α`. -/
def lexLt {α : Type*} [LT α] (f g : ℕ → α) : Prop :=
  ∃ n : ℕ, (∀ i < n, f i = g i) ∧ f n < g n

/-- Non-strict lexicographic order on `ℕ → α`. -/
def lexLe {α : Type*} [LT α] (f g : ℕ → α) : Prop :=
  f = g ∨ lexLt f g

theorem lexLe_refl {α : Type*} [LT α] (f : ℕ → α) : lexLe f f := Or.inl rfl

theorem lexLt_trans {α : Type*} [LinearOrder α] {f g h : ℕ → α}
    (h1 : lexLt f g) (h2 : lexLt g h) : lexLt f h := by
  obtain ⟨n₁, heq₁, hlt₁⟩ := h1
  obtain ⟨n₂, heq₂, hlt₂⟩ := h2
  rcases lt_trichotomy n₁ n₂ with hlt | rfl | hgt
  · exact ⟨n₁, fun i hi ↦ (heq₁ i hi).trans (heq₂ i (hi.trans hlt)),
      heq₂ n₁ hlt ▸ hlt₁⟩
  · exact ⟨n₁, fun i hi ↦ (heq₁ i hi).trans (heq₂ i hi), hlt₁.trans hlt₂⟩
  · exact ⟨n₂, fun i hi ↦ (heq₁ i (hi.trans hgt)).trans (heq₂ i hi),
      (heq₁ n₂ hgt).symm ▸ hlt₂⟩

theorem lexLe_trans {α : Type*} [LinearOrder α] {f g h : ℕ → α}
    (h1 : lexLe f g) (h2 : lexLe g h) : lexLe f h := by
  rcases h1 with rfl | h1
  · exact h2
  · rcases h2 with rfl | h2
    · exact Or.inr h1
    · exact Or.inr (lexLt_trans h1 h2)

theorem lexLe_antisymm {α : Type*} [LinearOrder α] {f g : ℕ → α}
    (h1 : lexLe f g) (h2 : lexLe g f) : f = g := by
  rcases h1 with rfl | h1
  · rfl
  · rcases h2 with rfl | h2
    · rfl
    · obtain ⟨n, _, hlt⟩ := lexLt_trans h1 h2
      exact absurd hlt (lt_irrefl _)

/-- Basic right-half-open cylinder `{g | (∀ i < n, g i = f i) ∧ f ≤_lex g}`. -/
def rcyl {κ : Cardinal.{0}} (f : SorgenfreyBaire κ) (n : ℕ) : Set (SorgenfreyBaire κ) :=
  {g | (∀ i < n, g.toSeq i = f.toSeq i) ∧ lexLe f.toSeq g.toSeq}

instance (κ : Cardinal.{0}) : TopologicalSpace (SorgenfreyBaire κ) where
  IsOpen U := ∀ f ∈ U, ∃ n : ℕ, rcyl f n ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter U₁ U₂ h₁ h₂ f hf := by
    obtain ⟨n₁, hn₁⟩ := h₁ f hf.1
    obtain ⟨n₂, hn₂⟩ := h₂ f hf.2
    exact ⟨max n₁ n₂, fun g hg ↦
      ⟨hn₁ ⟨fun i hi ↦ hg.1 i (lt_of_lt_of_le hi (le_max_left _ _)), hg.2⟩,
       hn₂ ⟨fun i hi ↦ hg.1 i (lt_of_lt_of_le hi (le_max_right _ _)), hg.2⟩⟩⟩
  isOpen_sUnion S hS f hf := by
    rcases mem_sUnion.mp hf with ⟨U, hUS, hfU⟩
    obtain ⟨n, hn⟩ := hS U hUS f hfU
    exact ⟨n, hn.trans (subset_sUnion_of_mem hUS)⟩

theorem isOpen_iff {κ : Cardinal.{0}} {U : Set (SorgenfreyBaire κ)} :
    IsOpen U ↔ ∀ f ∈ U, ∃ n : ℕ, rcyl f n ⊆ U := Iff.rfl

theorem isOpen_rcyl {κ : Cardinal.{0}} (f : SorgenfreyBaire κ) (n : ℕ) : IsOpen (rcyl f n) := by
  rw [isOpen_iff]
  intro g hg
  exact ⟨n, fun h hh ↦ ⟨fun i hi ↦ (hh.1 i hi).trans (hg.1 i hi), lexLe_trans hg.2 hh.2⟩⟩

instance (κ : Cardinal.{0}) : T2Space (SorgenfreyBaire κ) where
  t2 f g hne := by
    have hex : ∃ n : ℕ, f.toSeq n ≠ g.toSeq n := by
      by_contra hall; push Not at hall
      exact hne (toSeq_injective (funext hall))
    obtain ⟨n, hn⟩ := hex
    refine ⟨rcyl f (n + 1), rcyl g (n + 1), isOpen_rcyl f (n + 1), isOpen_rcyl g (n + 1),
      ⟨fun _ _ ↦ rfl, lexLe_refl _⟩, ⟨fun _ _ ↦ rfl, lexLe_refl _⟩, ?_⟩
    rw [Set.disjoint_left]
    intro h hf hg
    exact hn ((hf.1 n (Nat.lt_succ_self n)).symm.trans (hg.1 n (Nat.lt_succ_self n)))

theorem infinite {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    Infinite (SorgenfreyBaire κ) := by
  have : Infinite (SorgCoord κ) := by
    rw [← Cardinal.aleph0_le_mk_iff, SorgCoord.mk_eq hκ]; exact hκ
  exact Infinite.of_injective (fun a : SorgCoord κ ↦ ⟨fun _ ↦ a⟩) fun _ _ h ↦
    congrFun (congrArg toSeq h) 0

theorem card_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    card (SorgenfreyBaire κ) = κ ^ (ℵ₀ : Cardinal.{0}) := by
  have : Infinite (SorgenfreyBaire κ) := infinite hκ
  rw [card_eq_mk]
  have e : SorgenfreyBaire κ ≃ (ℕ → SorgCoord κ) :=
    ⟨toSeq, SorgenfreyBaire.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id,
    SorgCoord.mk_eq hκ, Cardinal.mk_nat]

theorem character_eq {κ : Cardinal.{0}} : character (SorgenfreyBaire κ) = (ℵ₀ : Cardinal.{0}) := by
  refine le_antisymm ?_ (aleph0_le_character _)
  rw [character_le_iff le_rfl]
  intro f
  let ℬ : Set (Set (SorgenfreyBaire κ)) := range (rcyl f)
  have hopen : ∀ W ∈ ℬ, IsOpen W ∧ f ∈ W := by
    rintro _ ⟨n, rfl⟩; exact ⟨isOpen_rcyl f n, ⟨fun _ _ ↦ rfl, lexLe_refl _⟩⟩
  have hbase : ∀ W : Set (SorgenfreyBaire κ), IsOpen W → f ∈ W → ∃ B ∈ ℬ, B ⊆ W := by
    intro W hW hfW
    obtain ⟨n, hn⟩ := isOpen_iff.mp hW f hfW
    exact ⟨rcyl f n, ⟨n, rfl⟩, hn⟩
  exact ⟨ℬ, hopen, hbase, Cardinal.mk_range_le.trans (by rw [Cardinal.mk_nat])⟩

theorem density_le {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    density (SorgenfreyBaire κ) ≤ κ := by
  have : Nonempty κ.out := Cardinal.mk_ne_zero_iff.mp
    (by rw [Cardinal.mk_out]; exact (lt_of_lt_of_le Cardinal.aleph0_pos hκ).ne')
  let zeroPt : SorgCoord κ := ⟨Classical.choice ‹Nonempty κ.out›, 0⟩
  let D : Set (SorgenfreyBaire κ) :=
    range fun p : (Σ n : ℕ, Fin n → SorgCoord κ) ↦
      ⟨fun i ↦ if h : i < p.1 then p.2 ⟨i, h⟩ else zeroPt⟩
  have hDdense : Dense D := by
    rw [dense_iff_inter_open]
    intro U hU ⟨f, hfU⟩
    obtain ⟨n, hn⟩ := isOpen_iff.mp hU f hfU
    obtain ⟨b, hb⟩ := SorgCoord.exists_gt (f.toSeq n)
    let p : Σ m : ℕ, Fin m → SorgCoord κ :=
      ⟨n + 1, fun i ↦ if hi : i.val < n then f.toSeq i.val else b⟩
    let g : SorgenfreyBaire κ := ⟨fun i ↦ if h : i < p.1 then p.2 ⟨i, h⟩ else zeroPt⟩
    have hg : g ∈ rcyl f n := by
      refine ⟨fun i hi ↦ ?_, Or.inr ⟨n, fun i hi ↦ ?_, ?_⟩⟩
      · have h1 : i < n + 1 := Nat.lt_succ_of_lt hi
        simp [g, p, h1, hi]
      · have h1 : i < n + 1 := Nat.lt_succ_of_lt hi
        simp [g, p, h1, hi]
      · simp [g, p, Nat.lt_succ_self n, hb]
    exact ⟨g, hn hg, ⟨p, rfl⟩⟩
  have hDmk : #D ≤ κ := by
    calc
      #D ≤ #(Σ n : ℕ, Fin n → SorgCoord κ) := Cardinal.mk_range_le
      _ = Cardinal.sum (fun n : ℕ ↦ #(Fin n → SorgCoord κ)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : ℕ ↦ κ) := by
        refine Cardinal.sum_le_sum _ _ fun n ↦ ?_
        rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id,
          SorgCoord.mk_eq hκ, Cardinal.mk_fintype, Fintype.card_fin]
        exact Cardinal.power_nat_le hκ
      _ = (ℵ₀ : Cardinal.{0}) * κ := by
        rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
      _ = κ := (Cardinal.mul_eq_max le_rfl hκ).trans (max_eq_right hκ)
  exact (density_le_of_dense hDdense).trans (max_le hκ hDmk)

theorem cellularity_ge {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    κ ≤ cellularity (SorgenfreyBaire κ) := by
  let φ : SorgCoord κ → Set (SorgenfreyBaire κ) := fun a ↦ {g | g.toSeq 0 = a}
  have hopen : ∀ u ∈ range φ, IsOpen u ∧ u.Nonempty := by
    rintro _ ⟨a, rfl⟩
    refine ⟨?_, ⟨⟨fun _ ↦ a⟩, rfl⟩⟩
    rw [isOpen_iff]
    intro f hf
    exact ⟨1, fun g hg ↦ (hg.1 0 Nat.zero_lt_one).trans hf⟩
  have hpw : (range φ).PairwiseDisjoint id := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
    rw [Function.onFun, id_eq, id_eq, Set.disjoint_left]
    intro g ha hb
    exact hne (by rw [show a = b from ha.symm.trans hb])
  have hinj : Injective φ := fun a b h ↦ by
    have : (⟨fun _ ↦ a⟩ : SorgenfreyBaire κ) ∈ φ b := h ▸ rfl
    exact this
  calc
    κ = #(SorgCoord κ) := (SorgCoord.mk_eq hκ).symm
    _ = #(range φ) := (Cardinal.mk_range_eq φ hinj).symm
    _ ≤ cellularity (SorgenfreyBaire κ) := mk_le_cellularity hopen hpw

theorem cellularity_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    cellularity (SorgenfreyBaire κ) = κ :=
  le_antisymm ((cellularity_le_density _).trans (density_le hκ)) (cellularity_ge hκ)

theorem density_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    density (SorgenfreyBaire κ) = κ :=
  le_antisymm (density_le hκ) ((cellularity_ge hκ).trans (cellularity_le_density _))

/-- Helper step for `exists_countable_coinitial`: minimum of the `n`-th coordinate of a nonempty
subset `S ⊆ (ℕ → α)` for a well-founded linear order `α`. -/
private theorem exists_min_coord {α : Type} [LinearOrder α] [WellFoundedLT α]
    (n : ℕ) (S : Set (ℕ → α)) (hS : S.Nonempty) :
    ∃ m : α, (∃ f ∈ S, f n = m) ∧ ∀ f ∈ S, m ≤ f n := by
  let T : Set α := (fun f : ℕ → α ↦ f n) '' S
  have hT : T.Nonempty := hS.image _
  obtain ⟨m, hmT, hmin⟩ := WellFounded.has_min wellFounded_lt T hT
  refine ⟨m, hmT, fun f hf ↦ ?_⟩
  by_contra hlt
  exact hmin (f n) ⟨f, hf, rfl⟩ (not_le.mp hlt)

/-- Recursive shrinking chain of subsets matching the pointwise lexicographic infimum up to `n`. -/
private noncomputable def coinitialChain {α : Type} [LinearOrder α] [WellFoundedLT α]
    (A : Set (ℕ → α)) (hA : A.Nonempty) : ℕ → {S : Set (ℕ → α) // S.Nonempty}
  | 0 => ⟨A, hA⟩
  | n + 1 =>
    let prev := coinitialChain A hA n
    let m := Classical.choose (exists_min_coord n prev.val prev.property)
    let hm := Classical.choose_spec (exists_min_coord n prev.val prev.property)
    ⟨{f ∈ prev.val | f n = m}, hm.1⟩

/-- Key well-ordering lemma: every nonempty set `A ⊆ (ℕ → α)` (for well-founded `LinearOrder α`)
admits a countable subset `C ⊆ A` that is coinitial for `lexLe` in `A`. -/
theorem exists_countable_coinitial {α : Type} [LinearOrder α] [WellFoundedLT α]
    (A : Set (ℕ → α)) (hA : A.Nonempty) :
    ∃ C : Set (ℕ → α), C ⊆ A ∧ #C ≤ (ℵ₀ : Cardinal.{0}) ∧
      ∀ f ∈ A, ∃ g ∈ C, lexLe g f := by
  classical
  let a : ℕ → α := fun n ↦
    Classical.choose
      (exists_min_coord n (coinitialChain A hA n).val (coinitialChain A hA n).property)
  have ha_spec : ∀ n, (∃ f ∈ (coinitialChain A hA n).val, f n = a n) ∧
      ∀ f ∈ (coinitialChain A hA n).val, a n ≤ f n :=
    fun n ↦ Classical.choose_spec
      (exists_min_coord n (coinitialChain A hA n).val (coinitialChain A hA n).property)
  have hbuild_sub : ∀ n, (coinitialChain A hA n).val ⊆ A := by
    intro n; induction n with
    | zero => exact Subset.rfl
    | succ n ih => exact fun f hf ↦ ih hf.1
  have hbuild_mem : ∀ n f, f ∈ (coinitialChain A hA n).val ↔ f ∈ A ∧ ∀ i < n, f i = a i := by
    intro n; induction n with
    | zero => intro f; simp [coinitialChain]
    | succ n ih =>
      intro f
      have hdef : f ∈ (coinitialChain A hA (n + 1)).val ↔
          f ∈ (coinitialChain A hA n).val ∧ f n = a n := Iff.rfl
      rw [hdef, ih f]
      constructor
      · rintro ⟨⟨hfA, hlt⟩, hEq⟩
        refine ⟨hfA, fun i hi ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | rfl
        · exact hlt i h
        · exact hEq
      · rintro ⟨hfA, hall⟩
        exact ⟨⟨hfA, fun i hi ↦ hall i (Nat.lt_succ_of_lt hi)⟩, hall n (Nat.lt_succ_self n)⟩
  choose w hw using fun n ↦ (coinitialChain A hA (n + 1)).property
  let C : Set (ℕ → α) := if a ∈ A then insert a (range w) else range w
  refine ⟨C, ?_, ?_, ?_⟩
  · by_cases ha : a ∈ A
    · simp only [C, ha, ↓reduceIte]
      refine Set.insert_subset ha ?_
      rintro _ ⟨n, rfl⟩; exact hbuild_sub (n + 1) (hw n)
    · simp only [C, ha, ↓reduceIte]
      rintro _ ⟨n, rfl⟩; exact hbuild_sub (n + 1) (hw n)
  · have hr : #(range w) ≤ (ℵ₀ : Cardinal.{0}) :=
      Cardinal.mk_range_le.trans (by rw [Cardinal.mk_nat])
    by_cases ha : a ∈ A
    · simp only [C, ha, ↓reduceIte]
      exact Cardinal.mk_insert_le.trans
        ((add_le_add hr le_rfl).trans (by
          rw [Cardinal.add_eq_max le_rfl, max_eq_left one_le_aleph0]))
    · simp only [C, ha, ↓reduceIte]; exact hr
  · intro f hfA
    by_cases hfa : f = a
    · subst hfa
      exact ⟨a, by simp [C, hfA], lexLe_refl a⟩
    · have hex : ∃ n : ℕ, f n ≠ a n := by
        by_contra hall; push Not at hall; exact hfa (funext hall)
      let k := Nat.find hex
      have hfk_ne : f k ≠ a k := Nat.find_spec hex
      have hfk_prev : ∀ i < k, f i = a i := fun i hi ↦ by
        by_contra hne; exact Nat.find_min hex hi hne
      have hf_in_k : f ∈ (coinitialChain A hA k).val := (hbuild_mem k f).mpr ⟨hfA, hfk_prev⟩
      have hle : a k ≤ f k := (ha_spec k).2 f hf_in_k
      have hlt : a k < f k := lt_of_le_of_ne hle hfk_ne.symm
      have hwk : w k ∈ C := by
        by_cases ha : a ∈ A
        · simp only [C, ha, ↓reduceIte]; exact mem_insert_of_mem _ ⟨k, rfl⟩
        · simp only [C, ha, ↓reduceIte]; exact ⟨k, rfl⟩
      have hwk_eq : ∀ i < k + 1, w k i = a i := ((hbuild_mem (k + 1) (w k)).mp (hw k)).2
      refine ⟨w k, hwk, Or.inr ⟨k, fun i hi ↦ ?_, ?_⟩⟩
      · exact (hwk_eq i (Nat.lt_succ_of_lt hi)).trans (hfk_prev i hi).symm
      · rw [hwk_eq k (Nat.lt_succ_self k)]; exact hlt

theorem lindelofDegree_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    lindelofDegree (SorgenfreyBaire κ) = κ := by
  refine le_antisymm ?_ ?_
  · rw [lindelofDegree_le_iff hκ]
    intro 𝒰 hUopen hUcov
    have hcov : ∀ f : SorgenfreyBaire κ, ∃ u ∈ 𝒰, f ∈ u := fun f ↦
      mem_sUnion.mp (hUcov.symm ▸ mem_univ f)
    have hpick : ∀ f : SorgenfreyBaire κ, ∃ u ∈ 𝒰, ∃ n : ℕ, rcyl f n ⊆ u := by
      intro f
      obtain ⟨u, hu, hfu⟩ := hcov f
      obtain ⟨n, hn⟩ := isOpen_iff.mp (hUopen u hu) f hfu
      exact ⟨u, hu, n, hn⟩
    choose idx hidx_mem rad hrad using hpick
    let Pref := Σ n : ℕ, Fin n → SorgCoord κ
    let slice : Pref → Set (ℕ → SorgCoord κ) :=
      fun ⟨n, p⟩ ↦ {f | rad ⟨f⟩ = n ∧ ∀ i : Fin n, f i.val = p i}
    have hslice_sub : ∀ p : Pref, ∃ 𝒱 : Set (Set (SorgenfreyBaire κ)),
        𝒱 ⊆ 𝒰 ∧ #𝒱 ≤ (ℵ₀ : Cardinal.{0}) ∧
        ∀ f ∈ slice p, ∃ u ∈ 𝒱, (⟨f⟩ : SorgenfreyBaire κ) ∈ u := by
      rintro ⟨n, p⟩
      by_cases hne : (slice ⟨n, p⟩).Nonempty
      · obtain ⟨C, hCsub, hCmk, hCco⟩ := exists_countable_coinitial (slice ⟨n, p⟩) hne
        refine ⟨(fun g : C ↦ idx ⟨g.val⟩) '' Set.univ,
          fun _ ⟨g, _, hEq⟩ ↦ hEq ▸ hidx_mem ⟨g.val⟩, ?_, ?_⟩
        · calc
            #((fun g : C ↦ idx ⟨g.val⟩) '' Set.univ) ≤ #C := by
              rw [← Cardinal.mk_univ (α := C)]; exact Cardinal.mk_image_le
            _ ≤ (ℵ₀ : Cardinal.{0}) := hCmk
        · intro f hf
          obtain ⟨g, hgC, hgf⟩ := hCco f hf
          have hgs : g ∈ slice ⟨n, p⟩ := hCsub hgC
          have hmem : (⟨f⟩ : SorgenfreyBaire κ) ∈ rcyl ⟨g⟩ (rad ⟨g⟩) := by
            rw [hgs.1]
            exact ⟨fun i hi ↦ (hf.2 ⟨i, hi⟩).trans (hgs.2 ⟨i, hi⟩).symm, hgf⟩
          exact ⟨idx ⟨g⟩, ⟨⟨g, hgC⟩, trivial, rfl⟩, hrad ⟨g⟩ hmem⟩
      · refine ⟨∅, empty_subset _, by simp, fun f hf ↦ absurd ⟨f, hf⟩ hne⟩
    choose Vs hVssub hVsmk hVscov using hslice_sub
    let 𝒱 : Set (Set (SorgenfreyBaire κ)) := ⋃ p : Pref, Vs p
    refine ⟨𝒱, Set.iUnion_subset hVssub, ?_, ?_⟩
    · have hPref : #Pref ≤ κ := by
        calc
          #Pref = Cardinal.sum (fun n : ℕ ↦ #(Fin n → SorgCoord κ)) := Cardinal.mk_sigma _
          _ ≤ Cardinal.sum (fun _ : ℕ ↦ κ) := by
            refine Cardinal.sum_le_sum _ _ fun n ↦ ?_
            rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.lift_id,
              SorgCoord.mk_eq hκ, Cardinal.mk_fintype, Fintype.card_fin]
            exact Cardinal.power_nat_le hκ
          _ = (ℵ₀ : Cardinal.{0}) * κ := by
            rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
          _ = κ := (Cardinal.mul_eq_max le_rfl hκ).trans (max_eq_right hκ)
      calc
        #𝒱 ≤ Cardinal.sum (fun p : Pref ↦ #(Vs p)) := Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _ : Pref ↦ (ℵ₀ : Cardinal.{0})) :=
          Cardinal.sum_le_sum _ _ hVsmk
        _ = #Pref * (ℵ₀ : Cardinal.{0}) := by
          rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ κ * (ℵ₀ : Cardinal.{0}) := mul_le_mul' hPref le_rfl
        _ = κ := (Cardinal.mul_eq_max hκ le_rfl).trans (max_eq_left hκ)
    · ext ⟨f⟩; simp only [mem_sUnion, mem_univ, iff_true]
      let p : Pref := ⟨rad ⟨f⟩, fun i ↦ f i.val⟩
      have hfp : f ∈ slice p := ⟨rfl, fun _ ↦ rfl⟩
      obtain ⟨u, hu, hmem⟩ := hVscov p f hfp
      exact ⟨u, mem_iUnion.mpr ⟨p, hu⟩, hmem⟩
  · let U : SorgCoord κ → Set (SorgenfreyBaire κ) := fun a ↦ {g | g.toSeq 0 = a}
    have hUopen : ∀ a, IsOpen (U a) := fun a ↦ by
      rw [isOpen_iff]; intro f hf; exact ⟨1, fun g hg ↦ (hg.1 0 Nat.zero_lt_one).trans hf⟩
    have hUcov : (⋃ a, U a) = Set.univ := by
      ext f; simp only [mem_iUnion, mem_univ, iff_true]; exact ⟨f.toSeq 0, rfl⟩
    obtain ⟨J, hJmk, hJcov⟩ :=
      exists_indexed_subcover_of_lindelofDegree_le le_rfl hUopen hUcov
    have hJuniv : J = Set.univ := by
      ext a; simp only [mem_univ, iff_true]
      have ha : (⟨fun _ ↦ a⟩ : SorgenfreyBaire κ) ∈ ⋃ b ∈ J, U b := hJcov.symm ▸ mem_univ _
      obtain ⟨b, hbJ, hbmem⟩ := mem_iUnion₂.mp ha
      have : a = b := hbmem
      rwa [this]
    calc
      κ = #(SorgCoord κ) := (SorgCoord.mk_eq hκ).symm
      _ = #J := by rw [hJuniv, Cardinal.mk_univ]
      _ ≤ lindelofDegree (SorgenfreyBaire κ) := by simpa using hJmk

theorem weight_eq {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    weight (SorgenfreyBaire κ) = κ ^ (ℵ₀ : Cardinal.{0}) := by
  have hpowInf : (ℵ₀ : Cardinal.{0}) ≤ κ ^ (ℵ₀ : Cardinal.{0}) := by
    calc (ℵ₀ : Cardinal.{0}) ≤ κ := hκ
      _ = κ ^ (1 : Cardinal.{0}) := (Cardinal.power_one κ).symm
      _ ≤ κ ^ (ℵ₀ : Cardinal.{0}) :=
        Cardinal.power_le_power_left (lt_of_lt_of_le Cardinal.aleph0_pos hκ).ne' one_le_aleph0
  refine le_antisymm ?_ ?_
  · calc
      weight (SorgenfreyBaire κ) ≤ max (card (SorgenfreyBaire κ)) (character (SorgenfreyBaire κ)) :=
        weight_le_max_card_character _
      _ = κ ^ (ℵ₀ : Cardinal.{0}) := by rw [card_eq hκ, character_eq, max_eq_left hpowInf]
  · obtain ⟨ℬ, hbasis, hℬmk⟩ := exists_basis_mk_le_weight (SorgenfreyBaire κ)
    have hpick : ∀ f : SorgenfreyBaire κ, ∃ B ∈ ℬ, f ∈ B ∧ B ⊆ rcyl f 0 := fun f ↦
      hbasis.exists_subset_of_mem_open ⟨fun _ hi ↦ absurd hi (Nat.not_lt_zero _), lexLe_refl _⟩
        (isOpen_rcyl f 0)
    choose B hBℬ hfB hBsub using hpick
    have hinj : Injective (fun f : SorgenfreyBaire κ ↦ (⟨B f, hBℬ f⟩ : ℬ)) := by
      intro f g hEq
      have hBfBg : B f = B g := congrArg Subtype.val hEq
      have hfg : lexLe f.toSeq g.toSeq := (hBsub f (hBfBg ▸ hfB g)).2
      have hgf : lexLe g.toSeq f.toSeq := (hBsub g (hBfBg.symm ▸ hfB f)).2
      exact toSeq_injective (lexLe_antisymm hfg hgf)
    have : Infinite (SorgenfreyBaire κ) := infinite hκ
    calc
      κ ^ (ℵ₀ : Cardinal.{0}) = card (SorgenfreyBaire κ) := (card_eq hκ).symm
      _ = #(SorgenfreyBaire κ) := card_eq_mk (SorgenfreyBaire κ)
      _ ≤ #ℬ := Cardinal.mk_le_of_injective hinj
      _ ≤ weight (SorgenfreyBaire κ) := hℬmk

end SorgenfreyBaire

/-- `SorgenfreyBaire κ` for `ℵ₀ ≤ κ` has exact Classic Six vector
`![κ, κ, κ ^ ℵ₀, κ, ℵ₀, κ ^ ℵ₀]`. -/
theorem classicSixVec_sorgenfreyBaire {κ : Cardinal.{0}} (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    classicSixVec (SorgenfreyBaire κ) =
      ![κ, κ, κ ^ (ℵ₀ : Cardinal.{0}), κ, (ℵ₀ : Cardinal.{0}), κ ^ (ℵ₀ : Cardinal.{0})] := by
  ext i; fin_cases i <;>
    simp [classicSixVec, SorgenfreyBaire.cellularity_eq hκ, SorgenfreyBaire.density_eq hκ,
      SorgenfreyBaire.weight_eq hκ, SorgenfreyBaire.lindelofDegree_eq hκ,
      SorgenfreyBaire.character_eq, SorgenfreyBaire.card_eq hκ]

end TopologyByExample.Cardinals

end

end _Consolidated_005

-- Source: TopologyByExample.Cardinals.LargePowerSplit
section _Consolidated_006

/-!
# Splitting a large cube around a small set

In a binary cube of width 2^κ take a full-size family on which every assignment
of bits to at most κ members occurs on one coordinate. The closure of a set
of κ members contains no further member of this family, but has size greater
than κ. Thus even after adjoining a fixed set of size κ the family cannot
contain a closed set of size greater than κ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.Cardinals

namespace IndependentCube

variable {κ : Cardinal.{0}} {J : Type} {A : Set (J → Bool)}

/-- A coordinate separates a small subfamily from any other member. -/
private theorem closure_inter (hκ : ℵ₀ ≤ κ)
    (hA : ∀ S ⊆ A, #S ≤ κ → ∀ f : S → Bool, ∃ j : J, ∀ s : S, s.val j = f s)
    {S : Set (J → Bool)} (hs : S ⊆ A) (hm : #S = κ) : closure S ∩ A ⊆ S := by
  classical
  intro x hx
  by_contra hn
  have hi : #(insert x S : Set (J → Bool)) ≤ κ := by
    refine mk_insert_le.trans ?_
    rw [hm, Cardinal.add_eq_left hκ (one_le_aleph0.trans hκ)]
  obtain ⟨j, hj⟩ := hA (insert x S) (insert_subset hx.2 hs) hi
    (fun a ↦ decide (a.val = x))
  have hclosed : IsClosed {a : J → Bool | a j = false} :=
    isClosed_eq (continuous_apply _) continuous_const
  have hsub : S ⊆ {a : J → Bool | a j = false} := by
    intro y hy
    have hne : y ≠ x := fun he ↦ hn (he ▸ hy)
    simpa [hne] using hj ⟨y, Or.inr hy⟩
  have hxj : x j = false := closure_minimal hsub hclosed hx.1
  have hxt : x j = true := by simpa using hj ⟨x, Or.inl rfl⟩
  exact Bool.false_ne_true (hxj.symm.trans hxt)

/-- A closed subset of the union of the independent family and a small set is small. -/
private theorem closed_small (hκ : ℵ₀ ≤ κ)
    (hA : ∀ S ⊆ A, #S ≤ κ → ∀ f : S → Bool, ∃ j : J, ∀ s : S, s.val j = f s)
    {D K : Set (J → Bool)} (hD : #D ≤ κ) (hK : IsClosed K) (hsub : K ⊆ A ∪ D) :
    #(K ∩ A : Set (J → Bool)) < κ := by
  by_contra! h
  obtain ⟨S, hs, hm⟩ := le_mk_iff_exists_subset.mp h
  have hsA := hs.trans inter_subset_right
  have hcl : closure S ⊆ S ∪ D := by
    intro x hx
    rcases hsub (closure_minimal (hs.trans inter_subset_left) hK hx) with ha | hd
    · exact Or.inl (closure_inter hκ hA hsA hm ⟨hx, ha⟩)
    · exact Or.inr hd
  apply (large_closure_of_independent hκ hm (hA S hsA hm.le)).not_ge
  calc
    #(closure S : Set (J → Bool)) ≤ #(S ∪ D : Set (J → Bool)) := mk_le_mk_of_subset hcl
    _ ≤ #S + #D := mk_union_le _ _
    _ ≤ κ + κ := add_le_add hm.le hD
    _ = κ := Cardinal.add_eq_self hκ

/-- In a space admitting a continuous injection of a cube with 2^κ coordinates,
split the complement of a fixed small set into a large family and a set meeting
every closed set of size greater than κ. -/
theorem exists_split (hκ : ℵ₀ ≤ κ) (hJ : #J = 2 ^ κ)
    {X : Type} [TopologicalSpace X] {p : (J → Bool) → X} (hp : Continuous p)
    (hinj : Injective p) {D : Set X} (hD : #D ≤ κ) :
    ∃ E Z : Set X, Disjoint E D ∧ Disjoint Z D ∧ Disjoint E Z ∧
      #E = 2 ^ ((2 : Cardinal.{0}) ^ κ) ∧ ∀ K : Set X, IsClosed K → Disjoint K Z → #K ≤ κ := by
  obtain ⟨A, hm, hA⟩ := exists_set hκ hJ
  let E := (p '' A) \ D
  let Z := (E ∪ D)ᶜ
  have hsize : #(p '' A) = 2 ^ ((2 : Cardinal.{0}) ^ κ) := by rw [mk_image_eq hinj, hm, hJ]
  have hlt : κ < #(p '' A) := hsize.symm ▸ (Cardinal.cantor κ).trans (Cardinal.cantor _)
  refine ⟨E, Z, disjoint_left.mpr (fun _ hx hd ↦ hx.2 hd),
    disjoint_left.mpr (fun _ hx hd ↦ hx (Or.inr hd)),
    disjoint_left.mpr (fun _ he hz ↦ hz (Or.inl he)), ?_, ?_⟩
  · have hi : (p '' A).Infinite := by simpa using hκ.trans hlt.le
    exact (mk_sdiff_eq_left hi (hD.trans_lt hlt)).trans hsize
  · intro K hK hd
    have hs : K ⊆ p '' A ∪ D := by
      intro x hx
      by_cases hxd : x ∈ D
      · exact Or.inr hxd
      · left
        by_contra hxa
        exact disjoint_left.mp hd hx (fun h ↦ h.elim (fun he ↦ hxa he.1) hxd)
    have hpre : p ⁻¹' K ⊆ A ∪ p ⁻¹' D := by
      intro x hx
      rcases hs hx with ⟨y, hy, hxy⟩ | hxd
      · exact Or.inl (hinj hxy ▸ hy)
      · exact Or.inr hxd
    have hsmall := closed_small hκ hA ((mk_preimage_of_injective p D hinj).trans hD)
      (hK.preimage hp) hpre
    have hcov : K ⊆ p '' (p ⁻¹' K ∩ A) ∪ D := by
      intro x hx
      rcases hs hx with ⟨a, ha, rfl⟩ | hxd
      · exact Or.inl ⟨a, ⟨hx, ha⟩, rfl⟩
      · exact Or.inr hxd
    exact (mk_le_mk_of_subset hcov).trans ((mk_union_le _ _).trans
      ((add_le_add (mk_image_le.trans hsmall.le) hD).trans_eq (Cardinal.add_eq_self hκ)))

end IndependentCube

/-- Partition the remainder of the dense set in the product used for the
discrete witness. The split takes place in one fiber of the projection onto
the finite-support factor. -/
theorem exists_independent_sigCant {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ∃ E Z : Set (KatetovDenseSig.Base κ),
      Disjoint E (sigCantDenseSet κ) ∧
      Disjoint Z (sigCantDenseSet κ) ∧
      Disjoint E Z ∧
      #E = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ κ) ∧
      ∀ K : Set (KatetovDenseSig.Base κ), IsClosed K → Disjoint K Z →
        #K ≤ (2 : Cardinal.{0}) ^ κ := by
  let J := ((2 : Cardinal.{0}) ^ κ).out
  let y : SigmaZero κ := ⟨fun _ ↦ false, by simp⟩
  let p (x : J → Bool) : KatetovDenseSig.Base κ := (y, x)
  have hp : Continuous p := continuous_const.prodMk continuous_id
  have hi : Injective p := fun _ _ h ↦ congrArg Prod.snd h
  obtain ⟨E, Z, hE, hZ, hd, hm, hc⟩ := IndependentCube.exists_split hκ
    (mk_out (2 ^ κ)) hp hi (sigCantDenseSet_mk_le hκ)
  exact ⟨E, Z, hE, hZ, hd, hm, fun K hK h ↦ (hc K hK h).trans (Cardinal.cantor κ).le⟩

assert_standard_axioms exists_independent_sigCant

end TopologyByExample.Cardinals

end

end _Consolidated_006
