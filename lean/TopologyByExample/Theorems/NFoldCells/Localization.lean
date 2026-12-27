/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NFoldCells.Variation
public import TopologyByExample.Theorems.NFoldCells.Pieces
public import Mathlib.Data.Nat.Find

/-!
# Local labelling of a bounded number of components

A compact family member with a maximal finite partition has a neighborhood
where the same number of pieces can be followed separately. Intersecting
with fixed disjoint closed neighborhoods gives continuous families of
subcontinua.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.NFoldCells

variable {P X : Type*} [TopologicalSpace P] [TopologicalSpace X]
  {k n : ℕ} {F : P → Set X} {U : Fin k → Set X}

/-- A compact set is covered by at most n compact connected pieces. -/
def Covered (S : Set X) (n : ℕ) : Prop :=
  ∃ (k : ℕ) (C : Fin k → Set X), k ≤ n ∧
    (∀ i, IsCompact (C i) ∧ IsConnected (C i)) ∧ S = ⋃ i, C i

/-- Joint upper and lower Vietoris requirement for a finite list of sets. -/
def Inside (S : Set X) (U : Fin k → Set X) : Prop :=
  S ⊆ ⋃ i, U i ∧ ∀ i, (S ∩ U i).Nonempty

omit [TopologicalSpace P] in
/-- The sets meeting the indicated regions give a compact partition. -/
theorem Inside.pieces {S : Set X} (h : Inside S U) (hc : IsClosed S)
    (hd : Pairwise fun i j ↦ Disjoint (closure (U i)) (closure (U j))) :
    Pieces S (fun i ↦ S ∩ closure (U i)) where
  closed _ := hc.inter isClosed_closure
  nonempty i := (h.2 i).mono (inter_subset_inter_right _ subset_closure)
  subset _ := inter_subset_left
  cover x hx := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (h.1 hx)
    exact ⟨i, hx, subset_closure hi⟩
  disjoint _ _ hij := (hd hij).mono inter_subset_right inter_subset_right

omit [TopologicalSpace P] in
/-- Disjointness of closures identifies each closed piece with its open trace. -/
theorem Inside.trace {S : Set X} (h : Inside S U)
    (hd : Pairwise fun i j ↦ Disjoint (closure (U i)) (closure (U j))) (i : Fin k) :
    S ∩ closure (U i) = S ∩ U i := by
  apply Subset.antisymm _ (inter_subset_inter_right _ subset_closure)
  rintro x ⟨hx, hi⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp (h.1 hx)
  by_cases e : i = j
  · exact ⟨hx, e.symm ▸ hj⟩
  · exact (disjoint_left.mp (hd e) hi (subset_closure hj)).elim

/-- The joint test is open for every continuous family. -/
theorem Varies.inside (h : Varies F) (hu : ∀ i, IsOpen (U i)) :
    IsOpen {p | Inside (F p) U} := by
  have he : {p | Inside (F p) U} =
      {p | F p ⊆ ⋃ i, U i} ∩ ⋂ i, hit F (U i) := by
    ext p
    simp only [Inside, hit, mem_ofPred_eq, mem_inter_iff, mem_iInter]
  rw [he]
  exact (h.upper _ (isOpen_iUnion hu)).inter
    (isOpen_iInter_of_finite (fun i ↦ h.lower _ (hu i)))

/-- A list of regions with disjoint closures containing one component
each, with every family member lying in the union of all the regions. -/
structure Window (F : P → Set X) (U : Fin k → Set X) : Prop where
  /-- Every region is open. -/
  open_ : ∀ i, IsOpen (U i)
  /-- Their closures are pairwise disjoint. -/
  disjoint : Pairwise fun i j ↦ Disjoint (closure (U i)) (closure (U j))
  /-- Both Vietoris conditions hold at every parameter. -/
  inside : ∀ p, Inside (F p) U
  /-- Each member is closed. -/
  closed : ∀ p, IsClosed (F p)
  /-- No member has a finer partition. -/
  maximal : ∀ p, ∀ D : Fin (k + 1) → Set X, ¬ Pieces (F p) D

