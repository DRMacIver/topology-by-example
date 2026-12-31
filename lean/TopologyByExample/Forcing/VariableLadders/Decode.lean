/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Paths

/-!
# Extracting the ladder and the thresholds

Read the pair at position i from the state after i+1 steps.
Both graphs are sets of the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {d b π δ X S i F : ZFSet.{u}} {D : Edges.{u}}

theorem Follows.state (h : Follows d b π S δ X) (hi : i ∈ ZFSet.omega) :
    ∃ s, ∃ x ∈ δ, ∃ j ∈ ZFSet.omega, ∃ m ∈ δ, apply X (insert i i) = request s x j m := by
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, y, hy, j, hj, v, hv, he, -⟩ :=
    h.2.1 i hi
  exact ⟨_, y, hy, j, hj, v, hv, he⟩

/-- The two graphs read the given set of runs. -/
structure Decoded (V : Set ZFSet.{u}) [TransitiveModel V] (d b π F : ZFSet.{u})
    (D : Edges.{u}) : Prop where
  /-- The chosen heights. -/
  domain : D.E = places V d
  /-- The set of heights belongs to the ground model. -/
  mem : D.E ∈ V
  /-- The graph of the lower tips. -/
  tips : D.L ∈ V
  /-- The graph of the thresholds. -/
  cuts : D.F ∈ V
  /-- Type of the lower tips. -/
  tip_fn : ZFSet.IsFunc (ZFSet.prod D.E ZFSet.omega) (aleph1In V) D.L
  /-- Type of the thresholds. -/
  cut_fn : ZFSet.IsFunc (ZFSet.prod D.E ZFSet.omega) ZFSet.omega D.F
  /-- The runs are successful. -/
  path : ∀ e ∈ D.E, Follows d b π (beginnings V (aleph1In V)) e (apply F e)
  /-- The two graphs agree with the most recent choice. -/
  reads : ∀ e ∈ D.E, ∀ i ∈ ZFSet.omega, ∃ s m,
    apply (apply F e) (insert i i) = request s (D.tip e i) (D.cut e i) m

theorem Guide.decode (h : Guide V d b π) : ∃ F D, Decoded V d b π F D := by
  obtain ⟨F, hf, hp⟩ := h.paths
  have he := places_mem h.sequence
  have ha := prod_mem he omega_mem
  obtain ⟨L, hl, hlf, ht⟩ := exists_selector_of_definable ha aleph1In_mem
    (P := fun z y ↦ ∀ e ∈ places V d, ∀ i ∈ ZFSet.omega, z = ZFSet.pair e i →
      ∀ s ∈ V, ∀ x ∈ e, ∀ j ∈ ZFSet.omega, ∀ m ∈ e,
        apply (apply F e) (insert i i) = request s x j m → y = x)
    (by zfdef) fun z hz ↦ by
      obtain ⟨e, he, i, hi, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨s, x, hx, j, _, m, _, hr⟩ := (hp _ he).state hi
      refine ⟨x, isOrdinal_aleph1In.subset_of_mem (mem_places.mp he).1 hx,
        fun _ _ _ _ heq _ _ _ _ _ _ _ _ hr' ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact (request_inj.mp (hr.symm.trans hr')).2.1
  obtain ⟨C, hc, hcf, hu⟩ := exists_selector_of_definable ha omega_mem
    (P := fun z v ↦ ∀ e ∈ places V d, ∀ i ∈ ZFSet.omega, z = ZFSet.pair e i →
      ∀ s ∈ V, ∀ x ∈ e, ∀ j ∈ ZFSet.omega, ∀ m ∈ e,
        apply (apply F e) (insert i i) = request s x j m → v = j)
    (by zfdef) fun z hz ↦ by
      obtain ⟨e, he, i, hi, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨s, x, _, j, hj, m, _, hr⟩ := (hp _ he).state hi
      refine ⟨j, hj, fun _ _ _ _ heq _ _ _ _ _ _ _ _ hr' ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact (request_inj.mp (hr.symm.trans hr')).2.2.1
  refine ⟨F, ⟨places V d, L, C⟩, rfl, he, hl, hc, hlf, hcf, hp, fun e he i hi ↦ ?_⟩
  obtain ⟨s, x, hx, j, hj, m, hm, hr⟩ := (hp _ he).state hi
  have hem := trans aleph1In_mem (mem_places.mp he).1
  have him : i ∈ V := trans omega_mem hi
  have hsm : s ∈ V :=
    (of_pair_mem (hr ▸ apply_mem (apply_mem hf hem) (insert_mem him him) :
      request s x j m ∈ V)).1
  have hz := ZFSet.pair_mem_prod.mpr ⟨he, hi⟩
  refine ⟨s, m, ?_⟩
  change apply (apply F e) (insert i i) = request s (apply L (ZFSet.pair e i))
    (apply C (ZFSet.pair e i)) m
  rw [ht _ hz _ he _ hi rfl _ hsm _ hx _ hj _ hm hr, hu _ hz _ he _ hi rfl _ hsm _ hx _ hj _ hm hr]
  exact hr

end TopologyByExample.Forcing.VariableLadders
