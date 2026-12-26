/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# A large-weight fan with a Gδ diagonal

Take countably many rows of leaves indexed by infinite binary strings.
At the tip of the fan each column converges separately. Within each row
add a node for each finite string. At a node of length r take leaves
extending the string whose assigned value at r exceeds a threshold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TailFan

/-- An infinite binary string labels a column. -/
abbrev Branch := ℕ → Bool

/-- Each node is labelled with a finite binary string. -/
abbrev Label := Σ r : ℕ, Fin r → Bool

/-- The tip, the nodes and the leaves with the given height functions. -/
inductive Space (w : Branch → ℕ → ℕ)
  /-- The common limit of the columns. -/
  | tip
  /-- A point in row k testing a finite binary string. -/
  | node (k : ℕ) (s : Label)
  /-- The isolated point in row k and column b. -/
  | leaf (k : ℕ) (b : Branch)

open Space

variable {w : Branch → ℕ → ℕ}

/-- A branch agrees with a label at every coordinate of the label. -/
@[expose] def Extends (b : Branch) (s : Label) : Prop := ∀ i : Fin s.1, b i.val = s.2 i

/-- Each column converges to the tip. Basic neighbourhoods of a node use a
threshold on the heights of branches extending its label. -/
instance : TopologicalSpace (Space w) where
  IsOpen U := (tip ∈ U → ∀ b, ∀ᶠ k in atTop, leaf k b ∈ U) ∧
    ∀ k s, node k s ∈ U → ∃ n, ∀ b, Extends b s → n ≤ w b s.1 → leaf k b ∈ U
  isOpen_univ := ⟨fun _ _ ↦ .of_forall fun _ ↦ trivial,
    fun _ _ _ ↦ ⟨0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨fun h b ↦ (hu.1 h.1 b).and (hv.1 h.2 b), fun k s h ↦ ?_⟩
    obtain ⟨n, hn⟩ := hu.2 k s h.1
    obtain ⟨m, hm⟩ := hv.2 k s h.2
    exact ⟨max n m, fun b hb he ↦
      ⟨hn b hb ((le_max_left _ _).trans he), hm b hb ((le_max_right _ _).trans he)⟩⟩
  isOpen_sUnion _ h := by
    constructor
    · rintro ⟨U, hu, hx⟩ b
      exact ((h _ hu).1 hx b).mono fun _ he ↦ mem_sUnion_of_mem he hu
    · rintro k s ⟨U, hu, hx⟩
      obtain ⟨n, hn⟩ := (h _ hu).2 k s hx
      exact ⟨n, fun b hb he ↦ mem_sUnion_of_mem (hn b hb he) hu⟩

/-- The two neighbourhood tests on an open set in the fan. -/
theorem isOpen_iff {U : Set (Space w)} : IsOpen U ↔
    (tip ∈ U → ∀ b, ∀ᶠ k in atTop, leaf k b ∈ U) ∧
    ∀ k s, node k s ∈ U → ∃ n, ∀ b, Extends b s → n ≤ w b s.1 → leaf k b ∈ U :=
  Iff.rfl

open Cardinal in
/-- One column per proposed basic neighbourhood defeats any basis of size continuum. -/
theorem not_weightAtMostContinuum (w : Branch → ℕ → ℕ) :
    ¬WeightAtMostContinuum (Space w) := by
  classical
  rintro ⟨B, hb, hcard⟩
  have he : #B ≤ #Branch := by
    simpa only [Branch, mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0] using hcard
  obtain ⟨e⟩ := he
  have pick (u : B) : ∃ k, tip ∈ u.val → leaf k (e u) ∈ u.val := by
    by_cases hu : tip ∈ u.val
    · obtain ⟨k, hk⟩ := ((isOpen_iff.mp (hb.isOpen u.property)).1 hu (e u)).exists
      exact ⟨k, fun _ ↦ hk⟩
    · exact ⟨0, fun h ↦ (hu h).elim⟩
  choose f hf using pick
  let U : Set (Space w) := {x | (∀ u : B, x ≠ leaf (f u) (e u)) ∧
    ∀ k s, x ≠ node k s}
  have ho : IsOpen U := by
    refine isOpen_iff.mpr ⟨fun _ b ↦ ?_, fun k s hx ↦ (hx.2 k s rfl).elim⟩
    · by_cases h : b ∈ range e
      · obtain ⟨u, rfl⟩ := h
        refine (eventually_gt_atTop (f u)).mono fun k hk ↦ ⟨fun v he ↦ ?_, fun _ _ h ↦ by cases h⟩
        obtain rfl := e.injective (leaf.inj he).2
        exact hk.ne' (leaf.inj he).1
      · exact .of_forall fun _ ↦ ⟨fun u he ↦ h ⟨u, (leaf.inj he).2.symm⟩,
          fun _ _ he ↦ by cases he⟩
  obtain ⟨V, hv, ht, hs⟩ := hb.exists_subset_of_mem_open
    (show tip ∈ U from ⟨fun _ he ↦ (by cases he), fun _ _ he ↦ by cases he⟩) ho
  exact (hs (hf ⟨V, hv⟩ ht)).1 ⟨V, hv⟩ rfl