/-- Disjoint component families vary continuously once the parameter
is restricted to a suitable neighborhood. -/
theorem Window.family [CompactSpace X] (h : Window F U) (hv : Varies F) (i : Fin k) :
    Family fun p ↦ F p ∩ closure (U i) where
  compact p := ((h.closed p).inter isClosed_closure).isCompact
  connected p := ((h.inside p).pieces (h.closed p) h.disjoint).connected (h.maximal p) i
  upper W hw := by
    have he : {p | F p ∩ closure (U i) ⊆ W} = {p | F p ⊆ W ∪ (closure (U i))ᶜ} := by
      ext p
      constructor
      · intro hp x hx
        by_cases hi : x ∈ closure (U i)
        · exact Or.inl (hp ⟨hx, hi⟩)
        · exact Or.inr hi
      · exact fun hp _ hx ↦ (hp hx.1).resolve_right (fun h ↦ h hx.2)
    rw [he]
    exact hv.upper _ (hw.union isClosed_closure.isOpen_compl)
  lower W hw := by
    have he : hit (fun p ↦ F p ∩ closure (U i)) W = hit F (U i ∩ W) := by
      ext p
      change (F p ∩ closure (U i) ∩ W).Nonempty ↔ (F p ∩ (U i ∩ W)).Nonempty
      rw [(h.inside p).trace h.disjoint, inter_assoc]
    rw [he]
    exact hv.lower _ ((h.open_ i).inter hw)

omit [TopologicalSpace P] in
/-- Together the labelled families still distinguish the parameters. -/
theorem Window.distinguish (h : Window F U) (hi : Injective F) (x y : P)
    (he : ∀ i, F x ∩ closure (U i) = F y ∩ closure (U i)) : x = y := by
  have hs (p) : F p = ⋃ i, F p ∩ closure (U i) := by
    apply Subset.antisymm _ (iUnion_subset fun _ ↦ inter_subset_left)
    exact fun a ha ↦ mem_iUnion.mpr (((h.inside p).pieces (h.closed p) h.disjoint).cover a ha)
  apply hi
  rw [hs x, hs y]
  exact congrArg iUnion (funext he)

/-- A maximal partition gives fixed labels on some nonempty open parameter set. -/
theorem Varies.localize [Nonempty P] [NormalSpace X] (h : Varies F)
    (hc : ∀ p, IsClosed (F p)) (hne : ∀ p, (F p).Nonempty)
    (hn : 1 ≤ n) (hcov : ∀ p, Covered (F p) n) :
    ∃ k ≤ n, ∃ (U : Fin k → Set X) (W : Set P), IsOpen W ∧ W.Nonempty ∧
      ∀ g : P → P, (∀ p, g p ∈ W) → Window (F ∘ g) U := by
  classical
  let R (k : ℕ) := ∃ (p : P) (B : Fin k → Set X), Pieces (F p) B
  let k := Nat.findGreatest R n
  have hkn : k ≤ n := Nat.findGreatest_le _
  obtain ⟨q⟩ := ‹Nonempty P›
  have h₁ : R 1 := ⟨q, _, one_piece (hc q) (hne q)⟩
  obtain ⟨p, B, hb⟩ : R k := Nat.findGreatest_spec hn h₁
  have hmax (x) (D : Fin (k + 1) → Set X) : ¬ Pieces (F x) D := by
    intro hd
    obtain ⟨r, C, hr, hp, he⟩ := hcov x
    have hle := hd.card_le (fun i ↦ (hp i).2.isPreconnected) he
    exact Nat.findGreatest_is_greatest (P := R) (Nat.lt_succ_self k) (hle.trans hr)
      ⟨x, D, hd⟩
  obtain ⟨U, hu, hs, hd⟩ := hb.neighborhoods
  let W := {x | Inside (F x) U}
  have hp : p ∈ W := by
    constructor
    · intro x hx
      obtain ⟨i, hi⟩ := hb.cover _ hx
      exact mem_iUnion.mpr ⟨i, hs i hi⟩
    · exact fun i ↦ (hb.nonempty i).mono (subset_inter (hb.subset i) (hs i))
  exact ⟨k, hkn, U, W, h.inside hu, ⟨p, hp⟩, fun g hg ↦
    ⟨hu, hd, hg, fun x ↦ hc (g x), fun x ↦ hmax (g x)⟩⟩

end TopologyByExample.NFoldCells
