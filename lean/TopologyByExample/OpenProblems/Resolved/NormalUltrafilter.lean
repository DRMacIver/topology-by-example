/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.BelowMeasurable
public import Mathlib.Order.WellFounded
import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.SetTheory.Cardinal.Order

/-!
# Normal ultrafilters

If a set carries a nonprincipal countably complete ultrafilter, then some well-ordered set `I`
carries a countably complete ultrafilter that has no bounded members and for which every regressive
function is constant on a member. This is the classical theorem of D. Scott on measurable cardinals.
The ultrafilter is the image under a minimal function that is not constant on a member.

For such an ultrafilter we show the closure under diagonal intersections indexed by finite sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.NormalUltrafilter

/-- A countably complete ultrafilter without bounded members on a linear order for which regressive
functions are constant on a member. -/
structure IsNormal {I : Type} [LinearOrder I] (U : Ultrafilter I) : Prop where
  /-- it is countably complete -/
  countable : CountableInterFilter (U : Filter I)
  /-- bounded sets are not members -/
  unbounded : ∀ c, ∀ᶠ m in (U : Filter I), c < m
  /-- regressive functions are constant on a member -/
  regressive : ∀ g : I → I, (∀ᶠ m in (U : Filter I), g m < m) →
    ∃ c, ∀ᶠ m in (U : Filter I), g m = c

