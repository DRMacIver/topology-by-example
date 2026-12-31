/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Lists

/-!
# Orders on a fixed ordinal which preserve labels

The ordinal is an explicit parameter here. When moving to a smaller model we can keep the
same witnesses for each of its lists, since all auxiliary sets of indices are finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {O R B H : ZFSet.{u}}

/-- The approximation test for a relation on the index set. -/
def OrderHits (V : Set ZFSet.{u}) [TransitiveModel V] (O R B H : ZFSet.{u})
    (S : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ J ∈ V, J ⊆ O → (∀ α ∈ O, ∃ i ∈ J, α ∈ i) →
    ∀ f ∈ V, ZFSet.IsFunc J (funsIn V n B) f →
    ∀ p ∈ V, ZFSet.IsFunc J O p →
    ∃ i ∈ J, ∃ r ∈ O, ZFSet.pair r (apply p i) ∈ R ∧ ∃ ξ ∈ O,
      ∀ t ∈ O, ZFSet.pair t r ∈ R →
        ∀ D ∈ finSubsetsIn V O, (∀ d ∈ D, d ∉ ξ) →
          ∃ j ∈ J, j ∈ ξ ∧ S i j ∧ Agree H n D (apply f i) (apply f j) ∧
            ∃ s ∈ O, ZFSet.pair s t ∈ R ∧ ZFSet.pair s (apply p j) ∈ R

/-- The finite coverage test for the order. -/
def OrderCovers (V : Set ZFSet.{u}) [TransitiveModel V] (O R B H : ZFSet.{u}) : Prop :=
  ∀ J ∈ V, J ⊆ O → (∀ α ∈ O, ∃ i ∈ J, α ∈ i) →
    ∀ f ∈ V, ZFSet.IsFunc J B f → (∀ i ∈ J, apply f i ⊆ apply H i) →
    ∀ p ∈ V, ZFSet.IsFunc J O p →
    ∃ i ∈ J, ∃ F ∈ finSubsetsIn V O, F ⊆ J ∩ i ∧ Covers f F (apply f i) ∧
      ∃ r ∈ O, ZFSet.pair r (apply p i) ∈ R ∧ ∀ j ∈ F, ZFSet.pair r (apply p j) ∈ R

/-- All three tests, with the ordinal as a parameter. -/
def Preserves (V : Set ZFSet.{u}) [TransitiveModel V] (O R B H : ZFSet.{u}) : Prop :=
  OrderHits V O R B H (fun i j ↦ j ∈ i) ∧ OrderHits V O R B H (fun i j ↦ i ∈ j) ∧
    OrderCovers V O R B H

theorem OrderHits.down {S : ZFSet.{u} → ZFSet.{u} → Prop} (h : OrderHits W O R B H S)
    (hs : V ⊆ W) (hO : O ∈ V) (hB : B ∈ V) : OrderHits V O R B H S := by
  intro n hn J hJ hsJ hu f hf hff p hp hpf
  rw [tuples_eq hB (hs hB) hn] at hff
  have ht := h n hn J (hs hJ) hsJ hu f (hs hf) hff p (hs hp) hpf
  rwa [finSubsetsIn_eq_of_subset hs hO] at ht

theorem Preserves.down (h : Preserves W O R B H) (hs : V ⊆ W) (hO : O ∈ V)
    (hB : B ∈ V) : Preserves V O R B H := by
  refine ⟨h.1.down hs hO hB, h.2.1.down hs hO hB, ?_⟩
  intro J hJ hsJ hu f hf hff hsub p hp hpf
  have ht := h.2.2 J (hs hJ) hsJ hu f (hs hf) hff hsub p (hs hp) hpf
  rwa [finSubsetsIn_eq_of_subset hs hO] at ht

theorem Preserves.keeps {P : ForcingPoset V} (he : P.P = aleph1In V)
    (h : Preserves V (aleph1In V) P.le B H) : Keeps P B H := by
  unfold Preserves OrderHits OrderCovers at h
  constructor <;>
    simp only [Hits, Hit, Joint, ForcingPoset.Compat, ForcingPoset.Le, he] <;>
    first | exact h.1 | exact h.2.1 | exact h.2.2

end TopologyByExample.Forcing.LabelCovers
