/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Fin.Basic
public import Mathlib.Order.WellFoundedSet
public import Mathlib.Order.Zorn
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Order.OrderClosed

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
