/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ObservedSwap
public import TopologyByExample.OpenProblems.Resolved.ContactBase
import Mathlib.Data.Set.Countable

/-!
# Countable sets miss a dense open set

At each point, all but finitely many translated tests in an uncountable
family give the same first colour. On a countable set we can therefore
discard countably many tests to get simultaneous agreement. Any basic
open box can be refined to force two remaining tests to give distinct
visible colours.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter
open TopologyByExample.OpenProblems.Resolved.ContactRigid

namespace TopologyByExample.OpenProblems.Resolved.Motion.Wide

private theorem fresh_label {B : Set Label} (hb : B.Countable) : ∃ a, a ∉ B := by
  by_contra! h
  apply not_countable_univ (α := ℝ)
  refine ((hb.image Subtype.val).insert 0).mono fun x _ ↦ ?_
  by_cases hx : x = 0
  · exact .inl hx
  exact .inr ⟨⟨x, hx⟩, h _, rfl⟩

/-- Countably many points are avoided on an open dense set in the coarse topology. -/
public theorem observed_dense {G Y : Type} [Group G] [MulAction G Y] {c : Y → Color}
    (r : Rich G c univ) (sh : Label → G) (hs : Function.Injective sh)
    (agree : ∀ x : Y, ∃ i : Fin 3, ∀ᶠ a in (cofinite : Filter Label), (c (sh a • x)).1 = i) :
    ∀ A : Set Y, A.Countable → ∃ U : Set Y,
      @IsOpen Y (coarse G c) U ∧ @Dense Y (coarse G c) U ∧ Disjoint A U := by
  classical
  intro A ha
  let := coarse G c
  choose i hi using agree
  let E (x : Y) := {a : Label | (c (sh a • x)).1 ≠ i x}
  have fin (x : Y) : (E x).Finite := hi x
  let B := ⋃ x ∈ A, E x
  have hb : B.Countable := ha.biUnion fun x _ ↦ (fin x).countable
  let U := {y : Y | ∃ a ∉ B, ∃ b ∉ B, (c (sh a • y)).1 = 0 ∧ (c (sh b • y)).1 = 1}
  refine ⟨U, coarse_open.mpr ?_, dense_iff_inter_open.mpr ?_, Set.disjoint_left.mpr ?_⟩
  · rintro x ⟨a, ha, b, hb, h0, h1⟩
    refine ⟨{sh a, sh b}, fun y hy ↦ ⟨a, ha, b, hb, ?_, ?_⟩⟩
    · exact (hy _ (by simp) (by rw [h0]; decide)).trans h0
    exact (hy _ (by simp) (by rw [h1]; decide)).trans h1
  · rintro V hv ⟨x, hx⟩
    obtain ⟨t, ht⟩ := coarse_open.mp hv x hx
    have h := hb.union (t.countable_toSet.preimage hs)
    obtain ⟨a, ha'⟩ := fresh_label h
    obtain ⟨b, hb'⟩ := fresh_label (h.insert a)
    have hb'' : b ∉ B ∪ sh ⁻¹' (t : Set G) := fun e ↦ hb' (.inr e)
    have hne : sh b ≠ sh a := fun e ↦ hb' (.inl (hs e))
    let f (g : G) : Color := if g = sh a then (0, 0) else
      if g = sh b then (1, 0) else c (g • x)
    obtain ⟨y, _, _, hy⟩ := r (insert (sh a) (insert (sh b) t)) f ∅ finite_empty
    refine ⟨y, ht ?_, a, fun e ↦ ha' (.inl e), b, fun e ↦ hb'' (.inl e), ?_, ?_⟩
    · intro g hg _
      have hga : g ≠ sh a := fun e ↦ ha' (.inr (by subst g; exact hg))
      have hgb : g ≠ sh b := fun e ↦ hb'' (.inr (by subst g; exact hg))
      rw [hy _ (by simp [hg])]
      simp [f, hga, hgb]
    · rw [hy _ (by simp)]
      simp [f]
    rw [hy _ (by simp)]
    simp [f, hne]
  rintro x hx ⟨a, ha, b, hb, h0, h1⟩
  have he (d : Label) (hd : d ∉ B) : (c (sh d • x)).1 = i x :=
    by_contra fun n ↦ hd (mem_biUnion hx n)
  exact zero_ne_one (h0.symm.trans ((he a ha).trans ((he b hb).symm.trans h1)))

end TopologyByExample.OpenProblems.Resolved.Motion.Wide
