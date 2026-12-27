/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.PartitionOfUnity
import TopologyByExample.Theorems.Consolidated.TbeOp0381

/-!
# Countably many sample points and an obstruction to local finiteness

Choose representatives for finite lists of observations. We allow a
two-variable observation to use any earlier sample as a parameter, by
Lucas Wiman's countable closure lemma.

For the topological application, a sequence on which each continuous real
function is eventually bounded cannot have locally finite neighborhoods.
A locally finite sum of bumps would grow at least linearly along the sequence.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.Galway

open Set Function Topology Filter

variable {X : Type}

/-- A countable pool supplies sequences reproducing any fixed finite
collection of tests. Each member of the pool may itself serve as a test
parameter. Only the indicated directions of the implications are needed. -/
public theorem observations [Nonempty X] (A : ℕ → X → Prop)
    (B : ℕ → ℕ → X → Prop) (C : ℕ → X → X → Prop) :
    ∃ D : Set X, D.Countable ∧ ∀ x : X, ∃ y : ℕ → X, (∀ i, y i ∈ D) ∧
      (∀ i n, n < i → A n x → A n (y i)) ∧
      (∀ i n b, n < i → b < i → B n b x → B n b (y i)) ∧
      (∀ n z, z ∈ D → ∃ N, ∀ i ≥ N, C n z (y i) → C n z x) := by
  classical
  let code (i : ℕ) (s : Finset X) (x : X) :
      (Fin i → Prop) × (Fin i → Fin i → Prop) × (Fin i → s → Prop) :=
    (fun n ↦ A n x, fun n b ↦ B n b x, fun n z ↦ C n z x)
  let op (i : ℕ) (s : Finset X) := range (invFun (code i s))
  have hop (i : ℕ) (s : Finset X) : (op i s).Countable := countable_range _
  obtain ⟨x₀⟩ := ‹Nonempty X›
  obtain ⟨D, hd, hD, hcl⟩ := ScreenableDowker.exists_countable_closed op hop
    (countable_singleton x₀)
  obtain ⟨d, he⟩ := hD.exists_eq_range ⟨x₀, hd (mem_singleton x₀)⟩
  let S (i : ℕ) := (Finset.range i).image d
  have hS (i : ℕ) : (S i : Set X) ⊆ D := by
    intro z hz
    obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hz
    rw [he]
    exact mem_range_self j
  refine ⟨D, hD, fun x ↦ ?_⟩
  let y (i : ℕ) := invFun (code i (S i)) (code i (S i) x)
  have hy (i : ℕ) : code i (S i) (y i) = code i (S i) x :=
    invFun_eq ⟨x, rfl⟩
  refine ⟨y, fun i ↦ hcl i (S i) (hS i) (mem_range_self _), ?_, ?_, ?_⟩
  · intro i n hn
    exact (congrFun (congrArg Prod.fst (hy i)) ⟨n, hn⟩).mpr
  · intro i n b hn hb
    exact (congrFun (congrFun (congrArg (fun v ↦ v.2.1) (hy i)) ⟨n, hn⟩) ⟨b, hb⟩).mpr
  · intro n z hz
    rw [he] at hz
    obtain ⟨j, rfl⟩ := hz
    refine ⟨max n j + 1, fun i hi ↦ ?_⟩
    have hn : n < i := lt_of_le_of_lt (le_max_left n j) hi
    have hj : j < i := lt_of_le_of_lt (le_max_right n j) hi
    have hdj : d j ∈ S i := Finset.mem_image_of_mem d (Finset.mem_range.mpr hj)
    exact (congrFun (congrFun (congrArg (fun v ↦ v.2.2) (hy i)) ⟨n, hn⟩) ⟨d j, hdj⟩).mp

variable [TopologicalSpace X]

/-- Spikes on a locally finite sequence of neighborhoods. -/
public theorem spikes [CompletelyRegularSpace X] (y : ℕ → X)
    (V : ℕ → Set X) (hv : ∀ i, V i ∈ 𝓝 (y i)) (hl : LocallyFinite V) :
    ∃ f : X → ℝ, Continuous f ∧ ∀ i : ℕ, (i : ℝ) ≤ f (y i) := by
  choose g hg h₀ h₁ using fun i ↦ CompletelyRegularSpace.completely_regular_isOpen
    (y i) (interior (V i)) isOpen_interior (mem_interior_iff_mem_nhds.mpr (hv i))
  let u (i : ℕ) (x : X) := (i : ℝ) * (1 - (g i x : ℝ))
  have hu (i : ℕ) : Continuous (u i) :=
    continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp (hg i)))
  have hf : LocallyFinite (fun i ↦ support (u i)) := by
    refine hl.subset fun i x hx ↦ ?_
    by_contra hn
    have h : g i x = 1 := h₁ i (fun hm ↦ hn (interior_subset hm))
    exact hx (by simp [u, h])
  refine ⟨fun x ↦ ∑ᶠ i, u i x, continuous_finsum hu hf, fun i ↦ ?_⟩
  have h : u i (y i) = i := by simp [u, h₀ i]
  exact h.ge.trans (single_le_finsum i (hf.point_finite (y i))
    (fun j ↦ mul_nonneg (Nat.cast_nonneg j) (sub_nonneg.mpr (g j (y i)).property.2)))

end TopologyByExample.OpenProblems.Resolved.Galway
