/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarClosedSets
public import TopologyByExample.Theorems.SmallDiagonalOrder
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Closed discrete sets in strongly star-compact spaces

A closed discrete set as large as the space could assign infinitely
many separate tests to each possible finite star selection. To rule
this out only the points of the test set need the separation condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology Order
open Cardinal hiding univ

namespace TopologyByExample.StarCover.StronglyStarCompact

variable {X : Type*} [TopologicalSpace X] {D : Set X}

/-- A large closed discrete set must contain nontrivial specializations. -/
theorem strict_bound (h : StronglyStarCompact X) (hc : IsClosed D) (hd : IsDiscrete D)
    (hi : D.Infinite) (hs : ∀ y ∈ D, ∀ x : X, x ⤳ y → x = y) : #D < #X := by
  by_contra! hx
  have : Infinite D := hi.to_subtype
  have : Infinite X := Infinite.of_injective (Subtype.val : D → X) Subtype.val_injective
  have hle : #(Finset X × ℕ) ≤ #D := by
    simpa only [mk_prod, mk_nat, lift_uzero, lift_aleph0, mk_finset_of_infinite,
      mk_mul_aleph0_eq] using hx
  obtain ⟨e⟩ := hle
  let f := Subtype.val ∘ e
  let U (a : Finset X × ℕ) := ⋂ x ∈ ((a.1 : Set X) \ {f a}), (closure ({x} : Set X))ᶜ
  have ho a : IsOpen (U a) :=
    a.1.finite_toSet.sdiff.isOpen_biInter fun _ _ ↦ isClosed_closure.isOpen_compl
  have hm a : f a ∈ U a :=
    mem_iInter₂.mpr fun x hx hc ↦ hx.2
      (hs _ (e a).property x (specializes_iff_mem_closure.mpr hc))
  have hf : Injective f := Subtype.val_injective.comp e.injective
  obtain ⟨A, ha, hit⟩ := PointStar.hit_discrete (b := .finite) h hc hd hf
    (fun i ↦ (e i).property) U ho hm
  let F := (show A.Finite from ha).toFinset
  have hh (n : ℕ) : f (F, n) ∈ A := by
    obtain ⟨x, hx, hu⟩ := hit (F, n)
    have he : x = f (F, n) := by
      by_contra hn
      have hxf : x ∈ F := Set.Finite.mem_toFinset _ |>.mpr hx
      exact mem_iInter₂.mp hu x ⟨hxf, hn⟩ (subset_closure (mem_singleton x))
    exact he ▸ hx
  exact infinite_range_of_injective (f := fun n : ℕ ↦ f (F, n))
    (fun _ _ he ↦ (Prod.mk.inj (hf he)).2)
    ((show A.Finite from ha).subset (range_subset_iff.mpr hh))

/-- T₁ separation suffices at all points. -/
theorem strict_bound_t1 [T1Space X] (h : StronglyStarCompact X)
    (hc : IsClosed D) (hd : IsDiscrete D) (hi : D.Infinite) : #D < #X :=
  strict_bound h hc hd hi fun _ _ _ hs ↦ specializes_iff_eq.mp hs

/-- A small diagonal allows countably many exceptions to T₁ separation. -/
theorem strict_bound_smallDiagonal (h : StronglyStarCompact X) (hs : SmallDiagonal X)
    (hc : IsClosed D) (hd : IsDiscrete D) (hu : ¬D.Countable) : #D < #X := by
  obtain ⟨A, ha, hp⟩ := hs.countable_support
  have hlt : ℵ₀ < #D := lt_of_not_ge (mt le_aleph0_iff_set_countable.mp hu)
  have he := mk_sdiff_eq_left (aleph0_le_mk_set.mp hlt.le) (ha.le_aleph0.trans_lt hlt)
  have hi : (D \ A).Infinite := aleph0_le_mk_set.mp (hlt.le.trans_eq he.symm)
  rw [← he]
  exact strict_bound h (isClosed_of_subset_discrete_closed sdiff_subset hd hc)
    (hd.mono sdiff_subset) hi fun y hy x hx ↦ by_contra fun hn ↦ hy.2 (hp x y hn hx).2


private theorem bound (h : StronglyStarCompact X) (hs : T1Space X ∨ SmallDiagonal X)
    (hc : IsClosed D) (hd : IsDiscrete D) (hu : ¬D.Countable) : #D < #X := by
  rcases hs with ht | hs
  · exact h.strict_bound_t1 hc hd fun hf ↦ hu hf.countable
  exact h.strict_bound_smallDiagonal hs hc hd hu

/-- At size ℵ₁, either separation condition implies countable extent. -/
theorem countableExtent (h : StronglyStarCompact X) (hs : T1Space X ∨ SmallDiagonal X)
    (hx : #X = ℵ₁) : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  refine countableExtent_iff.mpr fun D hc hd ↦ by_contra fun hu ↦ ?_
  exact hu (le_aleph0_iff_set_countable.mp
    (lt_aleph_one_iff.mp ((bound h hs hc hd hu).trans_eq hx)))

/-- At size at most continuum, neither separation condition permits
a closed discrete subset of size continuum. -/
theorem no_closedDiscreteContinuum (h : StronglyStarCompact X)
    (hs : T1Space X ∨ SmallDiagonal X) (hx : #X ≤ 𝔠) :
    ¬ ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  rintro ⟨D, hc, hd, he⟩
  have hu : ¬ D.Countable := fun h ↦ aleph0_lt_continuum.not_ge (he.trans h.le_aleph0)
  exact (bound h hs hc hd hu).not_ge (hx.trans he)

end TopologyByExample.StarCover.StronglyStarCompact