private def box (n : ℕ) : Space w → Space w → Prop
  | tip, tip => True
  | tip, leaf k _ => n ≤ k
  | node k s, node l t => k = l ∧ s = t
  | node k s, leaf l b => k = l ∧ Extends b s ∧ n ≤ w b s.1
  | leaf k b, leaf l c => k = l ∧ b = c
  | _, _ => False

private theorem open_box (n : ℕ) (z : Space w) : IsOpen {x | box n z x} := by
  rw [isOpen_iff]
  constructor
  · intro h b
    cases z with
    | tip => exact eventually_ge_atTop _
    | node | leaf => exact False.elim h
  · intro k s h
    cases z with
    | tip | leaf => exact False.elim h
    | node l t =>
      obtain ⟨rfl, rfl⟩ := h
      exact ⟨n, fun b hb he ↦ ⟨rfl, hb, he⟩⟩

private def joint (x y : Space w) := ∀ n, ∃ z, box n z x ∧ box n z y

private theorem joint_symm {x y : Space w} (h : joint x y) : joint y x :=
  fun n ↦ (h n).imp fun _ hz ↦ hz.symm

private theorem joint_tip {x : Space w} (h : joint tip x) : tip = x := by
  have hx (n) : box n tip x := by
    obtain ⟨z, hz, he⟩ := h n
    cases z with
    | tip => exact he
    | node | leaf => exact False.elim hz
  cases x with
  | tip => rfl
  | node => exact False.elim (hx 0)
  | leaf k _ => exact (Nat.not_succ_le_self k (hx (k + 1))).elim

private theorem joint_node {k : ℕ} {s : Label} {x : Space w} (h : joint (node k s) x) :
    node k s = x := by
  have hx (n) : box n (node k s) x := by
    obtain ⟨z, hz, he⟩ := h n
    cases z with
    | tip | leaf => exact False.elim hz
    | node l t =>
      obtain ⟨rfl, rfl⟩ := hz
      exact he
  cases x with
  | tip => exact False.elim (hx 0)
  | node l t =>
    obtain ⟨rfl, rfl⟩ := hx 0
    rfl
  | leaf l b => exact (Nat.not_succ_le_self _ (hx (w b s.1 + 1)).2.2).elim

private theorem joint_leaf {k l : ℕ} {b c : Branch}
    (h : joint (leaf k b : Space w) (leaf l c)) : k = l ∧ b = c := by
  have hk : k = l := by
    obtain ⟨z, hz, he⟩ := h (k + 1)
    cases z with
    | tip => exact (Nat.not_succ_le_self k hz).elim
    | node | leaf => exact hz.1.symm.trans he.1
  refine ⟨hk, funext fun i ↦ ?_⟩
  let m := (Finset.range (i + 1)).sup (w b)
  obtain ⟨z, hz, he⟩ := h (max k m + 1)
  cases z with
  | tip => exact (Nat.not_succ_le_self _ (hz.trans (le_max_left k m))).elim
  | leaf => exact congrFun (hz.2.symm.trans he.2) i
  | node j s =>
    have hi : i < s.1 := by
      by_contra! hi
      have hb : w b s.1 ≤ m := Finset.le_sup
        (f := w b) (Finset.mem_range.mpr (Nat.lt_succ_of_le hi))
      exact Nat.not_succ_le_self _ (hz.2.2.trans (hb.trans (le_max_right _ _)))
    exact (hz.2.1 ⟨i, hi⟩).trans (he.2.1 ⟨i, hi⟩).symm

/-- Distinct leaves have at most finitely many common prefixes. The covers
using threshold n therefore separate every pair eventually. -/
theorem gdeltaDiagonal (w : Branch → ℕ → ℕ) : IsGδ (diagonal (Space w)) := by
  let U (n : ℕ) (z : Space w) := {x | box n z x}
  have he : diagonal (Space w) = ⋂ n, ⋃ z, U n z ×ˢ U n z := by
    ext ⟨x, y⟩
    simp only [mem_diagonal_iff, mem_iInter, mem_iUnion, mem_prod]
    constructor
    · rintro rfl n
      have hx : box n x x := by cases x <;> simp [box]
      exact ⟨x, hx, hx⟩
    · intro h
      cases x with
      | tip => exact joint_tip h
      | node => exact joint_node h
      | leaf k b =>
        cases y with
        | tip => exact (joint_tip (joint_symm h)).symm
        | node => exact (joint_node (joint_symm h)).symm
        | leaf l c =>
          obtain ⟨rfl, rfl⟩ := joint_leaf h
          rfl
  rw [he]
  exact IsGδ.iInter_of_isOpen fun n ↦ isOpen_iUnion fun z ↦
    (open_box n z).prod (open_box n z)

end TopologyByExample.TailFan
