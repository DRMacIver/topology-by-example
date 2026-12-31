/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetSpread.Plays
public import TopologyByExample.Theorems.ChoquetSpread.Regions
public import TopologyByExample.Spaces.OmegaOne
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.TypeStar

/-!
# Choosing a tree and a disjoint open set at every countable ordinal

A new tree starts in an open set meeting all earlier finite intersections of
the disjoint alternatives. Each new alternative preserves the nonemptiness of
every intersection of an earlier tree region with a finite number of earlier
alternatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ChoquetSpread

variable {X : Type*} [TopologicalSpace X]

/-- One step of the recursion inside an open set. -/
structure Cell (O : Set X) where
  /-- A tree of replies. -/
  tree : Tree X
  /-- All replies stay in the fixed open set. -/
  inside : tree.box [] ⊆ O
  /-- The open alternative. -/
  avoid : Set X
  /-- The alternative is open. -/
  isOpen : IsOpen avoid
  /-- A point in the alternative avoids the closure of the initial reply. -/
  disj : Disjoint (tree.box []) avoid

variable {O : Set X}

/-- Intersection of the alternatives on the indicated labels. -/
def guards (c : OmegaOne → Cell O) (s : Finset OmegaOne) : Set X :=
  ⋂ i ∈ s, (c i).avoid

theorem guards_open (c : OmegaOne → Cell O) (s : Finset OmegaOne) :
    IsOpen (guards c s) :=
  isOpen_biInter_finset fun i _ ↦ (c i).isOpen

/-- The requirements on an array of trees. -/
structure Plan (O : Set X) where
  /-- The chosen trees and alternatives. -/
  c : OmegaOne → Cell O
  /-- A new tree can satisfy finitely many earlier requirements. -/
  earlier : ∀ i s, (∀ j ∈ s, j < i) → ((c i).tree.box [] ∩ guards c s).Nonempty
  /-- Earlier replies remain viable when finitely many later requirements are imposed. -/
  later : ∀ i p s, (∀ j ∈ s, i < j) → ((c i).tree.box p ∩ guards c s).Nonempty
  /-- Extend a reply into an intersection of earlier alternatives that meets it. -/
  extend : ∀ i p s, (∀ j ∈ s, j < i) → ((c i).tree.box p ∩ guards c s).Nonempty →
    ∃ n, (c i).tree.box (p ++ [n]) ⊆ guards c s

private def requests (C : Set (Cell O)) : Set (Set X) :=
  (fun t : Finset (Cell O) ↦ ⋂ z ∈ t, z.avoid) '' {t | (t : Set (Cell O)) ⊆ C}

private def regions (C : Set (Cell O)) : Set (Set X) :=
  insert O (⋃ z ∈ C, range z.tree.box)

private def Meets (C : Set (Cell O)) (z : Cell O) : Prop :=
  (∀ R ∈ regions C, ∀ A ∈ requests C, (R ∩ A).Nonempty →
    ((R ∩ A) ∩ z.tree.box []).Nonempty ∧ ((R ∩ A) ∩ z.avoid).Nonempty) ∧
  ∀ p A, A ∈ requests C → (z.tree.box p ∩ A).Nonempty →
    ∃ n, z.tree.box (p ++ [n]) ⊆ A

