/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Meeting requests in a pairwise compatible family under CH

A request may cease to be relevant when the family grows. It suffices to meet each
request that remains relevant at the end. We use the construction both for an
eventually different family and to rule out a largest MAD family in the Katětov order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Cardinal Set

namespace TopologyByExample.OpenProblems.Resolved.CountableDiagonal

/-- If each relevant request can be met over a countable family, meet every request
still relevant to the resulting family. The initial family is included throughout. -/
public theorem build {T X : Type} [Nonempty T] (ch : (𝔠 : Cardinal.{0}) = ℵ₁)
    (ht : #T ≤ 𝔠) {S : Set X} (hs : S.Countable)
    (r : X → X → Prop) (symm : ∀ x y, r x y → r y x)
    (hr : ∀ x ∈ S, ∀ y ∈ S, r x y)
    (p : T → Set X → Prop) (q : T → X → Prop)
    (anti : ∀ t A B, A ⊆ B → p t B → p t A)
    (extend : ∀ t A, S ⊆ A → A.Countable → p t A →
      ∃ x, q t x ∧ r x x ∧ ∀ y ∈ A, r x y) :
    ∃ F : Set X, S ⊆ F ∧ (∀ x ∈ F, ∀ y ∈ F, r x y) ∧
      ∀ t, p t F → ∃ x ∈ F, q t x := by
  classical
  obtain ⟨a⟩ : Nonempty (T ↪ OmegaOne) :=
    ht.trans (ch.trans OrdinalCardinalities.omegaOne.symm).le
  let e : OmegaOne → T := Function.invFun a
  have he : Function.Surjective e := Function.invFun_surjective a.injective
  let stage (t : T) (A : Set X) : Set X :=
    if h : S ⊆ A ∧ A.Countable ∧ p t A then
      {(extend t A h.1 h.2.1 h.2.2).choose} else ∅
  let step (i : OmegaOne) (g : ∀ j, j < i → Set X) :=
    stage (e i) (S ∪ ⋃ j, ⋃ h : j < i, g j h)
  let f : OmegaOne → Set X := WellFounded.fix wellFounded_lt step
  let A (i : OmegaOne) := S ∪ ⋃ j < i, f j
  have eq (i) : f i = stage (e i) (A i) :=
    WellFounded.fix_eq wellFounded_lt step i
  have ct (i) : (f i).Countable := by
    rw [eq]
    unfold stage
    split <;> simp
  have ca (i) : (A i).Countable :=
    hs.union (((OmegaOne.countable_Iic i).mono Iio_subset_Iic_self).biUnion fun j _ ↦ ct j)
  have compat (i) (x) (hx : x ∈ f i) :
      (∀ y ∈ f i, r x y) ∧ ∀ y ∈ A i, r x y := by
    rw [eq] at hx ⊢
    unfold stage at hx ⊢
    split at hx
    case isFalse => contradiction
    rename_i h
    rw [dite_eq_left h]
    obtain rfl := mem_singleton_iff.mp hx
    have ha := (extend (e i) (A i) h.1 h.2.1 h.2.2).choose_spec
    exact ⟨fun y hy ↦ (mem_singleton_iff.mp hy).symm ▸ ha.2.1, ha.2.2⟩
  let F := S ∪ ⋃ i, f i
  refine ⟨F, subset_union_left, ?_, ?_⟩
  · rintro x (hx | hx) y (hy | hy)
    · exact hr x hx y hy
    · obtain ⟨j, hj⟩ := mem_iUnion.mp hy
      exact symm y x ((compat j y hj).2 x (Or.inl hx))
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact (compat i x hi).2 y (Or.inl hy)
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      obtain ⟨j, hj⟩ := mem_iUnion.mp hy
      rcases lt_trichotomy i j with hij | rfl | hji
      · exact symm y x ((compat j y hj).2 x (Or.inr (mem_iUnion₂.mpr ⟨i, hij, hi⟩)))
      · exact (compat i x hi).1 y hj
      · exact (compat i x hi).2 y (Or.inr (mem_iUnion₂.mpr ⟨j, hji, hj⟩))
  · intro t ht
    obtain ⟨i, rfl⟩ := he t
    have sub : A i ⊆ F := by
      rintro x (hx | hx)
      · exact Or.inl hx
      obtain ⟨j, _, hj⟩ := mem_iUnion₂.mp hx
      exact Or.inr (mem_iUnion.mpr ⟨j, hj⟩)
    have h : S ⊆ A i ∧ (A i).Countable ∧ p (e i) (A i) :=
      ⟨subset_union_left, ca i, anti _ _ _ sub ht⟩
    refine ⟨_, Or.inr (mem_iUnion.mpr ⟨i, ?_⟩),
      (extend _ _ h.1 h.2.1 h.2.2).choose_spec.1⟩
    rw [eq, show stage (e i) (A i) = _ from dite_eq_left h]
    exact mem_singleton _

end TopologyByExample.OpenProblems.Resolved.CountableDiagonal
