/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Theorems.Consolidated.GeneralLayer013

/-!
# The countable-colour pair bound

Close off under realizing prescribed countable lists of colours. A point
outside this set can be imitated for ω₁ steps, which forces a large
monochromatic set. The colouring need not be symmetric.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Order
open Cardinal hiding univ

namespace TopologyByExample.CardinalFunctions

universe u

variable {X : Type u}

/-- Close a set under representatives of countable prescribed colour patterns.
The pattern of an outside point on any countable subset is realised inside. -/
theorem match_colours (c : X → X → ℕ) (hx : 𝔠 < #X) :
    ∃ H : Set X, ∃ b ∉ H, ∀ A ⊆ H, A.Countable →
      ∃ y ∈ H, ∀ x ∈ A, x ≠ y ∧ c x y = c x b := by
  classical
  obtain ⟨x₀⟩ := mk_ne_zero_iff.mp (aleph0_pos.trans (aleph0_lt_continuum.trans hx)).ne'
  let P (s : ℕ → X) (k : ℕ → ℕ) (y : X) := ∀ n, s n ≠ y ∧ c (s n) y = k n
  let f (s : ℕ → X) (k : ℕ → ℕ) := if h : ∃ y, P s k y then h.choose else x₀
  have hF (s) : #(range (f s)) ≤ 𝔠 := by
    simpa using mk_range_le_lift (f := f s)
  obtain ⟨H, hm, hs, hc⟩ := CountableSpread.exists_closed_under aleph0_le_continuum
    continuum_power_aleph0 (fun s ↦ range (f s)) hF x₀
  obtain ⟨b, hb⟩ := Set.nonempty_compl.mpr (show H ≠ univ by
    intro h
    exact hx.not_ge (by simpa [h] using hs))
  refine ⟨H, b, hb, fun A ha ht ↦ ?_⟩
  obtain ⟨s, he⟩ := (ht.insert x₀).exists_eq_range (insert_nonempty _ _)
  have hr : range s ⊆ H := he ▸ insert_subset hm ha
  let k (n) := c (s n) b
  have hp : ∃ y, P s k y :=
    ⟨b, fun n ↦ ⟨fun e ↦ hb (e ▸ hr (mem_range_self n)), rfl⟩⟩
  have h : P s k (f s k) := by
    rw [show f s k = hp.choose from dite_eq_left hp]
    exact hp.choose_spec
  refine ⟨f s k, hc s (fun n ↦ hr (mem_range_self n)) (mem_range_self k), fun x hx ↦ ?_⟩
  obtain ⟨n, rfl⟩ := he.subset (mem_insert_of_mem x₀ hx)
  exact h n

/-- The Erdős–Rado countable-colour bound for pairs. For an ordered
colouring, at least one orientation of each pair has the given colour. -/
theorem uncountable_pair_colour (c : X → X → ℕ) (hx : 𝔠 < #X) :
    ∃ A : Set X, ¬ A.Countable ∧ ∃ n, ∀ x ∈ A, ∀ y ∈ A, x ≠ y → c x y = n ∨ c y x = n := by
  obtain ⟨H, b, -, hh⟩ := match_colours c hx
  let I := SuccessorStages.Stage.{u} ℵ₀
  have step (i : I) (g : ∀ j : I, j < i → H) :
      ∃ y : H, ∀ j (h : j < i), g j h ≠ y ∧ c (g j h) y = c (g j h) b := by
    let a (j : Iio i) := (g j j.property).val
    have : Countable (Iio i) := mk_le_aleph0_iff.mp (SuccessorStages.cardinal_Iio_le i)
    obtain ⟨y, hy, hc⟩ := hh (range a) (range_subset_iff.mpr fun j ↦ (g j j.property).property)
      (countable_range _)
    refine ⟨⟨y, hy⟩, fun j h ↦ ?_⟩
    obtain ⟨hne, he⟩ := hc _ (mem_range_self (⟨j, h⟩ : Iio i))
    exact ⟨fun e ↦ hne (congrArg Subtype.val e), he⟩
  choose F hF using step
  let f := wellFounded_lt.fix (C := fun _ : I ↦ H) F
  have hf (i j : I) (h : i < j) : f i ≠ f j ∧ c (f i) (f j) = c (f i) b := by
    rw [show f j = F j (fun k _ ↦ f k) from WellFounded.fix_eq _ _ _]
    exact hF j (fun k _ ↦ f k) i h
  have hi : Injective f := fun i j he ↦ le_antisymm
    (le_of_not_gt fun h ↦ (hf _ _ h).1 he.symm) (le_of_not_gt fun h ↦ (hf _ _ h).1 he)
  let S (n : ℕ) := {i : I | c (f i) b = n}
  have hs : ∃ n, ¬(S n).Countable := by
    by_contra! hs
    have hI : Countable I := countable_univ_iff.mp ((countable_iUnion hs).mono
      fun i _ ↦ mem_iUnion.mpr ⟨c (f i) b, rfl⟩)
    have hle : #I ≤ ℵ₀ := mk_le_aleph0
    rw [show I = SuccessorStages.Stage.{u} ℵ₀ from rfl, SuccessorStages.cardinal_stage] at hle
    exact (lt_succ (ℵ₀ : Cardinal.{u})).not_ge hle
  obtain ⟨n, hn⟩ := hs
  refine ⟨(Subtype.val ∘ f) '' S n, fun h ↦ hn (countable_of_injective_of_countable_image
    (Subtype.val_injective.comp hi).injOn h), n, ?_⟩
  rintro _ ⟨i, ha, rfl⟩ _ ⟨j, hb, rfl⟩ h
  rcases lt_or_gt_of_ne (show i ≠ j from fun e ↦ h (congrArg _ e)) with e | e
  · exact .inl ((hf _ _ e).2.trans ha)
  exact .inr ((hf _ _ e).2.trans hb)

end TopologyByExample.CardinalFunctions
