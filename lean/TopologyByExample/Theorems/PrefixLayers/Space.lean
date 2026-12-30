/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# Layers indexed by finite binary strings, with one extra point per branch

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrefixLayers

noncomputable section

open Function

variable {I K : Type} [TopologicalSpace K]

/-- Codes for the branches together with the part of each layer a
neighbourhood of the branch point sees. -/
structure Diagram (I K : Type) [TopologicalSpace K] where
  /-- The word of length `n` on the branch of `i`. -/
  key : I → ℕ → List Bool
  /-- The `n`th word has length `n`. -/
  length : ∀ i n, (key i n).length = n
  /-- Distinct branches eventually have distinct words. -/
  split : ∀ i j, i ≠ j → ∃ m, ∀ n ≥ m, key i n ≠ key j n
  /-- The part of each layer on its branch that a tip sees. -/
  region : I → Set K
  /-- Regions are clopen. -/
  clopen : ∀ i, IsClopen (region i)
  /-- Regions are nonempty. -/
  meets : ∀ i, (region i).Nonempty

namespace Diagram

/-- The extra points are called tips. Each finite string indexes a
copy of the space K. -/
inductive Space (d : Diagram I K) where
  | tip (i : I)
  | layer (s : List Bool) (x : K)

open Space

variable (d : Diagram I K)

/-- A copy of K at a finite string. -/
def fibre (s : List Bool) : K → d.Space := layer s

theorem fibre_injective (s : List Bool) : Injective (d.fibre s) :=
  fun _ _ h ↦ (layer.inj h).2

/-- A tail condition asks for the entire chosen region in every
sufficiently late layer on a branch. -/
def Tail (i : I) (U : Set d.Space) : Prop :=
  ∀ᶠ n in atTop, ∀ x ∈ d.region i, d.fibre (d.key i n) x ∈ U

instance : TopologicalSpace d.Space where
  IsOpen U := (∀ s, IsOpen (d.fibre s ⁻¹' U)) ∧ (∀ i, tip i ∈ U → d.Tail i U)
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ _ _ ↦ trivial⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun s ↦ (hu.1 s).inter (hv.1 s), fun i h ↦ ?_⟩
    exact ((hu.2 i h.1).and (hv.2 i h.2)).mono fun _ e x hx ↦ ⟨e.1 x hx, e.2 x hx⟩
  isOpen_sUnion S hS := by
    constructor
    · intro s
      rw [preimage_sUnion]
      exact isOpen_iUnion fun U ↦ isOpen_iUnion fun h ↦ (hS U h).1 s
    intro i h
    obtain ⟨U, hU, hu⟩ := mem_sUnion.mp h
    exact ((hS U hU).2 i hu).mono fun _ h x hx ↦ mem_sUnion_of_mem (h x hx) hU

theorem open_iff {U : Set d.Space} :
    IsOpen U ↔ (∀ s, IsOpen (d.fibre s ⁻¹' U)) ∧ (∀ i, tip i ∈ U → d.Tail i U) := Iff.rfl

theorem continuous_fibre (s : List Bool) : Continuous (d.fibre s) :=
  continuous_def.mpr fun _ h ↦ ((d.open_iff).mp h).1 s

theorem open_fibre (s : List Bool) : IsOpenMap (d.fibre s) := by
  intro U hu
  refine d.open_iff.mpr ⟨fun r ↦ ?_, fun i hi ↦ ?_⟩
  · by_cases h : r = s
    · subst r
      rwa [preimage_image_eq _ (d.fibre_injective s)]
    have : d.fibre r ⁻¹' (d.fibre s '' U) = ∅ :=
      eq_empty_of_forall_notMem fun _ ⟨_, _, e⟩ ↦ h (layer.inj e).1.symm
    rw [this]
    exact isOpen_empty
  rcases hi with ⟨x, _, h⟩
  cases h

theorem trace_closed {F : Set d.Space} (hf : IsClosed F) (s) :
    IsClosed (d.fibre s ⁻¹' F) := hf.preimage (d.continuous_fibre s)

theorem tail_misses {F : Set d.Space} (hf : IsClosed F) (i : I) (hi : tip i ∉ F) :
    d.Tail i Fᶜ := (d.open_iff.mp hf.isOpen_compl).2 i hi

end Diagram

end

end TopologyByExample.PrefixLayers