private theorem step [StronglyChoquetSpace X] (ho : IsOpen O) (hn : O.Nonempty)
    (h : ∀ W : Set X, IsOpen W → W.Nonempty → W ⊆ O → ¬Small W)
    (C : Set (Cell O)) (hc : C.Countable) : ∃ z, Meets C z := by
  classical
  have hd : (requests C).Countable := by
    apply Set.Countable.image
    refine ((countable_ofPred_finite_subset hc).preimage Finset.coe_injective).mono ?_
    exact fun s hs ↦ ⟨s.finite_toSet, hs⟩
  have hr : (regions C).Countable :=
    (hc.biUnion fun z _ ↦ countable_range z.tree.box).insert _
  let B := {S ∈ (fun p : Set X × Set X ↦ p.1 ∩ p.2) '' (regions C ×ˢ requests C) |
    S.Nonempty}
  have hb : B.Countable := ((hr.prod hd).image _).mono fun _ hs ↦ hs.1
  have mem (R : Set X) (hr' : R ∈ regions C) (A : Set X) (ha : A ∈ requests C)
      (hne : (R ∩ A).Nonempty) : R ∩ A ∈ B := ⟨⟨(R, A), ⟨hr', ha⟩, rfl⟩, hne⟩
  have hmem : O ∈ B := by
    have hu : (univ : Set X) ∈ requests C := ⟨∅, by simp, by simp⟩
    simpa using mem O (mem_insert _ _) univ hu (by simpa using hn)
  have hvalid : ∀ S ∈ B, IsOpen S ∧ S.Nonempty ∧ S ⊆ O := by
    rintro _ ⟨⟨⟨R, A⟩, ⟨hr', ha⟩, rfl⟩, hne⟩
    have hro : IsOpen R ∧ R ⊆ O := by
      rcases hr' with rfl | hr'
      · exact ⟨ho, Subset.rfl⟩
      obtain ⟨z, _, p, rfl⟩ := mem_iUnion₂.mp hr'
      exact ⟨z.tree.isOpen _, (z.tree.shrink List.nil_prefix).trans z.inside⟩
    obtain ⟨s, _, rfl⟩ := ha
    exact ⟨hro.1.inter (isOpen_biInter_finset fun z _ ↦ z.isOpen), hne,
      inter_subset_left.trans hro.2⟩
  obtain ⟨U, V, hu, hv, hU, _, hdisj, hhit⟩ := split ho h B hb ⟨O, hmem⟩ hvalid
  obtain ⟨T, ht, he⟩ := exists_tree hu ((hhit O hmem).1.mono inter_subset_right) hd
  refine ⟨⟨T, ht.symm ▸ hU, V, hv, ht.symm ▸ hdisj⟩, ?_, ?_⟩
  · intro R hr' A ha hne
    change ((R ∩ A) ∩ T.box []).Nonempty ∧ ((R ∩ A) ∩ V).Nonempty
    rw [ht]
    exact hhit _ (mem R hr' A ha hne)
  · intro p A ha
    refine he p A ha ?_
    obtain ⟨s, _, rfl⟩ := ha
    exact isOpen_biInter_finset fun z _ ↦ z.isOpen

private theorem guards_mem (c : OmegaOne → Cell O) {i : OmegaOne}
    {s : Finset OmegaOne} (hs : ∀ j ∈ s, j < i) :
    guards c s ∈ requests (range fun j : Iio i ↦ c j) := by
  classical
  refine ⟨s.image c, ?_, ?_⟩
  · intro z hz
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hz
    exact ⟨⟨j, hs j hj⟩, rfl⟩
  · ext x
    simp [guards]

private theorem guards_insert (c : OmegaOne → Cell O) (i : OmegaOne)
    (s : Finset OmegaOne) : guards c (insert i s) = guards c s ∩ (c i).avoid := by
  ext
  simp [guards, and_comm]

/-- Construct all trees by recursion on the countable ordinals. -/
theorem exists_plan [StronglyChoquetSpace X] (ho : IsOpen O) (hn : O.Nonempty)
    (h : ∀ W : Set X, IsOpen W → W.Nonempty → W ⊆ O → ¬Small W) :
    Nonempty (Plan O) := by
  classical
  have avail (i : OmegaOne) (g : ∀ j < i, Cell O) :
      ∃ z, Meets (range fun j : Iio i ↦ g j j.property) z := by
    have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
    exact step ho hn h _ (countable_range _)
  let next (i : OmegaOne) (g : ∀ j < i, Cell O) := (avail i g).choose
  let c : OmegaOne → Cell O := wellFounded_lt.fix next
  have good (i : OmegaOne) : Meets (range fun j : Iio i ↦ c j) (c i) := by
    have he : c i = next i (fun j _ ↦ c j) := wellFounded_lt.fix_eq next i
    rw [he]
    exact (avail i (fun j _ ↦ c j)).choose_spec
  have inter (s : Finset OmegaOne) : (O ∩ guards c s).Nonempty := by
    induction s using Finset.induction_on_max with
    | empty => simpa [guards] using hn
    | insert i s hs ih =>
      rw [guards_insert, ← inter_assoc]
      exact ((good i).1 O (mem_insert _ _) _ (guards_mem c hs) ih).2
  refine ⟨c, ?_, ?_, ?_⟩
  · intro i s hs
    obtain ⟨x, ⟨_, hx⟩, hy⟩ := ((good i).1 O (mem_insert _ _) _ (guards_mem c hs) (inter s)).1
    exact ⟨x, hy, hx⟩
  · intro i p s hs
    induction s using Finset.induction_on_max with
    | empty => simpa [guards] using (c i).tree.nonempty p
    | insert j s hj ih =>
      have hlt := hs j (Finset.mem_insert_self _ _)
      have hr : (c i).tree.box p ∈ regions (range fun k : Iio j ↦ c k) :=
        Or.inr (mem_iUnion₂.mpr ⟨c i, ⟨⟨i, hlt⟩, rfl⟩, p, rfl⟩)
      rw [guards_insert, ← inter_assoc]
      exact ((good j).1 _ hr _ (guards_mem c hj)
        (ih fun k hk ↦ hs k (Finset.mem_insert_of_mem hk))).2
  · exact fun i p _ hs ↦ (good i).2 p _ (guards_mem c hs)

end TopologyByExample.ChoquetSpread
