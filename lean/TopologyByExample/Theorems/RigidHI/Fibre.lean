/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidHI.Condensation
public import TopologyByExample.Theorems.MapFibres

/-!
# Fibres of the condensation projection

Only at a marked point is a coordinate free. There the
coordinate identifies the fibre with the inserted continuum.
This proves monotonicity, hence connectedness of the total
space over a connected base.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

open scoped unitInterval
open Filter

namespace Condensation

variable {ι B C : Type*} [MetricSpace B] [TopologicalSpace C] (D : Condensation ι B C)

theorem one_point {x y : D.Space} (h : D.p x = D.p y) (ha : D.p x ∉ range D.a) :
    x = y := by
  refine D.ext h (fun i ↦ ?_)
  have hi : D.p x ≠ D.a i := fun e ↦ ha ⟨i, e.symm⟩
  rw [D.fixed hi, D.fixed (h.symm.trans_ne hi), h]

/-- Inclusion of a marked copy. -/
def mark (i : ι) : C → D.Space := D.point (D.a i)

@[simp] theorem p_mark (i : ι) (c : C) : D.p (D.mark i c) = D.a i := rfl

@[simp] theorem q_mark (i : ι) (c : C) : D.q i (D.mark i c) = D.e c := by
  classical
  change (if D.a i = D.a i then D.e c else _) = D.e c
  exact ite_eq_left rfl

theorem mark_continuous (i : ι) : Continuous (D.mark i) := by
  classical
  refine Continuous.subtype_mk (continuous_const.prodMk (continuous_pi fun j ↦ ?_)) _
  by_cases h : D.a i = D.a j
  · simp only [ite_eq_left h]
    exact D.embedding.continuous
  · simp only [ite_eq_right h]
    exact continuous_const

theorem mark_inj (i : ι) : Injective (D.mark i) := by
  intro x y e
  exact D.embedding.injective (by rw [← D.q_mark i x, e, D.q_mark])

theorem mark_embedding [CompactSpace C] (i : ι) : IsClosedEmbedding (D.mark i) :=
  (D.mark_continuous i).isClosedEmbedding (D.mark_inj i)

theorem fibre_ext {i : ι} {x y : D.Space} (hx : D.p x = D.a i) (hy : D.p y = D.a i)
    (e : D.q i x = D.q i y) : x = y := by
  refine D.ext (hx.trans hy.symm) (fun j ↦ ?_)
  by_cases h : i = j
  · exact h ▸ e
  have hij := D.inj.ne h
  rw [D.fixed (hx.trans_ne hij), D.fixed (hy.trans_ne hij), hx, hy]

theorem fibre_mark (i : ι) : D.p ⁻¹' {D.a i} = range (D.mark i) := by
  ext x
  constructor
  · intro hx
    obtain ⟨c, hc⟩ := D.in_range (i := i) hx
    exact ⟨c, D.fibre_ext (D.p_mark _ _) hx ((D.q_mark _ _).trans hc)⟩
  · rintro ⟨c, rfl⟩
    exact rfl

theorem connected_fibre [ConnectedSpace C] (b : B) : IsConnected (D.p ⁻¹' {b}) := by
  by_cases h : b ∈ range D.a
  · obtain ⟨i, rfl⟩ := h
    rw [D.fibre_mark]
    exact isConnected_range (D.mark_continuous i)
  obtain ⟨x, rfl⟩ := D.surjective b
  have e : D.p ⁻¹' {D.p x} = {x} := by
    ext y
    exact ⟨fun hy ↦ (D.one_point (Eq.symm hy) h).symm, fun hy ↦ congrArg D.p hy⟩
  rw [e]
  exact isConnected_singleton

variable [CompactSpace B] [CompactSpace C] [ConnectedSpace C]

theorem preconnected_preimage {S : Set B} (hs : IsPreconnected S) :
    IsPreconnected (D.p ⁻¹' S) :=
  MapFibres.isPreconnected_preimage_of_isClosedMap D.p.continuous.isClosedMap D.connected_fibre hs

instance [ConnectedSpace B] : ConnectedSpace D.Space := by
  have he := D.preconnected_preimage isPreconnected_univ
  rw [preimage_univ] at he
  have : PreconnectedSpace D.Space := ⟨he⟩
  exact ⟨⟨D.point (Classical.arbitrary _) (Classical.arbitrary _)⟩⟩

end Condensation

end TopologyByExample.RigidHI
