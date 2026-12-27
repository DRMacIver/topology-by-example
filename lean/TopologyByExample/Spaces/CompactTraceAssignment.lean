/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceChain
public import TopologyByExample.Spaces.OrdinalPatchRecursion
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Meeting all infinite sets of integers under CH

Use one ordinal stage for each base coordinate and one for each set of
integers. The two requirements can be met simultaneously at each stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces

open Set Filter Function MooreTraces Cardinal

variable {X I : Type} {B : I → Set X}

/-- All infinite sets of integers meet at least one trace infinitely often. -/
def Hits (A : I → Set ℕ) : Prop :=
  ∀ T : Set ℕ, T.Infinite → ∃ i, (T ∩ A i).Infinite

theorem run [Nonempty X] (h : Fresh B) (e : OmegaOne → I) (d : OmegaOne → Set ℕ) :
    ∃ F : OmegaOne → State B, ∀ a, (∀ b < a, (F b).Extends (F a)) ∧
      e a ∈ (F a).dom ∧ (F a).Meets (d a) := by
  let empty : State B := ⟨∅, fun _ ↦ ∅, countable_empty, Represents.empty⟩
  refine OrdinalPatches.Construction.recursion (X := fun _ ↦ State B) (fun _ ↦ empty)
    (fun F a s ↦ (∀ b < a, (F b).Extends s) ∧ e a ∈ s.dom ∧ s.Meets (d a)) ?_ ?_
  · intro F G a s he hs
    refine ⟨fun b hb ↦ ?_, hs.2⟩
    rw [← he _ hb]
    exact hs.1 b hb
  intro F a hf
  have := (OmegaOne.countable_Iio a).to_subtype
  obtain ⟨s, hs⟩ := common_state (fun b : Iio a ↦ F b)
    fun b c hbc ↦ (hf _ c.property).1 _ hbc
  obtain ⟨u, hu, ui, ut⟩ := s.extend h (e a) (d a)
  exact ⟨u, fun b hb ↦ (hs ⟨b, hb⟩).trans hu, ui, ut⟩

theorem assignment (hc : continuum.{0} = ℵ₁) (hs : #I ≤ ℵ₁) (h : Fresh B) :
    ∃ A : I → Set ℕ, Represents B A univ ∧ Hits A := by
  obtain ⟨i₀, ⟨x, _⟩, _⟩ := h ∅ countable_empty
  have : Nonempty X := ⟨x⟩
  obtain ⟨e⟩ : Nonempty (I ↪ OmegaOne) := hs.trans_eq OrdinalCardinalities.omegaOne.symm
  obtain ⟨d⟩ : Nonempty (Set ℕ ↪ OmegaOne) :=
    le_of_eq ((mk_set_nat.trans hc).trans OrdinalCardinalities.omegaOne.symm)
  let r : OmegaOne → I := extend e id fun _ ↦ i₀
  let u : OmegaOne → Set ℕ := extend d id fun _ ↦ ∅
  obtain ⟨F, hf⟩ := run h r u
  obtain ⟨A, ha, he⟩ := union_assignment F fun a b hab ↦ (hf b).1 a hab
  refine ⟨A, ha.mono ?_, fun T ht ↦ ?_⟩
  · intro i _
    have hi := (hf (e i)).2.1
    rw [show r (e i) = i from e.injective.extend_apply id _ _] at hi
    exact mem_iUnion.mpr ⟨_, hi⟩
  have hm := (hf (d T)).2.2
  rw [show u (d T) = T from d.injective.extend_apply id _ _] at hm
  obtain ⟨i, hi, hhit⟩ := hm ht
  exact ⟨i, by rwa [← he _ hi]⟩

end TopologyByExample.CompactTraces
