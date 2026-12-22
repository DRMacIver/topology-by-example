/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicTree
import Mathlib.Data.Int.Interval
import Mathlib.Order.Filter.Finite

/-!
# Regular open neighbourhoods in the dyadic tree

On each line, keep all the child triples from the preceding line together
or discard all of them. This prevents a missing vertex between two retained
vertices, which would otherwise lie in the interior of the closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DyadicTree

open DyadicTree.Tree

variable {F : Filter ℕ}

private def triples (A : Set ℤ) : Set ℤ := ⋃ k ∈ A, Icc (2*k-1) (2*k+1)

open Classical in
private noncomputable def keep (O : Set (Tree F)) (s : List ℕ) (n : ℤ) : List ℕ → Set ℤ
  | [] => if [] = s then {n} else ∅
  | i :: t =>
    if i :: t = s then {n}
    else if ∀ k ∈ keep O s n t, band O (i :: t) (2*k) then triples (keep O s n t)
    else ∅

private def full (A : Set ℤ) := ∀ k : ℤ, k - 1 ∈ A → k + 1 ∈ A → k ∈ A

private theorem triples_full {A : Set ℤ} (h : full A) : full (triples A) := by
  intro k hl hr
  obtain ⟨a, ha, h₁, h₂⟩ := mem_iUnion₂.mp hl
  obtain ⟨b, hb, h₃, h₄⟩ := mem_iUnion₂.mp hr
  by_cases l : k ≤ 2*a + 1
  · exact mem_iUnion₂.mpr ⟨a, ha, by omega, l⟩
  by_cases r : 2*b - 1 ≤ k
  · exact mem_iUnion₂.mpr ⟨b, hb, r, by omega⟩
  have hc : a + 1 ∈ A := h _ (by convert ha using 2; omega) (by convert hb using 2; omega)
  exact mem_iUnion₂.mpr ⟨_, hc, by omega, by omega⟩

variable {O : Set (Tree F)} {s : List ℕ} {n : ℤ}

private theorem good (t : List ℕ) : (keep O s n t).Finite ∧ full (keep O s n t) := by
  have one : ({n} : Set ℤ).Finite ∧ full {n} :=
    ⟨finite_singleton _, fun k hl hr ↦ by simp at hl hr; omega⟩
  have nil : (∅ : Set ℤ).Finite ∧ full ∅ := ⟨finite_empty, fun _ h ↦ h.elim⟩
  induction t with
  | nil => rw [keep]; split <;> assumption
  | cons i t ih =>
    rw [keep]
    split
    · exact one
    split
    · exact ⟨ih.1.biUnion fun _ _ ↦ finite_Icc _ _, triples_full ih.2⟩
    exact nil

private theorem children_subset {i : ℕ} {t : List ℕ} (hi : i ∉ s) :
    keep O s n (i :: t) ⊆ triples (keep O s n t) := by
  rw [keep, ite_eq_right (show i :: t ≠ s from fun e ↦ hi (e ▸ List.mem_cons_self))]
  split
  · exact Subset.rfl
  exact empty_subset _

private def tree (O : Set (Tree F)) (s : List ℕ) (n : ℤ) : Set (Tree F) := {x | match x with
  | tip => False
  | node t k => k ∈ keep O s n t}

variable [Fact (F ≤ cofinite)]
private theorem avoid (s : List ℕ) : ∀ᶠ i in F, i ∉ s :=
  ‹Fact (F ≤ cofinite)›.out s.finite_toSet.eventually_cofinite_notMem

omit [Fact (F ≤ cofinite)] in
private theorem tree_subset (hx : node s n ∈ O) : tree O s n ⊆ O := by
  rintro (_ | ⟨t, k⟩) h
  · exact h.elim
  change k ∈ keep O s n t at h
  cases t with
  | nil =>
    rw [keep] at h
    split at h
    · subst s
      exact (mem_singleton_iff.mp h).symm ▸ hx
    exact h.elim
  | cons i t =>
    rw [keep] at h
    split at h
    · subst s
      exact (mem_singleton_iff.mp h).symm ▸ hx
    split at h
    next hb =>
      obtain ⟨a, ha, hl, hr⟩ := mem_iUnion₂.mp h
      exact hb a ha k hl hr
    exact h.elim

