/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CantorSetPerfect
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Spaces.RigidSlots.Compact
import Mathlib.Data.Nat.Pairing

/-!
# Sequences over the Cantor set in a compactified strip

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

open Cardinal

/-- The label space. -/
abbrev Label := ℕ → Bool

/-- The open strip. -/
abbrev Strip := Label × ℝ

/-- The ambient compactification. -/
abbrev Ambient := OnePoint Strip

/-- The end of the strip. -/
def endPoint : Ambient := OnePoint.infty

/-- Include the strip in its compactification. -/
def e : Strip → Ambient := (↑)

theorem e_open : IsOpenEmbedding e := OnePoint.isOpenEmbedding_coe

theorem e_dense : DenseRange e := OnePoint.denseRange_coe

theorem e_ne (b : Strip) : endPoint ≠ e b := OnePoint.infty_ne_coe _

theorem second_countable : SecondCountableTopology Ambient :=
  TopologyByExample.OnePoint.secondCountableTopology_of

/-- Labels reserved for the external marks. -/
def omitted : Set Label := range (denseSeq Label)

/-- The marks use only countably many heights. -/
def levels : Set ℝ := range (denseSeq ℝ) ∪ range (Nat.cast : ℕ → ℝ)

theorem levels_countable : levels.Countable := (countable_range _).union (countable_range _)

/-- All external marks lie in this dense countable set. -/
def marks : Set Ambient := e '' (omitted ×ˢ levels)

theorem marks_dense : Dense marks := by
  have hd : Dense omitted := denseRange_denseSeq Label
  have hl : Dense levels := (show Dense (range (denseSeq ℝ)) from
    denseRange_denseSeq ℝ).mono subset_union_left
  exact e_dense.dense_image e_open.continuous (hd.prod hl)

/-- Marks for the end go to infinity while visiting a dense set of
labels in every tail. -/
def topSeq (n : ℕ) : Ambient := e (denseSeq Label (Nat.unpair n).1, n)

theorem topSeq_mark (n : ℕ) : topSeq n ∈ marks :=
  ⟨(_, _), ⟨mem_range_self _, Or.inr (mem_range_self n)⟩, rfl⟩

theorem topSeq_tend : Tendsto topSeq atTop (𝓝 endPoint) := by
  apply OnePoint.le_nhds_infty.mpr
  intro H _ hk
  obtain ⟨b, hb⟩ := (hk.image continuous_snd).bddAbove
  refine (tendsto_natCast_atTop_atTop.eventually (eventually_gt_atTop b)).mono
    fun n hn ↦ Or.inl ⟨(denseSeq Label (Nat.unpair n).1, n), ?_, rfl⟩
  exact fun h ↦ hn.not_ge (hb ⟨_, h, rfl⟩)

/-- Projection ignoring the end. -/
def patch (U : Set Ambient) : Set Label := Prod.fst '' (e ⁻¹' U)

theorem open_patch {U : Set Ambient} (hu : IsOpen U) : IsOpen (patch U) :=
  isOpenMap_fst _ (hu.preimage e_open.continuous)

theorem dense_patch {U : Set Ambient} (hu : ∀ᶠ n in atTop, topSeq n ∈ U) :
    Dense (patch U) := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp hu
  apply (show Dense omitted from denseRange_denseSeq Label).mono
  rintro _ ⟨m, rfl⟩
  exact ⟨(_, _), hN (Nat.pair m N) (Nat.right_le_pair _ _), by simp⟩

theorem approach {z : Ambient} {O : Set Ambient} (ho : IsOpen O) (hz : z ∈ closure O) :
    ∃ f : ℕ → Ambient, Tendsto f atTop (𝓝 z) ∧ ∀ n, f n ∈ O ∩ marks := by
  have := second_countable
  have hz' : z ∈ closure (O ∩ marks) :=
    closure_minimal (marks_dense.open_subset_closure_inter ho) isClosed_closure hz
  obtain ⟨f, hf, ht⟩ := mem_closure_iff_seq_limit.mp hz'
  exact ⟨f, ht, hf⟩

/-- A possible point of the graph with two designated sequences. -/
structure Entry where
  /-- The possible point of the graph. -/
  point : Strip
  /-- Its label is not one of the labels of the marks. -/
  fresh : point.1 ∉ omitted
  /-- The two designated sequences. -/
  seq : Bool → ℕ → Ambient
  /-- Both sequences converge to the point. -/
  tends : ∀ b, Tendsto (seq b) atTop (𝓝 (e point))
  /-- Both sequences consist of marks. -/
  marked : ∀ b n, seq b n ∈ marks

/-- Each entry occupies one label, regardless of the chosen height
or the two sequences. -/
def Entry.label (a : Entry) := a.point.1

theorem Entry.unmarked (a : Entry) : e a.point ∉ marks := by
  rintro ⟨b, hb, he⟩
  exact a.fresh (e_open.injective he ▸ hb.1)

theorem marks_no_end : endPoint ∉ marks := by
  rintro ⟨b, _, he⟩
  exact e_ne _ he.symm

end TopologyByExample.SequenceApex
