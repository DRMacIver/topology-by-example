/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Project
import Mathlib.Algebra.BigOperators.Group.Finset.Preimage

/-!
# The dominant atom in a substitution fibre

A monomial with nonzero output coefficient competes with only finitely
many monomials of at least its weight. Keep it when its degree is correct
and no competitor currently has the same image. This prescription is
injective, and eventually keeps each nonzero coefficient.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

open Filter
variable {α ι κ : Type*} {D : Filter α} {σ : α → Finset κ → Finset ι}
  {G : Series κ} {d : ℕ} {C : ℝ} {f : Finset κ → Finset ι} {m : Finset κ}

/-- Monomials which have the correct size and are uniquely heaviest among
those mapping to their image. -/
def Active (f : Finset κ → Finset ι) (G : Series κ) : Set (Finset κ) :=
  {m | G m ≠ 0 ∧ (f m).card = m.card ∧ ∀ n, |G m| ≤ |G n| → f m = f n → m = n}

theorem active_inj (f : Finset κ → Finset ι) (G : Series κ) : Set.InjOn f (Active f G) := by
  intro a ha b hb he
  rcases le_total |G a| |G b| with h | h
  · exact ha.2.2 b h he
  · exact (hb.2.2 a h he.symm).symm

theorem Weight.eventually_active (h : Weight G d C) (hs : Separates D σ) (hm : G m ≠ 0) :
    ∀ᶠ a in D, m ∈ Active (σ a) G := by
  have ht : ∀ᶠ a in D, ∀ n, |G m| ≤ |G n| → σ a m = σ a n → m = n := by
    refine (h.large_finite (abs_pos.mpr hm)).eventually_all.mpr fun n _ ↦ ?_
    by_cases he : m = n
    · exact .of_forall fun _ _ ↦ he
    exact (hs.ne _ _ he).mono fun _ hh he' ↦ (hh he').elim
  exact ((hs.card m).and ht).mono fun _ hh ↦ ⟨hm, hh⟩

/-- The surviving monomials embed in the input monomial set. -/
def placement (f : Finset κ → Finset ι) (G : Series κ) : Active f G ↪ Finset ι :=
  ⟨fun m ↦ f m, fun a b he ↦ Subtype.ext (active_inj f G a.property b.property he)⟩

/-- The part of the series obtained by transporting the dominant atoms. -/
def atomic (f : Finset κ → Finset ι) (G : Series κ) : Series ι :=
  Function.extend (placement f G) (fun m ↦ G m) (fun _ ↦ 0)

theorem atomic_place (f : Finset κ → Finset ι) (G : Series κ) (m : Active f G) :
    atomic f G (placement f G m) = G m :=
  (placement f G).injective.extend_apply _ _ m

theorem atomic_apply (h : m ∈ Active f G) : atomic f G (f m) = G m :=
  atomic_place _ _ ⟨m, h⟩

theorem atomic_zero {n : Finset ι} (h : n ∉ Set.range (placement f G)) :
    atomic f G n = 0 := Function.extend_apply' _ _ n h

theorem Weight.atomic (h : Weight G d C) (f : Finset κ → Finset ι) :
    Weight (atomic f G) d C := by
  refine ⟨fun n hn ↦ ?_, fun s ↦ ?_⟩
  · by_cases he : n ∈ Set.range (placement f G)
    · obtain ⟨m, rfl⟩ := he
      rw [atomic_place]
      exact h.degree _ (hn.trans_eq m.property.2.1)
    exact atomic_zero he
  rw [← Finset.sum_preimage _ s (placement f G).injective.injOn _
    (fun n _ he ↦ by rw [atomic_zero he, abs_zero])]
  simp only [atomic_place]
  simpa only [Finset.sum_map] using!
    h.cost ((s.preimage _ (placement f G).injective.injOn).map (Function.Embedding.subtype _))

theorem value_atomic (f : Finset κ → Finset ι) (G : Series κ) (z : ι → Bool) :
    value (atomic f G) z = ∑' m, (Active f G).indicator (fun m ↦ G m * char (f m) z) m := by
  have hh : Function.support (fun n ↦ atomic f G n * char n z) ⊆
      Set.range (placement f G) :=
    fun n hn ↦ by_contra fun he ↦ hn (by simp [atomic_zero he])
  rw [value, ← (placement f G).injective.tsum_eq hh, ← tsum_subtype]
  simp only [atomic_place]
  rfl

end Walsh

end TopologyByExample.Forcing.CaptureSmall
