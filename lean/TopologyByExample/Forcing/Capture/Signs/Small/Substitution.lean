/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Project
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Substitution by representatives

Distinct labels represent distinct germs. Taking images of finite sets
gives the substitution on monomials. A finite tuple of moving signs
therefore evaluates as its corresponding character on output labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

open Filter
variable {α ι κ : Type*} [DecidableEq ι] {D : Filter α}
  {φ : α → κ → ι} {z : ι → Bool} {z' : κ → Bool} {G : Series κ}

/-- Take images of the monomials under the chosen representatives. -/
def terms (φ : α → κ → ι) (a : α) (m : Finset κ) : Finset ι := m.image (φ a)

/-- Distinct labels have eventually distinct representatives. -/
def Apart (D : Filter α) (φ : α → κ → ι) : Prop :=
  ∀ i j, i ≠ j → ∀ᶠ a in D, φ a i ≠ φ a j

omit [DecidableEq ι] in
theorem Apart.inj (h : Apart D φ) (m : Finset κ) : ∀ᶠ a in D, Set.InjOn (φ a) m := by
  have hh : ∀ᶠ a in D, ∀ i ∈ m, ∀ j ∈ m, φ a i = φ a j → i = j := by
    refine m.finite_toSet.eventually_all.mpr fun i _ ↦ m.finite_toSet.eventually_all.mpr
      fun j _ ↦ ?_
    by_cases he : i = j
    · exact .of_forall fun _ _ ↦ he
    exact (h i j he).mono fun _ hh he' ↦ (hh he').elim
  exact hh.mono fun _ ha _ hi _ hj ↦ ha _ hi _ hj

theorem Apart.separates (h : Apart D φ) : Separates D (terms φ) := by
  classical
  refine ⟨fun m ↦ (h.inj m).mono fun _ hi ↦ Finset.card_image_of_injOn hi, fun m n hne ↦ ?_⟩
  filter_upwards [h.inj (m ∪ n)] with a ha he
  exact hne ((Finset.image_eq_image_iff_of_injOn ha Finset.subset_union_left
    Finset.subset_union_right).mp he)

theorem Apart.agrees (h : Apart D φ) (hs : ∀ i, ∀ᶠ a in D, z (φ a i) = z' i) :
    Agrees D (terms φ) G z z' := by
  intro m _
  have hh := m.finite_toSet.eventually_all.mpr (fun i _ ↦ hs i)
  filter_upwards [h.inj m, hh] with a ha he
  rw [terms, char, char, Finset.prod_image ha]
  exact Finset.prod_congr rfl fun i hi ↦ congrArg sign (he i hi)

variable {U : Ultrafilter α}

/-- Completeness for moving single labels suffices for bounded moving monomials. -/
theorem terms_complete [Nonempty ι]
    (h : ∀ x : α → ι, ∃ i, ∀ᶠ a in U, φ a i = x a) (d : ℕ)
    (f : α → Finset ι) (hf : ∀ᶠ a in U, (f a).card ≤ d) :
    ∃ m, ∀ᶠ a in U, terms φ a m = f a := by
  classical
  induction d generalizing f with
  | zero =>
    refine ⟨∅, hf.mono fun a ha ↦ ?_⟩
    have hh := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero ha)
    simp [terms, hh]
  | succ d ih =>
    by_cases he : ∃ᶠ a in U, f a = ∅
    · exact ⟨∅, he.eventually.mono fun _ ha ↦ by simp [terms, ha]⟩
    have hn : ∀ᶠ a in U, (f a).Nonempty :=
      (not_frequently.mp he).mono fun _ ha ↦ Finset.ne_empty_iff_nonempty.mp ha
    let x a := if h : (f a).Nonempty then h.choose else Classical.arbitrary ι
    have hx : ∀ᶠ a in U, x a ∈ f a := by
      filter_upwards [hn] with a ha
      simpa only [x, dite_eq_left ha] using ha.choose_spec
    have he' : ∀ᶠ a in U, ((f a).erase (x a)).card ≤ d := by
      filter_upwards [hf, hx] with a ha hh
      rw [Finset.card_erase_of_mem hh]
      omega
    obtain ⟨m, hm⟩ := ih (fun a ↦ (f a).erase (x a)) he'
    obtain ⟨i, hi⟩ := h x
    refine ⟨insert i m, ?_⟩
    filter_upwards [hx, hm, hi] with a ha he hi
    rw [terms, Finset.image_insert, hi, ← terms, he, Finset.insert_erase ha]

end Walsh

end TopologyByExample.Forcing.CaptureSmall
