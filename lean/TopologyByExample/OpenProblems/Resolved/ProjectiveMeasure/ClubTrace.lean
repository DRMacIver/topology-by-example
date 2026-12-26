/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProjectiveMeasure.ClubSections
public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# Borel traces in a sparse product

Retain the pair (a, x) from ω₁ × ℝ when a is at least the rank of x.
Every Borel set in a superspace of this product has, on some club, the
trace of one fixed Borel set of reals. A closed subset of that fixed set
lifts to a closed subset of the original Borel set when the embedding
has closed image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample.ClubSections

namespace TopologyByExample.OpenProblems.Resolved.ClubTrace

open QagtPartQ1

/-- The rank of the second coordinate is at most the first coordinate. -/
abbrev Rows (r : ℝ → OmegaOne) := {p : OmegaOne × ℝ // r p.2 ≤ p.1}

variable {r : ℝ → OmegaOne} {X : Type} {v : Rows r → X} {A B : Set X} {T S : Set ℝ}

/-- Membership in A on the rows of some club is specified by T. -/
def Represents (v : Rows r → X) (A : Set X) (T : Set ℝ) : Prop :=
  ∃ C : Set OmegaOne, Club C ∧ ∀ z : Rows r, z.val.1 ∈ C → (v z ∈ A ↔ z.val.2 ∈ T)

/-- Agreement on a club determines the set of reals uniquely, by monotonicity. -/
theorem Represents.mono (ha : Represents v A T) (hb : Represents v B S)
    (hab : A ⊆ B) : T ⊆ S := by
  obtain ⟨C, hc, ht⟩ := ha
  obtain ⟨D, hd, hs⟩ := hb
  intro x hx
  obtain ⟨a, h, hax⟩ := not_bddAbove_iff.mp (club_inter hc hd).2 (r x)
  let z : Rows r := ⟨(a, x), hax.le⟩
  exact (hs z h.2).mp (hab ((ht z h.1).mpr hx))

/-- Complementing a represented set complements its trace. -/
theorem Represents.compl (ha : Represents v A T) : Represents v Aᶜ Tᶜ := by
  obtain ⟨C, hc, h⟩ := ha
  exact ⟨C, hc, fun z hz ↦ not_congr (h z hz)⟩

/-- Representations respect countable unions. -/
theorem represents_iUnion {U : ℕ → Set X} {V : ℕ → Set ℝ}
    (h : ∀ n, Represents v (U n) (V n)) : Represents v (⋃ n, U n) (⋃ n, V n) := by
  choose C hc he using h
  refine ⟨_, club_iInter hc, fun z hz ↦ ?_⟩
  rw [mem_iUnion, mem_iUnion]
  exact exists_congr fun i ↦ he i z (mem_iInter.mp hz i)

/-- Representations respect binary unions. -/
theorem Represents.union (ha : Represents v A T) (hb : Represents v B S) :
    Represents v (A ∪ B) (T ∪ S) := by
  obtain ⟨C, hc, ht⟩ := ha
  obtain ⟨D, hd, hs⟩ := hb
  exact ⟨_, club_inter hc hd, fun z hz ↦ or_congr (ht z hz.1) (hs z hz.2)⟩

/-- An empty countable intersection has traces with empty intersection. -/
theorem trace_inter_empty {U : ℕ → Set X} {V : ℕ → Set ℝ}
    (h : ∀ n, Represents v (U n) (V n)) (hu : ⋂ n, U n = ∅) : ⋂ n, V n = ∅ := by
  choose C hc he using h
  apply eq_empty_of_forall_notMem
  intro x hx
  obtain ⟨a, ha, hx'⟩ := not_bddAbove_iff.mp (club_iInter hc).2 (r x)
  let z : Rows r := ⟨(a, x), hx'.le⟩
  have hm : v z ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦
    (he n z (mem_iInter.mp ha n)).mpr (mem_iInter.mp hx n)
  rw [hu] at hm
  exact hm

/-- A real trace, with an arbitrary default for sets admitting no representation. -/
noncomputable def trace (v : Rows r → X) (A : Set X) : Set ℝ := by
  classical
  exact if h : ∃ T, Represents v A T then h.choose else ∅

/-- The trace agrees with any given representation. -/
theorem Represents.trace_eq (ha : Represents v A T) : trace v A = T := by
  have h : ∃ S, Represents v A S := ⟨T, ha⟩
  rw [trace, dite_eq_left h]
  exact Subset.antisymm (h.choose_spec.mono ha le_rfl) (ha.mono h.choose_spec le_rfl)

/-- The trace of the empty set is empty. -/
theorem trace_empty (v : Rows r → X) : trace v ∅ = ∅ := by
  apply Represents.trace_eq
  exact ⟨univ, ⟨isClosed_univ, not_bddAbove_univ⟩, fun _ _ ↦ Iff.rfl⟩

/-- The trace of the full space is the full line. -/
theorem trace_univ (v : Rows r → X) : trace v univ = univ := by
  apply Represents.trace_eq
  exact ⟨univ, ⟨isClosed_univ, not_bddAbove_univ⟩, fun _ _ ↦ Iff.rfl⟩

variable [TopologicalSpace X]

/-- Every Borel set has a Borel trace along every continuous map from the sparse product. -/
theorem borel (hv : Continuous v) (ha : A ∈ BorelSigmaAlgebra X) :
    Represents v A (trace v A) ∧ MeasurableSet (trace v A) := by
  have h : ∃ T, Represents v A T ∧ MeasurableSet T := by
    apply ha {B | ∃ S, Represents v B S ∧ MeasurableSet S}
    · intro F hf
      obtain ⟨P, hp, he⟩ := isClosed_induced_iff.mp (hf.preimage hv)
      obtain ⟨S, hs, C, hc, hu⟩ := closed_sections hp
      refine ⟨S, ⟨C, hc, fun z hz ↦ ?_⟩, hs.measurableSet⟩
      change z ∈ v ⁻¹' F ↔ z.val.2 ∈ S
      rw [← he]
      exact hu _ hz _
    · rintro B ⟨S, hs, hm⟩
      exact ⟨_, hs.compl, hm.compl⟩
    intro U hu
    choose S hs hm using hu
    exact ⟨_, represents_iUnion hs, MeasurableSet.iUnion hm⟩
  obtain ⟨T, ht, hm⟩ := h
  rw [ht.trace_eq]
  exact ⟨ht, hm⟩

/-- Lift a closed part of the trace to a closed part of the original set. -/
theorem Represents.lift_closed (hv : IsClosedEmbedding v) (ha : Represents v A T)
    (hs : IsClosed S) (hst : S ⊆ T) :
    ∃ F ⊆ A, IsClosed F ∧ trace v F = S := by
  obtain ⟨C, hc, ht⟩ := ha
  let K := (Subtype.val : Rows r → OmegaOne × ℝ) ⁻¹' (C ×ˢ S)
  refine ⟨v '' K, ?_, hv.isClosedMap _ ((hc.1.prod hs).preimage continuous_subtypeVal), ?_⟩
  · rintro _ ⟨z, hz, rfl⟩
    exact (ht z hz.1).mpr (hst hz.2)
  apply Represents.trace_eq
  refine ⟨C, hc, fun z hz ↦ ?_⟩
  rw [hv.injective.mem_set_image]
  exact ⟨fun h ↦ h.2, fun h ↦ ⟨hz, h⟩⟩

end TopologyByExample.OpenProblems.Resolved.ClubTrace
