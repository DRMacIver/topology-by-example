/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.SideCharge
public import TopologyByExample.Theorems.FixedPointCancellation.Pair
public import TopologyByExample.Theorems.FixedPointIsotopy
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Finding a pair of opposite fixed point contributions

The contribution of the fixed set is the Lefschetz number. For an
isotopy on a compact connected CW complex with zero Euler
characteristic this sum vanishes. A minimum distance pair with
opposite signs can be joined by an open segment clear of all
fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation

open Lefschetz

variable {n : ℕ} {X E : Type} [MetricSpace X] {e : E → X}

theorem charge_sum (I : Index X) (f : C(X, X)) (he : Injective e) (s : Finset E) :
    (∑ x ∈ s, I.eval {e x} f) = I.eval (e '' (s : Set E)) f := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    rw [Finset.sum_empty, Finset.coe_empty, image_empty]
    exact (I.zero fun _ h ↦ (notMem_empty _ h).elim).symm
  | @insert x s hx ih =>
    have h : Disjoint {e x} (e '' (s : Set E)) :=
      disjoint_singleton_left.mpr fun h ↦ hx (he.mem_set_image.mp h)
    rw [Finset.sum_insert hx, Finset.coe_insert, image_insert_eq, ← singleton_union,
      I.union _ h, ih]

variable {e : D n → X} {S : Set (D n)} {J : Isotopy X}

theorem FiniteAffine.charge_sum (I : Index X) (hf : FiniteAffine (J.map 1) e S)
    (hχ : EulerCharacteristicZeroSpace X) :
    ∑ x ∈ hf.finite.toFinset, I.eval {e x} ⟨J.map 1, (J.map 1).continuous⟩ = 0 := by
  rw [Cancellation.charge_sum I _ hf.chart.injective, Set.Finite.coe_toFinset,
    I.support, number_homotopic J.homotopic, number_id_zero hχ]
  exact fun x hx ↦ (hf.fixed x).mp hx

theorem FiniteAffine.pair [CompactSpace X] [CWComplexSpace X] (I : Index X)
    (hf : FiniteAffine (J.map 1) e S)
    (hχ : EulerCharacteristicZeroSpace X) (hs : S.Nonempty) :
    ∃ x ∈ S, ∃ y ∈ S, x ≠ y ∧ Disjoint (openSegment ℝ x y) S ∧
      I.eval {e x} ⟨J.map 1, (J.map 1).continuous⟩ = -1 ∧
      I.eval {e y} ⟨J.map 1, (J.map 1).continuous⟩ = 1 :=
  signed_pair (q := fun x ↦ I.eval {e x} ⟨J.map 1, (J.map 1).continuous⟩)
    hf.finite hs (fun _ hx ↦ hf.charge I hx) (hf.charge_sum I hχ)

assert_standard_axioms FiniteAffine.pair

end TopologyByExample.FixedPointIndex.Cancellation
