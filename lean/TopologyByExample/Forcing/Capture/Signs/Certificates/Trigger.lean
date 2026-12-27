/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Indicator

/-!
# A test for all fixed positions

Any injective list of labels gives an indicator for the prescribed
assignment on a sublist. Enlarging the sublist with labels outside a
specific monomial does not change its normalized coefficient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

variable {β κ : Type*} [Fintype β] [DecidableEq κ] (s : Finset β) (x : β → κ) (e : β → Bool)

open Classical in
/-- Transfer the desired signs to the specified labels. -/
def wanted (a : κ) : Bool :=
  if h : ∃ i ∈ s, x i = a then e h.choose else false

omit [Fintype β] in
theorem wanted_apply (hx : Set.InjOn x s) (i : β) (hi : i ∈ s) : wanted s x e (x i) = e i := by
  have h : ∃ k ∈ s, x k = x i := ⟨i, hi, rfl⟩
  rw [wanted, dite_eq_left h, hx h.choose_spec.1 hi h.choose_spec.2]

/-- The normalized Walsh series of the prescription. -/
def trigger : Series κ := normalized (s.image x) (wanted s x e) (Fintype.card β)

theorem weight_trigger : Weight (trigger s x e) (Fintype.card β) 1 :=
  weight_normalized _ _ (Finset.card_image_le.trans (Finset.card_le_univ _))

@[simp] theorem trigger_empty : trigger s x e ∅ = prob (Fintype.card β) := normalized_empty ..

theorem trigger_pos (hx : Set.InjOn x s) (z : κ → Bool) :
    0 < value (trigger s x e) z ↔ ∀ i ∈ s, z (x i) = e i := by
  rw [trigger, normalized_pos, Finset.forall_mem_image]
  exact forall_congr' fun i ↦ forall_congr' fun hi ↦ by rw [wanted_apply s x e hx _ hi]

theorem trigger_extend {t : Finset β} {y : β → κ} (ht : s ⊆ t) (hy : Set.InjOn y t)
    (he : ∀ i ∈ s, y i = x i) (A : Finset κ) (ha : ∀ i ∈ t, y i ∈ A → i ∈ s) :
    trigger t y e A = trigger s x e A := by
  have hx : Set.InjOn x s := fun i hi j hj h ↦
    hy (ht hi) (ht hj) ((he _ hi).trans (h.trans (he _ hj).symm))
  refine normalized_away _ ?_ ?_ ?_ _
  · intro a ha' h
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp h
    have hi' := ha i hi ha'
    exact Finset.mem_image.mpr ⟨i, hi', (he i hi').symm⟩
  · intro a ha'
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp ha'
    rw [wanted_apply _ _ _ hx _ hi, ← he i hi, wanted_apply _ _ _ hy _ (ht hi)]
  · intro a ha'
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp ha'
    exact Finset.mem_image.mpr ⟨i, ht hi, he _ hi⟩

theorem trigger_zero {A : Finset κ} (ha : A.Nonempty) (hx : ∀ i ∈ s, x i ∉ A) :
    trigger s x e A = 0 := by
  have hn : ¬ A ⊆ s.image x := by
    obtain ⟨a, ha⟩ := ha
    intro h
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp (h ha)
    exact hx i hi ha
  exact ite_eq_right hn

end Walsh

end TopologyByExample.Forcing.CaptureSmall
