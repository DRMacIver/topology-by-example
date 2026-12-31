/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibrePatchTests
public import TopologyByExample.Theorems.SeparableCompressionMaps

/-!
# Zero-set diagonals when the square has countable extent

The countable union of the tests for the nonzero layers gives a
continuous injection into a countable product of lines. This proves
the implication of Buzyakova recorded in Gruenhage's Theorem 2.2.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SquareExtent

open Set Topology Filter TopologicalSpace

variable {X : Type*} [t : TopologicalSpace X]

/-- The zero-set formulation of the diagonal condition. -/
def ZeroDiagonal (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ f : C(X × X, ℝ), diagonal X = {p | f p = 0}

/-- Countable extent of the square turns a zero-set diagonal into
a continuous injection into a separable metrizable space. -/
theorem compression [T1Space X] (h : ∀ S : Set (X × X), ¬S.Countable → ∃ x, AccPt x (𝓟 S))
    (hz : ZeroDiagonal X) : SeparableCompression X := by
  obtain ⟨f, hf⟩ := hz
  have h0 (x : X) : f (x, x) = 0 := by
    have hp : (x, x) ∈ diagonal X := rfl
    rw [hf] at hp
    exact hp
  let K (n : ℕ) := {p | (1 : ℝ) / (n + 1) ≤ |f p|}
  have hk (n : ℕ) : IsClosed (K n) := isClosed_le continuous_const f.continuous.abs
  have hn (n : ℕ) : ∀ p ∈ K n, f p ≠ 0 := fun p hp ↦
    abs_pos.mp (lt_of_lt_of_le (by positivity) hp)
  choose A ha hh using fun n ↦ layer h f.continuous h0 (hk n) (hn n)
  let B := ⋃ n, A n
  have : Countable B := (countable_iUnion ha).to_subtype
  let g (x : X) (a : B) := f (a, x)
  apply SeparableCompression.of_injection (f := g)
  · exact continuous_pi fun a ↦ f.continuous.comp (continuous_const.prodMk continuous_id)
  intro x y he
  by_contra ne
  have hn' : f (x, y) ≠ 0 := by
    intro e
    have h' : (x, y) ∈ diagonal X := by rw [hf]; exact e
    exact ne h'
  obtain ⟨n, hlt⟩ := exists_nat_one_div_lt (abs_pos.mpr hn')
  obtain ⟨a, ha', hp⟩ := hh n (x, y) hlt.le
  exact hp (congrFun he ⟨a, mem_iUnion.mpr ⟨n, ha'⟩⟩)

theorem zero_of_injection {Z : Type*} [TopologicalSpace Z] [MetrizableSpace Z]
    {f : X → Z} (hf : Continuous f) (hi : Function.Injective f) : ZeroDiagonal X := by
  let := metrizableSpaceMetric Z
  refine ⟨⟨_, (hf.comp continuous_fst).dist (hf.comp continuous_snd)⟩, ?_⟩
  ext p
  change p.1 = p.2 ↔ dist (f p.1) (f p.2) = 0
  rw [dist_eq_zero, hi.eq_iff]

theorem zero_of_submetrizable (h : SubmetrizableSpace X) : ZeroDiagonal X := by
  obtain ⟨τ, ht, hm⟩ := h.exists_metrizable_le
  exact @zero_of_injection X t X τ hm id (continuous_id_of_le ht) Function.injective_id

theorem zero_iff_submetrizable [T1Space X]
    (h : ∀ S : Set (X × X), ¬S.Countable → ∃ x, AccPt x (𝓟 S)) :
    ZeroDiagonal X ↔ SubmetrizableSpace X := by
  refine ⟨fun hz ↦ ?_, zero_of_submetrizable⟩
  obtain ⟨τ, ht, hm, _⟩ := (compression h hz).exists_topology
  exact @SubmetrizableSpace.mk X t ⟨τ, ht, hm⟩

end TopologyByExample.SquareExtent
