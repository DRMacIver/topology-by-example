/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanTopology
public import TopologyByExample.Theorems.Submetrizable
public import Mathlib.Topology.Metrizable.Basic

/-!
# A coarser metric topology

A tip reads its own branch. A node first reads the prefix common to all
its incident branches, then repeats its own tag in every coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set Topology TopologicalSpace Function Space

variable {K : Type} (M : Data K)

/-- The sequence of symbols encoding a tip or node. -/
def code (p : M.Space) (i : ℕ) : K ⊕ M.Node := by
  classical
  exact match p with
    | tip x => Sum.inl (x i)
    | node u => if h : i < u.n ∧ u.points.Nonempty then
        Sum.inl (h.2.choose i) else Sum.inr u

theorem code_late (u : M.Node) {i : ℕ} (h : u.n ≤ i) :
    M.code (node u) i = Sum.inr u := by
  simp [code, not_lt.mpr h]

theorem code_injective : Injective M.code := by
  rintro (x | u) (y | v) he
  · exact congrArg tip (funext fun i ↦ Sum.inl.inj (congrFun he i))
  · have h := congrFun he v.n
    rw [M.code_late v le_rfl] at h
    cases h
  · have h := congrFun he u.n
    rw [M.code_late u le_rfl] at h
    cases h
  · have h := congrFun he (max u.n v.n)
    rw [M.code_late u (le_max_left _ _), M.code_late v (le_max_right _ _)] at h
    exact congrArg node (Sum.inr.inj h)

theorem code_early (x : ℕ → K) {i : ℕ} {p : M.Space} (hp : p ∈ M.basic x (i + 1)) :
    M.code p i = Sum.inl (x i) := by
  cases p with
  | tip y =>
    obtain rfl := tip_mem_basic.mp hp
    rfl
  | node u =>
    obtain ⟨hi, hx⟩ := node_mem_basic.mp hp
    have h : i < u.n ∧ u.points.Nonempty := ⟨hi, x, hx⟩
    simp only [code, dite_eq_left h]
    by_cases he : h.2.choose = x
    · rw [he]
    exact congrArg Sum.inl ((u.split h.2.choose_spec hx he).1 _ hi)

theorem submetrizable : SubmetrizableSpace M.Space := by
  let : TopologicalSpace (K ⊕ M.Node) := ⊥
  have : DiscreteTopology (K ⊕ M.Node) := ⟨rfl⟩
  have hc : Continuous M.code := by
    refine continuous_pi fun i ↦ continuous_def.mpr fun V _ ↦ ?_
    rw [isOpen_iff]
    intro x hx
    refine ⟨i + 1, fun p hp ↦ ?_⟩
    change M.code p i ∈ V
    rw [M.code_early _ hp]
    exact hx
  refine ⟨_, continuous_iff_le_induced.mp hc, ?_⟩
  let : TopologicalSpace M.Space := induced M.code inferInstance
  exact (IsEmbedding.induced M.code_injective).metrizableSpace

end TopologyByExample.TransversalFans.Data
