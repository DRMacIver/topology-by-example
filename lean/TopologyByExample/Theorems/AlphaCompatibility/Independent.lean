/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompatibility.Classification
public import TopologyByExample.Theorems.AlphaArity.Interpolation

/-!
# Independent failures on the diagonal

Assuming 𝔭 = 𝔠 there are two to the continuum many countable spaces
in the fourth gap such that a product has α₄ exactly when it has
fewer than continuum many factors and no factor occurs twice.
Compact examples give the same answers even with an external partner.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Compatibility

open Arity.Uniform Companion CardinalCharacteristics

variable {U J : Type}

private def demand (S : Set U) (d : Reply → U → Reply) (u : U) : Rule :=
  fun b t ↦ u ∈ S → d t u = b

private theorem total (S : Set U) {d : Reply → U → Reply} (hd : Interpolates d) (u : U) :
    Total (demand S d u) := by
  intro b
  obtain ⟨t, ht⟩ := hd {u} (mk_le_aleph0.trans_lt aleph0_lt_continuum) (fun _ ↦ b)
  exact ⟨t, fun _ ↦ ht u rfl⟩

private theorem compatible (S : Set U) {d : Reply → U → Reply} (hd : Interpolates d)
    (f : J → U) (hj : #J < 𝔠) :
    Compatible (demand S d ∘ f) ↔ InjOn f (f ⁻¹' S) := by
  classical
  constructor
  · intro h i hi j hj he
    by_contra hn
    let b (k : J) : Reply := if k = i then ∅ else univ
    obtain ⟨t, ht⟩ := h b
    have hh (k) (hk : f k ∈ S) : d t (f k) = b k := ht k hk
    have hb : b i = b j := (hh i hi).symm.trans ((congrArg (d t) he).trans (hh j hj))
    exact empty_ne_univ (by simpa only [b, ↓reduceIte, ite_eq_right (Ne.symm hn)] using hb)
  intro hf b
  let g (u) := if hu : u ∈ range f then b hu.choose else ∅
  obtain ⟨t, ht⟩ := hd (range f) (mk_range_le.trans_lt hj) g
  refine ⟨t, fun j hj ↦ (ht (f j) (mem_range_self j)).trans ?_⟩
  have hm : f j ∈ range f := mem_range_self j
  unfold g
  rw [dite_eq_left hm]
  exact congrArg b (hf (show f hm.choose ∈ S from hm.choose_spec.symm ▸ hj) hj hm.choose_spec)

/-- Choose exactly the labels on which repetition is forbidden. -/
theorem repetitions (h : pseudoIntersectionNumber = 𝔠) (hu : #U ≤ 2 ^ 𝔠) (S : Set U) :
    ∃ (Y : U → Type) (_ : ∀ u, TopologicalSpace (Y u)), (∀ u, Arity.Witness (Y u)) ∧
      ∀ (J : Type) (f : J → U), Arity.Outcome J (∀ j, Y (f j)) (#J < 𝔠 ∧ InjOn f (f ⁻¹' S)) := by
  obtain ⟨d, hd⟩ := interpolation h hu
  obtain ⟨X, t, hw, hp⟩ := realize_rules h
  exact ⟨X ∘ demand S d, fun _ ↦ t _, fun u ↦ hw _ (total S hd u), fun J f ↦
    (hp J (demand S d ∘ f)).congr (and_congr_right (compatible S hd f))⟩

/-- In particular, repetition can be forbidden on every label. -/
theorem independent (h : pseudoIntersectionNumber = 𝔠) (hu : #U ≤ 2 ^ 𝔠) :
    ∃ (Y : U → Type) (_ : ∀ u, TopologicalSpace (Y u)), (∀ u, Arity.Witness (Y u)) ∧
      ∀ (J : Type) (f : J → U), Arity.Outcome J (∀ j, Y (f j)) (#J < 𝔠 ∧ Injective f) := by
  obtain ⟨Y, t, hw, hp⟩ := repetitions h hu univ
  exact ⟨Y, t, hw, fun J f ↦ (hp J f).congr (by rw [preimage_univ, injOn_univ])⟩

/-- Read a pair in such a system. -/
theorem pair_iff {Y : U → Type} [∀ u, TopologicalSpace (Y u)] {S : Set U}
    (hp : ∀ (J : Type) (f : J → U), Space .four (∀ j, Y (f j)) ↔ #J < 𝔠 ∧ InjOn f (f ⁻¹' S))
    (i j : U) : Space .four (Y i × Y j) ↔ (i ∈ S → i ≠ j) := by
  let f (n : Fin 2) := if n.val = 0 then i else j
  have he : InjOn f (f ⁻¹' S) ↔ (i ∈ S → i ≠ j) := by
    constructor
    · rintro hf hi rfl
      exact (show (0 : Fin 2) ≠ 1 by decide) (hf hi hi rfl)
    intro hn a ha b hb hab
    fin_cases a <;> fin_cases b
    · rfl
    · exact (hn ha hab).elim
    · exact (hn hb hab.symm).elim
    rfl
  exact (space_iff (Homeomorph.piFinTwo fun k ↦ Y (f k))).symm.trans
    ((hp (Fin 2) f).trans ((and_iff_right (mk_le_aleph0.trans_lt aleph0_lt_continuum)).trans he))

/-- Independent countable examples and compact representatives for the same labels. -/
theorem paired (h : pseudoIntersectionNumber = 𝔠) (hu : #U ≤ 2 ^ 𝔠) (S : Set U) :
    ∃ (Y K : U → Type) (_ : ∀ u, TopologicalSpace (Y u)) (_ : ∀ u, TopologicalSpace (K u)),
      (∀ u, Arity.Witness (Y u) ∧ CompactWitness (K u) ∧ Represents (Y u) (K u)) ∧
      (∀ (J : Type) (f : J → U), Space .four (∀ j, K (f j)) ↔ #J < 𝔠 ∧ InjOn f (f ⁻¹' S)) ∧
      (∀ i j, Space .four (K i × Y j) ↔ (i ∈ S → i ≠ j)) := by
  obtain ⟨Y, t, hy, hp⟩ := repetitions h hu S
  obtain ⟨K, s, hk, hr⟩ := compactify hy (fun J f ↦ (hp J f).four)
  have ht := pair_iff (Y := K) (S := S) fun J f ↦ (hr J f).2.1
  exact ⟨Y, K, t, s, fun i ↦ ⟨hy i, hk i⟩, fun J f ↦ (hr J f).2.1, fun i j ↦
    ((hk j).2.prod_iff (k := .four) nofun).symm.trans (ht i j)⟩

end TopologyByExample.Alpha.Compatibility
