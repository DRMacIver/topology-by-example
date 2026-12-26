/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteCrossDensity
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Tactic.TypeStar

/-!
# Countably many closed rows

A countable cover by closed compact sets implies metacompactness without a
separation assumption. In the cross topology on cofinite spaces, countably
many rows also suffice for hereditary separability.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.CofiniteCross

open CrossTopology

/-- Select finitely many open sets on each closed piece and delete all earlier pieces. -/
theorem metacompact_of_closed_cover {X : Type*} [TopologicalSpace X]
    (K : ℕ → Set X) (hc : ∀ n, IsClosed (K n)) (hk : ∀ n, IsCompact (K n))
    (hu : ⋃ n, K n = univ) : MetacompactSpace X := by
  classical
  constructor
  intro U ho hU
  have cov (n : ℕ) : K n ⊆ ⋃ u : U, u.val := fun x _ ↦ by
    obtain ⟨u, h, hx⟩ := mem_sUnion.mp (hU.ge (mem_univ x))
    exact mem_iUnion.mpr ⟨⟨u, h⟩, hx⟩
  choose F hF using fun n ↦ (hk n).elim_finite_subcover (fun u : U ↦ u.val)
    (fun u ↦ ho _ u.property) (cov n)
  let earlier (n : ℕ) := ⋃ i ∈ Iio n, K i
  have closed (n : ℕ) : IsClosed (earlier n) :=
    (finite_Iio n).isClosed_biUnion fun i _ ↦ hc i
  let V (n : ℕ) := (fun u : U ↦ u.val \ earlier n) '' (F n : Set U)
  have fin (n : ℕ) : (V n).Finite := (F n).finite_toSet.image _
  refine ⟨⋃ n, V n, ?_, ?_, ?_, ?_⟩
  · intro v hv
    obtain ⟨n, u, _, rfl⟩ := mem_iUnion.mp hv
    exact (ho u u.property).sdiff (closed n)
  · apply eq_univ_of_forall
    intro x
    have hx : ∃ n, x ∈ K n := mem_iUnion.mp (hu.ge (mem_univ x))
    obtain ⟨u, hf, hxu⟩ := mem_iUnion₂.mp (hF (Nat.find hx) (Nat.find_spec hx))
    apply mem_sUnion.mpr
    refine ⟨_, mem_iUnion.mpr ⟨Nat.find hx, u, hf, rfl⟩, hxu, ?_⟩
    intro h
    obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp h
    exact Nat.find_min hx hi he
  · intro x
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hu.ge (mem_univ x))
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((finite_Iic n).biUnion fun i _ ↦ fin i).subset
    rintro _ ⟨⟨v, hv⟩, hx, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hv
    refine mem_iUnion₂.mpr ⟨i, mem_Iic.mpr (le_of_not_gt ?_), hi⟩
    obtain ⟨u, _, rfl⟩ := hi
    exact fun h ↦ hx.2 (mem_iUnion₂.mpr ⟨n, h, hn⟩)
  intro v hv
  obtain ⟨_, u, _, rfl⟩ := mem_iUnion.mp hv
  exact ⟨_, u.property, sdiff_subset⟩

variable {A B : Type}

/-- A countable set of rows witnesses a cover by closed compact subspaces. -/
theorem closed_cover [Countable B] :
    ∃ K : ℕ → Set (Grid A B), (∀ n, IsClosed (K n)) ∧ (∀ n, IsCompact (K n)) ∧
      ⋃ n, K n = univ := by
  let F := (countable_univ (α := Label B)).finiteExhaustion
  refine ⟨fun n ↦ Space.snd ⁻¹' F n,
    fun n ↦ (F.finite n).isClosed.preimage CrossTopology.continuous_snd,
    fun n ↦ compact_iff.mpr ⟨∅, _, finite_empty, F.finite n, fun _ h ↦ .inr h⟩, ?_⟩
  exact eq_univ_of_forall fun p ↦ mem_iUnion.mpr (eventually_in (i := p.snd) F).exists

/-- Countably many rows suffice for metacompactness. -/
theorem metacompact [Countable B] : MetacompactSpace (Grid A B) := by
  obtain ⟨K, hc, hk, hu⟩ := closed_cover (A := A) (B := B)
  exact metacompact_of_closed_cover K hc hk hu

/-- Each of the countably many rows is closed with empty interior. -/
theorem meagre [Infinite A] [Infinite B] [Countable B] :
    IsMeagre (univ : Set (Grid A B)) := by
  obtain ⟨K, hc, hk, hu⟩ := closed_cover (A := A) (B := B)
  rw [← hu]
  exact isMeagre_iUnion fun n ↦
    ((hc n).isNowhereDense_iff.mpr (nowhereLocallyCompact.out _ (hk n))).isMeagre

/-- On each row of a subspace retain all its points if finite, or any countably
infinite subset otherwise. The union is dense in that subspace. -/
theorem hereditarilySeparable [Countable B] : HereditarilySeparableSpace (Grid A B) := by
  constructor
  intro S
  let T (y : Label B) := row y ⁻¹' S
  have pick (y : Label B) :
      ∃ D ⊆ T y, D.Countable ∧ (∀ U : Set (Label A), IsOpen U →
        (U ∩ T y).Nonempty → (U ∩ D).Nonempty) := by
    by_cases h : (T y).Finite
    · exact ⟨_, Subset.rfl, h.countable, fun _ _ ht ↦ ht⟩
    obtain ⟨D, hd, hc, hi⟩ := Infinite.exists_subset_countable_infinite h
    refine ⟨D, hd, hc, fun U ho hu ↦ ?_⟩
    have hf := _root_.CofiniteTopology.isOpen_iff.mp ho (hu.mono inter_subset_left)
    obtain ⟨x, hx, hx'⟩ := (hi.sdiff hf).nonempty
    exact ⟨x, not_not.mp hx', hx⟩
  choose D hd hc hit using pick
  let E : Set (Grid A B) := ⋃ y, row y '' D y
  have he : E.Countable := countable_iUnion fun y ↦ (hc y).image _
  refine ⟨Subtype.val ⁻¹' E, he.preimage Subtype.val_injective, dense_iff_inter_open.mpr ?_⟩
  intro V hv hn
  obtain ⟨U, ho, rfl⟩ := isOpen_induced_iff.mp hv
  obtain ⟨p, hp⟩ := hn
  obtain ⟨x, hx, hx'⟩ := hit p.val.snd _ ((isOpen_iff.mp ho).2 p.val.snd)
    ⟨p.val.fst, hp, p.property⟩
  exact ⟨⟨row p.val.snd x, hd _ hx'⟩, hx, mem_iUnion.mpr ⟨_, x, hx', rfl⟩⟩

end TopologyByExample.CofiniteCross
