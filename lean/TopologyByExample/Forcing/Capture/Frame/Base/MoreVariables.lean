/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.SwapTests

/-!
# Extending a choice to one more variable

The previous choices are left unchanged. For an argument with one more
free vertex take the answer to the substitution problem with the last
vertex moved to the outer parameter. Substitution by the chosen constant
then brings the argument back into the domain of the previous choices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}
variable {V : Set ZFSet.{u}} {X D C a b t z w p q d v : ZFSet.{u}}
variable {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

namespace Frame

variable (F : Frame V S X B)
variable {v₀ v₁ : ZFSet.{u} → ZFSet.{u} → Prop} {k : ℕ}

/-- Keep existing answers, and consult the auxiliary rule for the others. -/
def lift (D : ZFSet.{u}) (k : ℕ) (v₀ v₁ : ZFSet.{u} → ZFSet.{u} → Prop)
    (a u : ZFSet.{u}) : Prop :=
  (F.Level D k a u ∧ v₀ a u) ∨
    (¬ F.Level D k a u ∧ ∃ y ∈ X, F.Last D a u y ∧ v₁ (ZFSet.pair a y) u)

/-- The previously defined values are unchanged. -/
theorem lift_old (hl : F.Level D k a t) : F.lift D k v₀ v₁ a t ↔ v₀ a t := by
  simp only [lift, hl, true_and, not_true_eq_false, false_and, or_false]

/-- How a value on the next level was chosen. -/
theorem lift_new (hl : ¬ F.Level D k a t) (hy : F.Last D a t y) :
    F.lift D k v₀ v₁ a t ↔ v₁ (ZFSet.pair a y) t := by
  refine ⟨?_, fun he ↦ .inr ⟨hl, y, hy.1.2.1, hy, he⟩⟩
  rintro (h | ⟨_, x, _, hx, he⟩)
  · exact (hl h.1).elim
  · rwa [hy.unique hx]

/-- The new choices are tests. -/
theorem lift_binary (hD : Constants V X B D) (hv : Binary S B v₀) (hw : Binary S B v₁) :
    Binary S B (F.lift D k v₀ v₁) := by
  have h := F.alg
  have hx := F.vertices
  unfold lift
  trace_def h [F.level_binary hD k, hv, F.last_ternary hD, hw]

private theorem use_aux (h : Solves S (F.Aux D R k v₀) (F.Level D k) v₁)
    (ha : a ∈ S) (hy : F.free D a y) (ht : Small S t) (hb : Bad S R a t) (hz : Small S z) :
    ∃ d, F.Keeps D R k v₀ a y t z d ∧
      ∀ u ∈ z, F.Last D a u y → F.Level D (k + 1) a u →
        (v₁ (ZFSet.pair a y) u ↔ v₀ a (F.swap y d u)) := by
  let o := ZFSet.pair a y
  let I (u) := F.Last D a u y ∧ F.Level D (k + 1) a u
  let p := ZFSet.sep (fun u ↦ I u ∧ v₁ o u) z
  let q := ZFSet.sep (fun u ↦ I u ∧ ¬ v₁ o u) z
  have hu (u) (h : I u) : F.Level D k o u := by
    unfold Level o
    rw [F.vars_pair ha hy.1, Set.ncard_sdiff_singleton_of_mem h.1.1]
    exact Nat.sub_le_iff_le_add.mpr h.2
  have h' := h o (F.alg.pair ha (F.vertex hy.1)) p q
    (hz.subset ZFSet.sep_subset) (hz.subset ZFSet.sep_subset)
    (fun u hp ↦ let hh := (ZFSet.mem_sep.mp hp).2; ⟨hu u hh.1, hh.2⟩)
    (fun u hq ↦ let hh := (ZFSet.mem_sep.mp hq).2; ⟨hu u hh.1, hh.2⟩)
  simp only [Aux, o, unpack_pair] at h'
  obtain ⟨d, hd, hp, hq⟩ := h'.2 hy t ht hb z hz
  refine ⟨d, hd, fun u hz' hm hl ↦ ⟨fun hv ↦ hp u
    (ZFSet.mem_sep.mpr ⟨hz', ⟨hm, hl⟩, hv⟩), fun hv ↦ ?_⟩⟩
  by_contra he
  exact hq u (ZFSet.mem_sep.mpr ⟨hz', ⟨hm, hl⟩, he⟩) hv

/-- A solution of the auxiliary problem at level `k` extends the previous choices
to level `k+1`, preserving the substitution invariant. -/
theorem lift_ready (hD : Constants V X B D) (hv : F.Ready D R k v₀) (hw : Binary S B v₁)
    (h : Solves S (F.Aux D R k v₀) (F.Level D k) v₁) :
    F.Ready D R (k + 1) (F.lift D k v₀ v₁) := by
  refine ⟨F.lift_binary hD hv.test hw, ?_, ?_⟩
  · intro a ha p q hp hq h₁ h₂
    refine hv.base a ha p q hp hq (fun u hu ↦ ?_) (fun u hu ↦ ?_)
    · obtain ⟨hl, he⟩ := h₁ u hu
      exact ⟨hl, (F.lift_old (le_trans hl (Nat.zero_le k))).mp he⟩
    · obtain ⟨hl, he⟩ := h₂ u hu
      exact ⟨hl, fun h' ↦ he ((F.lift_old (le_trans hl (Nat.zero_le k))).mpr h')⟩
  intro a ha y hy t ht hb z hz
  obtain ⟨d, hd, he⟩ := F.use_aux h ha hy ht hb hz
  refine ⟨d, hd.1, hd.2.1, hd.2.2.1, fun u hu hm hl ↦ ?_⟩
  have hdu : d ∉ F.supp u := fun h ↦ hd.2.1 ((F.members hz d).mpr ⟨u, hu, h⟩)
  rw [F.lift_old (F.level_swap hD hm.1 hd.1 (hz.2 hu) hdu hl)]
  by_cases hk : F.Level D k a u
  · rw [F.lift_old hk]
    exact hd.2.2.2 u hu hm hk
  rw [F.lift_new hk hm]
  exact he u hu hm hl

end Frame

end Trace

end TopologyByExample.Forcing.Capture
