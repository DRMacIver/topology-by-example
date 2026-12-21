/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WindowCone.Order

/-!
# The label order has no uncountable monotone sequence

A set of labels with the same initial part is convex. For each countable
ordinal, the initial parts along a monotone sequence must therefore
eventually be constant. The finite-to-one property rules this out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.WindowCone

open OmegaOne

/-- A label whose code has already terminated is determined by its restriction. -/
theorem initial_unique {a b : Label} {μ : OmegaOne} (ha : index a < μ)
    (he : initial μ a = initial μ b) : a = b := by
  apply index.injective
  rcases lt_trichotomy (index a) (index b) with h | h | h
  · have e : code (index a) (index a) = code (index b) (index a) := congrFun he ⟨_, ha⟩
    simp [code, h] at e
  · exact h
  · have e : code (index a) (index b) = code (index b) (index b) := congrFun he ⟨_, h.trans ha⟩
    simp [code, h] at e

private theorem transfer {a b c : Label} {μ : OmegaOne} (hab : a < b)
    (h : initial μ a ≠ initial μ b) (hc : initial μ a = initial μ c) : c < b := by
  obtain ⟨i, hi, he⟩ : ∃ i, (∀ j < i, code (index a) j = code (index b) j) ∧
      code (index a) i < code (index b) i := hab
  have hil : i < μ := by
    by_contra! hl
    exact h (funext fun j ↦ hi _ (lt_of_lt_of_le j.property hl))
  have eq (j : OmegaOne) (hj : j < μ) : code (index a) j = code (index c) j :=
    congrFun hc ⟨j, hj⟩
  exact ⟨i, fun j hj ↦ (eq j (hj.trans hil)).symm.trans (hi j hj),
    (eq i hil).symm.trans_lt he⟩

/-- Each fibre of the restriction map is convex. -/
theorem initial_convex {a b c : Label} {μ : OmegaOne} (hab : a ≤ b) (hbc : b ≤ c)
    (e : initial μ a = initial μ c) : initial μ a = initial μ b := by
  rcases hab.eq_or_lt with rfl | h
  · rfl
  · exact by_contra fun hn ↦ hbc.not_gt (transfer h hn e)

private theorem repeated {A : Type} (g : OmegaOne → A) (hg : (range g).Countable) :
    ∃ i, ∀ a, ∃ j > a, g j = g i := by
  by_contra! h
  have : Countable (range g) := hg.to_subtype
  choose b hb using fun z : range g ↦ h z.property.choose
  obtain ⟨m, hm⟩ := bddAbove_of_countable (countable_range b)
  obtain ⟨j,hj⟩ := exists_gt m
  let z : range g := ⟨g j, mem_range_self j⟩
  exact hb z j (lt_of_le_of_lt (hm (mem_range_self z)) hj) z.property.choose_spec.symm

/-- Some label occurs unboundedly often along any monotone family of labels. -/
theorem long_constant (f : OmegaOne → Label) (h : Monotone f ∨ Antitone f) :
    ∃ a, ∀ b, ∃ j > b, f j = a := by
  by_contra! no
  have stable (i : OmegaOne) :
      ∃ n : ℕ, ∃ t, ∀ j ≥ t, i < index (f j) ∧ coherentSeq (index (f j)) i = n := by
    obtain ⟨μ, hi⟩ := exists_gt i
    obtain ⟨a,ha⟩ := repeated (initial μ ∘ f)
      ((initial_countable μ).mono (range_comp_subset_range f _))
    have eq (j) (hj : a ≤ j) : initial μ (f a) = initial μ (f j) := by
      obtain ⟨k,hk,he⟩ := ha j
      rcases h with hm | hm
      · exact initial_convex (hm hj) (hm hk.le) he.symm
      · exact he.symm.trans (initial_convex (hm hk.le) (hm hj) he)
    have bound (j) (hj : a ≤ j) : μ ≤ index (f j) := by
      by_contra! hn
      obtain ⟨u,hu⟩ := no (f j)
      obtain ⟨k,hk,he⟩ := ha u
      exact hu k hk (initial_unique hn ((eq j hj).symm.trans he.symm)).symm
    refine ⟨coherentSeq (index (f a)) i, a, fun j hj ↦ ⟨hi.trans_le (bound j hj), ?_⟩⟩
    have hev : code (index (f j)) i = code (index (f a)) i :=
      congrFun (eq j hj).symm ⟨i, hi⟩
    simpa [code, hi.trans_le (bound j hj), hi.trans_le (bound a le_rfl)] using hev
  choose n t ht using stable
  obtain ⟨m,hm⟩ := repeated n (countable_univ.mono (subset_univ _))
  have inf : {i | n i = n m}.Infinite := by
    intro fin
    obtain ⟨u,hu⟩ := fin.bddAbove
    obtain ⟨i,hi,hni⟩ := hm u
    exact hi.not_ge (hu (show i ∈ _ from hni))
  obtain ⟨S, hs, hc, hS⟩ := inf.exists_subset_countable_infinite
  obtain ⟨u,hu⟩ := bddAbove_of_countable (hc.image t)
  apply hS
  apply (finite_coherentSeq_le (index (f u)) (n m)).subset
  intro i hi
  obtain ⟨hl,he⟩ := ht i u (hu (mem_image_of_mem _ hi))
  exact ⟨hl, (he.trans (hs hi)).le⟩

end TopologyByExample.WindowCone
