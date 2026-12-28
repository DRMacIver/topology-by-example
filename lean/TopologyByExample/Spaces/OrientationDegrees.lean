/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Orientations
public import TopologyByExample.Cardinals.ClosedPseudocharacter
public import TopologyByExample.Cardinals.CoverReduction
import Mathlib.Tactic.TypeStar

/-!
# Closed pseudocharacter of orientation spaces

Every neighbourhood of a vertex contains a cylinder. The closure of the
cylinder contains every plain vertex except possibly its finitely many
prescribed targets. This gives a lower bound at every vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set TopologyByExample.Cardinals

namespace TopologyByExample.OrientationSpace

universe u

variable {α : Type u} [Nonempty α]

local notation "V" => OrientationSpace α
local notation "E" => (OrientationSpace α × OrientationSpace α)

/-- Plain vertices outside the finite set of targets lie in the closure. -/
theorem plain_mem_closure {a : α} {s : Finset E} (hs : Consistent s)
    (ha : plain a ∉ Prod.snd '' (s : Set E)) : plain a ∈ closure (cylinder s) := by
  refine mem_closure_cylinder hs ?_
  intro p hp
  rintro (h | h)
  · exact ha ⟨p, hp, h.1⟩
  simp [extra, raw, Consistent] at h

/-- At each vertex the infinite local closed pseudocharacter bounds the number of names. -/
theorem mk_le_local (x : V) : #α ≤ max ℵ₀ (localClosedPseudocharacter V x) := by
  let κ := max ℵ₀ (localClosedPseudocharacter V x)
  have hk : ℵ₀ ≤ κ := le_max_left _ _
  obtain ⟨U, ho, he, hm⟩ := exists_closed_pseudobase x
  choose s hs ht using fun u : U ↦
    exists_cylinder (ho _ u.property).1 (ho _ u.property).2
  let M := ⋃ u : U, Prod.snd '' (s u : Set E)
  have hM : #M ≤ κ := mk_iUnion_le_of_bounds hk (hm.trans_le (le_max_right _ _))
    fun u ↦ (le_aleph0_iff_set_countable.mpr ((s u).countable_toSet.image Prod.snd)).trans hk
  let T := {x} ∪ M
  have hT : #T ≤ κ := mk_union_le_of_bounds hk
    ((le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk) hM
  have ha (a : α) : plain a ∈ T := by
    by_cases h : plain a ∈ M
    · exact Or.inr h
    refine Or.inl (he.subset (mem_iInter₂.mpr fun u hu ↦ ?_))
    let i : U := ⟨u, hu⟩
    exact closure_mono (ht i) (plain_mem_closure (consistent_of_mem (hs i))
      fun hp ↦ h (mem_iUnion.mpr ⟨i, hp⟩))
  exact (mk_le_of_injective (f := fun a : α ↦ (⟨plain a, ha a⟩ : T)) fun _ _ h ↦
    plain.inj (congrArg Subtype.val h)).trans hT

/-- Arbitrarily large closed pseudocharacter is possible. -/
theorem mk_le_closedPseudocharacter : #α ≤ closedPseudocharacter V := by
  let x := plain (Classical.arbitrary α)
  exact (mk_le_local x).trans (max_le_max le_rfl
    (le_ciSup (f := localClosedPseudocharacter V) bddAbove_of_small x))

end TopologyByExample.OrientationSpace
