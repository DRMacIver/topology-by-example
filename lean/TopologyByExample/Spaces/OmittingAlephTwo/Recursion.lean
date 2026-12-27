/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmittingAlephTwo.Cardinals

/-!
# Recursions with local constraints

A local constraint may mention any earlier choices. This lets the construction
use a single predicate on total assignments both in a step and in its conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.OmittingAlephTwo

/-- A well-founded succession of choices, each allowed to use all preceding choices. -/
theorem exists_assignment {X Y : Type} [Nonempty Y] {r : X → X → Prop}
    (wf : WellFounded r) (P : X → (X → Y) → Y → Prop)
    (stable : ∀ x f g y, (∀ t, r t x → f t = g t) → P x f y → P x g y)
    (step : ∀ x f, (∀ t, r t x → P t f (f t)) → ∃ y, P x f y) :
    ∃ f, ∀ x, P x f (f x) := by
  classical
  let z : Y := Classical.ofNonempty
  let before (x : X) (g : ∀ t, r t x → Y) : X → Y := fun t ↦
    if h : r t x then g t h else z
  let pick (x : X) (f : X → Y) := if h : ∃ y, P x f y then h.choose else z
  let f : X → Y := wf.fix (fun x g ↦ pick x (before x g))
  refine ⟨f, fun x ↦ ?_⟩
  induction x using wf.induction with
  | h x ih =>
    let g := before x (fun t _ ↦ f t)
    have hg (t) (ht : r t x) : g t = f t := by simp [g, before, ht]
    have he : f x = pick x g := WellFounded.fix_eq _ _ _
    obtain ⟨y, hy⟩ := step x f ih
    have h : ∃ y, P x g y := ⟨y, stable x f g y (fun t ht ↦ (hg t ht).symm) hy⟩
    rw [he]
    exact stable x g f _ hg (by simpa only [pick, dite_eq_left h] using h.choose_spec)

/-- At most `ℵ₁` uncountable sets admit distinct representatives. -/
theorem distinct_representatives {X Y : Type} (A : X → Set Y)
    (hx : #X ≤ ℵ₁) (ha : ∀ x, ¬(A x).Countable) :
    ∃ f : X → Y, Injective f ∧ ∀ x, f x ∈ A x := by
  classical
  cases isEmpty_or_nonempty X with
  | inl h => exact ⟨isEmptyElim, injective_of_subsingleton _, isEmptyElim⟩
  | inr h =>
    have hinf : (A h.some).Infinite := fun hf ↦ ha _ hf.countable
    have : Nonempty Y := ⟨hinf.nonempty.choose⟩
    obtain ⟨e⟩ := (Cardinal.le_def X Idx).mp (hx.trans_eq mk_idx.symm)
    let P (x : X) (f : X → Y) (y : Y) := y ∈ A x ∧ ∀ t, e t < e x → y ≠ f t
    obtain ⟨f, hf⟩ := exists_assignment (InvImage.wf e wellFounded_lt) P (by
      intro x f g y h h'
      exact ⟨h'.1, fun t ht ↦ (h t ht) ▸ h'.2 t ht⟩) (by
      intro x f _
      have hc := ((countable_idx_Iio (e x)).preimage e.injective).image f
      obtain ⟨y, hy, hny⟩ := not_subset.mp (fun h ↦ ha x (hc.mono h))
      exact ⟨y, hy, fun t ht h ↦ hny ⟨t, ht, h.symm⟩⟩)
    refine ⟨f, fun x y h ↦ ?_, fun x ↦ (hf x).1⟩
    rcases lt_trichotomy (e x) (e y) with h' | h' | h'
    · exact ((hf y).2 x h' h.symm).elim
    · exact e.injective h'
    · exact ((hf x).2 y h' h).elim

end TopologyByExample.OmittingAlephTwo
