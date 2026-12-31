/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Build.Codes
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Unions indexed by finite sets

A family closed under binary unions and containing the empty set admits all
finite unions, even when the finite index set is given externally. We use
this for the algebra of codes and its ideal of null sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Build

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T F f : ZFSet.{u}}

theorem finite_union {ι : Type*} {g : ι → ZFSet.{u}} {I : Set ι}
    {P : ZFSet.{u} → Prop} (h₀ : P ∅) (hu : ∀ A B, P A → P B → P (A ∪ B))
    (hi : I.Finite) (hg : ∀ i ∈ I, P (g i)) :
    ∃ U, P U ∧ ∀ s, s ∈ U ↔ ∃ i ∈ I, s ∈ g i := by
  induction I, hi using Set.Finite.induction_on with
  | empty => exact ⟨∅, h₀, by simp⟩
  | @insert i I _ _ ih =>
    obtain ⟨U, hU, he⟩ := ih fun j hj ↦ hg j (.inr hj)
    refine ⟨g i ∪ U, hu _ _ (hg i (.inl rfl)) hU, fun s ↦ ?_⟩
    rw [ZFSet.mem_union, he, Set.exists_mem_insert]

theorem Null.cover {ι : Type*} {g : ι → ZFSet.{u}} {I : Set ι}
    (hi : I.Finite) (hg : ∀ i ∈ I, Null (g i)) (h : ∀ s ∈ T, ∃ i ∈ I, s ∈ g i) :
    Null T := by
  obtain ⟨U, hu, he⟩ := finite_union null_empty (fun _ _ h h' ↦ h.union h') hi hg
  exact hu.mono fun s hs ↦ (he s).mpr (h s hs)

/-- Union on the designated indices. -/
def join (f F : ZFSet.{u}) :=
  ZFSet.sep (fun s ↦ ∃ i ∈ F, s ∈ apply f i) rndBinSeqs

theorem mem_join {s : ZFSet.{u}} (h : ∀ i ∈ F, Code V (apply f i)) :
    s ∈ join f F ↔ ∃ i ∈ F, s ∈ apply f i := by
  rw [join, ZFSet.mem_sep]
  refine ⟨And.right, fun hx ↦ ⟨?_, hx⟩⟩
  obtain ⟨i, hi, hs⟩ := hx
  exact (h i hi).sub hs

theorem code_join (hf : IsFiniteIn V F) (h : ∀ i ∈ F, Code V (apply f i)) :
    Code V (join f F) := by
  obtain ⟨U, hu, he⟩ := finite_union code_bot (fun _ _ h h' ↦ h.union h') hf.finite h
  exact (show U = join f F from ZFSet.ext fun s ↦ (he s).trans (mem_join h).symm) ▸ hu

end TopologyByExample.Forcing.LabelCovers.Build
