/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceState

/-!
# Taking the union of a chain of representations

Compatible assignments have a well-defined union. Every finite set
of coordinates already occurs at a single stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces

open Set Filter MooreTraces

variable {X I J : Type} {B : I → Set X} [LinearOrder J] (F : J → State B)
  (h : ∀ a b, a < b → (F a).Extends (F b))

include h

theorem agree (a b : J) (i) (ha : i ∈ (F a).dom) (hb : i ∈ (F b).dom) :
    (F a).trace i = (F b).trace i := by
  rcases lt_trichotomy a b with h' | rfl | h'
  · exact (h a b h').2 ha
  · rfl
  exact ((h b a h').2 hb).symm

theorem contains_finite (T : Set I) (ht : T.Finite) (hs : T ⊆ ⋃ a, (F a).dom) :
    T = ∅ ∨ ∃ a, T ⊆ (F a).dom := by
  induction T, ht using Set.Finite.induction_on with
  | empty => exact .inl rfl
  | @insert i T _ _ ih =>
    obtain ⟨a, ha⟩ := mem_iUnion.mp (hs (mem_insert i T))
    right
    rcases ih ((subset_insert _ _).trans hs) with rfl | ⟨b, hb⟩
    · exact ⟨a, insert_subset ha (empty_subset _)⟩
    rcases lt_trichotomy a b with h' | rfl | h'
    · exact ⟨b, insert_subset ((h a b h').1 ha) hb⟩
    · exact ⟨a, insert_subset ha hb⟩
    exact ⟨a, insert_subset ha (hb.trans (h b a h').1)⟩

theorem union_assignment [Nonempty X] :
    ∃ A : I → Set ℕ, Represents B A (⋃ a, (F a).dom) ∧
      ∀ a, EqOn (F a).trace A (F a).dom := by
  have hex (i : I) : ∃ t : Set ℕ, ∀ a, i ∈ (F a).dom → (F a).trace i = t := by
    by_cases he : ∃ b, i ∈ (F b).dom
    · obtain ⟨b, hb⟩ := he
      exact ⟨_, fun a ha ↦ agree F h a b i ha hb⟩
    exact ⟨∅, fun a ha ↦ (he ⟨a, ha⟩).elim⟩
  choose A ha using hex
  have he (a) : EqOn (F a).trace A (F a).dom := fun i hi ↦ ha i a hi
  have good (T : Set I) (hs : T ⊆ ⋃ a, (F a).dom) (ht : T.Finite) :
      Represents B A T := by
    rcases contains_finite F h T ht hs with rfl | ⟨a, ha⟩
    · exact Represents.empty
    exact ((F a).valid.congr (he a)).mono ha
  exact ⟨A, ⟨fun T hs ht ↦ (good T hs ht).models T Subset.rfl ht,
    fun T hs ht ↦ (good T hs ht).repeats T Subset.rfl ht⟩, he⟩

theorem common_state [Nonempty X] [Countable J] :
    ∃ s : State B, ∀ a, (F a).Extends s := by
  obtain ⟨A, hv, he⟩ := union_assignment F h
  exact ⟨⟨_, A, countable_iUnion fun a ↦ (F a).small, hv⟩,
    fun a ↦ ⟨subset_iUnion (fun b ↦ (F b).dom) a, he a⟩⟩

end TopologyByExample.CompactTraces
