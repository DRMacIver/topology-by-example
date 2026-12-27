/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Stages

/-!
# Resolving a family of requirements along the rows

Well-founded recursion chooses each new extension using only the preceding
stages. The infimum of the resulting antitone chain of filters is proper,
and every proper extension inherits all the resolutions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

open Filter

namespace Construction

variable {κ : Cardinal.{0}} {I X L C : Type} {A : Matrix I X L C} {H : Hat L C}
  {F : Filter X} {B : Stage I → Finset C → Set X}

theorem Success.modify {f g : Stage I → Result I X} {a : Stage I} {r : Result I X}
    (h : Success κ A H F B f a r) (he : ∀ b < a, f b = g b) :
    Success κ A H F B g a r := by
  refine ⟨h.base, fun b hb ↦ ?_, h.active.restrict ?_, h.done⟩
  · rw [← he b hb]
    exact h.prev b hb
  · rintro i ⟨hi, hn⟩
    refine ⟨fun b hb ↦ ?_, hn⟩
    rw [he b hb]
    exact hi b hb

theorem build (h : A.Active H F univ) (ha : A.Independent κ H) (hi : ℵ₀ < #I)
    (B : Stage I → Finset C → Set X) :
    ∃ f : Stage I → Result I X, ∀ a, Success κ A H F B f a (f a) := by
  classical
  let fill (a : Stage I) (u : ∀ b, b < a → Result I X) (b) :=
    if hb : b < a then u b hb else ⟨F, ∅⟩
  let pick (a) (f) := if he : ∃ r, Success κ A H F B f a r then he.choose else ⟨F, ∅⟩
  let f : Stage I → Result I X := wellFounded_lt.fix fun a u ↦ pick a (fill a u)
  have eq (a) : f a = pick a (fill a fun b _ ↦ f b) := WellFounded.fix_eq _ _ _
  refine ⟨f, ?_⟩
  intro a
  induction a using (wellFounded_lt : WellFounded ((· < ·) : Stage I → Stage I → Prop)).induction
    with
  | h a ih =>
    let g := fill a fun b _ ↦ f b
    have he (b) (hb : b < a) : g b = f b := dite_eq_left hb
    have hg (b) (hb : b < a) : Success κ A H F B g b (g b) := by
      rw [he b hb]
      exact (ih b hb).modify fun c hc ↦ (he c (lt_trans hc hb)).symm
    have hn := next_result h ha hi hg
    rw [show f a = pick a g from eq a]
    exact (show Success κ A H F B g a (pick a g) by
      simpa only [pick, dite_eq_left hn] using hn.choose_spec).modify he

/-- All requirements are resolved in the limit filter. -/
theorem resolve_all (h : A.Active H F univ) (ha : A.Independent κ H) (hi : ℵ₀ < #I)
    (B : Stage I → Finset C → Set X) :
    ∃ U : Filter X, U ≤ F ∧ U.NeBot ∧ ∀ a, Resolved κ H U (B a) := by
  obtain ⟨f, hf⟩ := build h ha hi B
  let T (a) := (f a).filter
  have ht : Antitone T := by
    intro a b hab
    rcases hab.lt_or_eq with h | rfl
    · exact (hf b).prev a h
    · exact le_rfl
  have : Nonempty (Stage I) := mk_ne_zero_iff.mp
    ((mk_index #I).trans_ne (aleph0_pos.trans hi).ne')
  let a : Stage I := Classical.ofNonempty
  exact ⟨⨅ b, T b, (iInf_le T a).trans (hf a).base,
    iInf_neBot_of_directed' ht.directed_ge fun b ↦ (hf b).active.proper,
    fun b U hu ↦ (hf b).done U (hu.trans (iInf_le T b))⟩

end Construction

end TopologyByExample.WeakPPoints
