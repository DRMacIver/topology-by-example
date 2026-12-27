/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Pseudo.Basic
public import Mathlib.Topology.Connected.Basic
import Mathlib.Tactic.Linarith

/-!
# Shore sets and finite families of open sets

A finite family of nonempty open sets can test how well a subcontinuum
approximates the whole space. On compact metric spaces these tests are
equivalent to the usual definition by arbitrarily dense subcontinua.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.ShoreSets


variable {X : Type*} [TopologicalSpace X]

/-- A set is shore if it can be missed by subcontinua meeting any
prescribed finite family of nonempty open sets. -/
def IsShore (A : Set X) : Prop :=
  ∀ S : Set (Set X), S.Finite → (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
    ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ Disjoint K A ∧ ∀ U ∈ S, (U ∩ K).Nonempty

/-- Subcontinua with one common point and dense union suffice. -/
theorem of_dense {A : Set X} {p : X} (hp : p ∉ A)
    (hd : Dense {x | ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ Disjoint K A ∧
        p ∈ K ∧ x ∈ K}) : IsShore A := by
  have aux (S : Set (Set X)) (hs : S.Finite) (h : ∀ U ∈ S, IsOpen U ∧ U.Nonempty) :
      ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ Disjoint K A ∧ p ∈ K ∧
        ∀ U ∈ S, (U ∩ K).Nonempty := by
    induction S, hs using Set.Finite.induction_on with
    | empty =>
      exact ⟨{p}, isCompact_singleton, isConnected_singleton, disjoint_singleton_left.mpr hp,
        rfl, by simp⟩
    | @insert U S _ _ ih =>
      obtain ⟨hu, hn⟩ := h U (mem_insert U S)
      obtain ⟨x, hx, L, hl, hl', hd', hp', hxl⟩ := hd.inter_open_nonempty U hu hn
      obtain ⟨K, hk, hc, ha, hpk, hK⟩ := ih fun V hv => h V (mem_insert_of_mem U hv)
      refine ⟨K ∪ L, hk.union hl, hc.union ⟨p, hpk, hp'⟩ hl', disjoint_union_left.mpr
        ⟨ha, hd'⟩, .inl hpk, forall_mem_insert.mpr ⟨⟨x, hx, .inr hxl⟩, ?_⟩⟩
      exact fun V hv => (hK V hv).mono (inter_subset_inter_right _ subset_union_left)
  intro S hs h
  obtain ⟨K, hk, hc, ha, -, hK⟩ := aux S hs h
  exact ⟨K, hk, hc, ha, hK⟩

/-- The metric form of the shore condition on a compact pseudometric space. -/
theorem metric_iff {Y : Type*} [PseudoMetricSpace Y] [CompactSpace Y] (A : Set Y) :
    IsShore A ↔ ∀ ε : ℝ, 0 < ε → ∃ K : Set Y, IsCompact K ∧ IsConnected K ∧ K.Nonempty ∧
      Disjoint K A ∧ ∀ x : Y, ∃ y ∈ K, dist x y < ε := by
  constructor
  · intro h ε he
    obtain ⟨s, -, hs, hcover⟩ := (isCompact_univ (X := Y)).finite_cover_balls (half_pos he)
    obtain ⟨K, hk, hc, ha, hK⟩ := h _ (hs.image fun x => Metric.ball x (ε / 2)) (by
      rintro _ ⟨x, -, rfl⟩
      exact ⟨Metric.isOpen_ball, x, Metric.mem_ball_self (half_pos he)⟩)
    refine ⟨K, hk, hc, hc.nonempty, ha, fun x => ?_⟩
    obtain ⟨z, hz, hx⟩ := mem_iUnion₂.mp (hcover (mem_univ x))
    obtain ⟨y, hy, hy'⟩ := hK _ ⟨z, hz, rfl⟩
    rw [Metric.mem_ball] at hx hy
    exact ⟨y, hy', by linarith [dist_triangle x z y, dist_comm y z]⟩
  intro h S hf ho
  have aux : ∃ ε : ℝ, 0 < ε ∧ ∀ U ∈ S, ∃ x, Metric.ball x ε ⊆ U := by
    induction S, hf using Set.Finite.induction_on with
    | empty => exact ⟨1, zero_lt_one, by simp⟩
    | @insert U S _ _ ih =>
      obtain ⟨hu, x, hx⟩ := ho U (mem_insert U S)
      obtain ⟨δ, hδ, hd⟩ := Metric.isOpen_iff.mp hu x hx
      obtain ⟨ε, he, hg⟩ := ih fun V hv => ho V (mem_insert_of_mem U hv)
      refine ⟨min δ ε, lt_min hδ he, forall_mem_insert.mpr ⟨⟨x,
        (Metric.ball_subset_ball (min_le_left ..)).trans hd⟩, fun V hv => ?_⟩⟩
      obtain ⟨z, hz⟩ := hg V hv
      exact ⟨z, (Metric.ball_subset_ball (min_le_right ..)).trans hz⟩
  obtain ⟨ε, he, hg⟩ := aux
  obtain ⟨K, hk, hc, -, ha, hd⟩ := h ε he
  refine ⟨K, hk, hc, ha, fun U hu => ?_⟩
  obtain ⟨x, hx⟩ := hg U hu
  obtain ⟨y, hy, hd'⟩ := hd x
  exact ⟨y, hx (Metric.mem_ball.mpr (by rwa [dist_comm])), hy⟩

end TopologyByExample.ShoreSets
