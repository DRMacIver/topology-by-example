/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.Baire.CompleteMetrizable
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Dense orbits for abelian homeomorphism groups

A compact metrizable space with abelian homeomorphism group and finitely many
dense orbits covering it is homogeneous. A Baire argument supplies open sets
whose images under all homeomorphisms are uniformly small.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.HomeoGroups

namespace AbelianMinimal

variable {X : Type*} [MetricSpace X] [CompactSpace X] [AbelianHomeomorphismGroup X]
  [FinitelyManyOrbitsSpace X]

omit [FinitelyManyOrbitsSpace X] [CompactSpace X] in
private theorem swap (f g : X ≃ₜ X) (x : X) : f (g x) = g (f x) :=
  DFunLike.congr_fun (AbelianHomeomorphismGroup.out g f) x

private theorem small_open [Nonempty X] {ε : ℝ} (hε : 0 < ε) :
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧
      ∀ x ∈ U, ∀ y ∈ U, ∀ g : X ≃ₜ X, dist (g x) (g y) ≤ ε := by
  obtain ⟨S, hS, hcov⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  have : Finite S := hS.to_subtype
  have : Nonempty C(X, X) := ⟨ContinuousMap.id X⟩
  let f := denseSeq C(X, X)
  let A (i : S × ℕ) := {x : X | ∀ g : X ≃ₜ X, dist (g x) (f i.2 (g i.1)) ≤ ε / 2}
  have hc (i : S × ℕ) : IsClosed (A i) := by
    simp only [A, ofPred_forall]
    exact isClosed_iInter fun g ↦ isClosed_le (g.continuous.dist continuous_const) continuous_const
  have hu : ⋃ i, A i = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨s, hs, h, rfl⟩ := hcov x
    obtain ⟨n, hn⟩ := Metric.denseRange_iff.mp (denseRange_denseSeq C(X, X))
      h.toContinuousMap _ (half_pos hε)
    refine mem_iUnion.mpr ⟨(⟨s, hs⟩, n), ?_⟩
    intro g
    rw [swap g h]
    exact (ContinuousMap.dist_apply_le_dist (f := h.toContinuousMap) (g := f n) (g s)).trans hn.le
  obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed hc hu
  refine ⟨_, isOpen_interior, hi, fun x hx y hy g ↦ ?_⟩
  have hx' := (show x ∈ A i from interior_subset hx) g
  have hy' := (show y ∈ A i from interior_subset hy) g
  exact (dist_triangle_right (g x) (g y) (f i.2 (g i.1))).trans
    ((add_le_add hx' hy').trans_eq (add_halves ε))

private theorem cauchy_maps (x y : X) (hx : Dense (range fun g : X ≃ₜ X ↦ g x))
    (hy : Dense (range fun g : X ≃ₜ X ↦ g y)) (u : ℕ → X ≃ₜ X)
    (hu : Tendsto (fun n ↦ u n x) atTop (𝓝 y)) :
    CauchySeq (fun n ↦ (u n).toContinuousMap) := by
  have : Nonempty X := ⟨x⟩
  apply Metric.cauchySeq_iff.mpr
  intro ε hε
  obtain ⟨U, ho, hn, hsmall⟩ := small_open (X := X) (half_pos hε)
  obtain ⟨_, hz, g, rfl⟩ := dense_iff_inter_open.mp hy U ho hn
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hu.eventually
    ((ho.preimage g.continuous).eventually_mem hz))
  refine ⟨N, fun m hm n hn ↦ lt_of_le_of_lt ?_ (half_lt_self hε)⟩
  apply ContinuousMap.dist_le_iff_of_nonempty.mpr
  intro z
  refine closure_minimal ?_ (isClosed_le
    ((u m).continuous.dist (u n).continuous) (continuous_const (y := ε / 2))) (hx z)
  rintro _ ⟨k, rfl⟩
  change dist (u m (k x)) (u n (k x)) ≤ ε / 2
  rw [swap (u m) k, swap (u n) k]
  simpa using hsmall _ (hN m hm) _ (hN n hn) (g.symm.trans k)

omit [FinitelyManyOrbitsSpace X] in
private theorem cauchy_inverses (u : ℕ → X ≃ₜ X)
    (hu : CauchySeq (fun n ↦ (u n).toContinuousMap)) :
    CauchySeq (fun n ↦ (u n).symm.toContinuousMap) := by
  apply Metric.cauchySeq_iff.mpr
  intro ε hε
  obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp hu ε hε
  refine ⟨N, fun m hm n hn ↦ (ContinuousMap.dist_lt_iff hε).mpr ?_⟩
  intro x
  obtain ⟨z, rfl⟩ := ((u n).trans (u m)).surjective x
  change dist ((u m).symm (u m (u n z))) ((u n).symm (u m (u n z))) < ε
  rw [(u m).symm_apply_apply, swap (u m) (u n), (u n).symm_apply_apply]
  exact (ContinuousMap.dist_lt_iff hε).mp (hN n hn m hm) z

end AbelianMinimal

open AbelianMinimal

/-- In a compact metrizable space with abelian homeomorphism group and finitely many
orbits, density of each orbit implies homogeneity. -/
theorem homogeneous_of_dense_orbits {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] [AbelianHomeomorphismGroup X] [FinitelyManyOrbitsSpace X]
    (hd : ∀ x : X, Dense (range fun g : X ≃ₜ X ↦ g x)) : HomogeneousSpace X := by
  let := metrizableSpaceMetric X
  constructor
  intro x y
  obtain ⟨v, hv, hlim⟩ := mem_closure_iff_seq_limit.mp (hd x y)
  choose u hu using hv
  have ht : Tendsto (fun n ↦ u n x) atTop (𝓝 y) := by simpa only [hu] using hlim
  have hc := cauchy_maps x y (hd x) (hd y) u ht
  obtain ⟨f, hf⟩ := cauchySeq_tendsto_of_complete hc
  obtain ⟨g, hg⟩ := cauchySeq_tendsto_of_complete (cauchy_inverses u hc)
  let e : X ≃ₜ X :=
    { toFun := f
      invFun := g
      left_inv := fun z ↦ tendsto_nhds_unique
        (hg.eval (hf.eval (tendsto_const_nhds (x := z)))) (by simp)
      right_inv := fun z ↦ tendsto_nhds_unique
        (hf.eval (hg.eval (tendsto_const_nhds (x := z)))) (by simp)
      continuous_toFun := f.continuous
      continuous_invFun := g.continuous }
  exact ⟨e, tendsto_nhds_unique (hf.eval (tendsto_const_nhds (x := x))) ht⟩

end TopologyByExample.HomeoGroups
