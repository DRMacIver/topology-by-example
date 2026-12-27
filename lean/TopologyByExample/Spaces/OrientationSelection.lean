/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Orientations
public import TopologyByExample.Theorems.AlmostHereditarilyLindelof
public import TopologyByExample.Theorems.FiniteAvoidance
import Mathlib.Tactic.TypeStar

/-!
# Countable selection in the orientation space

First select basic open sets that suffice for avoiding every finite set of
reversed arrows. Only vertices occurring as targets in these prescriptions
can still lie outside the union of their closures.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.OrientationSpace

variable {α : Type*} [Nonempty α]

local notation "V" => OrientationSpace α
local notation "E" => (OrientationSpace α × OrientationSpace α)

/-- The orientation space is almost hereditarily Lindelöf for any supply of names. -/
theorem almostHereditarilyLindelof : AlmostHereditarilyLindelof V := by
  classical
  intro 𝒰 ho
  let A := ⋃₀ 𝒰
  have he (x : A) : ∃ U ∈ 𝒰, ∃ s, x.val ∈ cylinder s ∧ cylinder s ⊆ U := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp x.property
    exact ⟨U, hu, exists_cylinder (ho _ hu) hx⟩
  choose U hu s hx hs using he
  obtain ⟨S, hc, hrep⟩ := countable_avoidance s
  let M : Set V := ⋃ i ∈ S, Prod.snd '' (s i : Set E)
  have hm : M.Countable :=
    hc.biUnion fun i _ ↦ (s i).countable_toSet.image Prod.snd
  let T := S ∪ (Subtype.val : A → V) ⁻¹' M
  have ht : T.Countable := hc.union (hm.preimage Subtype.val_injective)
  refine ⟨U '' T, image_subset_iff.mpr fun i _ ↦ hu i, ht.image U, ?_⟩
  intro x hxa
  let i : A := ⟨x, hxa⟩
  by_cases hxm : x ∈ M
  · exact mem_iUnion₂.mpr ⟨U i, mem_image_of_mem U (show i ∈ T from Or.inr hxm),
      subset_closure (hs i (hx i))⟩
  let F := (extra x).image Prod.swap
  have hF : Disjoint F (s i) := by
    refine Finset.disjoint_left.mpr ?_
    intro p hp hp'
    obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hp
    exact not_reverse (v := x) (p := q) (Or.inr hq) (hx i _ hp')
  obtain ⟨j, hj, hd⟩ := hrep F ⟨i, hF⟩
  refine mem_iUnion₂.mpr ⟨U j, mem_image_of_mem U (show j ∈ T from Or.inl hj),
    closure_mono (hs j) (mem_closure_cylinder (consistent_of_mem (hx j)) ?_)⟩
  intro p hp
  rintro (h | h)
  · exact hxm (mem_iUnion₂.mpr ⟨j, hj, p, hp, h.1⟩)
  exact Finset.disjoint_left.mp hd (Finset.mem_image.mpr ⟨_, h, Prod.swap_swap _⟩) hp

end TopologyByExample.OrientationSpace
