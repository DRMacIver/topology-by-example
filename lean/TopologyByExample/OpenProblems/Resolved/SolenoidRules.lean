/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.SolenoidSigned
public import TopologyByExample.OpenProblems.Resolved.MarkerPatterns
public import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# A subgroup defined by countably many marker tests

On each cell defined by a countable family of tests, use a single
reflection bit and let the projected rotation vary by a continuous
character of the label. The tests are allowed to vary between elements
of the subgroup.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Solenoid

/-- The countable rule with a specified set of tests. -/
def Rules (B : Set ℝ) (x : J → W) : Prop :=
  ∀ σ : ℝ → P, ∃ b : Bool, ∃ f : P →+ T, Continuous f ∧
    ∀ j : J, EqOn σ j.mark B → (x j).s = b ∧ ev 1 (x j).a = f j.label

theorem Rules.mono {x : J → W} {B C : Set ℝ} (h : Rules B x) (hBC : B ⊆ C) :
    Rules C x := by
  intro σ
  obtain ⟨b, f, hf, h⟩ := h σ
  exact ⟨b, f, hf, fun j e ↦ h j (e.mono hBC)⟩

private theorem Rules.mul {x y : J → W} {B : Set ℝ} (hx : Rules B x) (hy : Rules B y) :
    Rules B (x * y) := by
  intro σ
  obtain ⟨b, f, hf, h⟩ := hx σ
  obtain ⟨c, g, hg, k⟩ := hy σ
  refine ⟨b ^^ c, f + signed b g, ?_, fun j e ↦ ?_⟩
  · cases b
    · exact hf.add hg
    · exact hf.add hg.neg
  · obtain ⟨hb, hp⟩ := h j e
    obtain ⟨hc, hq⟩ := k j e
    cases b <;> simp [mul_mk, signed, hb, hc, hp, hq]

private theorem Rules.inv {x : J → W} {B : Set ℝ} (hx : Rules B x) :
    Rules B x⁻¹ := by
  intro σ
  obtain ⟨b, f, hf, h⟩ := hx σ
  refine ⟨b, -signed b f, ?_, fun j e ↦ ?_⟩
  · cases b
    · exact hf.neg
    · exact hf.neg.neg
  · obtain ⟨hb, hp⟩ := h j e
    cases b <;> simp [inv_mk, signed, hb, hp]

/-- The group of tuples specified by some countable rule. -/
def tuples : Subgroup (J → W) where
  carrier := {x | ∃ B : Set ℝ, B.Countable ∧ Rules B x}
  one_mem' := ⟨∅, countable_empty, fun _ ↦
    ⟨false, 0, continuous_const, fun _ _ ↦ ⟨rfl, map_zero _⟩⟩⟩
  mul_mem' := by
    rintro x y ⟨B, hB, hx⟩ ⟨C, hC, hy⟩
    exact ⟨B ∪ C, hB.union hC, (hx.mono subset_union_left).mul
      (hy.mono subset_union_right)⟩
  inv_mem' := by
    rintro x ⟨B, hB, hx⟩
    exact ⟨B, hB, hx.inv⟩

/-- Compact closure in the product. -/
abbrev K := tuples.topologicalClosure

instance : CompactSpace K :=
  isCompact_iff_compactSpace.mp tuples.isClosed_topologicalClosure.isCompact

/-- Realize the group inside its compact closure. -/
def H : Subgroup K := tuples.comap K.subtype

theorem dense_H : Dense (H : Set K) := by
  intro x
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, mem_preimage]
  exact closure_mono (show (tuples : Set (J → W)) ⊆ Subtype.val '' (H : Set K) from
    fun y hy ↦ ⟨⟨y, tuples.le_topologicalClosure hy⟩, hy, rfl⟩) x.property

/-- Underlying tuple of a point in the group. -/
def obs (x : H) : J → W := x.val.val

theorem obs_emb : IsEmbedding obs :=
  IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal

theorem obs_mem (x : H) : obs x ∈ tuples := x.property

/-- Regard an admissible tuple as an element of the group. -/
def mkH (x : J → W) (hx : x ∈ tuples) : H :=
  ⟨⟨x, tuples.le_topologicalClosure hx⟩, hx⟩

end TopologyByExample.OpenProblems.Resolved.Solenoid
