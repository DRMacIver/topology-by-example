/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidHI.ClosedOscillation
public import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.Metrizable.Uniformity

/-!
# Condensation of singularities over a marked set

Assign a copy of one continuum to each marked point, in its own
Hilbert cube. The other coordinates are prescribed by the distances
to the other marked points. The permitted coordinate conditions
cut out a closed subset of the product.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

open scoped unitInterval
open Filter

/-- Data for replacing a family of points with copies of C. -/
structure Condensation (ι B C : Type*) [TopologicalSpace C] where
  /-- Family of marked points. -/
  a : ι → B
  inj : Injective a
  /-- Realization of the inserted continuum. -/
  e : C → ℕ → I
  embedding : IsEmbedding e
  /-- Radial oscillation toward the continuum. -/
  W : Oscillation (range e)

namespace Condensation

variable {ι B C : Type*} [TopologicalSpace C]

theorem exists_of_marks [CompactSpace C] [MetrizableSpace C] [ConnectedSpace C]
    (a : ι → B) (hi : Injective a) :
    ∃ D : Condensation ι B C, D.a = a := by
  let := metrizableSpaceMetric C
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := C)
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : PathConnectedSpace I := .of_locallyPathConnectedSpace
  let := metrizableSpaceMetric (ℕ → I)
  obtain ⟨w⟩ := Oscillation.exists_of_connected (isConnected_range he.continuous)
    (isCompact_range he.continuous)
  exact ⟨⟨a, hi, e, he, w⟩, rfl⟩

variable [MetricSpace B] (D : Condensation ι B C)

/-- All points satisfying the closed graph conditions. -/
def carrier : Set (B × (ι → ℕ → I)) :=
  {z | ∀ i, D.W.Allowed (dist z.1 (D.a i)) (z.2 i)}

/-- The condensed space. -/
abbrev Space := ↥D.carrier

theorem closed [CompactSpace C] : IsClosed D.carrier := by
  simp only [carrier, ofPred_forall]
  exact isClosed_iInter fun i ↦ D.W.closed (isCompact_range D.embedding.continuous).isClosed
    (continuous_fst.dist continuous_const) ((continuous_apply _).comp continuous_snd)

instance [CompactSpace C] [CompactSpace B] : CompactSpace D.Space :=
  isCompact_iff_compactSpace.mp D.closed.isCompact

/-- Projection to the original base. -/
def p : C(D.Space, B) := ⟨fun x ↦ x.val.1, continuous_subtypeVal.fst⟩

/-- The oscillating coordinate at a marked point. -/
def q (i : ι) : C(D.Space, ℕ → I) :=
  ⟨fun x ↦ x.val.2 i, (continuous_apply _).comp continuous_subtypeVal.snd⟩

theorem ext {x y : D.Space} (h : D.p x = D.p y) (e : ∀ i, D.q i x = D.q i y) :
    x = y := Subtype.ext (Prod.ext h (funext e))

theorem fixed {x : D.Space} {i : ι} (h : D.p x ≠ D.a i) :
    D.q i x = D.W.w (dist (D.p x) (D.a i)) :=
  (D.W.pos (dist_pos.mpr h) _).mp (x.property i)

theorem in_range {x : D.Space} {i : ι} (h : D.p x = D.a i) : D.q i x ∈ range D.e := by
  have he : D.W.Allowed (dist (D.p x) (D.a i)) (D.q i x) := x.property i
  rwa [h, dist_self, Oscillation.zero] at he

open Classical in
/-- The point over b with given value on any free coordinate. -/
def point (b : B) (c : C) : D.Space :=
  ⟨(b, fun i ↦ if b = D.a i then D.e c else D.W.w (dist b (D.a i))), by
    intro i
    dsimp
    split
    · rename_i he
      exact .inl ⟨dist_eq_zero.mpr he, mem_range_self _⟩
    · rename_i he
      exact .inr ⟨dist_pos.mpr he, rfl⟩⟩

@[simp] theorem p_point (b : B) (c : C) : D.p (D.point b c) = b := rfl

theorem surjective [Nonempty C] : Surjective D.p :=
  fun b ↦ ⟨D.point b (Classical.arbitrary _), rfl⟩

end Condensation

end TopologyByExample.RigidHI
