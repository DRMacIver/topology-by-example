/-
Copyright (c) 2026 Deklan Webster, David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Basic.Countable.Basic
import Mathlib.Basic.Countable.Defs
public import Mathlib.Basic.Denumerable
public import Mathlib.Data.Fin.Basic
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Nat.Find
public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Order.Bounds.Basic
import Mathlib.Order.CompleteLattice.Basic
public import Mathlib.Order.ConditionallyCompleteLattice.Basic
public import Mathlib.Order.Cover
public import Mathlib.Order.Filter.AtTopBot.CountablyGenerated
public import Mathlib.Order.Filter.CountablyGenerated
import Mathlib.Order.Heyting.Basic
public import Mathlib.Order.Interval.Set.OrdConnectedComponent
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.Order.SuccPred.Basic
public import Mathlib.Order.Sum.Order
public import Mathlib.Order.WellFounded
public import Mathlib.Order.WellFoundedSet
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Defs.Basic
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.IsLUB
public import Mathlib.Topology.Order.LeftRightNhds
public import Mathlib.Topology.Order.OrderClosed
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# `TopologyByExample.Theorems.OrderAndOrdinal.Bundle01`

Consolidated from 14 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CountableOrderAtTop
section _Consolidated_001

/-!
# The filter of final segments of a countable linear order is not an ultrafilter

In a countable nonempty linear order without a largest element, some set and its complement both
fail to contain a final segment.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample

/-- In a countable nonempty linear order without a largest element, some set and its complement
both fail to contain a final segment: take the union of the intervals `[v (2 n), v (2 n + 1))`
along a strictly increasing cofinal sequence `v`. -/
theorem not_ultra_atTop {S : Type*} [LinearOrder S] [Countable S] [Nonempty S] [NoMaxOrder S] :
    ∃ B : Set S, B ∉ (atTop : Filter S) ∧ Bᶜ ∉ (atTop : Filter S) := by
  obtain ⟨u, hu⟩ := exists_seq_tendsto (atTop : Filter S)
  obtain ⟨φ, hφ, hv⟩ := strictMono_subseq_of_tendsto_atTop hu
  set v := u ∘ φ
  have hvt : Tendsto v atTop atTop := hu.comp hφ.tendsto_atTop
  set B : Set S := ⋃ n, Ico (v (2 * n)) (v (2 * n + 1))
  have hev (n : ℕ) : v (2 * n) ∈ B := mem_iUnion.2 ⟨n, le_rfl, hv (by omega)⟩
  have hodd (n : ℕ) : v (2 * n + 1) ∉ B := by
    intro h
    obtain ⟨m, h1, h2⟩ := mem_iUnion.1 h
    have h3 : 2 * m ≤ 2 * n + 1 := hv.le_iff_le.1 h1
    have h4 : 2 * n + 1 < 2 * m + 1 := hv.lt_iff_lt.1 h2
    omega
  refine ⟨B, fun hB ↦ ?_, fun hB ↦ ?_⟩
  · obtain ⟨a, ha⟩ := mem_atTop_sets.1 hB
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hvt.eventually (eventually_ge_atTop a))
    exact hodd N (ha _ (hN _ (by omega)))
  · obtain ⟨a, ha⟩ := mem_atTop_sets.1 hB
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hvt.eventually (eventually_ge_atTop a))
    exact ha _ (hN _ (by omega)) (hev N)

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ExtremallyDisconnectedOrder
section _Consolidated_002

/-!
# Extremally disconnected linearly ordered spaces are discrete

We prove that every extremally disconnected linearly ordered topological space (LOTS) is discrete.

The proof shows that no point `x` can lie in the closure of `Iio x` (and, by order duality, of
`Ioi x`): otherwise `Iio x` has no greatest element, Zorn's lemma yields a well-ordered cofinal
subset `M ⊆ Iio x` without a greatest element, and a `Fin 4` coloring of `M` by well-founded
recursion produces two disjoint open subsets `A, B ⊆ Iio x` both cofinal in `Iio x`. Then
`x ∈ closure A ∩ closure B`, contradicting extremal disconnectedness.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

private structure WellOrderedChain {X : Type*} [LinearOrder X] (x : X) where
  carrier : Set X
  sub_Iio : carrier ⊆ Iio x
  wf : Set.IsWF carrier

private instance {X : Type*} [LinearOrder X] {x : X} : Preorder (WellOrderedChain x) where
  le S T := S.carrier ⊆ T.carrier ∧ ∀ s ∈ S.carrier, ∀ t ∈ T.carrier, t ∉ S.carrier → s < t
  le_refl S := ⟨Subset.rfl, fun _ _ _ ht hnt ↦ (hnt ht).elim⟩
  le_trans S T U hST hTU := by
    refine ⟨hST.1.trans hTU.1, fun s hs u hu hnu ↦ ?_⟩
    by_cases huT : u ∈ T.carrier
    · exact hST.2 s hs u huT hnu
    · exact hTU.2 s (hST.1 hs) u hu huT

private theorem exists_cofinal_isWF {X : Type*} [LinearOrder X] (x : X) :
    ∃ M : Set X, M ⊆ Iio x ∧ Set.IsWF M ∧ ∀ y < x, ∃ m ∈ M, y ≤ m := by
  have hzorn : ∃ M : WellOrderedChain x, ∀ T : WellOrderedChain x, M ≤ T → T ≤ M := by
    apply zorn_le (α := WellOrderedChain x)
    intro c hc
    let U : Set X := ⋃ S ∈ c, S.carrier
    have hU_sub : U ⊆ Iio x := by
      rintro y hy
      rcases mem_iUnion₂.mp hy with ⟨S, _, hyS⟩
      exact S.sub_Iio hyS
    have hU_wf : Set.IsWF U := by
      rw [Set.isWF_iff_no_descending_seq]
      intro f hfa hf
      rcases mem_iUnion₂.mp (hf 0) with ⟨S, hSc, h0S⟩
      have hfS : ∀ n, f n ∈ S.carrier := by
        intro n
        rcases mem_iUnion₂.mp (hf n) with ⟨T, hTc, hnT⟩
        rcases hc.total hSc hTc with hST | hTS
        · by_contra hnS
          have hlt : f 0 < f n := hST.2 (f 0) h0S (f n) hnT hnS
          have hle : f n ≤ f 0 := hfa.antitone (Nat.zero_le n)
          exact not_lt_of_ge hle hlt
        · exact hTS.1 hnT
      exact (Set.isWF_iff_no_descending_seq.mp S.wf) f hfa hfS
    refine ⟨⟨U, hU_sub, hU_wf⟩, fun S hSc ↦ ?_⟩
    refine ⟨subset_biUnion_of_mem hSc, fun s hs u hu hnu ↦ ?_⟩
    rcases mem_iUnion₂.mp hu with ⟨T, hTc, huT⟩
    rcases hc.total hSc hTc with hST | hTS
    · exact hST.2 s hs u huT hnu
    · exact (hnu (hTS.1 huT)).elim
  rcases hzorn with ⟨M, hMmax⟩
  refine ⟨M.carrier, M.sub_Iio, M.wf, fun y hy ↦ ?_⟩
  by_contra h
  push Not at h
  let M' : WellOrderedChain x := {
    carrier := insert y M.carrier
    sub_Iio := insert_subset hy M.sub_Iio
    wf := M.wf.insert y
  }
  have hMM' : M ≤ M' := by
    refine ⟨subset_insert y M.carrier, fun s hs t ht hnt ↦ ?_⟩
    rcases mem_insert_iff.mp ht with rfl | htM
    · exact h s hs
    · exact (hnt htM).elim
  have hM'M := hMmax M' hMM'
  have hyM : y ∈ M.carrier := hM'M.1 (mem_insert y M.carrier)
  exact lt_irrefl y (h y hyM)

