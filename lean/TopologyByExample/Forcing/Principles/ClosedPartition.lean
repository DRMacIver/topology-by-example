/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Principles.ClosedTrees
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Closed partitions of Cantor space

The body of the prefix tree of a set is its closure. Conversely, taking
bodies on an internal partition preserves its size because the code of
a piece is determined by any one of its points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing

open Set Cardinal TransitiveModel

open CantorTree

/-- In the universe of sets, the internal closed partition assertion says
that Cantor space has a partition into exactly `ℵ₁` nonempty closed sets. -/
theorem closedPartitionIn_univ_iff :
    ClosedPartitionIn (Set.univ : Set ZFSet.{0}) ↔
      ∃ S : Set (Set (ℕ → Bool)), #S = ℵ₁ ∧
        (∀ s ∈ S, IsClosed s ∧ s.Nonempty) ∧ S.PairwiseDisjoint id ∧ ⋃₀ S = Set.univ := by
  unfold ClosedPartitionIn
  simp only [mem_univ, true_and, hasInjectionIn_univ_iff, card_aleph1In_univ,
    isCountableIn_univ_iff, not_le, ← aleph_one_le_iff, cantor.all_iff, cantor.ex_iff]
  constructor
  · rintro ⟨F, hu, hl, hne, hcov⟩
    have hinj : InjOn body (F : Set ZFSet.{0}) := by
      intro T hT U hU he
      obtain ⟨x, hx⟩ := hne T hT
      exact (hcov x).unique ⟨hT, hx⟩ ⟨hU, show x ∈ body U from he ▸ (show x ∈ body T from hx)⟩
    refine ⟨body '' (F : Set ZFSet.{0}), ?_, ?_, ?_, ?_⟩
    · have hc := mk_image_eq_of_injOn_lift body _ hinj
      have he : #(F : Set ZFSet.{0}) = lift.{1, 0} F.card := ZFSet.cardinalMk_coe_sort
      rw [he, lift_lift] at hc
      exact (lift_inj.mp hc).trans (le_antisymm hu hl)
    · rintro _ ⟨T, hT, rfl⟩
      exact ⟨isClosed_body T, hne T hT⟩
    · rintro _ ⟨T, hT, rfl⟩ _ ⟨U, hU, rfl⟩ h
      exact Set.disjoint_left.mpr fun x hx hy ↦
        h (congrArg body ((hcov x).unique ⟨hT, hx⟩ ⟨hU, hy⟩))
    · refine Set.eq_univ_of_forall fun x ↦ ?_
      obtain ⟨T, ⟨hT, hx⟩, -⟩ := hcov x
      exact ⟨_, ⟨T, hT, rfl⟩, hx⟩
  rintro ⟨S, hc, hs, hd, hcov⟩
  have hb {s} (h : s ∈ S) : body (tree s) = s := body_tree_of_closed (hs _ h).1
  let f (s : S) := tree s.val
  have code : UniverseCode S (ZFSet.range f) :=
    ⟨f, fun s t h ↦ Subtype.ext ((hb s.property).symm.trans
      ((congrArg body h).trans (hb t.property))), fun _ ↦ ZFSet.mem_range⟩
  have hcard := code.card_eq.trans hc
  refine ⟨_, hcard.le, hcard.ge, ?_, fun x ↦ ?_⟩
  · intro T hT
    obtain ⟨s, rfl⟩ := ZFSet.mem_range.mp hT
    change (body (tree s.val)).Nonempty
    rw [hb s.property]
    exact (hs _ s.property).2
  obtain ⟨s, hS, hx⟩ := Set.mem_sUnion.mp (hcov.symm ▸ Set.mem_univ x : x ∈ ⋃₀ S)
  refine ⟨tree s, ⟨ZFSet.mem_range.mpr ⟨⟨s, hS⟩, rfl⟩, subset_body_tree s hx⟩, ?_⟩
  rintro T ⟨hT, h⟩
  obtain ⟨t, rfl⟩ := ZFSet.mem_range.mp hT
  change x ∈ body (tree t.val) at h
  rw [hb t.property] at h
  exact congrArg tree (hd.elim_set t.property hS x h hx)

assert_standard_axioms closedPartitionIn_univ_iff

end TopologyByExample.Forcing
