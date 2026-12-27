/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaGroupPool
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Adding a block at a singular cardinal

A singular cardinal is a limit of smaller regular cardinals. A single
smaller regular cardinal suffices for both the desired scales and the
coordinates that have to be avoided.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

open Cardinal Cardinals

variable {G I J : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  {p : Presentation G I} {U : J → Set G} {C : Set J}

/-- All coordinates charged by a block. -/
def Block.used (b : Block p U C) := ⋃ j, b.cost j

theorem Block.cost_subset (b : Block p U C) (j) : b.cost j ⊆ b.used :=
  subset_iUnion _ _

/-- Add a block disjoint from a small set of coordinates, keeping its own costs small. -/
theorem add_block (p : Presentation G I) (U : J → Set G)
    (hU : ∀ j, U j ∈ 𝓝 (1 : G)) {κ : Cardinal.{0}} (hk : ℵ₀ < κ)
    (hs : κ.ord.cof < κ) (hg : κ ≤ localCharacter G 1)
    (hc : #C < κ) {H : Set I} (hh : #H < κ) :
    ∃ b : Block p U C, #b.used < κ ∧ Disjoint b.used H := by
  let μ := max ℵ₀ (max (#C) (#H))
  have hm : μ < κ := max_lt hk (max_lt hc hh)
  have hb : ℵ₀ ≤ μ := le_max_left _ _
  have hr := isRegular_succ hb
  have hl : Order.succ μ < κ := by
    refine lt_of_le_of_ne (Order.succ_le_of_lt hm) ?_
    intro he
    have he' := hr.cof_ord
    rw [he] at he'
    exact hs.ne he'
  have hw : μ < Order.succ μ := Order.lt_succ _
  have h1 : #C < Order.succ μ :=
    ((le_max_left _ _).trans (le_max_right _ _)).trans_lt hw
  have h2 : #H < Order.succ μ :=
    ((le_max_right _ _).trans (le_max_right _ _)).trans_lt hw
  obtain ⟨S, hS, ha⟩ := pool p U hU (hb.trans_lt hw) hr (hl.le.trans hg) h1.le
  obtain ⟨b, hb'⟩ := ha H h2
  have he : b.used ⊆ S \ H := iUnion_subset hb'
  exact ⟨b, (mk_le_mk_of_subset (he.trans sdiff_subset)).trans_lt (hS.trans_lt hl),
    disjoint_left.mpr fun _ h ↦ (he h).2⟩

end TopologyByExample.SigmaGroup