/-- A nonprincipal countably complete ultrafilter gives a normal one. -/
theorem exists_isNormal {A : Type} (hA : ¬ BelowMeasurable A) :
    ∃ (I : Type) (_ : LinearOrder I) (_ : WellFoundedLT I) (U : Ultrafilter I), IsNormal U := by
  classical
  obtain ⟨u, hu, hnp⟩ : ∃ u : Ultrafilter A, CountableInterFilter (u : Filter A) ∧
      ¬ ∃ x, {x} ∈ u := by
    by_contra h
    exact hA ⟨fun u hu ↦ by_contra fun h' ↦ h ⟨u, hu, h'⟩⟩
  obtain ⟨_, hwf⟩ := exists_wellFoundedLT A
  -- a minimal function that is not constant on a member
  let r : (A → A) → (A → A) → Prop := fun f g ↦ ∀ᶠ a in u, f a < g a
  have hr : WellFounded r := by
    rw [wellFounded_iff_isEmpty_descending_chain]
    refine ⟨fun ⟨f, hf⟩ ↦ ?_⟩
    have h1 : ∀ᶠ a in u, ∀ n, f (n + 1) a < f n a := eventually_countable_forall.2 hf
    obtain ⟨a, ha⟩ := h1.exists
    exact (wellFounded_iff_isEmpty_descending_chain.1 hwf).false ⟨fun n ↦ f n a, ha⟩
  obtain ⟨f, hf, hmin⟩ := hr.has_min {f | ¬ ∃ c, ∀ᶠ a in u, f a = c} ⟨id, hnp⟩
  have hreg (g : A → A) (hg : ∀ᶠ a in u, g (f a) < f a) : ∃ c, ∀ᶠ a in u, g (f a) = c := by
    by_contra h
    exact hmin (g ∘ f) h hg
  -- restrict to the initial segment of points that are not above a bounded member
  let I : Type := {m : A // ∀ c, (∀ᶠ a in u, f a < c) → m < c}
  have hI : ∀ᶠ a in u, ∀ c, (∀ᶠ a in u, f a < c) → f a < c := by
    by_cases h : ∃ c, ∀ᶠ a in u, f a < c
    · obtain ⟨c, hc, hcm⟩ := hwf.has_min {c | ∀ᶠ a in u, f a < c} h
      filter_upwards [hc] with a ha d hd
      exact ha.trans_le (not_lt.1 (hcm d hd))
    · exact .of_forall fun a c hc ↦ (h ⟨c, hc⟩).elim
  obtain ⟨a₀, ha₀⟩ := hI.exists
  let F (a : A) : I := if h : ∀ c, (∀ᶠ a in u, f a < c) → f a < c then ⟨f a, h⟩ else ⟨f a₀, ha₀⟩
  have hF : ∀ᶠ a in u, (F a).val = f a := by
    filter_upwards [hI] with a ha
    change (if h : ∀ c, (∀ᶠ a in u, f a < c) → f a < c then (⟨f a, h⟩ : I)
      else ⟨f a₀, ha₀⟩).val = f a
    rw [dite_eq_left ha]
  refine ⟨I, inferInstance, inferInstance, u.map F, ?_, fun c ↦ ?_, fun g hg ↦ ?_⟩
  · exact inferInstanceAs (CountableInterFilter (map F (u : Filter A)))
  · change ∀ᶠ a in u, c < F a
    have h1 : ∀ᶠ a in u, ¬ f a < c.val :=
      Ultrafilter.eventually_not.2 fun h ↦ (c.property _ h).false
    have h2 : ∀ᶠ a in u, ¬ f a = c.val := Ultrafilter.eventually_not.2 fun h ↦ hf ⟨_, h⟩
    filter_upwards [h1, h2, hF] with a h3 h4 h5
    exact Subtype.coe_lt_coe.1 (h5 ▸ (not_lt.1 h3).lt_of_ne' h4)
  · replace hg : ∀ᶠ a in u, g (F a) < F a := hg
    let g' (m : A) : A :=
      if h : ∀ c, (∀ᶠ a in u, f a < c) → m < c then (g ⟨m, h⟩).val else m
    have h1 : ∀ᶠ a in u, g' (f a) = (g (F a)).val := by
      filter_upwards [hI, hF] with a ha h2
      have h3 : F a = ⟨f a, ha⟩ := Subtype.ext h2
      rw [h3]
      exact dite_eq_left ha
    obtain ⟨c, hc⟩ := hreg g' (by
      filter_upwards [h1, hF, hg] with a h2 h3 h4
      rw [h2, ← h3]
      exact h4)
    obtain ⟨b, hb, hb'⟩ := (hc.and h1).exists
    refine ⟨g (F b), ?_⟩
    change ∀ᶠ a in u, g (F a) = g (F b)
    filter_upwards [hc, h1] with a h2 h3
    exact Subtype.ext (h3.symm.trans (h2.trans (hb.symm.trans hb')))

namespace IsNormal

variable {I : Type} [LinearOrder I] {U : Ultrafilter I}

/-- A function with values finite subsets of the initial segments is constant on a member. -/
theorem finset_const (hU : IsNormal U) (n : ℕ) : ∀ T : I → Finset I,
    (∀ᶠ m in U, (T m).card = n ∧ ∀ x ∈ T m, x < m) → ∃ F, ∀ᶠ m in U, T m = F := by
  classical
  induction n with
  | zero => exact fun T hT ↦ ⟨∅, hT.mono fun m hm ↦ Finset.card_eq_zero.1 hm.1⟩
  | succ n ih =>
    intro T hT
    let g (m : I) : I := if h : (T m).Nonempty then (T m).max' h else m
    have hg : ∀ᶠ m in U, g m ∈ T m := hT.mono fun m hm ↦ by
      have h : (T m).Nonempty := Finset.card_pos.1 (by rw [hm.1]; exact n.succ_pos)
      change (if h : (T m).Nonempty then (T m).max' h else m) ∈ T m
      rw [dite_eq_left h]
      exact (T m).max'_mem h
    obtain ⟨c, hc⟩ := hU.regressive g (by
      filter_upwards [hg, hT] with m h1 h2
      exact h2.2 _ h1)
    obtain ⟨F, hF⟩ := ih (fun m ↦ (T m).erase c) (by
      filter_upwards [hg, hT, hc] with m h1 h2 h3
      exact ⟨by rw [Finset.card_erase_of_mem (h3 ▸ h1), h2.1, Nat.add_sub_cancel],
        fun x hx ↦ h2.2 x (Finset.mem_of_mem_erase hx)⟩)
    refine ⟨insert c F, ?_⟩
    filter_upwards [hg, hc, hF] with m h1 h2 h3
    rw [← h3, Finset.insert_erase (h2 ▸ h1)]

/-- Diagonal intersections indexed by finite sets. -/
theorem diagonal (hU : IsNormal U) {A : Finset I → Set I} (hA : ∀ F, A F ∈ U) :
    ∀ᶠ m in U, ∀ F : Finset I, (∀ x ∈ F, x < m) → m ∈ A F := by
  classical
  by_contra h
  have h1 := Ultrafilter.eventually_not.2 h
  have := hU.countable
  let T (m : I) : Finset I :=
    if h : ∃ F : Finset I, (∀ x ∈ F, x < m) ∧ m ∉ A F then h.choose else ∅
  have hT : ∀ᶠ m in U, (∀ x ∈ T m, x < m) ∧ m ∉ A (T m) := h1.mono fun m hm ↦ by
    have h2 : ∃ F : Finset I, (∀ x ∈ F, x < m) ∧ m ∉ A F := by
      push Not at hm
      exact hm
    have h3 : T m = h2.choose := dite_eq_left h2
    rw [h3]
    exact h2.choose_spec
  obtain ⟨n, hn⟩ : ∃ n, ∀ᶠ m in U, (T m).card = n := by
    by_contra h2
    have h3 : ∀ᶠ m in U, ∀ n, ¬ (T m).card = n :=
      eventually_countable_forall.2 fun n ↦ Ultrafilter.eventually_not.2 fun h ↦ h2 ⟨n, h⟩
    obtain ⟨m, hm⟩ := h3.exists
    exact hm _ rfl
  obtain ⟨F, hF⟩ := hU.finset_const n T (hn.and (hT.mono fun _ h ↦ h.1))
  have hAF : ∀ᶠ m in U, m ∈ A F := hA F
  obtain ⟨m, ⟨h2, h3⟩, h4⟩ := ((hT.and hF).and hAF).exists
  exact h2.2 (h3 ▸ h4)

end IsNormal

end TopologyByExample.OpenProblems.Resolved.NormalUltrafilter
