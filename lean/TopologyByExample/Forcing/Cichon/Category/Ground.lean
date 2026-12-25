/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Meagre
public import TopologyByExample.Forcing.Cichon.Category.Ordinary

/-!
# The two-element algebra gives the usual meagre ideal

Over the truth values of propositions, every name is a constant real.
Membership computed from a Boolean code coincides with the ordinary
eventual-missing condition, so Boolean meagreness reduces to topological
meagreness for every subset of Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.BooleanCategory

open Preparation

/-- The name for an ordinary Baire real over the two-element algebra. -/
def fixedReal (x : ℕ → ℕ) : RealName Prop := fun n => NatName.check (x n)

theorem fixed_val (x : ℕ → ℕ) (i j : ℕ) : (fixedReal x i).val j ↔ x i = j := by
  change (if x i = j then True else False) ↔ _
  simp

theorem fixed_surjective : Function.Surjective fixedReal := by
  intro x
  have h (n : ℕ) : ∃ j, (x n).val j := by
    have ht := (x n).total
    rw [iSup_Prop_eq] at ht
    exact ht.ge trivial
  choose y hy using h
  refine ⟨y, ?_⟩
  ext i j
  rw [fixed_val]
  refine ⟨fun he => he ▸ hy i, fun hj => ?_⟩
  by_contra hn
  exact ((x i).disjoint hn).le_bot ⟨hy i, hj⟩

theorem fixed_section (x : ℕ → ℕ) (c : MeagreCode Prop) :
    sectionValue (fixedReal x) c ↔ Code.Misses c.val x := by
  simp only [sectionValue, tailValue, starts, Code.Misses, Begins, iSup_Prop_eq,
    iInf_Prop_eq, inf_Prop_eq, fixed_val]
  rfl

theorem dense_prop (c : MeagreCode Prop) : Code.Dense c.val := by
  intro n s
  have h := c.dense n s
  simp only [iSup_Prop_eq, exists_prop] at h
  exact h.ge trivial

/-- A direct topological verification of the ideal used in the Boolean calculation. -/
theorem meagreValue_prop (M : RealName Prop → Prop) :
    meagreValue M = ⊤ ↔ IsMeagre {x | M (fixedReal x)} := by
  rw [meagreValue_eq_top_iff, isMeagre_iff]
  constructor
  · rintro ⟨c, hc⟩
    exact ⟨c.val, dense_prop c, fun x hx => (fixed_section x c).mp (hc _ hx)⟩
  · rintro ⟨c, hd, hc⟩
    let d : MeagreCode Prop := ⟨c, fun n s => by
      simp only [iSup_Prop_eq, exists_prop]
      exact propext (iff_of_true (hd n s) trivial)⟩
    refine ⟨d, fun x => ?_⟩
    obtain ⟨y, rfl⟩ := fixed_surjective x
    exact fun h => (fixed_section y d).mpr (hc y h)

end TopologyByExample.Forcing.BooleanCategory
