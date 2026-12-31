/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FullyClosedMaps.Patches

/-!
# The open colouring obstruction to large fibres

Three disjoint patches in a fibre give three open colourings.
On two successive uncountable cliques, the third colouring must
be independent because an ordered pair can use only one patch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FullyClosedMaps

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The parameters whose fibre contains at least three points. -/
def largeFibres (f : X → Y) : Set Y :=
  {y | ∃ a b c, f a = y ∧ f b = y ∧ f c = y ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c}

theorem separate [T2Space X] {a b c : X} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    ∃ U V W : Set X, IsOpen U ∧ IsOpen V ∧ IsOpen W ∧
      a ∈ U ∧ b ∈ V ∧ c ∈ W ∧ Disjoint U V ∧ Disjoint U W ∧ Disjoint V W := by
  obtain ⟨A, A', ha, ha', hA, hA', hD⟩ := t2_separation hab
  obtain ⟨B, B', hb, hb', hB, hB', hE⟩ := t2_separation hac
  obtain ⟨C, C', hc, hc', hC, hC', hF⟩ := t2_separation hbc
  exact ⟨A ∩ B, A' ∩ C, B' ∩ C', ha.inter hb, ha'.inter hc, hb'.inter hc',
    ⟨hA, hB⟩, ⟨hA', hC⟩, ⟨hB', hC'⟩, hD.mono inter_subset_left inter_subset_left,
    hE.mono inter_subset_right inter_subset_left, hF.mono inter_subset_right inter_subset_right⟩

/-- Under OCA at ℵ₁ a fully closed map from a regular Hausdorff
space of countable spread onto a second countable T₁ space has
only countably many fibres containing three distinct points.
Surjectivity is unnecessary. -/
theorem countable_large [T3Space X] [CountableSpread X] [T1Space Y]
    [SecondCountableTopology Y] (h : SetTheory.OCAAleph1)
    {f : X → Y} (hc : Continuous f) (hm : IsClosedMap f) (hf : FullyClosed f) :
    (largeFibres f).Countable := by
  by_contra hn
  let S := largeFibres f
  choose a b c ha hb hc' hab hac hbc using fun y : S ↦ y.property
  choose U V W hu hv hw hau hbv hcw huv huw hvw using
    fun y ↦ separate (hab y) (hac y) (hbc y)
  have h₁ (y : S) : y ∉ inside f S (U y) :=
    fun h' ↦ disjoint_left.mp (huv y) (inside_mem h' (hb y)) (hbv y)
  have h₂ (y : S) : y ∉ inside f S (V y) :=
    fun h' ↦ disjoint_left.mp (huv y) (hau y) (inside_mem h' (ha y))
  have hS : ¬(univ : Set S).Countable := by
    intro h'
    apply hn
    refine (h'.image (Subtype.val : S → Y)).mono ?_
    intro x hx
    exact ⟨⟨x, hx⟩, mem_univ _, rfl⟩
  obtain ⟨T, -, ht, hT⟩ := patch_clique h hc hf hm a ha U hu hau h₁ hS
  obtain ⟨D, hd, hD, hD'⟩ := patch_clique h hc hf hm b hb V hv hbv h₂ ht
  apply hD
  refine countable_independent hc hf c hc' W hw hcw D ?_
  intro x hx y hy he hyw
  have hy' := inside_mem hyw (ha y)
  have hyu := (hT x (hd hx) y (hd hy) he).resolve_left fun h' ↦
    disjoint_left.mp (huw x) (inside_mem h' (ha y)) hy'
  have hyv := (hD' x hx y hy he).resolve_left fun h' ↦
    disjoint_left.mp (hvw x) (inside_mem h' (ha y)) hy'
  exact disjoint_left.mp (huv y) (inside_mem hyu (ha x)) (inside_mem hyv (ha x))

end TopologyByExample.FullyClosedMaps