private theorem tree_open (ho : IsOpen O) (hx : node s n ∈ O) : IsOpen (tree O s n) := by
  refine ⟨fun h ↦ False.elim h, fun t k hk ↦ ?_⟩
  have all : ∀ᶠ i in F, ∀ l ∈ keep O s n t,
      band O (i :: t) (2*l) :=
    (eventually_all_finite (good t).1).mpr fun l hl ↦
      ho.2 t l (tree_subset hx (show node t l ∈ tree O s n from hl))
  filter_upwards [avoid (F := F) s, all] with i hi ha
  intro j hl hr
  change j ∈ keep O s n (i :: t)
  rw [keep, ite_eq_right (show i :: t ≠ s from fun e ↦ hi (e ▸ List.mem_cons_self)),
    ite_eq_left ha]
  exact mem_iUnion₂.mpr ⟨k, hk, hl, hr⟩

private theorem near {t : List ℕ} {k : ℤ} (h : node t k ∈ closure (tree O s n)) :
    ∃ j ∈ keep O s n t, k - 1 ≤ j ∧ j ≤ k + 1 := by
  let E : Set (Tree F) := {x | match x with
    | tip => False
    | node v a => band (tree O s n)ᶜ v a}
  have he : IsOpen E := by
    refine ⟨fun he ↦ False.elim he, fun v a ha ↦ ?_⟩
    change band (tree O s n)ᶜ v a at ha
    filter_upwards [avoid (F := F) s] with i hi
    intro j lo hu
    change band (tree O s n)ᶜ (i :: v) j
    intro m hl hr hm
    change m ∈ keep O s n (i :: v) at hm
    obtain ⟨l, hmem, h₁, h₂⟩ := mem_iUnion₂.mp (children_subset hi hm)
    exact ha l (by omega) (by omega) hmem
  by_contra! hn
  have he' : node t k ∈ E := fun j hl hr hj ↦ (hn j hj hl).not_ge hr
  obtain ⟨(_ | ⟨v, a⟩), hv, ha⟩ := mem_closure_iff.mp h E he he'
  · exact hv
  exact (show band (tree O s n)ᶜ v a from hv) a (by omega) (by omega) ha

variable [F.NeBot]
private theorem inside {t : List ℕ} {k : ℤ}
    (h : node t k ∈ interior (closure (tree O s n))) : k ∈ keep O s n t := by
  have ho : IsOpen (interior (closure (tree O s n))) := isOpen_interior
  obtain ⟨i, hi, hb⟩ := ((avoid (F := F) s).and (ho.2 t k h)).exists
  have aux (m : ℤ) (hl : 2*k - 1 ≤ m) (hr : m ≤ 2*k + 1) :
      ∃ a ∈ keep O s n t, m - 2 ≤ 2*a ∧ 2*a ≤ m + 2 := by
    obtain ⟨j, hj, hjl, hjr⟩ := near (interior_subset (hb m hl hr))
    obtain ⟨a, ha, h₁, h₂⟩ := mem_iUnion₂.mp (children_subset hi hj)
    exact ⟨a, ha, by omega, by omega⟩
  obtain ⟨a, ha, hl, hr⟩ := aux (2*k - 1) le_rfl (by omega)
  obtain ⟨b, hbb, h₁, h₂⟩ := aux (2*k + 1) (by omega) le_rfl
  by_cases h₃ : a = k
  · exact h₃ ▸ ha
  by_cases h₄ : b = k
  · exact h₄ ▸ hbb
  exact (good t).2 k (by convert ha using 2; omega) (by convert hbb using 2; omega)

instance : SemiregularSpace (Tree F) := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  rintro (_ | ⟨s, n⟩) U hx hu
  · obtain ⟨N, hn⟩ := hu.1 hx
    exact ⟨_, isRegularOpen_interior_closure (tailSet (F := F) (N+2)),
      (open_tailSet _).subset_interior_closure (tip_mem_tailSet _),
      interior_subset.trans ((closure_tailSet N).trans hn)⟩
  obtain ⟨N, hn⟩ := exists_cut s n
  let V := tree U s n ∩ {x | ∃ t k, x = node t k ∧ cut N t + 2 ≤ k}
  have hv : IsOpen V := (tree_open hu hx).inter (open_above (F := F) N)
  have hs : n ∈ keep U s n s := by cases s <;> simp [keep]
  refine ⟨_, isRegularOpen_interior_closure V,
    hv.subset_interior_closure ⟨hs, s, n, rfl, hn⟩, ?_⟩
  rintro (_ | ⟨t, k⟩) hz
  · obtain ⟨_, ht, _, t, k, rfl, hk⟩ :=
      mem_closure_iff.mp (interior_subset hz) _ (open_tailSet N) (tip_mem_tailSet N)
    rw [node_mem_tailSet] at ht
    omega
  exact tree_subset hx (show node t k ∈ tree U s n from
    inside (interior_mono (closure_mono inter_subset_left) hz))

end TopologyByExample.DyadicTree
