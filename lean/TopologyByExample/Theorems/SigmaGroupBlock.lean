/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaGroupRoot
public import TopologyByExample.Theorems.SigmaGroupMarking
public import TopologyByExample.Theorems.SigmaGroupHits

/-!
# Open sets attached to a block of scales

A marked point requires a coordinate in its exceptional support.
Pairwise disjoint sets of such coordinates ensure point-countability,
even across blocks whose root neighbourhoods are different.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

open Cardinal

variable {G I J : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Markers on C, reached while remaining in a fixed open neighbourhood. -/
structure Block (p : Presentation G I) (U : J → Set G) (C : Set J) where
  /-- Common open identity neighbourhood. -/
  root : Region G
  isOpen : IsOpen root.val
  /-- Open markers. -/
  mark : J → Set G
  opened : ∀ j, IsOpen (mark j)
  /-- Disjoint sets of coordinates charged to distinct scales. -/
  cost : J → Set I
  apart : Pairwise fun j k ↦ Disjoint (cost j) (cost k)
  charged : ∀ j x, x ∈ mark j → ¬ Disjoint (cost j) (p.support x)
  reach : ∀ x ∈ root.val, ∀ j ∈ C, ∀ n,
    (∀ y ∈ (step root n).val, x * y ∈ root.val) →
      ∃ y ∈ U j ∩ (step root n).val, x * y ∈ mark j

variable {p : Presentation G I} {U : J → Set G} {C : Set J}

omit [IsTopologicalGroup G] in
theorem charged_countable (x : G) {B : J → Set G} (L : J → Set I)
    (hd : Pairwise fun j k ↦ Disjoint (L j) (L k))
    (hc : ∀ j, x ∈ B j → ¬ Disjoint (L j) (p.support x)) :
    {j | x ∈ B j}.Countable := by
  apply le_aleph0_iff_set_countable.mp
  refine (mk_le_mk_of_subset ?_).trans
    ((hits (pairwise_univ.mpr hd) (p.support x)).trans (p.countable x).le_aleph0)
  exact fun j hj ↦ ⟨mem_univ _, hc j hj⟩

namespace Block

variable (b : Block p U C)

theorem marks : Marks b.mark :=
  ⟨b.opened, fun x ↦ charged_countable x b.cost b.apart (fun j ↦ b.charged j x)⟩

theorem local_reach (x : G) (hx : x ∈ (step b.root 0).val) (j : J) (hj : j ∈ C) :
    ∃ y ∈ U j, x * y ∈ b.mark j := by
  obtain ⟨y, hy, hy'⟩ := b.reach _ (step_sub_zero _ hx) j hj 0
    (fun _ hz ↦ step_mul_zero _ hx hz)
  exact ⟨y, hy.1, hy'⟩

end Block

end TopologyByExample.SigmaGroup
