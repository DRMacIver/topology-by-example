/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanCrossing

/-!
# The thinning order satisfies the countable chain condition

Take a countably infinite first group, then a finite second
group with point petals outside the banned sets of the first.
Only finitely many of the first group can be incompatible with
every member of the second.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Thinning

open Set SetTheory

variable {X I : Type} {C : I → Set X}

theorem ccc (hc : ∀ i, (C i).Countable) (hf : ∀ i j, i ≠ j → (C i ∩ C j).Finite) :
    CCC (Condition C) := by
  classical
  intro A ha
  by_contra hn
  obtain ⟨T, ht, huc, R, S, k, h⟩ := roots hn
  have hs : (⋃ i ∈ S, C i).Countable := S.countable_toSet.biUnion fun i _ ↦ hc i
  obtain ⟨P, hp, hpc, hpi⟩ :=
    (h.many huc hs (countable_empty (α := Condition C))).exists_subset_countable_infinite
  have hb : (⋃ p ∈ P, p.banned).Countable :=
    hpc.biUnion fun p _ ↦ Condition.banned_countable hc p
  let e := (h.many huc hb hpc).natEmbedding _
  let Q (t : Fin (k + 1)) := (e t.val).val
  have hq (t) : Q t ∈ T := (e t.val).property.1
  have he : Function.Injective Q :=
    fun _ _ he' ↦ Fin.ext (e.injective (Subtype.ext he'))
  let D := ⋃ t, ((Q t).avoid : Set I)
  have hd : D.Finite := finite_iUnion fun t ↦ (Q t).avoid.finite_toSet
  refine hpi (((collisions_finite hf hd).biUnion fun x _ ↦ (h.hits x).finite).subset ?_)
  intro p hpp
  have hpt := (hp hpp).1
  have hc' (t) : ∃ x ∈ p.points \ R, ∃ i ∈ (Q t).avoid \ S, x ∈ C i := by
    have hne : p ≠ Q t := fun he ↦ (e t.val).property.2.1 (show Q t ∈ P from he ▸ hpp)
    refine h.crosses hpt (hq t) (hp hpp).2.2 ?_ (ha p (ht hpt) _ (ht (hq t)) hne)
    intro x hx hb'
    exact (e t.val).property.2.2 x hx (mem_biUnion hpp hb')
  obtain ⟨x, hx, hcol⟩ := h.collision hpt hq he hc'
  exact mem_biUnion hcol ⟨hpt, hx⟩

end TopologyByExample.TransversalFans.Thinning
