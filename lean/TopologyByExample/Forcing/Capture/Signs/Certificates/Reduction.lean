/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Approx
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Penalty
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Restrict
import Mathlib.Tactic.Linarith

/-!
# A common finite cube for one block

A finite set of variables contains the required labels and approximates all
residuals to within half the tolerance. A penalty on this cube can therefore
be used to discard failures of the original tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

variable {α β γ κ : Type*} [Fintype α] [Finite β] [Fintype γ]
  {L : Finset α} {s : Finset β} {x : α → β → κ} {F : α → γ → Series κ}
  {d : ℕ} {C D c δ : ℝ}

theorem bit_imp {p q : Prop} (h : p → q) : bit p ≤ bit q := by
  by_cases hp : p
  · rw [bit_true hp, bit_true (h hp)]
  exact le_trans (bit_false hp).le (bit_nonneg _)

theorem reduce [DecidableEq κ] (hl : L.Nonempty)
    (hx : ∀ a ∈ L, Set.InjOn (x a) s)
    (hc : ∀ i ∈ s, ∀ y, (Mass.onSet hl).avg (fun a ↦ bit (x a i = y)) ≤ c)
    (hf : ∀ a ∈ L, ∀ j, Weight (F a j) d C)
    (hd : ∀ a ∈ L, ∀ j b, |F a j b| ≤ D) (hD : 0 ≤ D) (hδ : 0 < δ) :
    ∃ T : Finset κ, ∃ y : α → β → T, ∃ B : α → (T → Bool) → ℝ,
      (∀ a ∈ L, ∀ i, (y a i).val = x a i) ∧
      (∀ a, Set.InjOn (y a) s) ∧
      (∀ i ∈ s, ∀ k, (Mass.onSet hl).avg (fun a ↦ bit (y a i = k)) ≤ c) ∧
      (∀ a, Limited (B a) (d+d) (((δ/2) ^ 2)⁻¹ * (Fintype.card γ * (C * C)))) ∧
      (∀ a b, |coeff (B a) b| ≤ ((δ/2) ^ 2)⁻¹ * (Fintype.card γ * (C * D))) ∧
      ∀ a ∈ L, ∀ z, bit (¬∀ j, |value (F a j) z| < δ) ≤ B a (fun k ↦ z k) := by
  classical
  let := Fintype.ofFinite β
  let p (a : α) := if a ∈ L then a else hl.choose
  have hp (a) (ha : a ∈ L) : p a = a := ite_eq_left ha
  have hp' (a) : p a ∈ L := by
    by_cases h : a ∈ L
    · rwa [hp a h]
    simp [p, h, hl.choose_spec]
  have hδ' := half_pos hδ
  obtain ⟨U, hU⟩ := approx_family (fun k : α × γ ↦ F (p k.1) k.2)
    (fun k ↦ hf _ (hp' _) k.2) hδ'
  let T := U ∪ Finset.univ.image (fun k : α × β ↦ x (p k.1) k.2)
  let y (a : α) (i : β) : T := ⟨x (p a) i, Finset.mem_union_right _
    (Finset.mem_image.mpr ⟨(a, i), Finset.mem_univ _, rfl⟩)⟩
  let t := Function.Embedding.subtype (· ∈ T)
  let G (a : α) (j : γ) := cut t (F (p a) j)
  have hg (a j) : Limited (G a j) d C := (hf _ (hp' a) j).cut t
  have hg' (a j b) : |coeff (G a j) b| ≤ D := by
    rw [show G a j = _ from rfl, coeff_cut]
    exact hd _ (hp' a) j _
  refine ⟨T, y, (fun a ↦ penalty (G a) (δ/2)), ?_, ?_, ?_,
    (fun a ↦ limited_penalty (hg a) _), (fun a ↦ coeff_penalty (hg a) hD (hg' a) _), ?_⟩
  · intro a ha i
    change x (p a) i = x a i
    rw [hp _ ha]
  · exact fun a _ hi _ hj he ↦ hx _ (hp' a) hi hj (congrArg Subtype.val he)
  · intro i hi k
    refine le_trans (le_of_eq ((Mass.onSet hl).congr ?_)) (hc i hi k.val)
    intro a ha
    have hh := hp a ((Mass.onSet_pos _ _).mp ha)
    exact congrArg bit (propext (by simp [y, hh, Subtype.ext_iff]))
  intro a ha z
  refine le_trans (bit_imp ?_) (payment hδ' _)
  intro hbad hgood
  apply hbad
  intro j
  have hh := hU T Finset.subset_union_left (a, j) z
  have h₁ := hgood j
  change |value (F (p a) j) z - G a j (fun k ↦ z k)| < δ / 2 at hh
  rw [hp _ ha] at hh
  have h₂ := abs_sub_abs_le_abs_sub (value (F a j) z) (G a j (fun k ↦ z k))
  linarith

end Walsh

end TopologyByExample.Forcing.CaptureSmall