private theorem not_mem_closure_Iio {X : Type*} [TopologicalSpace X] [LinearOrder X]
    [OrderTopology X] [ExtremallyDisconnected X] (x : X) :
    x ∉ closure (Iio x) := by
  classical
  intro hx
  have hIio_ne : (Iio x).Nonempty := by
    by_contra h
    rw [Set.not_nonempty_iff_eq_empty] at h
    rw [h, closure_empty] at hx
    exact hx
  have hno_max : ∀ y < x, ∃ z < x, y < z := by
    intro y hy
    by_contra h
    push Not at h
    have hopen : IsOpen (Ioi y) := isOpen_Ioi
    have hxU : x ∈ Ioi y := hy
    obtain ⟨z, hzU, hzI⟩ := mem_closure_iff.mp hx (Ioi y) hopen hxU
    exact not_lt_of_ge (h z hzI) hzU
  obtain ⟨M, hMsub, hMwf, hMcof⟩ := exists_cofinal_isWF x
  have hM_no_max : ∀ m ∈ M, ∃ n ∈ M, m < n := by
    intro m hm
    obtain ⟨z, hzx, hmz⟩ := hno_max m (hMsub hm)
    obtain ⟨n, hnM, hzn⟩ := hMcof z hzx
    exact ⟨n, hnM, lt_of_lt_of_le hmz hzn⟩
  have hwf : WellFounded ((· < ·) : M → M → Prop) := hMwf
  let succ : M → M := fun m ↦
    hwf.min {n : M | m < n} (by
      obtain ⟨n, hnM, hmn⟩ := hM_no_max m.val m.property
      exact ⟨⟨n, hnM⟩, hmn⟩)
  have hlt_succ : ∀ m : M, m < succ m := fun m ↦
    hwf.min_mem {n : M | m < n} _
  have hsucc_le : ∀ {m n : M}, m < n → succ m ≤ n := fun {m n} hmn ↦
    le_of_not_gt (hwf.not_lt_min {k : M | m < k} hmn)
  have hsucc_inj : Function.Injective succ := by
    intro a b hab
    rcases lt_trichotomy a b with h | rfl | h
    · have h1 : succ a ≤ b := hsucc_le h
      have h2 : b < succ b := hlt_succ b
      rw [← hab] at h2
      exact (not_lt_of_ge h1 h2).elim
    · rfl
    · have h1 : succ b ≤ a := hsucc_le h
      have h2 : a < succ a := hlt_succ a
      rw [hab] at h2
      exact (not_lt_of_ge h1 h2).elim
  let color : M → Fin 4 := hwf.fix fun m ih ↦
    if h : ∃ p : M, succ p = m then
      ih h.choose (lt_of_lt_of_eq (hlt_succ h.choose) h.choose_spec) + 1
    else 0
  have hcolor_succ : ∀ p : M, color (succ p) = color p + 1 := by
    intro p
    change hwf.fix _ (succ p) = _
    rw [WellFounded.fix_eq]
    have hex : ∃ q : M, succ q = succ p := ⟨p, rfl⟩
    simp only [hex, ↓reduceDIte]
    have hq : hex.choose = p := hsucc_inj hex.choose_spec
    rw [hq]
  let A : Set X := ⋃ (m : M) (_ : color m = 0), Ioo (m : X) (succ (succ m) : X)
  let B : Set X := ⋃ (m : M) (_ : color m = 2), Ioo (m : X) (succ (succ m) : X)
  have hA_open : IsOpen A := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_Ioo
  have hB_open : IsOpen B := isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_Ioo
  have hstep : ∀ {a b : M}, a < b → color a ≠ color b →
      (color a = 0 ∨ color a = 2) → (color b = 0 ∨ color b = 2) →
      succ (succ a) ≤ b := by
    intro a b hab _ ha hb
    have h1 : succ a ≤ b := hsucc_le hab
    rcases eq_or_lt_of_le h1 with h1eq | h1lt
    · exfalso
      rw [← h1eq, hcolor_succ] at hb
      rcases ha with ha | ha <;> rw [ha] at hb <;> revert hb <;> decide
    · exact hsucc_le h1lt
  have hAB_disj : Disjoint A B := by
    rw [Set.disjoint_left]
    intro z hzA hzB
    rcases mem_iUnion₂.mp hzA with ⟨a, ha0, hza1, hza2⟩
    rcases mem_iUnion₂.mp hzB with ⟨b, hb2, hzb1, hzb2⟩
    rcases lt_trichotomy a b with hab | rfl | hba
    · have hle : (succ (succ a) : X) ≤ b :=
        hstep hab (by rw [ha0, hb2]; decide) (Or.inl ha0) (Or.inr hb2)
      exact not_lt_of_ge (hle.trans hzb1.le) hza2
    · rw [ha0] at hb2; revert hb2; decide
    · have hle : (succ (succ b) : X) ≤ a :=
        hstep hba (by rw [ha0, hb2]; decide) (Or.inr hb2) (Or.inl ha0)
      exact not_lt_of_ge (hle.trans hza1.le) hzb2
  have hA_cof : ∀ y < x, ∃ a ∈ A, y < a := by
    intro y hy
    obtain ⟨z, hzx, hyz⟩ := hno_max y hy
    obtain ⟨m, hmM, hzm⟩ := hMcof z hzx
    let m0 : M := ⟨m, hmM⟩
    have h4 : ∃ k : M, m0 ≤ k ∧ color k = 0 := by
      have hc0 := hcolor_succ m0
      have hc1 := hcolor_succ (succ m0)
      have hc2 := hcolor_succ (succ (succ m0))
      have hle1 : m0 ≤ succ m0 := (hlt_succ m0).le
      have hle2 : m0 ≤ succ (succ m0) := hle1.trans (hlt_succ _).le
      have hle3 : m0 ≤ succ (succ (succ m0)) := hle2.trans (hlt_succ _).le
      match hc : color m0 with
      | 0 => exact ⟨m0, le_rfl, hc⟩
      | 1 => exact ⟨succ (succ (succ m0)), hle3, by rw [hc2, hc1, hc0, hc]; decide⟩
      | 2 => exact ⟨succ (succ m0), hle2, by rw [hc1, hc0, hc]; decide⟩
      | 3 => exact ⟨succ m0, hle1, by rw [hc0, hc]; decide⟩
    obtain ⟨k, hmk, hk0⟩ := h4
    refine ⟨(succ k : X), mem_iUnion₂.mpr ⟨k, hk0, hlt_succ k, hlt_succ (succ k)⟩, ?_⟩
    exact lt_of_lt_of_le hyz (hzm.trans (hmk.trans (hlt_succ k).le))
  have hB_cof : ∀ y < x, ∃ b ∈ B, y < b := by
    intro y hy
    obtain ⟨z, hzx, hyz⟩ := hno_max y hy
    obtain ⟨m, hmM, hzm⟩ := hMcof z hzx
    let m0 : M := ⟨m, hmM⟩
    have h4 : ∃ k : M, m0 ≤ k ∧ color k = 2 := by
      have hc0 := hcolor_succ m0
      have hc1 := hcolor_succ (succ m0)
      have hc2 := hcolor_succ (succ (succ m0))
      have hle1 : m0 ≤ succ m0 := (hlt_succ m0).le
      have hle2 : m0 ≤ succ (succ m0) := hle1.trans (hlt_succ _).le
      have hle3 : m0 ≤ succ (succ (succ m0)) := hle2.trans (hlt_succ _).le
      match hc : color m0 with
      | 0 => exact ⟨succ (succ m0), hle2, by rw [hc1, hc0, hc]; decide⟩
      | 1 => exact ⟨succ m0, hle1, by rw [hc0, hc]; decide⟩
      | 2 => exact ⟨m0, le_rfl, hc⟩
      | 3 => exact ⟨succ (succ (succ m0)), hle3, by rw [hc2, hc1, hc0, hc]; decide⟩
    obtain ⟨k, hmk, hk2⟩ := h4
    refine ⟨(succ k : X), mem_iUnion₂.mpr ⟨k, hk2, hlt_succ k, hlt_succ (succ k)⟩, ?_⟩
    exact lt_of_lt_of_le hyz (hzm.trans (hmk.trans (hlt_succ k).le))
  have hA_sub : A ⊆ Iio x := by
    intro z hz
    rcases mem_iUnion₂.mp hz with ⟨a, _, _, hza2⟩
    exact lt_trans hza2 (hMsub (succ (succ a)).property)
  have hB_sub : B ⊆ Iio x := by
    intro z hz
    rcases mem_iUnion₂.mp hz with ⟨b, _, _, hzb2⟩
    exact lt_trans hzb2 (hMsub (succ (succ b)).property)
  have hxA : x ∈ closure A := by
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hU hIio_ne
    obtain ⟨a, haA, hla⟩ := hA_cof l hlx
    exact ⟨a, hIoc ⟨hla, (hA_sub haA).le⟩, haA⟩
  have hxB : x ∈ closure B := by
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hU hIio_ne
    obtain ⟨b, hbB, hlb⟩ := hB_cof l hlx
    exact ⟨b, hIoc ⟨hlb, (hB_sub hbB).le⟩, hbB⟩
  have hclA_open : IsOpen (closure A) := ExtremallyDisconnected.open_closure A hA_open
  have hdisj1 : Disjoint (closure A) B := hAB_disj.closure_left hB_open
  have hdisj2 : Disjoint (closure A) (closure B) := hdisj1.closure_right hclA_open
  exact Set.disjoint_left.mp hdisj2 hxA hxB

/-- Every extremally disconnected linearly ordered topological space is discrete. -/
theorem discreteTopology_of_extremallyDisconnected_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [ExtremallyDisconnected X] : DiscreteTopology X := by
  have : ExtremallyDisconnected Xᵒᵈ :=
    ⟨fun U hU ↦ ExtremallyDisconnected.open_closure (X := X) U hU⟩
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  have hIio_cl : IsClosed (Iio x) := by
    rw [← closure_eq_iff_isClosed]
    apply Subset.antisymm _ subset_closure
    intro y hy
    have hle : y ≤ x := isClosed_Iic.closure_subset (closure_mono Iio_subset_Iic_self hy)
    rcases eq_or_lt_of_le hle with rfl | hlt
    · exact (not_mem_closure_Iio y hy).elim
    · exact hlt
  have hIoi_cl : IsClosed (Ioi x) := by
    have h : (OrderDual.toDual x) ∉ closure (Iio (OrderDual.toDual x)) :=
      not_mem_closure_Iio (X := Xᵒᵈ) (OrderDual.toDual x)
    rw [← closure_eq_iff_isClosed]
    apply Subset.antisymm _ subset_closure
    intro y hy
    have hge : x ≤ y := isClosed_Ici.closure_subset (closure_mono Ioi_subset_Ici_self hy)
    rcases eq_or_lt_of_le hge with rfl | hlt
    · exact (h hy).elim
    · exact hlt
  have heq : ({x} : Set X) = (Iio x)ᶜ ∩ (Ioi x)ᶜ := by
    ext y
    simp only [mem_singleton_iff, mem_inter_iff, mem_compl_iff, mem_Iio, mem_Ioi, not_lt]
    exact ⟨fun h ↦ h ▸ ⟨le_rfl, le_rfl⟩, fun ⟨h1, h2⟩ ↦ le_antisymm h2 h1⟩
  rw [heq]
  exact hIio_cl.isOpen_compl.inter hIoi_cl.isOpen_compl

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.LexicographicSum
section _Consolidated_003

/-!
# Lexicographic sums of linear orders

Two order-theoretic facts about the lexicographic sum `α ⊕ₗ β` of linear orders (every element of
`α` below every element of `β`), used to build the long line from two copies of the long ray.

* If `α` is a conditionally complete linear order and `β` a conditionally complete linear order
  with a least element, every nonempty set of `α ⊕ₗ β` with an upper bound has a least upper bound:
  the least element of `β` fills the gap between the two parts.
* If `α` has no greatest element, every ray `[a, →)` of `α` and every ray `(←, b]` of `β` has a
  countable order-dense subset, then so does every closed interval of `α ⊕ₗ β`.

## Main statements

* `TopologyByExample.SumLex.exists_isLUB`: least upper bounds in `α ⊕ₗ β`.
* `TopologyByExample.SumLex.exists_countable_dense`: countable order-dense subsets of the closed
  intervals of `α ⊕ₗ β`.

## Tags

lexicographic sum, linear order, least upper bound, conditionally complete, countable dense set

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

namespace SumLex

variable {α β : Type*} [ConditionallyCompleteLinearOrder α] [ConditionallyCompleteLinearOrderBot β]

/-- In the lexicographic sum `α ⊕ₗ β` of a conditionally complete linear order and a conditionally
complete linear order with a least element, every nonempty set with an upper bound has a least upper
bound. -/
theorem exists_isLUB (s : Set (α ⊕ₗ β)) (hs : s.Nonempty) (hb : BddAbove s) :
    ∃ x, IsLUB s x := by
  open Sum.Lex in
  set A : Set α := {a | toLex (Sum.inl a) ∈ s}
  set B : Set β := {b | toLex (Sum.inr b) ∈ s}
  by_cases hB : B.Nonempty
  · -- the supremum of the right-hand part
    obtain ⟨u, hu⟩ := hb
    obtain ⟨b₀, hb₀⟩ := hB
    have hu' : ∃ c, u = toLex (Sum.inr c) := by
      obtain ⟨u | c, rfl⟩ := toLex.surjective u
      · exact absurd (hu hb₀) not_inr_le_inl
      · exact ⟨c, rfl⟩
    obtain ⟨c, rfl⟩ := hu'
    have hBb : BddAbove B := ⟨c, fun b hb ↦ inr_le_inr_iff.1 (hu hb)⟩
    refine ⟨toLex (Sum.inr (sSup B)), fun x hx ↦ ?_, fun v hv ↦ ?_⟩
    · obtain ⟨x | x, rfl⟩ := toLex.surjective x
      · exact inl_le_inr _ _
      · exact inr_le_inr_iff.2 (le_csSup hBb hx)
    · obtain ⟨v | v, rfl⟩ := toLex.surjective v
      · exact absurd (hv hb₀) not_inr_le_inl
      · exact inr_le_inr_iff.2 (csSup_le ⟨b₀, hb₀⟩ fun b hb ↦ inr_le_inr_iff.1 (hv hb))
  · have hA : A.Nonempty := by
      obtain ⟨x, hx⟩ := hs
      obtain ⟨x | x, rfl⟩ := toLex.surjective x
      · exact ⟨x, hx⟩
      · exact absurd ⟨x, hx⟩ hB
    have hsA (x) (hx : x ∈ s) : ∃ a ∈ A, x = toLex (Sum.inl a) := by
      obtain ⟨x | x, rfl⟩ := toLex.surjective x
      · exact ⟨x, hx, rfl⟩
      · exact absurd ⟨x, hx⟩ hB
    by_cases hAb : BddAbove A
    · refine ⟨toLex (Sum.inl (sSup A)), fun x hx ↦ ?_, fun v hv ↦ ?_⟩
      · obtain ⟨a, ha, rfl⟩ := hsA x hx
        exact inl_le_inl_iff.2 (le_csSup hAb ha)
      · obtain ⟨v | v, rfl⟩ := toLex.surjective v
        · exact inl_le_inl_iff.2 (csSup_le hA fun a ha ↦ inl_le_inl_iff.1 (hv ha))
        · exact inl_le_inr _ _
    · refine ⟨toLex (Sum.inr ⊥), fun x hx ↦ ?_, fun v hv ↦ ?_⟩
      · obtain ⟨a, -, rfl⟩ := hsA x hx
        exact inl_le_inr _ _
      · obtain ⟨v | v, rfl⟩ := toLex.surjective v
        · exact absurd ⟨v, fun a ha ↦ inl_le_inl_iff.1 (hv ha)⟩ hAb
        · exact inr_le_inr_iff.2 bot_le

end SumLex

namespace SumLex

open Sum.Lex

