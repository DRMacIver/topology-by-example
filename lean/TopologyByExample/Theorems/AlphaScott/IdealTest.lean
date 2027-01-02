/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScott.IdealSelection
public import TopologyByExample.Theorems.AlphaScott.IdealBounds
public import TopologyByExample.Theorems.AlphaProfile

/-!
# Realising local α-properties by sober B-spaces

A point with a neighbourhood base indexed by ω₁ has a model with directed
completeness but without coherence or binary joins of all bounded pairs.
Under CH a countable local model reduces every point to this case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.Alpha.ScottLadder

open Point

variable {X : Type*} {V : OmegaOne → Set X}

/-- Every point other than the top ideal has countable character. -/
theorem countable_away {q : Point V} (h : q ≠ apex V) : (𝓝 q).IsCountablyGenerated := by
  cases q with
  | node I => exact countable_node V fun he ↦ h (congrArg node he)
  | leaf y =>
    rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (isOpen_leaf V y)]
    infer_instance

variable [TopologicalSpace X] {x : X}

/-- When the neighbourhood tests can be indexed by ω₁, the five local
properties occur simultaneously in a compact sober B-space.
An explicit pair has upper bounds but no join. -/
theorem local_model (h : (𝓝 x).HasBasis (fun _ : OmegaOne ↦ True) V) :
    T0Space (Point V) ∧ BSpace (Point V) ∧ ScottTopologySpace (Point V) ∧
    HasFocalPoint (Point V) ∧ CompactSpace (Point V) ∧ DSpace (Point V) ∧
    WellFilteredSpace (Point V) ∧ SoberSpace (Point V) ∧ ¬CoherentSpace (Point V) ∧
    (¬∃ p, IsSpecLUB {stage V left, stage V right} p) ∧
    (∀ q ≠ apex V, (𝓝 q).IsCountablyGenerated) ∧
    ∀ k, Space k (Point V) ↔ Selects k x :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance, not_coherent V, no_join V, fun _ ↦ countable_away,
    fun _ ↦ space_iff_selects h⟩

/-- Under CH every topology on ℕ has a neighbourhood basis at each point
indexed by ω₁. -/
theorem basis_ch (h : continuum.{0} = ℵ₁) (u : TopologicalSpace ℕ) (a : ℕ) :
    ∃ V : OmegaOne → Set ℕ, (@nhds ℕ u a).HasBasis (fun _ : OmegaOne ↦ True) V := by
  classical
  have he : #OmegaOne = #(Set ℕ) := by simp [OmegaOne, h]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  let V (i : OmegaOne) := if e i ∈ @nhds ℕ u a then e i else univ
  refine ⟨V, ⟨fun {U} ↦ ⟨fun hu ↦ ?_, ?_⟩⟩⟩
  · refine ⟨e.symm U, trivial, ?_⟩
    simp [V, hu]
  rintro ⟨i, -, hi⟩
  apply Filter.mem_of_superset _ hi
  unfold V
  split
  · assumption
  exact Filter.univ_mem

/-- Under CH the five selection properties at any chosen point can be
realised together in a compact sober Scott B-space with a focal point. -/
theorem local_model_ch (h : continuum.{0} = ℵ₁) (x : X) :
    ∃ V : OmegaOne → Set ℕ, T0Space (Point V) ∧ BSpace (Point V) ∧
      ScottTopologySpace (Point V) ∧ HasFocalPoint (Point V) ∧ CompactSpace (Point V) ∧
      DSpace (Point V) ∧ WellFilteredSpace (Point V) ∧ SoberSpace (Point V) ∧
      ¬CoherentSpace (Point V) ∧ (¬∃ p, IsSpecLUB {stage V left, stage V right} p) ∧
      (∀ q ≠ apex V, (𝓝 q).IsCountablyGenerated) ∧
      ∀ k, Space k (Point V) ↔ Selects k x := by
  obtain ⟨u, a, -, -, ho, hx⟩ := point_model x
  obtain ⟨V, hv⟩ := basis_ch h u a
  obtain ⟨ht, hb, hs, hf, hc, hd, hw, hz, hn, hj, hq, hm⟩ :=
    @local_model ℕ V u a hv
  exact ⟨V, ht, hb, hs, hf, hc, hd, hw, hz, hn, hj, hq,
    fun k ↦ ((hm k).trans (@space_iff_at ℕ u a ho k).symm).trans (hx k)⟩

end TopologyByExample.Alpha.ScottLadder
