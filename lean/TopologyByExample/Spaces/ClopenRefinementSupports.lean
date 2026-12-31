/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ClopenRefinementPoints
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.DiscreteSubset

/-!
# Supports in the refined topology

An open set can exclude only finitely many marks from the supports of its
members. This shows that the bounded ranks and all countable subsets (in the
uncountable case) are nowhere dense.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.ClopenRefinement

variable {A J : Type}

/-- Every finite pattern of extra positive marks outside some fixed finite set
occurs in the open set, with any label. -/
def Extensions (A : Type) [TopologicalSpace (Point A)] : Prop :=
  ∀ U : Set (Point A), IsOpen U → U.Nonempty →
    ∃ F : Finset (Mark A), ∀ (H : Finset (Mark A)) (u : A),
      ∃ x ∈ U, label x = u ∧ ∀ m ∈ H, m ∉ F → m ∈ x.support

/-- Refinement by the original cylinders suffices for the extension property. -/
theorem Refines.extensions {h : J → A → Bool} {f : J → Point A → Bool}
    (hr : Refines initial (auxiliary h) f univ)
    (hi : ∀ (G : Finset J) (q : J → Bool), ∃ v, ∀ j ∈ G, h j v = q j) :
    @Extensions A (stage initial f univ) := by
  classical
  intro U ho hn
  obtain ⟨F, G, p, q, _, hs⟩ := hr U ho hn
  refine ⟨F, fun H u ↦ ?_⟩
  let p' (m : Mark A) := if m ∈ F then p m else true
  obtain ⟨x, hx, hu⟩ := cylinder_label hi (F ∪ H) G p' q u
  refine ⟨x, hs ⟨fun m hm ↦ ?_, hx.2⟩, hu, fun m hm hmf ↦ initial_true.mp ?_⟩
  · simpa only [p', ite_eq_left hm] using hx.1 m (Finset.mem_union_left _ hm)
  · simpa only [p', ite_eq_right hmf] using hx.1 m (Finset.mem_union_right _ hm)

variable [TopologicalSpace (Point A)]

/-- Open membership tests distinguish any two distinct points. -/
theorem hausdorff_of_initial
    (ho : ∀ (m : Mark A) (b : Bool), IsOpen {x | initial m x = b}) : T2Space (Point A) := by
  refine (t2Space_iff _).mpr fun x y hxy ↦ ?_
  have hd : ∃ m, initial m x ≠ initial m y := by
    by_contra! he
    apply hxy
    ext m
    rw [← initial_true, ← initial_true, he]
  obtain ⟨m, hm⟩ := hd
  exact ⟨_, _, ho m (initial m x), ho m (initial m y), rfl, rfl,
    disjoint_left.mpr fun _ h h' ↦ hm (Eq.trans (Eq.symm h) h')⟩

/-- The points with support size at most `n`. -/
def rankLE (A : Type) (n : ℕ) : Set (Point A) := {x | x.support.card ≤ n}

/-- Upper bounds on the support size are closed conditions. -/
theorem rankLE_closed (ho : ∀ m : Mark A, IsOpen {x | initial m x = true}) (n : ℕ) :
    IsClosed (rankLE A n) := by
  apply isClosed_of_closure_subset
  intro x hx
  let U := ⋂ m ∈ x.support, {y | initial m y = true}
  have hu : IsOpen U := isOpen_biInter_finset fun m _ ↦ ho m
  have hm : x ∈ U := mem_iInter₂.mpr fun _ hi ↦ initial_true.mpr hi
  obtain ⟨y, hy, hn⟩ := mem_closure_iff.mp hx U hu hm
  have hs : x.support ⊆ y.support := fun m hi ↦ initial_true.mp (mem_iInter₂.mp hy m hi)
  exact (Finset.card_le_card hs).trans hn

/-- The supports of size one are exactly the first nonempty rank. -/
theorem rankLE_one (A : Type) : rankLE A 1 = range (single (A := A)) := by
  ext x
  constructor
  · intro hx
    have he := le_antisymm (show x.support.card ≤ 1 from hx)
      (Nat.succ_le_of_lt (Finset.card_pos.mpr x.nonempty))
    obtain ⟨m, hm⟩ := Finset.card_eq_one.mp he
    exact ⟨m, Point.ext hm.symm⟩
  · rintro ⟨m, rfl⟩
    exact (Finset.card_singleton m).le

/-- The singleton supports form a closed discrete subspace already under the
initial membership tests. -/
theorem singletons (ho : ∀ m : Mark A, IsOpen {x | initial m x = true}) :
    IsClosed (range (single (A := A))) ∧ IsDiscrete (range (single (A := A))) := by
  refine ⟨rankLE_one A ▸ rankLE_closed ho 1, isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_⟩
  rintro _ ⟨m, rfl⟩
  refine ⟨_, ho m, subset_antisymm ?_ (singleton_subset_iff.mpr
    ⟨initial_true.mpr (Finset.mem_singleton_self _), mem_range_self _⟩)⟩
  rintro _ ⟨hx, n, rfl⟩
  exact congrArg single (Finset.mem_singleton.mp (initial_true.mp hx)).symm

/-- The points of any one label form a dense set. -/
theorem Extensions.dense_label (h : Extensions A) (u : A) :
    Dense {x | label x = u} := by
  refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
  obtain ⟨F, hf⟩ := h U ho hn
  obtain ⟨x, hx, hu, _⟩ := hf ∅ u
  exact ⟨x, hx, hu⟩

/-- Bounded ranks are nowhere dense since one can request arbitrarily many marks. -/
theorem Extensions.rank_nowhereDense [Infinite A] (h : Extensions A)
    (ho : ∀ m : Mark A, IsOpen {x | initial m x = true}) (n : ℕ) :
    IsNowhereDense (rankLE A n) := by
  classical
  rw [(rankLE_closed ho n).isNowhereDense_iff, interior_eq_empty_iff_dense_compl]
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨F, hf⟩ := h U hu hn
  obtain ⟨H, hh⟩ := Finset.exists_card_eq (α := Mark A) (F.card + n + 1)
  obtain ⟨x, hx, _, hs⟩ := hf H (Classical.arbitrary A)
  refine ⟨x, hx, fun he ↦ ?_⟩
  have hsub : H ⊆ F ∪ x.support := fun m hm ↦ Finset.mem_union.mpr (or_iff_not_imp_left.mpr
    (hs m hm))
  have hle := (Finset.card_le_card hsub).trans (Finset.card_union_le _ _)
  exact (Nat.not_succ_le_self _)
    (hh ▸ hle.trans (Nat.add_le_add_left (show x.support.card ≤ n from he) F.card))

/-- Countably many finite supports leave an unused mark in every basic open. -/
theorem Extensions.countable_nowhereDense [Uncountable A] (h : Extensions A)
    (ho : ∀ m : Mark A, IsOpen {x | initial m x = true})
    {S : Set (Point A)} (hs : S.Countable) : IsNowhereDense S := by
  refine interior_eq_empty_iff_dense_compl.mpr (dense_iff_inter_open.mpr fun U hu hn ↦ ?_)
  obtain ⟨F, hf⟩ := h U hu hn
  let D := (F : Set (Mark A)) ∪ ⋃ x ∈ S, (x.support : Set (Mark A))
  have hd : D.Countable :=
    F.countable_toSet.union (hs.biUnion fun x _ ↦ x.support.countable_toSet)
  have hn : ∃ m, m ∉ D := by
    by_contra! ha
    have := hd.to_subtype
    let g : A → D := fun u ↦ ⟨(0, u, u), ha _⟩
    have hg : Function.Injective g := fun _ _ he ↦
      congrArg (fun t : D ↦ t.val.2.1) he
    exact not_countable hg.countable
  obtain ⟨m, hm⟩ := hn
  obtain ⟨x, hx, _, he⟩ := hf {m} m.2.1
  refine ⟨x, hx, fun hc ↦ ?_⟩
  have hmx := he m (Finset.mem_singleton_self _) (fun h' ↦ hm (.inl h'))
  obtain ⟨y, hy, hyS⟩ := mem_closure_iff.mp hc _ (ho m) (initial_true.mpr hmx)
  exact hm (.inr (mem_iUnion₂.mpr ⟨y, hyS, initial_true.mp hy⟩))

end TopologyByExample.ClopenRefinement
