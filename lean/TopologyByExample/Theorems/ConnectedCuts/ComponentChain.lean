/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.CountableDescent
public import Mathlib.Topology.Connected.Clopen

/-!
# Component separation by a well-ordered sequence

The intrinsic certificate uses only relatively closed and relatively
clopen subsets of the original subspace. For convenience a sequence
is defined on all ordinals, but only its terms up to and including the
specified countable endpoint enter the certificate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Components

open Order
open scoped Ordinal

variable {X : Type*} [TopologicalSpace X]

/-- A descent to a relatively closed set through the marked point.
Only the initial segment up to the given ordinal is constrained. -/
structure Descent (Y : Set X) (x : X) (a : Ordinal.{0}) (S : Ordinal.{0} → Set X) : Prop where
  initial : S 0 = Y
  keeps : ∀ i ≤ a, x ∈ S i
  closed : ∀ i ≤ a, IsClosed (Subtype.val ⁻¹' S i : Set Y)
  step : ∀ i < a, S (succ i) ⊆ S i ∧ IsClopen (Subtype.val ⁻¹' S (succ i) : Set (S i))
  limit : ∀ i ≤ a, IsSuccLimit i → S i = ⋂ j < i, S j

variable {Y : Set X} {x y : X} {a : Ordinal.{0}} {S : Ordinal.{0} → Set X}

theorem Descent.survives (h : Descent Y x a S) :
    ∀ i ≤ a, connectedComponentIn Y x ⊆ S i := by
  intro i
  induction i using Ordinal.limitRecOn with
  | zero =>
    intro _
    rw [h.initial]
    exact connectedComponentIn_subset _ _
  | add_one i ih =>
    change succ i ≤ a → connectedComponentIn Y x ⊆ S (succ i)
    intro hi
    have hia := succ_le_iff.mp hi
    have hs := ih hia.le
    have hc : IsPreconnected (Subtype.val ⁻¹' connectedComponentIn Y x : Set (S i)) := by
      apply IsInducing.subtypeVal.isPreconnected_image.mp
      rw [Subtype.image_preimage_coe, inter_eq_right.mpr hs]
      exact isPreconnected_connectedComponentIn
    have hx : x ∈ Y := h.initial ▸ h.keeps 0 zero_le
    have hk := hc.subset_isClopen (h.step i hia).2
      ⟨⟨x, h.keeps i hia.le⟩, mem_connectedComponentIn hx, h.keeps _ hi⟩
    exact fun z hz ↦ hk (show (⟨z, hs hz⟩ : S i) ∈ Subtype.val ⁻¹' connectedComponentIn Y x
      from hz)
  | limit i hlim ih =>
    intro hi
    rw [h.limit i hi hlim]
    exact fun _ hz ↦ mem_iInter₂.mpr fun j hj ↦ ih j hj (hj.le.trans hi) hz

theorem chain_iff [SecondCountableTopology X] (hx : x ∈ Y) :
    y ∉ connectedComponentIn Y x ↔
      ∃ a < ω₁, ∃ S, Descent Y x a S ∧ y ∉ S a := by
  constructor
  · intro hy
    obtain ⟨i, hi, he⟩ := component_at_countable hx
    refine ⟨i, hi, stage Y x, ⟨stage_zero Y x, fun j _ ↦ (tests_system Y x).kept hx j,
      fun j _ ↦ stage_closed Y x j, fun j _ ↦
        ⟨stage_anti Y x (le_succ j), stage_clopen Y x j⟩, fun _ _ ↦ stage_limit Y x⟩, ?_⟩
    exact he.symm ▸ hy
  rintro ⟨i, _, T, hd, hy⟩ h
  exact hy (hd.survives i le_rfl h)

end Components

end TopologyByExample.ConnectedCuts
