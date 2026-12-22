/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Separation.Basic

/-!
# Integer lines on a dyadic tree

Adjacent integers share an odd child on each successor line.
The negative ends of the lines approach a common tip.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.DyadicTree

/-- An integer line per finite list and the common negative end. -/
inductive Tree (F : Filter ℕ)
  /-- The common negative end. -/
  | tip
  /-- A point on a line. -/
  | node (s : List ℕ) (n : ℤ)

/-- The variant with an ultrafilter on the successor labels. -/
abbrev Space := Tree (hyperfilter ℕ).toFilter

/-- The variant in which only finitely many labels may be omitted at each node. -/
abbrev CofiniteTree := Tree (cofinite : Filter ℕ)

instance : Fact ((hyperfilter ℕ).toFilter ≤ cofinite) := ⟨hyperfilter_le_cofinite⟩
instance : Fact ((cofinite : Filter ℕ) ≤ cofinite) := ⟨le_rfl⟩

open DyadicTree.Tree

variable {F : Filter ℕ}

instance : Nontrivial (Tree F) := ⟨tip, node [] 0, by simp⟩

instance : Countable (Tree F) := by
  let f : Tree F → Option (List ℕ × ℤ)
    | tip => none
    | node s n => some (s,n)
  apply Function.Injective.countable (f := f)
  rintro (_ | _) (_ | _) h <;> simp_all [f]

/-- The last integer on each line in a basic neighbourhood of the tip. -/
def cut (N : ℕ) : List ℕ → ℤ
  | [] => -(N : ℤ)
  | _ :: s => 2 * cut N s + 1

@[simp] theorem cut_cons (N i : ℕ) (s : List ℕ) : cut N (i :: s) = 2 * cut N s + 1 := rfl

/-- A basic neighbourhood of the tip. -/
def tailSet (N : ℕ) : Set (Tree F) := insert tip {x | ∃ s n, x = node s n ∧ n ≤ cut N s}

@[simp] theorem tip_mem_tailSet (N : ℕ) : tip ∈ tailSet (F := F) N := Or.inl rfl

@[simp] theorem node_mem_tailSet {N : ℕ} {s : List ℕ} {n : ℤ} :
    node s n ∈ tailSet (F := F) N ↔ n ≤ cut N s := by simp [tailSet]

/-- Three consecutive integers on the specified line. -/
def band (U : Set (Tree F)) (s : List ℕ) (n : ℤ) : Prop :=
  ∀ m : ℤ, n - 1 ≤ m → m ≤ n + 1 → node s m ∈ U

theorem cut_mono {N M : ℕ} (h : N ≤ M) (s : List ℕ) :
    cut M s + (M : ℤ) ≤ cut N s + (N : ℤ) := by
  induction s with
  | nil => simp [cut]
  | cons i s ih => simp only [cut_cons]; omega

theorem tailSet_anti : Antitone (tailSet (F := F)) := by
  intro N M h x hx
  cases x with
  | tip => exact tip_mem_tailSet _
  | node s n =>
    rw [node_mem_tailSet] at hx ⊢
    have := cut_mono h s
    omega

theorem exists_cut (s : List ℕ) (n : ℤ) : ∃ N, cut N s + 2 ≤ n := by
  refine ⟨(cut 0 s + 2 - n).toNat, ?_⟩
  have := cut_mono (Nat.zero_le (cut 0 s + 2 - n).toNat) s
  omega

instance : TopologicalSpace (Tree F) where
  IsOpen U := (tip ∈ U → ∃ N, tailSet N ⊆ U) ∧ ∀ s n, node s n ∈ U →
    ∀ᶠ i in F, band U (i :: s) (2*n)
  isOpen_univ := ⟨fun _ ↦ ⟨0, subset_univ _⟩,
    fun _ _ _ ↦ Eventually.of_forall fun _ _ _ _ ↦ trivial⟩
  isOpen_inter A B ha hb := by
    constructor
    · intro h
      obtain ⟨N, hn⟩ := ha.1 h.1
      obtain ⟨M, hm⟩ := hb.1 h.2
      exact ⟨max N M, subset_inter ((tailSet_anti (le_max_left _ _)).trans hn)
        ((tailSet_anti (le_max_right _ _)).trans hm)⟩
    intro s n h
    exact ((ha.2 s n h.1).and (hb.2 s n h.2)).mono fun _ hi m l r ↦
      ⟨hi.1 m l r, hi.2 m l r⟩
  isOpen_sUnion A ha := by
    constructor
    · rintro ⟨U, hu, ht⟩
      obtain ⟨N, hn⟩ := (ha U hu).1 ht
      exact ⟨N, hn.trans (subset_sUnion_of_mem hu)⟩
    rintro s n ⟨U, hu, hx⟩
    exact ((ha U hu).2 s n hx).mono fun _ hi m l r ↦ subset_sUnion_of_mem hu (hi m l r)

theorem open_tailSet (N : ℕ) : IsOpen (tailSet (F := F) N) := by
  refine ⟨fun _ ↦ ⟨N, Subset.rfl⟩, fun s n hn ↦ Eventually.of_forall fun i m _ h ↦ ?_⟩
  rw [node_mem_tailSet] at hn
  rw [node_mem_tailSet, cut_cons]
  omega

theorem open_above (N : ℕ) : IsOpen {x : Tree F | ∃ s n, x = node s n ∧ cut N s + 2 ≤ n} := by
  refine ⟨by simp, fun s n hn ↦ Eventually.of_forall fun i m h _ ↦ ?_⟩
  have hh : cut N s + 2 ≤ n := by simpa using hn
  exact ⟨_, _, rfl, by rw [cut_cons]; omega⟩

theorem closure_tailSet (N : ℕ) : closure (tailSet (F := F) (N+2)) ⊆ tailSet N := by
  rintro (_ | ⟨s,n⟩) hx
  · exact tip_mem_tailSet _
  rw [node_mem_tailSet]
  by_contra! h
  have hc := cut_mono (show N ≤ N+2 by omega) s
  obtain ⟨_, ⟨t, m, rfl, hm⟩, ht⟩ := mem_closure_iff.mp hx _ (open_above (F := F) (N+2))
    ⟨s, n, rfl, by omega⟩
  rw [node_mem_tailSet] at ht
  omega

instance [Fact (F ≤ cofinite)] : T1Space (Tree F) where
  t1 x := by
    apply isOpen_compl_iff.mp
    cases x with
    | tip => exact ⟨fun h ↦ (h rfl).elim, fun _ _ _ ↦
        Eventually.of_forall fun _ _ _ _ h ↦ by cases h⟩
    | node s n =>
      obtain ⟨N, hn⟩ := exists_cut s n
      refine ⟨fun _ ↦ ⟨N, ?_⟩, fun t k _ ↦ ?_⟩
      · rintro _ hx rfl
        rw [node_mem_tailSet] at hx
        omega
      have h : ∀ᶠ i in F, i ∉ s :=
        ‹Fact (F ≤ cofinite)›.out s.finite_toSet.eventually_cofinite_notMem
      refine h.mono fun i hi _ _ _ he ↦ ?_
      exact hi ((node.inj he).1 ▸ List.mem_cons_self)

end TopologyByExample.DyadicTree
