/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanPetals

/-!
# A finite obstruction to incompatible petals

A k-element condition crossing the avoidance petals of k + 1
others uses the same point against two petals. Each such point
belongs to the intersection of two distinct prescribed sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Thinning

open Set SetTheory

variable {X I : Type} {C : I → Set X}

/-- Points belonging to two different sets among the indicated indices. -/
def collisions (C : I → Set X) (D : Set I) : Set X :=
  ⋃ i ∈ D, ⋃ j ∈ D \ {i}, C i ∩ C j

theorem collisions_finite (h : ∀ i j, i ≠ j → (C i ∩ C j).Finite)
    {D : Set I} (hd : D.Finite) : (collisions C D).Finite :=
  hd.biUnion fun i _ ↦ hd.sdiff.biUnion fun j hj ↦ h i j (Ne.symm hj.2)

variable [DecidableEq X] [DecidableEq I]
  {T : Set (Condition C)} {R : Finset X} {S : Finset I} {k : ℕ}

theorem Roots.crosses (h : Roots T R S k) {p q : Condition C}
    (hp : p ∈ T) (hq : q ∈ T)
    (hb : ∀ x ∈ p.points \ R, x ∉ ⋃ i ∈ S, C i)
    (ha : ∀ x ∈ q.points \ R, x ∉ p.banned) (hn : ¬Compatible p q) :
    ∃ x ∈ p.points \ R, ∃ i ∈ q.avoid \ S, x ∈ C i := by
  by_contra! hf
  apply hn
  refine Condition.compatible ?_ ?_
  · intro x hx he
    have hr : x ∈ R := Classical.byContradiction fun hr ↦
      ha x (Finset.mem_sdiff.mpr ⟨hx, hr⟩) he
    exact h.points p hp hr
  intro x hx he
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp he
  by_cases hr : x ∈ R
  · exact h.points q hq hr
  have hx' := Finset.mem_sdiff.mpr ⟨hx, hr⟩
  have hs : i ∉ S := fun hs ↦ hb x hx' (mem_iUnion₂.mpr ⟨i, hs, hxi⟩)
  exact (hf x hx' i (Finset.mem_sdiff.mpr ⟨hi, hs⟩) hxi).elim

theorem Roots.collision (h : Roots T R S k) {p : Condition C} (hp : p ∈ T)
    {Q : Fin (k + 1) → Condition C} (hq : ∀ t, Q t ∈ T) (he : Function.Injective Q)
    (hc : ∀ t, ∃ x ∈ p.points \ R, ∃ i ∈ (Q t).avoid \ S, x ∈ C i) :
    ∃ x ∈ p.points \ R, x ∈ collisions C (⋃ t, ((Q t).avoid : Set I)) := by
  choose x hx i hi hm using hc
  let f (t : Fin (k + 1)) : p.points :=
    ⟨x t, (Finset.mem_sdiff.mp (hx t)).1⟩
  obtain ⟨s, t, hst, hfe⟩ := Fintype.exists_ne_map_eq_of_card_lt f
    (by simp [h.size p hp])
  have hne : i t ≠ i s := by
    intro hit
    exact Finset.disjoint_left.mp (h.indices (hq s) (hq t) (he.ne hst))
      (hi s) (hit ▸ hi t)
  have hxst : x s = x t := congrArg Subtype.val hfe
  have hd (r) : i r ∈ ⋃ a, ((Q a).avoid : Set I) :=
    mem_iUnion.mpr ⟨r, (Finset.mem_sdiff.mp (hi r)).1⟩
  exact ⟨x s, hx s, mem_iUnion₂.mpr ⟨i s, hd s,
    mem_iUnion₂.mpr ⟨i t, ⟨hd t, hne⟩, hm s, hxst.symm ▸ hm t⟩⟩⟩

end TopologyByExample.TransversalFans.Thinning