/-- In the lexicographic sum `α ⊕ₗ β` of two nonempty linear orders, the first without a greatest
element, if every ray `[a, →)` of `α` and every ray `(←, b]` of `β` has a countable order-dense
subset, then so does every closed interval of `α ⊕ₗ β`. -/
theorem exists_countable_dense {α β : Type*} [LinearOrder α] [LinearOrder β] [Nonempty α]
    [Nonempty β] [NoMaxOrder α]
    (hα : ∀ a : α, ∃ D : Set α, D.Countable ∧ ∀ x y, a ≤ x → x < y → ∃ d ∈ D, x < d ∧ d < y)
    (hβ : ∀ b : β, ∃ D : Set β, D.Countable ∧ ∀ x y, x < y → y ≤ b → ∃ d ∈ D, x < d ∧ d < y)
    (a b : α ⊕ₗ β) : ∃ D : Set (α ⊕ₗ β), D.Countable ∧
      ∀ x y, a ≤ x → x < y → y ≤ b → ∃ d ∈ D, x < d ∧ d < y := by
  obtain ⟨a₀, ha₀⟩ : ∃ a₀ : α, toLex (Sum.inl a₀) ≤ a := by
    obtain ⟨a | a, rfl⟩ := toLex.surjective a
    · exact ⟨a, le_rfl⟩
    · exact ⟨Classical.arbitrary α, inl_le_inr _ _⟩
  obtain ⟨b₀, hb₀⟩ : ∃ b₀ : β, b ≤ toLex (Sum.inr b₀) := by
    obtain ⟨b | b, rfl⟩ := toLex.surjective b
    · exact ⟨Classical.arbitrary β, inl_le_inr _ _⟩
    · exact ⟨b, le_rfl⟩
  obtain ⟨A, hAc, hA⟩ := hα a₀
  obtain ⟨B, hBc, hB⟩ := hβ b₀
  refine ⟨(fun d ↦ toLex (Sum.inl d)) '' A ∪ (fun d ↦ toLex (Sum.inr d)) '' B,
    (hAc.image _).union (hBc.image _), fun x y hx hxy hy ↦ ?_⟩
  have hx' := ha₀.trans hx
  have hy' := hy.trans hb₀
  obtain ⟨x | x, rfl⟩ := toLex.surjective x <;> obtain ⟨y | y, rfl⟩ := toLex.surjective y
  · obtain ⟨d, hd, h₁, h₂⟩ := hA x y (inl_le_inl_iff.1 hx') (inl_lt_inl_iff.1 hxy)
    exact ⟨_, .inl ⟨d, hd, rfl⟩, inl_lt_inl_iff.2 h₁, inl_lt_inl_iff.2 h₂⟩
  · obtain ⟨x', hx''⟩ := exists_gt x
    obtain ⟨d, hd, h₁, -⟩ := hA x x' (inl_le_inl_iff.1 hx') hx''
    exact ⟨_, .inl ⟨d, hd, rfl⟩, inl_lt_inl_iff.2 h₁, inl_lt_inr _ _⟩
  · exact absurd hxy not_inr_lt_inl
  · obtain ⟨d, hd, h₁, h₂⟩ := hB x y (inr_lt_inr_iff.1 hxy) (inr_le_inr_iff.1 hy')
    exact ⟨_, .inr ⟨d, hd, rfl⟩, inr_lt_inr_iff.2 h₁, inr_lt_inr_iff.2 h₂⟩

end SumLex

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.OmegaBounded
section _Consolidated_004

/-!
# ω-bounded spaces

A topological space `X` is *ω-bounded* if the closure of every countable subset of `X` is
compact. Mathlib has no name for this property, and we do not introduce one: following the
project's content, we state it as `∀ s : Set X, s.Countable → IsCompact (closure s)`.

## Main statements

* `TopologyByExample.countablyCompactSpace_of_omegaBounded`: an ω-bounded space is countably
  compact.
* `TopologyByExample.omegaBounded_pi`: a product of ω-bounded spaces, over any index type, is
  ω-bounded; `TopologyByExample.omegaBounded_pi_nat` is the case of a countable power `ℕ → X`.
* `TopologyByExample.omegaBounded_of_countable_bddAbove`: a linear order with the order topology
  in which closed intervals are compact, with a least element, is ω-bounded as soon as every
  countable set is bounded above.

(`TopologyByExample.compactSpace_of_separableSpace_of_omegaBounded`, in
`TopologyByExample.Theorems.Compactness`, is the remaining fact: a separable ω-bounded space is
compact.)

## Tags

ω-bounded, countably compact, product, order topology

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- An ω-bounded space is countably compact: the closure of the range of a sequence is compact,
so the sequence has a cluster point in it. -/
theorem countablyCompactSpace_of_omegaBounded
    (h : ∀ s : Set X, s.Countable → IsCompact (closure s)) : CountablyCompactSpace X := by
  refine ⟨isCountablyCompact_iff_seq_clusterPt.2 fun x _ ↦ ?_⟩
  obtain ⟨a, -, ha⟩ := h _ (countable_range x) (f := map x atTop)
    (le_principal_iff.2 (mem_map.2 (univ_mem' fun n ↦
      show x n ∈ closure (range x) from subset_closure (mem_range_self n))))
  exact ⟨a, mem_univ a, ha⟩

/-- A product of ω-bounded spaces is ω-bounded: the closure of a countable set `s` lies in the
product of the closures of its projections, which is compact by Tychonoff's theorem. -/
theorem omegaBounded_pi {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]
    (h : ∀ i, ∀ s : Set (Y i), s.Countable → IsCompact (closure s)) :
    ∀ s : Set (∀ i, Y i), s.Countable → IsCompact (closure s) := fun _ hs ↦
  (isCompact_univ_pi fun i ↦ h i _ (hs.image (Function.eval i))).of_isClosed_subset
    isClosed_closure <| closure_minimal
      (fun _ hx i _ ↦ subset_closure (mem_image_of_mem (Function.eval i) hx))
      (isClosed_set_pi fun _ _ ↦ isClosed_closure)

/-- A countable power of an ω-bounded space is ω-bounded. -/
theorem omegaBounded_pi_nat (h : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    ∀ s : Set (ℕ → X), s.Countable → IsCompact (closure s) :=
  omegaBounded_pi fun _ ↦ h

/-- A linear order with the order topology (more generally, with closed rays `Set.Iic b`), with a
least element and compact closed intervals, in which every countable set is bounded above, is
ω-bounded: the closure of a countable set bounded above by `b` is a closed subset of the
compact interval `[⊥, b]`. -/
theorem omegaBounded_of_countable_bddAbove {α : Type*} [LinearOrder α] [OrderBot α]
    [TopologicalSpace α] [ClosedIicTopology α] [CompactIccSpace α]
    (h : ∀ s : Set α, s.Countable → BddAbove s) :
    ∀ s : Set α, s.Countable → IsCompact (closure s) := fun s hs ↦ by
  obtain ⟨b, hb⟩ := h s hs
  exact (Icc_bot (a := b) ▸ isCompact_Icc).of_isClosed_subset isClosed_closure
    (closure_minimal hb isClosed_Iic)

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.OrderEndpoints
section _Consolidated_005

/-!
# Countably many one-sided endpoints of a set

Let `O` be a subset of a separable, densely ordered linear order with the order topology. Only
countably many points `x ∉ O` are the right end of an open interval `(a, x) ⊆ O` with `a < x`:
for two such points `x < y` the point `x` cannot lie in the interval of `y`, so the intervals are
disjoint, and each contains a point of a fixed countable dense set. The same holds for left ends.
These are used to show that the double arrow space is hereditarily Lindelöf.

## Main statements

* `TopologyByExample.countable_setOf_notMem_Ioo_subset_left`: countably many points `x ∉ O` have
  an interval `(a, x) ⊆ O` with `a < x`.
* `TopologyByExample.countable_setOf_notMem_Ioo_subset_right`: countably many points `x ∉ O` have
  an interval `(x, b) ⊆ O` with `x < b`.

## Tags

order topology, separable, countable, endpoints

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample

variable {α : Type*} [LinearOrder α] [TopologicalSpace α] [OrderTopology α] [DenselyOrdered α]
  [SeparableSpace α]

/-- In a separable, densely ordered linear order with the order topology, only countably many
points `x` outside a set `O` have an open interval `(a, x)`, `a < x`, contained in `O`. -/
theorem countable_setOf_notMem_Ioo_subset_left (O : Set α) :
    {x | x ∉ O ∧ ∃ a < x, Ioo a x ⊆ O}.Countable := by
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense α
  have h : ∀ x ∈ {x | x ∉ O ∧ ∃ a < x, Ioo a x ⊆ O}, ∃ d ∈ D, ∃ a < d, d < x ∧ Ioo a x ⊆ O := by
    rintro x ⟨-, a, hax, haO⟩
    obtain ⟨d, hdD, had, hdx⟩ := hD.exists_between hax
    exact ⟨d, hdD, a, had, hdx, haO⟩
  choose! d hdD a had hdx haO using h
  refine MapsTo.countable_of_injOn hdD (fun x hx y hy hxy ↦ ?_) hDc
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact hx.1 (haO y hy ⟨(had y hy).trans (hxy ▸ hdx x hx), hlt⟩)
  · exact hy.1 (haO x hx ⟨(had x hx).trans (hxy.symm ▸ hdx y hy), hlt⟩)

/-- In a separable, densely ordered linear order with the order topology, only countably many
points `x` outside a set `O` have an open interval `(x, b)`, `x < b`, contained in `O`. -/
theorem countable_setOf_notMem_Ioo_subset_right (O : Set α) :
    {x | x ∉ O ∧ ∃ b > x, Ioo x b ⊆ O}.Countable := by
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense α
  have h : ∀ x ∈ {x | x ∉ O ∧ ∃ b > x, Ioo x b ⊆ O}, ∃ d ∈ D, ∃ b > d, x < d ∧ Ioo x b ⊆ O := by
    rintro x ⟨-, b, hxb, hbO⟩
    obtain ⟨d, hdD, hxd, hdb⟩ := hD.exists_between hxb
    exact ⟨d, hdD, b, hdb, hxd, hbO⟩
  choose! d hdD b hdb hxd hbO using h
  refine MapsTo.countable_of_injOn hdD (fun x hx y hy hxy ↦ ?_) hDc
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact hy.1 (hbO x hx ⟨hlt, (hxy ▸ hxd y hy).trans (hdb x hx)⟩)
  · exact hx.1 (hbO y hy ⟨hlt, (hxy.symm ▸ hxd x hx).trans (hdb y hy)⟩)

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.OrderJumps
section _Consolidated_006

/-!
# Linear orders with jumps between any two points

A *jump* in a linear order is a pair `c ⋖ d`: `c < d` with nothing strictly between them. In the
order topology the set `Set.Iic c = Set.Iio d` is then both closed and open. If every two points
are separated by a jump, these sets separate points, so the space is totally separated.

## Main statements

* `TopologyByExample.isClopen_Iic_of_covBy`, `TopologyByExample.isClopen_Ici_of_covBy`: the two
  sides of a jump are clopen.
* `TopologyByExample.totallySeparatedSpace_of_exists_covBy`: a linear order with the order
  topology in which every two points `a < b` have a jump `a ≤ c ⋖ d ≤ b` between them is totally
  separated.

## Tags

order topology, covering relation, jump, clopen, totally separated

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

variable {α : Type*} [LinearOrder α] [TopologicalSpace α] [OrderTopology α]

/-- If `c ⋖ d`, then `Set.Iic c = Set.Iio d` is clopen in the order topology. -/
theorem isClopen_Iic_of_covBy {c d : α} (h : c ⋖ d) : IsClopen (Iic c) :=
  ⟨isClosed_Iic, h.Iio_eq ▸ isOpen_Iio⟩

/-- If `c ⋖ d`, then `Set.Ici d = Set.Ioi c` is clopen in the order topology. -/
theorem isClopen_Ici_of_covBy {c d : α} (h : c ⋖ d) : IsClopen (Ici d) :=
  ⟨isClosed_Ici, h.Ioi_eq ▸ isOpen_Ioi⟩

/-- A linear order with the order topology in which any two points `a < b` have a jump
`a ≤ c ⋖ d ≤ b` between them is totally separated: the clopen set `Set.Iic c` contains `a` but
not `b`. -/
theorem totallySeparatedSpace_of_exists_covBy
    (h : ∀ a b : α, a < b → ∃ c d, a ≤ c ∧ c ⋖ d ∧ d ≤ b) : TotallySeparatedSpace α := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun a b hab ↦ ?_
  rcases hab.lt_or_gt with hab | hab
  · obtain ⟨c, d, hac, hcd, hdb⟩ := h a b hab
    exact ⟨Iic c, isClopen_Iic_of_covBy hcd, hac, fun hbc ↦ (hcd.lt.trans_le hdb).not_ge hbc⟩
  · obtain ⟨c, d, hbc, hcd, hda⟩ := h b a hab
    exact ⟨Ici d, isClopen_Ici_of_covBy hcd, hda, fun hdb ↦ (hbc.trans_lt hcd.lt).not_ge hdb⟩

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.OrderTopology
section _Consolidated_007

/-!
# Linearly orderable spaces

A topological space `X` is *linearly orderable* if its topology is the order topology of some
linear order on `X`, and *completely linearly orderable* if that linear order can be taken to be
complete (every subset has a supremum and an infimum, so in particular there is a least and a
greatest element). We state these as `∃ o : LinearOrder X, letI := o; OrderTopology X` and
`∃ o : CompleteLinearOrder X, letI := o; OrderTopology X`.

## Main statements

* `TopologyByExample.exists_linearOrder_of_exists_completeLinearOrder`: a completely linearly
  orderable space is linearly orderable.
* `TopologyByExample.compactSpace_of_exists_completeLinearOrder`: a completely linearly orderable
  space is compact.
* `TopologyByExample.exists_completeLinearOrder_of_compactSpace`: conversely, a nonempty compact
  linearly orderable space is completely linearly orderable (indeed the given order is
  complete: `TopologyByExample.exists_isLUB_of_compactSpace`,
  `TopologyByExample.exists_isGLB_of_compactSpace`).
* `TopologyByExample.t2Space_of_exists_linearOrder`: a linearly orderable space is Hausdorff.
* `TopologyByExample.firstCountableTopology_of_countable_cofinal`: a linear order with the order
  topology is first countable if every `Set.Iio a` has a countable cofinal subset and every
  `Set.Ioi a` has a countable coinitial subset; `TopologyByExample.exists_countable_cofinal_Iio`
  and `TopologyByExample.exists_countable_coinitial_Ioi` give such subsets in a densely ordered
  first-countable linear order.
* `TopologyByExample.firstCountableTopology_of_countable_Iio`: the special case of a linear
  order with a successor function in which every `Set.Iio a` is countable (such as `ω₁`).
* `TopologyByExample.exists_countable_forall_mem_Ico`: in a second countable linear order with
  the order topology, any family of nonempty intervals `[x, b x)` has a countable subfamily
  covering the whole space.

## Tags

order topology, linearly ordered topological space, LOTS, compact, Hausdorff, first countable

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

section Orderable

variable {X : Type*} [TopologicalSpace X]

/-- A space whose topology is the order topology of a complete linear order has a linear order
whose order topology is its topology. -/
theorem exists_linearOrder_of_exists_completeLinearOrder
    (h : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) :
    ∃ o : LinearOrder X, letI := o; OrderTopology X := by
  obtain ⟨o, h⟩ := h
  exact ⟨o.toLinearOrder, h⟩

/-- A space whose topology is the order topology of a complete linear order is compact. -/
theorem compactSpace_of_exists_completeLinearOrder
    (h : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) : CompactSpace X := by
  obtain ⟨o, h⟩ := h
  have : OrderTopology X := h
  exact compactSpace_of_completeLinearOrder

/-- A space whose topology is the order topology of a linear order is Hausdorff. -/
theorem t2Space_of_exists_linearOrder (h : ∃ o : LinearOrder X, letI := o; OrderTopology X) :
    T2Space X := by
  obtain ⟨o, h⟩ := h
  have : OrderTopology X := h
  infer_instance

end Orderable

/-! ### Compact linear orders are complete -/

section Compact

variable {α : Type*} [LinearOrder α] [TopologicalSpace α] [OrderTopology α] [CompactSpace α]
  [Nonempty α]

/-- In a nonempty compact linear order with the order topology, every set has a least upper
bound: the greatest element of its closure if it is nonempty, and the least element of the space
if it is empty. -/
theorem exists_isLUB_of_compactSpace (s : Set α) : ∃ x, IsLUB s x := by
  rcases s.eq_empty_or_nonempty with rfl | hs
  · obtain ⟨m, hm⟩ := isCompact_univ.exists_isLeast (univ_nonempty (α := α))
    exact ⟨m, isLUB_empty_iff.2 fun x ↦ hm.2 (mem_univ x)⟩
  · obtain ⟨x, -, hx⟩ := isClosed_closure.isCompact.exists_isLUB hs.closure
    exact ⟨x, by rwa [IsLUB, upperBounds_closure] at hx⟩

/-- In a nonempty compact linear order with the order topology, every set has a greatest lower
bound. -/
theorem exists_isGLB_of_compactSpace (s : Set α) : ∃ x, IsGLB s x := by
  rcases s.eq_empty_or_nonempty with rfl | hs
  · obtain ⟨m, hm⟩ := isCompact_univ.exists_isGreatest (univ_nonempty (α := α))
    exact ⟨m, isGLB_empty_iff.2 fun x ↦ hm.2 (mem_univ x)⟩
  · obtain ⟨x, -, hx⟩ := isClosed_closure.isCompact.exists_isGLB hs.closure
    exact ⟨x, by rwa [IsGLB, lowerBounds_closure] at hx⟩

end Compact

/-- A nonempty compact space whose topology is the order topology of a linear order is the order
topology of a complete linear order (indeed, the given order is complete). -/
theorem exists_completeLinearOrder_of_compactSpace {X : Type*} [TopologicalSpace X]
    [CompactSpace X] (h : ∃ o : LinearOrder X, letI := o; OrderTopology X) [Nonempty X] :
    ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X := by
  obtain ⟨o, h⟩ := h
  have : OrderTopology X := h
  choose u hu using exists_isLUB_of_compactSpace (α := X)
  choose l hl using exists_isGLB_of_compactSpace (α := X)
  let : CompleteLattice X :=
    { (inferInstance : Lattice X) with
      sSup := u
      sInf := l
      isLUB_sSup := hu
      isGLB_sInf := hl
      top := u univ
      le_top := fun x ↦ (hu univ).1 (mem_univ x)
      bot := l univ
      bot_le := fun x ↦ (hl univ).1 (mem_univ x) }
  exact ⟨{ o, this, LinearOrder.toBiheytingAlgebra X with }, h⟩

/-! ### Countable cofinal sets and first countability of order topologies -/

section FirstCountable

variable {α : Type*} [LinearOrder α] [TopologicalSpace α] [OrderTopology α]

/-- A linear order with the order topology is first countable if each `Set.Iio a` has a
countable cofinal subset and each `Set.Ioi a` has a countable coinitial subset. -/
theorem firstCountableTopology_of_countable_cofinal
    (hl : ∀ a : α, ∃ s ⊆ Iio a, s.Countable ∧ ∀ b < a, ∃ c ∈ s, b ≤ c)
    (hr : ∀ a : α, ∃ s ⊆ Ioi a, s.Countable ∧ ∀ b > a, ∃ c ∈ s, c ≤ b) :
    FirstCountableTopology α where
  nhds_generated_countable a := by
    obtain ⟨s, hsa, hsc, hs⟩ := hl a
    obtain ⟨t, hta, htc, ht⟩ := hr a
    have h₁ : ⨅ b ∈ Iio a, 𝓟 (Ioi b) = ⨅ c ∈ Ioi '' s, 𝓟 c := by
      rw [iInf_image]
      refine le_antisymm (le_iInf₂ fun c hc ↦ iInf₂_le c (hsa hc)) (le_iInf₂ fun b hb ↦ ?_)
      obtain ⟨c, hc, hbc⟩ := hs b hb
      exact iInf₂_le_of_le c hc (principal_mono.2 (Ioi_subset_Ioi hbc))
    have h₂ : ⨅ b ∈ Ioi a, 𝓟 (Iio b) = ⨅ c ∈ Iio '' t, 𝓟 c := by
      rw [iInf_image]
      refine le_antisymm (le_iInf₂ fun c hc ↦ iInf₂_le c (hta hc)) (le_iInf₂ fun b hb ↦ ?_)
      obtain ⟨c, hc, hcb⟩ := ht b hb
      exact iInf₂_le_of_le c hc (principal_mono.2 (Iio_subset_Iio hcb))
    have := isCountablyGenerated_biInf_principal (hsc.image Ioi)
    have := isCountablyGenerated_biInf_principal (htc.image Iio)
    rw [nhds_eq_order, h₁, h₂]
    infer_instance

/-- A linear order with the order topology, in which every element that is not maximal has a
successor (a `SuccOrder`, as in any well order), is first countable as soon as every initial
segment `Set.Iio a` is countable: `Set.Iio a` is a countable cofinal subset of itself, and
`{Order.succ a}` is a coinitial subset of `Set.Ioi a`. -/
theorem firstCountableTopology_of_countable_Iio [SuccOrder α] (h : ∀ a : α, (Iio a).Countable) :
    FirstCountableTopology α :=
  firstCountableTopology_of_countable_cofinal
    (fun a ↦ ⟨Iio a, subset_rfl, h a, fun b hb ↦ ⟨b, hb, le_rfl⟩⟩)
    fun a ↦ ⟨{Order.succ a} ∩ Ioi a, inter_subset_right,
      (countable_singleton _).mono inter_subset_left, fun _ hb ↦
        ⟨Order.succ a, ⟨rfl, Order.lt_succ_of_not_isMax (not_isMax_of_lt hb)⟩,
          Order.succ_le_of_lt hb⟩⟩

/-- In a second countable linear order with the order topology, if `x < b x` for every `x`, then
countably many of the intervals `[x, b x)` cover the space.

The intervals `(x, b x)` have a countable subfamily with the same union `W`. The points `x` outside
`W` have pairwise disjoint intervals `(x, b x)`, so there are countably many of them, and each lies
in its own `[x, b x)`. -/
theorem exists_countable_forall_mem_Ico [SecondCountableTopology α] {b : α → α}
    (hb : ∀ x, x < b x) : ∃ t : Set α, t.Countable ∧ ∀ y, ∃ x ∈ t, y ∈ Ico x (b x) := by
  obtain ⟨T, hTc, hT⟩ := isOpen_iUnion_countable (fun x ↦ Ioo x (b x)) fun _ ↦ isOpen_Ioo
  set R := (⋃ x, Ioo x (b x))ᶜ
  have key : ∀ x ∈ R, ∀ y ∈ R, x < y → Disjoint (Ioo x (b x)) (Ioo y (b y)) := by
    intro x _ y hy hxy
    have hby : b x ≤ y := not_lt.1 fun h ↦ hy (mem_iUnion.2 ⟨x, hxy, h⟩)
    exact disjoint_left.2 fun z hz hz' ↦ (hz.2.trans_le hby).not_gt hz'.1
  have hR : R.Countable := by
    refine PairwiseDisjoint.countable_of_Ioo (fun x hx y hy hne ↦ ?_) fun x _ ↦ hb x
    rcases hne.lt_or_gt with h | h
    exacts [key x hx y hy h, (key y hy x hx h).symm]
  refine ⟨T ∪ R, hTc.union hR, fun y ↦ ?_⟩
  by_cases hy : y ∈ ⋃ x, Ioo x (b x)
  · rw [← hT, mem_iUnion₂] at hy
    obtain ⟨x, hx, hyx⟩ := hy
    exact ⟨x, .inl hx, Ioo_subset_Ico_self hyx⟩
  · exact ⟨y, .inr hy, left_mem_Ico.2 (hb y)⟩

variable [DenselyOrdered α] [FirstCountableTopology α]

/-- In a densely ordered first-countable linear order, each `Set.Iio a` has a countable cofinal
subset. -/
theorem exists_countable_cofinal_Iio (a : α) :
    ∃ s ⊆ Iio a, s.Countable ∧ ∀ b < a, ∃ c ∈ s, b ≤ c := by
  by_cases h : ∃ y, y < a
  · obtain ⟨y, hy⟩ := h
    obtain ⟨u, -, hu, hlim⟩ := exists_seq_strictMono_tendsto' hy
    refine ⟨range u, range_subset_iff.2 fun n ↦ (hu n).2, countable_range u, fun b hb ↦ ?_⟩
    obtain ⟨n, hn⟩ := (hlim.eventually (Ioi_mem_nhds hb)).exists
    exact ⟨u n, mem_range_self n, hn.le⟩
  · push Not at h
    exact ⟨∅, empty_subset _, countable_empty, fun b hb ↦ absurd hb (not_lt.2 (h b))⟩

/-- In a densely ordered first-countable linear order, each `Set.Ioi a` has a countable coinitial
subset. -/
theorem exists_countable_coinitial_Ioi (a : α) :
    ∃ s ⊆ Ioi a, s.Countable ∧ ∀ b > a, ∃ c ∈ s, c ≤ b := by
  by_cases h : ∃ y, a < y
  · obtain ⟨y, hy⟩ := h
    obtain ⟨u, -, hu, hlim⟩ := exists_seq_strictAnti_tendsto' hy
    refine ⟨range u, range_subset_iff.2 fun n ↦ (hu n).1, countable_range u, fun b hb ↦ ?_⟩
    obtain ⟨n, hn⟩ := (hlim.eventually (Iio_mem_nhds hb)).exists
    exact ⟨u n, mem_range_self n, hn.le⟩
  · push Not at h
    exact ⟨∅, empty_subset _, countable_empty, fun b hb ↦ absurd hb (not_lt.2 (h b))⟩

end FirstCountable

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.OrderTopologyIllustrations
section _Consolidated_008

/-!
# Convex components and connected ordered spaces

The convex-component description, bounded completeness forced by connectedness,
and the cut-point illustration from the general order-topology example.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.BookOrderTopology

variable {X : Type*} [LinearOrder X]

/-- A convex component is the largest convex subset containing the specified point. -/
theorem convex_component_spec (s : Set X) {x : X} (hx : x ∈ s) :
    x ∈ ordConnectedComponent s x ∧ ordConnectedComponent s x ⊆ s ∧
    OrdConnected (ordConnectedComponent s x) ∧
    ∀ t : Set X, OrdConnected t → x ∈ t → t ⊆ s → t ⊆ ordConnectedComponent s x := by
  refine ⟨self_mem_ordConnectedComponent.mpr hx, ordConnectedComponent_subset,
    inferInstance, fun t ht hxt hts ↦ ?_⟩
  let := ht
  exact subset_ordConnectedComponent hxt hts

/-- Convex components which meet coincide. -/
theorem convex_components_eq_of_inter {s : Set X} {x y : X}
    (h : (ordConnectedComponent s x ∩ ordConnectedComponent s y).Nonempty) :
    ordConnectedComponent s x = ordConnectedComponent s y := by
  obtain ⟨z, hxz, hyz⟩ := h
  exact (ordConnectedComponent_eq hxz).trans (ordConnectedComponent_eq hyz).symm

variable [TopologicalSpace X] [OrderTopology X]

/-- In a connected order topology, every nonempty bounded-above set has a supremum. -/
theorem exists_isLUB_of_preconnected [PreconnectedSpace X] {s : Set X}
    (hs : s.Nonempty) (hb : BddAbove s) : ∃ x, IsLUB s x := by
  by_contra hno
  have hc : IsClosed (upperBounds s) := by
    convert (isClosed_biInter fun a (_ : a ∈ s) ↦ (isClosed_Ici : IsClosed (Ici a))) using 1
    ext x
    simp [upperBounds]
  have ho : IsOpen (upperBounds s) := by
    apply isOpen_iff_mem_nhds.mpr
    intro u hu
    obtain ⟨v, hv, hvu⟩ : ∃ v ∈ upperBounds s, v < u := by
      by_contra! h
      exact hno ⟨u, hu, h⟩
    exact mem_of_superset (Ioi_mem_nhds hvu) fun x hx a ha ↦ (hv ha).trans hx.le
  have he := (show IsClopen (upperBounds s) from ⟨hc, ho⟩).eq_univ hb
  obtain ⟨a, ha⟩ := hs
  exact hno ⟨a, he ▸ mem_univ a, fun u hu ↦ hu ha⟩

/-- The dual bounded completeness conclusion. -/
theorem exists_isGLB_of_preconnected [PreconnectedSpace X] {s : Set X}
    (hs : s.Nonempty) (hb : BddBelow s) : ∃ x, IsGLB s x := by
  let : PreconnectedSpace Xᵒᵈ := ‹PreconnectedSpace X›
  exact exists_isLUB_of_preconnected (X := Xᵒᵈ) hs hb

/-- Connected order topologies are dense and conditionally complete in the order sense. -/
theorem connected_order_conditions [PreconnectedSpace X] :
    DenselyOrdered X ∧
    (∀ s : Set X, s.Nonempty → BddAbove s → ∃ x, IsLUB s x) ∧
    (∀ s : Set X, s.Nonempty → BddBelow s → ∃ x, IsGLB s x) :=
  ⟨denselyOrdered_of_preconnectedSpace, fun _ ↦ exists_isLUB_of_preconnected,
    fun _ ↦ exists_isGLB_of_preconnected⟩

/-- Removing a point with points on both sides leaves a disconnected subspace. -/
theorem not_isPreconnected_punctured {a p b : X} (hap : a < p) (hpb : p < b) :
    ¬IsPreconnected ({p}ᶜ : Set X) := by
  intro h
  have ha : a ∈ ({p}ᶜ : Set X) := by simpa using hap.ne
  have hb : b ∈ ({p}ᶜ : Set X) := by simpa using hpb.ne'
  have hp := h.Icc_subset ha hb ⟨hap.le, hpb.le⟩
  exact hp (mem_singleton p)

end TopologyByExample.BookOrderTopology

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.OrderedCCC
section _Consolidated_009

/-!
# Countable cofinal sets from the countable chain condition

A maximal disjoint family of intervals below a point is countable in a ccc
ordered space. Its right endpoints are cofinal below that point. The dual
argument gives coinitial sets, and hence first countability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

/-- Every family of sets has a maximal pairwise-disjoint subfamily. -/
theorem exists_maximal_disjoint_subfamily {X : Type*} (F : Set (Set X)) :
    ∃ M ⊆ F, M.PairwiseDisjoint id ∧
      ∀ U ∈ F, (∀ V ∈ M, Disjoint U V) → U ∈ M := by
  classical
  obtain ⟨M, hM, hmax⟩ := zorn_subset {M : Set (Set X) | M ⊆ F ∧ M.PairwiseDisjoint id} (by
    intro C hCF hC
    refine ⟨⋃₀ C, ⟨?_, ?_⟩, fun A hA ↦ subset_sUnion_of_mem hA⟩
    · rintro U ⟨A, hA, hU⟩
      exact (hCF hA).1 hU
    · intro U hU V hV hne
      obtain ⟨A, hA, hUA⟩ := hU
      obtain ⟨B, hB, hVB⟩ := hV
      rcases hC.total hA hB with hAB | hBA
      · exact (hCF hB).2 (hAB hUA) hVB hne
      · exact (hCF hA).2 hUA (hBA hVB) hne)
  refine ⟨M, hM.1, hM.2, ?_⟩
  intro U hUF hd
  have hI : insert U M ⊆ F ∧ (insert U M).PairwiseDisjoint id := by
    refine ⟨insert_subset hUF hM.1, hM.2.insert ?_⟩
    intro V hV _
    exact hd V hV
  exact hmax hI (subset_insert U M) (mem_insert U M)

variable {X : Type*} [LinearOrder X] [DenselyOrdered X]
  [TopologicalSpace X] [OrderTopology X]

/-- A subset with no greatest point in a ccc dense order has a countable cofinal subset. -/
theorem exists_countable_cofinal_subset_of_ccc
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) (A : Set X)
    (hA : ∀ b ∈ A, ∃ d ∈ A, b < d) :
    ∃ s ⊆ A, s.Countable ∧ ∀ b ∈ A, ∃ c ∈ s, b ≤ c := by
  classical
  let F : Set (Set X) := {U | ∃ l r : X, l < r ∧ r ∈ A ∧ U = Ioo l r}
  obtain ⟨M, hMF, hMd, hmax⟩ := exists_maximal_disjoint_subfamily F
  have hMc : M.Countable := hccc M (by
    intro U hU
    obtain ⟨l, r, hlr, _, rfl⟩ := hMF hU
    exact ⟨isOpen_Ioo, nonempty_Ioo.mpr hlr⟩) hMd
  have hends (U : M) : ∃ l r : X, l < r ∧ r ∈ A ∧ U.val = Ioo l r := hMF U.property
  choose l r hlt hra he using hends
  let s : Set X := range r
  have hs : s ⊆ A := by
    rintro _ ⟨U, rfl⟩
    exact hra U
  have hsc : s.Countable := by
    let : Countable M := hMc.to_subtype
    exact countable_range r
  refine ⟨s, hs, hsc, ?_⟩
  intro b hbA
  by_contra! hn
  obtain ⟨d, hdA, hbd⟩ := hA b hbA
  let U : Set X := Ioo b d
  have hUF : U ∈ F := ⟨b, d, hbd, hdA, rfl⟩
  have hd : ∀ V ∈ M, Disjoint U V := by
    intro V hV
    apply Set.disjoint_left.mpr
    intro x hxU hxV
    have hrb : r ⟨V, hV⟩ < b := hn _ (mem_range_self (f := r) ⟨V, hV⟩)
    have hx : x ∈ Ioo (l ⟨V, hV⟩) (r ⟨V, hV⟩) := (he ⟨V, hV⟩) ▸ hxV
    exact (not_lt_of_ge (hx.2.le.trans hrb.le)) hxU.1
  have hUM := hmax U hUF hd
  have hUU := hd U hUM
  exact (Set.not_nonempty_iff_eq_empty.mpr (disjoint_self.mp hUU)) (nonempty_Ioo.mpr hbd)

/-- The ccc gives a countable cofinal subset below each point of a dense linear order. -/
theorem exists_countable_cofinal_Iio_of_ccc
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) (a : X) :
    ∃ s ⊆ Iio a, s.Countable ∧ ∀ b < a, ∃ c ∈ s, b ≤ c :=
  exists_countable_cofinal_subset_of_ccc hccc (Iio a) fun b hb ↦ by
    obtain ⟨d, hbd, hda⟩ := exists_between hb
    exact ⟨d, hda, hbd⟩

