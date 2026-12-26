/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Biorthogonal
import Mathlib.Topology.Sequences
import Mathlib.Topology.MetricSpace.Cauchy

/-!
# Projections determined by linear coordinates

Let D span a closed subspace X up to closure. Suppose the functionals
indexed by D norm X and every generator of the ambient space agrees
in these coordinates with some vector of X. In a Banach space the
matching vector is defined for every argument and depends linearly
and contractively on it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- On the closed span of `D`, matching coordinates give a norm estimate. -/
def NormingOn (f : E → StrongDual ℝ E) (D : Set E) : Prop :=
  ∀ y ∈ (Submodule.span ℝ D).topologicalClosure, ∀ x : E,
    (∀ v ∈ D, f v y = f v x) → ‖y‖ ≤ ‖x‖

/-- A projection onto the closed span of `D` preserving the corresponding coordinates. -/
structure CoordinateProjection (f : E → StrongDual ℝ E) (D : Set E) where
  /-- The underlying continuous linear operator. -/
  toMap : E →L[ℝ] E
  /-- Its values lie in the closed span. -/
  mem : ∀ x, toMap x ∈ (Submodule.span ℝ D).topologicalClosure
  /-- Each designated coordinate is preserved. -/
  eval : ∀ x, ∀ v ∈ D, f v (toMap x) = f v x
  /-- The coordinates determine the norm on the closed span. -/
  norming : NormingOn f D

variable {f : E → StrongDual ℝ E} {D : Set E}

namespace CoordinateProjection

/-- The kernel is the intersection of the chosen coordinate kernels. -/
theorem map_eq_zero_iff (P : CoordinateProjection f D) (x : E) :
    P.toMap x = 0 ↔ ∀ v ∈ D, f v x = 0 := by
  constructor
  · intro hx v hv
    rw [← P.eval x v hv, hx, map_zero]
  · intro hx
    have h := P.norming _ (P.mem x) 0 (fun v hv ↦ by rw [P.eval x v hv, hx v hv, map_zero])
    simpa using h

/-- The operator fixes the closed span of the chosen vectors. -/
theorem map_eq_self (P : CoordinateProjection f D) {x : E}
    (hx : x ∈ (Submodule.span ℝ D).topologicalClosure) : P.toMap x = x := by
  have h := P.norming _ (Submodule.sub_mem _ (P.mem x) hx) 0
    (fun v hv ↦ by rw [map_sub, P.eval x v hv, sub_self, map_zero])
  simpa [sub_eq_zero] using h

/-- The projection is contractive. -/
theorem norm_map_le (P : CoordinateProjection f D) (x : E) : ‖P.toMap x‖ ≤ ‖x‖ :=
  P.norming _ (P.mem x) _ (P.eval x)

end CoordinateProjection

/-- Matching all chosen coordinates on generators suffices to construct
the associated projection. -/
theorem NormingOn.exists_coordinateProjection [CompleteSpace E] (h : NormingOn f D)
    {K : Set E} (hd : Dense (Submodule.span ℝ K : Set E))
    (hk : ∀ x ∈ K, ∃ y ∈ (Submodule.span ℝ D).topologicalClosure, ∀ v ∈ D, f v y = f v x) :
    Nonempty (CoordinateProjection f D) := by
  let X := (Submodule.span ℝ D).topologicalClosure
  have hS (x : E) (hx : x ∈ Submodule.span ℝ K) :
      ∃ y ∈ X, ∀ v ∈ D, f v y = f v x := by
    induction hx using Submodule.span_induction with
    | mem x hx => exact hk x hx
    | zero => exact ⟨0, X.zero_mem, fun _ _ ↦ rfl⟩
    | add a b _ _ ha hb =>
      obtain ⟨u, hu, hu'⟩ := ha
      obtain ⟨w, hw, hw'⟩ := hb
      exact ⟨u + w, X.add_mem hu hw, fun v hv ↦ by rw [map_add, hu' v hv, hw' v hv, map_add]⟩
    | smul c a _ ha =>
      obtain ⟨u, hu, hu'⟩ := ha
      exact ⟨c • u, X.smul_mem c hu, fun v hv ↦ by rw [map_smul, hu' v hv, map_smul]⟩
  have hall (x : E) : ∃ y ∈ X, ∀ v ∈ D, f v y = f v x := by
    obtain ⟨u, hu, hux⟩ := mem_closure_iff_seq_limit.mp (hd x)
    choose w hw he using fun n ↦ hS (u n) (hu n)
    have hc : CauchySeq w := by
      refine Metric.cauchySeq_iff.mpr fun ε hε ↦ ?_
      obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp hux.cauchySeq ε hε
      refine ⟨N, fun m hm n hn ↦ lt_of_le_of_lt ?_ (hN m hm n hn)⟩
      rw [dist_eq_norm, dist_eq_norm]
      exact h _ (X.sub_mem (hw m) (hw n)) _ fun v hv ↦ by
        rw [map_sub, he m v hv, he n v hv, map_sub]
    obtain ⟨y, hy⟩ := cauchySeq_tendsto_of_complete hc
    refine ⟨y, (Submodule.isClosed_topologicalClosure _).mem_of_tendsto hy
      (Eventually.of_forall hw), fun v hv ↦ ?_⟩
    exact tendsto_nhds_unique_of_eventuallyEq ((f v).continuous.continuousAt.tendsto.comp hy)
      ((f v).continuous.continuousAt.tendsto.comp hux) (Eventually.of_forall fun n ↦ he n v hv)
  choose p hp he using hall
  have hu {x y : E} (hy : y ∈ X) (hy' : ∀ v ∈ D, f v y = f v x) : p x = y := by
    have h₀ := h _ (X.sub_mem (hp x) hy) 0
      (fun v hv ↦ by rw [map_sub, he x v hv, hy' v hv, sub_self, map_zero])
    simpa [sub_eq_zero] using h₀
  let L : E →ₗ[ℝ] E :=
    { toFun := p
      map_add' a b := hu (X.add_mem (hp a) (hp b)) (fun v hv ↦ by
        rw [map_add, he a v hv, he b v hv, map_add])
      map_smul' c a := hu (X.smul_mem c (hp a)) (fun v hv ↦ by
        rw [map_smul, he a v hv, map_smul]; rfl) }
  exact ⟨L.mkContinuous 1 (fun x ↦ by rw [one_mul]; exact h _ (hp x) _ (he x)), hp, he, h⟩

end TopologyByExample.Banach