/-- A ccc dense order without a greatest point has a countable cofinal set. -/
theorem exists_countable_cofinal_of_ccc [NoMaxOrder X]
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    ∃ s : Set X, s.Countable ∧ ∀ b, ∃ c ∈ s, b ≤ c := by
  obtain ⟨s, _, hsc, hs⟩ := exists_countable_cofinal_subset_of_ccc hccc univ (by
    intro b _
    obtain ⟨d, hbd⟩ := exists_gt b
    exact ⟨d, mem_univ d, hbd⟩)
  exact ⟨s, hsc, fun b ↦ hs b (mem_univ b)⟩

/-- Both countable endpoint families make a ccc dense linear order first countable. -/
theorem firstCountableTopology_of_ccc_dense_order
    (hccc : ∀ S : Set (Set X), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : FirstCountableTopology X :=
  firstCountableTopology_of_countable_cofinal
    (exists_countable_cofinal_Iio_of_ccc hccc)
    (exists_countable_cofinal_Iio_of_ccc (X := Xᵒᵈ) hccc)

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.OrdinalEndpoints
section _Consolidated_010

/-!
# Cofinality-one points below an uncountable-cofinality endpoint

Adding `ω₁` to a strict lower bound stays below any endpoint of uncountable
cofinality, with equality allowed. This supplies points of the original Rudin
space densely below the unrestricted endpoints of its realcompactification.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open scoped Cardinal Ordinal

namespace TopologyByExample

/-- A strict lower bound plus `ω₁` stays below an endpoint of uncountable cofinality. -/
theorem add_omegaOne_le_of_uncountable_cofinality {a b : Ordinal.{0}}
    (hab : a < b) (hb : ℵ₀ < b.cof) : a + ω₁ ≤ b := by
  have hsub : b - a ≠ 0 := by
    intro he
    have h := Ordinal.add_sub_cancel_of_le hab.le
    rw [he, add_zero] at h
    exact hab.ne h
  have hc : (b - a).cof = b.cof := by
    rw [← Ordinal.cof_add a hsub, Ordinal.add_sub_cancel_of_le hab.le]
  have hle : ω₁ ≤ b - a := by
    have h := (Cardinal.ord_le_ord.2 (Cardinal.aleph_one_le_iff.2 hb)).trans
      (hc ▸ Ordinal.ord_cof_le (b - a))
    simpa only [Cardinal.ord_aleph] using h
  calc
    a + ω₁ ≤ a + (b - a) := add_le_add_right hle a
    _ = b := Ordinal.add_sub_cancel_of_le hab.le

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.ProdLex
section _Consolidated_011

/-!
# Lexicographic products of linear orders

General results about the lexicographic product `α ×ₗ β` of two linear orders, with the order
topology.

## Main statements

* `TopologyByExample.ProdLex.exists_isLUB_and_exists_isGLB`: in the lexicographic product of two
  complete linear orders, every set has a least upper bound and a greatest lower bound.
* `TopologyByExample.ProdLex.instCompleteLinearOrder`: the lexicographic product of two complete
  linear orders is a complete linear order, with these bounds as suprema and infima. Hence, with
  the order topology, it is compact.
* `TopologyByExample.ProdLex.firstCountableTopology`: the lexicographic product of two densely
  ordered first-countable linear orders, the second bounded, is first countable in its order
  topology.
* `TopologyByExample.ProdLex.not_countableChainCondition`,
  `TopologyByExample.ProdLex.not_separableSpace`: if `α` is uncountable and `β` has a nonempty
  open interval, then `α ×ₗ β` does not satisfy the countable chain condition, and so is not
  separable, in its order topology.

## Tags

lexicographic order, order topology, complete linear order, first countable, separable

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-! ### Lexicographic products -/

namespace ProdLex

open Prod.Lex

section Complete

variable {α β : Type*} [CompleteLinearOrder α] [CompleteLinearOrder β]

/-- The supremum of a set `s` in a lexicographic product: its first coordinate is the supremum
`a` of the first coordinates of `s`, and its second coordinate is the supremum of the second
coordinates of the points of `s` with first coordinate `a` (which is `⊥` if there are none). -/
noncomputable instance instSupSet : SupSet (α ×ₗ β) where
  sSup s :=
    let a := sSup ((fun p ↦ (ofLex p).1) '' s)
    toLex (a, sSup {b | toLex (a, b) ∈ s})

/-- The infimum of a set `s` in a lexicographic product: its first coordinate is the infimum
`a` of the first coordinates of `s`, and its second coordinate is the infimum of the second
coordinates of the points of `s` with first coordinate `a` (which is `⊤` if there are none). -/
noncomputable instance instInfSet : InfSet (α ×ₗ β) where
  sInf s :=
    let a := sInf ((fun p ↦ (ofLex p).1) '' s)
    toLex (a, sInf {b | toLex (a, b) ∈ s})

/-- Unfolding lemma for the supremum in a lexicographic product. -/
theorem sSup_def (s : Set (α ×ₗ β)) :
    sSup s = toLex (sSup ((fun p ↦ (ofLex p).1) '' s),
      sSup {b | toLex (sSup ((fun p ↦ (ofLex p).1) '' s), b) ∈ s}) :=
  rfl

/-- Unfolding lemma for the infimum in a lexicographic product. -/
theorem sInf_def (s : Set (α ×ₗ β)) :
    sInf s = toLex (sInf ((fun p ↦ (ofLex p).1) '' s),
      sInf {b | toLex (sInf ((fun p ↦ (ofLex p).1) '' s), b) ∈ s}) :=
  rfl

private theorem isLUB_sSup' (s : Set (α ×ₗ β)) : IsLUB s (sSup s) := by
  set a := sSup ((fun p ↦ (ofLex p).1) '' s) with ha
  rw [sSup_def, ← ha]
  refine ⟨fun e he ↦ ?_, fun u hu ↦ ?_⟩
  · obtain ⟨⟨x, y⟩, rfl⟩ := toLex.surjective e
    have hxa : x ≤ a := le_sSup ⟨_, he, rfl⟩
    rcases hxa.lt_or_eq with hxa | rfl
    · exact toLex_le_toLex.2 (Or.inl hxa)
    · exact toLex_le_toLex.2 (Or.inr ⟨rfl, le_sSup he⟩)
  · obtain ⟨⟨x, y⟩, rfl⟩ := toLex.surjective u
    have hax : a ≤ x := sSup_le <| by
      rintro _ ⟨e, he, rfl⟩
      exact monotone_fst _ _ (hu he)
    rcases hax.lt_or_eq with hax | rfl
    · exact toLex_le_toLex.2 (Or.inl hax)
    · refine toLex_le_toLex.2 (Or.inr ⟨rfl, sSup_le fun b hb ↦ ?_⟩)
      rcases toLex_le_toLex.1 (hu hb) with h | ⟨-, h⟩
      · exact absurd h (lt_irrefl _)
      · exact h

private theorem isGLB_sInf' (s : Set (α ×ₗ β)) : IsGLB s (sInf s) := by
  set a := sInf ((fun p ↦ (ofLex p).1) '' s) with ha
  rw [sInf_def, ← ha]
  refine ⟨fun e he ↦ ?_, fun u hu ↦ ?_⟩
  · obtain ⟨⟨x, y⟩, rfl⟩ := toLex.surjective e
    have hax : a ≤ x := sInf_le ⟨_, he, rfl⟩
    rcases hax.lt_or_eq with hax | rfl
    · exact toLex_le_toLex.2 (Or.inl hax)
    · exact toLex_le_toLex.2 (Or.inr ⟨rfl, sInf_le he⟩)
  · obtain ⟨⟨x, y⟩, rfl⟩ := toLex.surjective u
    have hxa : x ≤ a := le_sInf <| by
      rintro _ ⟨e, he, rfl⟩
      exact monotone_fst _ _ (hu he)
    rcases hxa.lt_or_eq with hxa | rfl
    · exact toLex_le_toLex.2 (Or.inl hxa)
    · refine toLex_le_toLex.2 (Or.inr ⟨rfl, le_sInf fun b hb ↦ ?_⟩)
      rcases toLex_le_toLex.1 (hu hb) with h | ⟨-, h⟩
      · exact absurd h (lt_irrefl _)
      · exact h

/-- In the lexicographic product of two complete linear orders, every set has a least upper
bound and a greatest lower bound for the lexicographic order. -/
theorem exists_isLUB_and_exists_isGLB (s : Set (α ×ₗ β)) :
    (∃ x, IsLUB s x) ∧ ∃ x, IsGLB s x :=
  ⟨⟨_, isLUB_sSup' s⟩, ⟨_, isGLB_sInf' s⟩⟩

/-- The lexicographic product of two complete linear orders is a complete lattice. -/
noncomputable instance instCompleteLattice : CompleteLattice (α ×ₗ β) where
  isLUB_sSup s := by exact isLUB_sSup' s
  isGLB_sInf s := by exact isGLB_sInf' s

/-- The lexicographic product of two complete linear orders is a complete linear order. -/
noncomputable instance instCompleteLinearOrder : CompleteLinearOrder (α ×ₗ β) where
  __ := Prod.Lex.instLinearOrder α β
  __ := instCompleteLattice
  __ := LinearOrder.toBiheytingAlgebra _

end Complete

section Cofinal

variable {α β : Type*} [LinearOrder α] [LinearOrder β]

/-- If every `Set.Iio a` in `α` and every `Set.Iio b` in `β` has a countable cofinal subset, and
`β` has a top element, then every `Set.Iio p` in `α ×ₗ β` has a countable cofinal subset. -/
theorem exists_countable_cofinal_Iio [OrderTop β]
    (hα : ∀ a : α, ∃ s ⊆ Iio a, s.Countable ∧ ∀ b < a, ∃ c ∈ s, b ≤ c)
    (hβ : ∀ a : β, ∃ s ⊆ Iio a, s.Countable ∧ ∀ b < a, ∃ c ∈ s, b ≤ c) (p : α ×ₗ β) :
    ∃ s ⊆ Iio p, s.Countable ∧ ∀ q < p, ∃ c ∈ s, q ≤ c := by
  obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
  by_cases ht : ∃ t', t' < t
  · obtain ⟨t', ht'⟩ := ht
    obtain ⟨s, hst, hsc, hs⟩ := hβ t
    obtain ⟨c₀, hc₀, -⟩ := hs t' ht'
    refine ⟨(fun u ↦ toLex (x, u)) '' s, ?_, hsc.image _, fun q hq ↦ ?_⟩
    · rintro _ ⟨u, hu, rfl⟩
      exact toLex_lt_toLex.2 (Or.inr ⟨rfl, hst hu⟩)
    · obtain ⟨⟨y, v⟩, rfl⟩ := toLex.surjective q
      rcases toLex_lt_toLex.1 hq with hyx | ⟨rfl, hvt⟩
      · exact ⟨_, mem_image_of_mem _ hc₀, toLex_le_toLex.2 (Or.inl hyx)⟩
      · obtain ⟨c, hc, hvc⟩ := hs v hvt
        exact ⟨_, mem_image_of_mem _ hc, toLex_le_toLex.2 (Or.inr ⟨rfl, hvc⟩)⟩
  · push Not at ht
    obtain ⟨s, hsx, hsc, hs⟩ := hα x
    refine ⟨(fun y ↦ toLex (y, ⊤)) '' s, ?_, hsc.image _, fun q hq ↦ ?_⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact toLex_lt_toLex.2 (Or.inl (hsx hy))
    · obtain ⟨⟨y, v⟩, rfl⟩ := toLex.surjective q
      rcases toLex_lt_toLex.1 hq with hyx | ⟨-, hvt⟩
      · obtain ⟨c, hc, hyc⟩ := hs y hyx
        exact ⟨_, mem_image_of_mem _ hc, toLex_le_toLex'.2 ⟨hyc, fun _ ↦ le_top⟩⟩
      · exact absurd hvt (not_lt.2 (ht v))

/-- If every `Set.Ioi a` in `α` and every `Set.Ioi b` in `β` has a countable coinitial subset,
and `β` has a bottom element, then every `Set.Ioi p` in `α ×ₗ β` has a countable coinitial
subset. -/
theorem exists_countable_coinitial_Ioi [OrderBot β]
    (hα : ∀ a : α, ∃ s ⊆ Ioi a, s.Countable ∧ ∀ b > a, ∃ c ∈ s, c ≤ b)
    (hβ : ∀ a : β, ∃ s ⊆ Ioi a, s.Countable ∧ ∀ b > a, ∃ c ∈ s, c ≤ b) (p : α ×ₗ β) :
    ∃ s ⊆ Ioi p, s.Countable ∧ ∀ q > p, ∃ c ∈ s, c ≤ q := by
  obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
  by_cases ht : ∃ t', t < t'
  · obtain ⟨t', ht'⟩ := ht
    obtain ⟨s, hst, hsc, hs⟩ := hβ t
    obtain ⟨c₀, hc₀, -⟩ := hs t' ht'
    refine ⟨(fun u ↦ toLex (x, u)) '' s, ?_, hsc.image _, fun q hq ↦ ?_⟩
    · rintro _ ⟨u, hu, rfl⟩
      exact toLex_lt_toLex.2 (Or.inr ⟨rfl, hst hu⟩)
    · obtain ⟨⟨y, v⟩, rfl⟩ := toLex.surjective q
      rcases toLex_lt_toLex.1 hq with hxy | ⟨rfl, htv⟩
      · exact ⟨_, mem_image_of_mem _ hc₀, toLex_le_toLex.2 (Or.inl hxy)⟩
      · obtain ⟨c, hc, hcv⟩ := hs v htv
        exact ⟨_, mem_image_of_mem _ hc, toLex_le_toLex.2 (Or.inr ⟨rfl, hcv⟩)⟩
  · push Not at ht
    obtain ⟨s, hsx, hsc, hs⟩ := hα x
    refine ⟨(fun y ↦ toLex (y, ⊥)) '' s, ?_, hsc.image _, fun q hq ↦ ?_⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact toLex_lt_toLex.2 (Or.inl (hsx hy))
    · obtain ⟨⟨y, v⟩, rfl⟩ := toLex.surjective q
      rcases toLex_lt_toLex.1 hq with hxy | ⟨-, htv⟩
      · obtain ⟨c, hc, hcy⟩ := hs y hxy
        exact ⟨_, mem_image_of_mem _ hc, toLex_le_toLex'.2 ⟨hcy, fun _ ↦ bot_le⟩⟩
      · exact absurd htv (not_lt.2 (ht v))

end Cofinal

variable {α β : Type*} [LinearOrder α] [LinearOrder β]

/-- The lexicographic product `α ×ₗ β` of two densely ordered first-countable linear orders, with
`β` bounded, is first countable in its order topology. -/
theorem firstCountableTopology [TopologicalSpace α] [OrderTopology α] [DenselyOrdered α]
    [FirstCountableTopology α] [TopologicalSpace β] [OrderTopology β] [DenselyOrdered β]
    [FirstCountableTopology β] [BoundedOrder β] [TopologicalSpace (α ×ₗ β)]
    [OrderTopology (α ×ₗ β)] : FirstCountableTopology (α ×ₗ β) :=
  firstCountableTopology_of_countable_cofinal
    (exists_countable_cofinal_Iio TopologyByExample.exists_countable_cofinal_Iio
      TopologyByExample.exists_countable_cofinal_Iio)
    (exists_countable_coinitial_Ioi TopologyByExample.exists_countable_coinitial_Ioi
      TopologyByExample.exists_countable_coinitial_Ioi)

/-- The open interval from `(x, a)` to `(x, c)` in `α ×ₗ β` lies in the
fibre over `x`. -/
theorem fst_eq_of_mem_Ioo {x : α} {a c : β} {z : α ×ₗ β}
    (hz : z ∈ Ioo (toLex (x, a)) (toLex (x, c))) : (ofLex z).1 = x :=
  le_antisymm (monotone_fst _ _ hz.2.le) (monotone_fst _ _ hz.1.le)

/-- If `α` is uncountable and `β` has a nonempty open interval `(a, c)`, then the lexicographic
product `α ×ₗ β` does not satisfy the countable chain condition in its order topology: the open
intervals from `(x, a)` to `(x, c)`, `x : α`, are uncountably many pairwise disjoint nonempty open
sets. -/
theorem not_countableChainCondition [Uncountable α] [TopologicalSpace (α ×ₗ β)]
    [OrderTopology (α ×ₗ β)] {a b c : β} (hab : a < b) (hbc : b < c) :
    ¬∀ S : Set (Set (α ×ₗ β)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  set f : α → Set (α ×ₗ β) := fun x ↦ Ioo (toLex (x, a)) (toLex (x, c))
  have hne (x : α) : (f x).Nonempty :=
    ⟨toLex (x, b), toLex_lt_toLex.2 (Or.inr ⟨rfl, hab⟩), toLex_lt_toLex.2 (Or.inr ⟨rfl, hbc⟩)⟩
  have hdisj {x y : α} (hxy : x ≠ y) : Disjoint (f x) (f y) :=
    Set.disjoint_left.2 fun z hzx hzy ↦
      hxy ((fst_eq_of_mem_Ioo hzx).symm.trans (fst_eq_of_mem_Ioo hzy))
  have hinj : Function.Injective f := fun x y hxy ↦ by
    by_contra hxy'
    obtain ⟨z, hz⟩ := hne x
    exact Set.disjoint_left.1 (hdisj hxy') hz (hxy ▸ hz)
  have hc := h (range f) (by rintro _ ⟨x, rfl⟩; exact ⟨isOpen_Ioo, hne x⟩) <| by
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hxy
    exact hdisj fun h ↦ hxy (h ▸ rfl)
  have := hc.preimage_of_injOn hinj.injOn
  rw [preimage_range] at this
  exact not_countable_univ this

/-- If `α` is uncountable and `β` has a nonempty open interval `(a, c)`, then the lexicographic
product `α ×ₗ β` is not separable in its order topology, since it does not satisfy the countable
chain condition. -/
theorem not_separableSpace [Uncountable α] [TopologicalSpace (α ×ₗ β)] [OrderTopology (α ×ₗ β)]
    {a b c : β} (hab : a < b) (hbc : b < c) : ¬SeparableSpace (α ×ₗ β) := fun _ ↦
  not_countableChainCondition hab hbc (countableChainCondition_of_separableSpace (X := α ×ₗ β))

end ProdLex

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.TreeSiblings
section _Consolidated_012

/-!
# Sibling pairs in the binary tree

Number the nonempty finite binary words by the natural numbers. Each path
meets one node per level. Two paths can contain a sibling pair only at their
first disagreement. Thus finitely many paths contain only finitely many such
pairs. Yet after cutting off any finite initial segment on each path we can
still find two remaining siblings. Indeed two paths must have chosen the
same cut node, and their first disagreement lies beyond it.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Spaces.Incidence.Tree

/-- An infinite binary path. -/
abbrev Path := ℕ → Bool

/-- Number the words, keeping the length as part of the code. -/
def number : (Σ n : ℕ, Fin (n + 1) → Bool) ≃ ℕ := by
  have : Infinite (Σ n : ℕ, Fin (n + 1) → Bool) :=
    Infinite.of_injective (fun n : ℕ ↦ (⟨n, fun _ ↦ false⟩ : Σ k : ℕ, Fin (k + 1) → Bool))
      (fun _ _ h ↦ congrArg Sigma.fst h)
  exact Classical.choice nonempty_equiv_of_countable

/-- The word formed by the first n + 1 bits. -/
def node (p : Path) (n : ℕ) : ℕ := number ⟨n, fun i ↦ p i⟩

private theorem level {p q : Path} {m n : ℕ} (h : node p m = node q n) : m = n :=
  congrArg Sigma.fst (number.injective h)

private theorem agree {p q : Path} {n : ℕ} (h : node p n = node q n)
    {k : ℕ} (hk : k ≤ n) : p k = q k := by
  have he : (fun i : Fin (n + 1) ↦ p i) = fun i : Fin (n + 1) ↦ q i :=
    eq_of_heq (Sigma.mk.inj (number.injective h)).2
  exact congrFun he ⟨k, Nat.lt_succ_of_le hk⟩

/-- Distinct levels have distinct codes. -/
theorem inj (p : Path) : Injective (node p) := fun _ _ h ↦ level h

/-- Ordered siblings, with the false child listed first. -/
def Bad : Set (ℕ × ℕ) := {z | ∃ (p q : Path) (n : ℕ),
  z = (node p n, node q n) ∧ (∀ k < n, p k = q k) ∧ p n = false ∧ q n = true}

/-- The two children have different labels. -/
theorem distinct {i j : ℕ} (h : (i, j) ∈ Bad) : i ≠ j := by
  obtain ⟨p, q, n, he, _, hp, hq⟩ := h
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
  intro hh
  have := agree hh le_rfl
  simp [hp, hq] at this

/-- No choice of finite cutoffs removes every sibling pair. -/
theorem collision (N : Path → ℕ) :
    ∃ p q n, N p ≤ n ∧ N q ≤ n ∧ (node p n, node q n) ∈ Bad := by
  classical
  have not_inj : ¬ Injective (fun p ↦ node p (N p)) := by
    intro h
    have : Countable Path := h.countable
    obtain ⟨f, hf⟩ := exists_surjective_nat Path
    obtain ⟨n, hn⟩ := hf (fun k ↦ !(f k k))
    have := congrFun hn n
    simp at this
  obtain ⟨p, q, he, hpq⟩ := not_injective_iff.mp not_inj
  have hN : N p = N q := level he
  have diff : ∃ n, p n ≠ q n := by_contra fun h ↦ hpq (funext fun _ ↦
    by_contra fun hh ↦ h ⟨_, hh⟩)
  let n := Nat.find diff
  have hd : p n ≠ q n := Nat.find_spec diff
  have ha (k : ℕ) (hk : k < n) : p k = q k := not_not.mp (Nat.find_min diff hk)
  have hn : N q ≤ n := le_of_not_gt fun h ↦ hd (agree
    (show node p (N q) = node q (N q) by rw [← hN] at he ⊢; exact he) h.le)
  have hn' : N p ≤ n := hN.symm ▸ hn
  cases hp : p n <;> cases hq : q n
  · exact (hd (hp.trans hq.symm)).elim
  · exact ⟨p, q, n, hn', hn, p, q, n, rfl, ha, hp, hq⟩
  · exact ⟨q, p, n, hn, hn', q, p, n, rfl, fun k hk ↦ (ha k hk).symm, hq, hp⟩
  · exact (hd (hp.trans hq.symm)).elim

private theorem split_at (p q : Path) {z : ℕ × ℕ}
    (h : z ∈ Bad ∩ (range (node p) ×ˢ range (node q))) :
    ∃ n, z = (node p n, node q n) ∧ (∀ k < n, p k = q k) ∧ p n ≠ q n := by
  obtain ⟨⟨r, s, n, rfl, hsame, hr, hs⟩, ⟨i, hi⟩, j, hj⟩ := h
  have hp : node p i = node r n := hi
  have hq : node q j = node s n := hj
  obtain rfl := level hp
  obtain rfl := level hq
  refine ⟨_, Prod.ext hp.symm hq.symm, fun k hk ↦ ?_, ?_⟩
  · exact (agree hp hk.le).trans ((hsame k hk).trans (agree hq hk.le).symm)
  · rw [agree hp le_rfl, agree hq le_rfl, hr, hs]
    decide

/-- A pair of paths has at most one first disagreement. -/
theorem finite (p q : Path) :
    (Bad ∩ (range (node p) ×ˢ range (node q))).Finite := by
  apply Set.Subsingleton.finite
  intro x hx y hy
  obtain ⟨i, rfl, hi, hi'⟩ := split_at p q hx
  obtain ⟨j, rfl, hj, hj'⟩ := split_at p q hy
  have : i = j := le_antisymm (le_of_not_gt (fun h ↦ hj' (hi j h)))
    (le_of_not_gt (fun h ↦ hi' (hj i h)))
  rw [this]

/-- Sets covered by finitely many paths. -/
def Small (S : Set ℕ) : Prop :=
  ∃ A : Set Path, A.Finite ∧ S ⊆ ⋃ p ∈ A, range (node p)

variable {S T : Set ℕ}

/-- A single path is small. -/
theorem small_path (p : Path) : Small (range (node p)) :=
  ⟨{p}, finite_singleton _, fun _ h ↦ mem_iUnion₂.mpr ⟨p, rfl, h⟩⟩

/-- Subsets of small sets are small. -/
theorem Small.mono (h : Small S) (ht : T ⊆ S) : Small T := by
  obtain ⟨A, ha, hs⟩ := h
  exact ⟨A, ha, ht.trans hs⟩

/-- Small sets are closed under binary unions. -/
theorem Small.union (h : Small S) (k : Small T) : Small (S ∪ T) := by
  obtain ⟨A, ha, hs⟩ := h
  obtain ⟨B, hb, ht⟩ := k
  refine ⟨A ∪ B, ha.union hb, union_subset ?_ ?_⟩
  · exact hs.trans (biUnion_mono subset_union_left fun _ _ ↦ Subset.rfl)
  exact ht.trans (biUnion_mono subset_union_right fun _ _ ↦ Subset.rfl)

/-- Every natural number codes a word on some path. -/
theorem exists_path (i : ℕ) : ∃ p, i ∈ range (node p) := by
  obtain ⟨⟨n, w⟩, rfl⟩ := number.surjective i
  let p (k : ℕ) := if h : k < n + 1 then w ⟨k, h⟩ else false
  have he : (fun j : Fin (n + 1) ↦ p j) = w := by
    funext j
    exact dite_eq_left j.isLt
  exact ⟨p, n, by rw [node, he]⟩

/-- In particular all finite sets are small. -/
theorem small_finite (h : S.Finite) : Small S := by
  choose p hp using exists_path
  exact ⟨p '' S, h.image _, fun i hi ↦
    mem_iUnion₂.mpr ⟨p i, mem_image_of_mem _ hi, hp i⟩⟩

/-- A finite family of paths contains only finitely many ordered sibling pairs. -/
theorem Small.pairs (h : Small S) : (Bad ∩ (S ×ˢ S)).Finite := by
  obtain ⟨A, ha, hs⟩ := h
  apply (ha.biUnion (fun p _ ↦ ha.biUnion (fun q _ ↦ finite p q))).subset
  intro z hz
  obtain ⟨p, hp, hpz⟩ := mem_iUnion₂.mp (hs hz.2.1)
  obtain ⟨q, hq, hqz⟩ := mem_iUnion₂.mp (hs hz.2.2)
  exact mem_iUnion₂.mpr ⟨p, hp, mem_iUnion₂.mpr ⟨q, hq, hz.1, hpz, hqz⟩⟩

/-- No finite family of paths covers the whole tree. -/
theorem Small.ne_univ (h : Small S) : S ≠ univ := by
  rintro rfl
  let p : Path := fun _ ↦ false
  apply infinite_range_of_injective (inj p)
  apply (h.pairs.image Prod.fst).subset
  rintro _ ⟨n, rfl⟩
  let q : Path := fun k ↦ decide (k = n)
  have hb : (node p n, node q n) ∈ Bad :=
    ⟨p, q, n, rfl, fun k hk ↦ by simp [p, q, hk.ne], rfl, by simp [q]⟩
  exact ⟨_, ⟨hb, trivial, trivial⟩, rfl⟩

end TopologyByExample.Spaces.Incidence.Tree

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.UpperSetLinearOrder
section _Consolidated_013

/-!
# The upper set topology on a linear order of size larger than the continuum

Give a linearly ordered set `α` the topology whose open sets are its upper sets. Any two nonempty
open sets meet, so the space satisfies the countable chain condition. The closed sets are the
lower sets; if two sets `s` and `t` are separated, then neither contains a point below a point
of the other, which in a linear order forces one of them to be empty, so the space is completely
normal. Every basis must contain, for each point `x`, an open set squeezed between `{x}` and
`Ici x`, and such a set determines `x`; hence the weight is at least the cardinality of `α`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.UpperSetLinearOrder

variable {α : Type*} [LinearOrder α] [TopologicalSpace α] [Topology.IsUpperSet α]

/-- A linear order with the upper set topology is completely normal: separated sets cannot both
be nonempty. -/
theorem completelyNormalSpace_of_isUpperSet : CompletelyNormalSpace α := by
  refine ⟨fun s t hs ht ↦ ?_⟩
  rcases s.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · simp
  rcases t.eq_empty_or_nonempty with rfl | ⟨y, hy⟩
  · simp
  exfalso
  rcases le_total x y with h | h
  · have hxt : x ∈ closure t := closure_mono (singleton_subset_iff.2 hy)
      (by rw [Topology.IsUpperSet.closure_singleton]; exact h)
    exact disjoint_left.1 ht hx hxt
  · have hys : y ∈ closure s := closure_mono (singleton_subset_iff.2 hx)
      (by rw [Topology.IsUpperSet.closure_singleton]; exact h)
    exact disjoint_left.1 hs hys hy

/-- In a linear order with the upper set topology, any two nonempty open sets meet, so every
family of pairwise disjoint nonempty open sets is countable. -/
theorem ccc_of_isUpperSet (S : Set (Set α)) (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable := by
  refine Set.Subsingleton.countable fun s hs t ht ↦ ?_
  by_contra hne
  obtain ⟨x, hx⟩ := (hS s hs).2
  obtain ⟨y, hy⟩ := (hS t ht).2
  have us : IsUpperSet s := Topology.IsUpperSet.isOpen_iff_isUpperSet.1 (hS s hs).1
  have ut : IsUpperSet t := Topology.IsUpperSet.isOpen_iff_isUpperSet.1 (hS t ht).1
  exact disjoint_left.1 (hd hs ht hne) (us (le_max_left x y) hx) (ut (le_max_right x y) hy)

/-- In a linear order with the upper set topology, every basis has at least as many members as
there are points. -/
theorem mk_le_of_isTopologicalBasis {B : Set (Set α)} (hB : IsTopologicalBasis B) :
    #α ≤ #B := by
  have key : ∀ x : α, ∃ b ∈ B, x ∈ b ∧ b ⊆ Ici x := fun x ↦
    hB.exists_subset_of_mem_open (mem_Ici.2 le_rfl)
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici x))
  choose f hfB hxf hfsub using key
  refine mk_le_of_injective (f := fun x ↦ (⟨f x, hfB x⟩ : B)) fun x y hxy ↦ ?_
  have h : f x = f y := congrArg Subtype.val hxy
  have h1 : x ≤ y := hfsub x (h ▸ hxf y)
  have h2 : y ≤ x := hfsub y (h ▸ hxf x)
  exact le_antisymm h1 h2

end TopologyByExample.UpperSetLinearOrder

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.WellOrder
section _Consolidated_014

/-!
# Well orders: conditional completeness, and uncountable cofinality against perfect normality

In a well-ordered set every nonempty subset has a least element, which is its greatest lower
bound; and a nonempty subset with an upper bound has a least upper bound, the least element of
its (nonempty) set of upper bounds. Mathlib packages this as the structure
`WellFoundedLT.conditionallyCompleteLinearOrderBot`; this file states it as a theorem about the
given order, in the form used for complete linear orders elsewhere in the project
(`TopologyByExample.ProdLex.exists_isLUB_and_exists_isGLB`).

Next, let `α` be a nonempty well order without a greatest element, with the order topology, in
which every countable set is bounded above (for example `ω₁`, or any regular uncountable
cardinal). Then the set of non-isolated points of `α` is closed (in any space, the isolated points
form an open set) but not a Gδ set, so `α` is not perfectly normal. The two ingredients are:

* an open set containing every non-isolated point contains a tail `Set.Ici c`: otherwise there is
  a strictly increasing sequence outside it, whose supremum is a non-isolated point all of whose
  neighbourhoods meet the sequence;
* no tail consists of non-isolated points, since every successor is isolated.

Countably many tails have a common tail, as the countable set of their starting points is bounded.

## Main statements

* `TopologyByExample.exists_isLUB_and_exists_isGLB_of_wellFoundedLT`: in a well order, every
  nonempty subset with an upper bound has a least upper bound, and every nonempty subset has a
  greatest lower bound.
* `TopologyByExample.isOpen_singleton_succ`: in a linear order with the order topology, the
  successor of any point is isolated.
* `TopologyByExample.isClosed_setOf_not_isOpen_singleton`: the non-isolated points of any space
  form a closed set.
* `TopologyByExample.not_isGδ_setOf_not_isOpen_singleton`: in a well order as above they do not
  form a Gδ set.
* `TopologyByExample.not_perfectlyNormalSpace_of_bddAbove_of_countable`: such a well order is not
  perfectly normal.

## Tags

well order, conditionally complete, least upper bound, ordinal, ω₁, uncountable cofinality,
Gδ set, perfectly normal

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- In a well order, every nonempty subset with an upper bound has a least upper bound, and every
nonempty subset has a greatest lower bound (its least element). -/
theorem exists_isLUB_and_exists_isGLB_of_wellFoundedLT {α : Type*} [LinearOrder α]
    [WellFoundedLT α] :
    (∀ s : Set α, s.Nonempty → BddAbove s → ∃ x, IsLUB s x) ∧
      ∀ s : Set α, s.Nonempty → ∃ x, IsGLB s x := by
  have least (t : Set α) (ht : t.Nonempty) : IsLeast t (wellFounded_lt.min t ht) :=
    ⟨wellFounded_lt.min_mem t ht, fun _ hy ↦ not_lt.1 (wellFounded_lt.not_lt_min t hy)⟩
  exact ⟨fun s _ hb ↦ ⟨_, least _ hb⟩, fun s hs ↦ ⟨_, (least s hs).isGLB⟩⟩

/-- In any topological space, the non-isolated points form a closed set. -/
theorem isClosed_setOf_not_isOpen_singleton {X : Type*} [TopologicalSpace X] :
    IsClosed {x : X | ¬IsOpen ({x} : Set X)} := by
  rw [← isOpen_compl_iff]
  convert isOpen_biUnion (s := {x : X | IsOpen ({x} : Set X)}) fun x hx ↦ hx using 1
  ext x
  simp

variable {α : Type*} [LinearOrder α] [WellFoundedLT α] [TopologicalSpace α] [OrderTopology α]

/-- In a linear order with the order topology and no greatest element, the successor `a + 1` of
any point is isolated: `{a + 1}` is the open set `(a, a + 2)`. -/
theorem isOpen_singleton_succ {β : Type*} [LinearOrder β] [SuccOrder β] [NoMaxOrder β]
    [TopologicalSpace β] [OrderTopology β] (a : β) : IsOpen ({Order.succ a} : Set β) := by
  convert isOpen_Ioo (a := a) (b := Order.succ (Order.succ a)) using 1
  ext y
  simp only [mem_singleton_iff, mem_Ioo]
  constructor
  · rintro rfl
    exact ⟨Order.lt_succ a, Order.lt_succ _⟩
  · rintro ⟨h₁, h₂⟩
    exact le_antisymm (Order.lt_succ_iff.1 h₂) (Order.succ_le_of_lt h₁)

/-- In a well order with the order topology, every point other than a greatest element has an
isolated point above it, its successor. -/
theorem exists_le_isOpen_singleton_of_wellFoundedLT [NoMaxOrder α] (c : α) :
    ∃ x, c ≤ x ∧ IsOpen ({x} : Set α) :=
  let := SuccOrder.ofLinearWellFoundedLT α
  ⟨Order.succ c, Order.le_succ c, isOpen_singleton_succ c⟩

/-- In a well order with the order topology in which every countable set is bounded above, an
open set containing every non-isolated point contains a tail. -/
theorem exists_Ici_subset_of_setOf_not_isOpen_singleton_subset [NoMaxOrder α] [Nonempty α]
    (h : ∀ s : Set α, s.Countable → BddAbove s) {U : Set α} (hU : IsOpen U)
    (hLU : {x : α | ¬IsOpen ({x} : Set α)} ⊆ U) : ∃ c, Ici c ⊆ U := by
  by_contra! hc
  choose f hcf hfU using fun c ↦ not_subset.1 (hc c)
  choose g hg using fun c : α ↦ exists_gt c
  let a : ℕ → α := fun n ↦ Nat.rec (f (Classical.arbitrary α)) (fun _ x ↦ f (g x)) n
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ (hg (a n)).trans_le (hcf (g (a n)))
  have haU (n : ℕ) : a n ∉ U := by
    cases n with
    | zero => exact hfU _
    | succ n => exact hfU _
  obtain ⟨s, hs⟩ := exists_isLUB_and_exists_isGLB_of_wellFoundedLT.1 _ (range_nonempty a)
    (h _ (countable_range a))
  -- every neighbourhood of the supremum meets the sequence
  have hmeet {V : Set α} (hV : V ∈ 𝓝 s) : ∃ n, a n ∈ V := by
    obtain ⟨l, hl, hlV⟩ := exists_Ioc_subset_of_mem_nhds hV
      ⟨a 0, (ha (Nat.zero_lt_one)).trans_le (hs.1 (mem_range_self 1))⟩
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (lt_isLUB_iff hs).1 hl
    exact ⟨n, hlV ⟨hn, hs.1 (mem_range_self n)⟩⟩
  have hsL : ¬IsOpen ({s} : Set α) := fun hs' ↦ by
    obtain ⟨n, hn⟩ := hmeet (hs'.mem_nhds rfl)
    exact (ha (Nat.lt_succ_self n)).not_ge (hn ▸ hs.1 (mem_range_self (n + 1)))
  obtain ⟨n, hn⟩ := hmeet (hU.mem_nhds (hLU hsL))
  exact haU n hn

/-- In a nonempty well order without a greatest element, with the order topology, in which every
countable set is bounded above, the non-isolated points do not form a Gδ set. -/
theorem not_isGδ_setOf_not_isOpen_singleton [NoMaxOrder α] [Nonempty α]
    (h : ∀ s : Set α, s.Countable → BddAbove s) :
    ¬IsGδ {x : α | ¬IsOpen ({x} : Set α)} := by
  intro hG
  obtain ⟨U, hUo, hU⟩ := isGδ_iff_eq_iInter_nat.1 hG
  choose c hc using fun n ↦ exists_Ici_subset_of_setOf_not_isOpen_singleton_subset h (hUo n)
    (hU ▸ iInter_subset _ n)
  obtain ⟨b, hb⟩ := h _ (countable_range c)
  obtain ⟨x, hbx, hx⟩ := exists_le_isOpen_singleton_of_wellFoundedLT b
  have : x ∈ ⋂ n, U n :=
    mem_iInter.2 fun n ↦ hc n ((hb (mem_range_self n)).trans hbx)
  rw [← hU] at this
  exact this hx

/-- A nonempty well order without a greatest element, with the order topology, in which every
countable set is bounded above (such as `ω₁`) is not perfectly normal. -/
theorem not_perfectlyNormalSpace_of_bddAbove_of_countable [NoMaxOrder α] [Nonempty α]
    (h : ∀ s : Set α, s.Countable → BddAbove s) : ¬PerfectlyNormalSpace α := fun _ ↦
  not_isGδ_setOf_not_isOpen_singleton h isClosed_setOf_not_isOpen_singleton.isGδ

end TopologyByExample

end

end _Consolidated_014
