/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondCovers.Stages
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Countable tightness in the diamond argument

Every point lies in the closure of a bounded part of a fixed dense sequence.
Only countably many members of a discrete family of closed sets can meet
any one such closure, by applying the stationary obstruction to a subfamily.
This gives an ω₁-indexing without assuming anything about the size of the
power set of ω₁.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.DiamondCovers

open Set Cardinal Topology Order SpecialAronszajn OrdinalCombinatorics

universe u

variable {X : Type u} [TopologicalSpace X]

open DiamondMetaLindelof

/-- Countable tightness places every point in the closure of an initial segment. -/
theorem closure_stage [ht : CountablyTightSpace X] {d : Stage → X}
    (hd : DenseRange d) (x : X) : ∃ b, x ∈ closure (d '' Iio b) := by
  obtain ⟨C, hs, hc, hx⟩ := ht.out (range d) x (hd x)
  have : Countable C := hc
  choose e he using fun y : C ↦ (show ∃ a, d a = y.val from hs y.property)
  obtain ⟨b, hb⟩ := bounded (countable_range e)
  exact ⟨b, closure_mono (show C ⊆ d '' Iio b from fun y hy ↦
    ⟨e ⟨y, hy⟩, hb (mem_range_self _), he _⟩) hx⟩

/-- It suffices to count neighbourhoods of the elements of the dense family. -/
theorem countable_on [CountablyTightSpace X] {d : Stage → X} (hd : DenseRange d)
    {I : Type*} {W : I → Set X} (ho : ∀ i, IsOpen (W i))
    (hc : ∀ a, {i | d a ∈ W i}.Countable) (x : X) : {i | x ∈ W i}.Countable := by
  obtain ⟨b, hb⟩ := closure_stage hd x
  refine ((countable_Iio b).biUnion fun a _ ↦ hc a).mono fun i hi ↦ ?_
  obtain ⟨_, h, a, ha, rfl⟩ := mem_closure_iff.mp hb (W i) (ho i) hi
  exact mem_iUnion₂.mpr ⟨a, ha, h⟩

variable [CountablyParacompactSpace X]

/-- Only countably many members of a discrete family of closed sets can meet
the closure of any fixed initial segment of the sequence. -/
theorem countable_meeting (h : AllGuesses) (d : Stage → X) {I : Type u}
    {C : I → Set X} (hc : ∀ i, IsClosed (C i)) (hC : DiamondMetaLindelof.IsDiscreteFamily C)
    (b : Stage) :
    {i | (C i ∩ closure (d '' Iio b)).Nonempty}.Countable := by
  let A := {i | (C i ∩ closure (d '' Iio b)).Nonempty}
  by_contra hn
  have hl : ℵ₁ ≤ #A := aleph_one_le_iff.mpr
    (lt_of_not_ge (fun hle ↦ hn (le_aleph0_iff_set_countable.mp hle)))
  obtain ⟨e⟩ : Nonempty (Stage ↪ A) := by
    rw [← lift_mk_le', stages]
    simpa using hl
  let f := Subtype.val ∘ e
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  have hF : DiamondMetaLindelof.IsDiscreteFamily (C ∘ f) := by
    intro x
    obtain ⟨U, hu, hx, hU⟩ := hC x
    exact ⟨U, hu, hx, fun _ ha _ hb ↦ hf (hU ha hb)⟩
  obtain ⟨E, hE, he⟩ := not_isStationary_iff.mp
    (not_isStationary_meeting (ch_of_guesses h) h d (fun i ↦ hc (f i)) hF)
  obtain ⟨a, ha, hba⟩ := hE.isCofinal b
  obtain ⟨x, hx, hx'⟩ := (e a).property
  exact disjoint_left.mp he ⟨a, le_rfl, x, hx,
    closure_mono (image_mono (Iio_subset_Iio hba)) hx'⟩ ha

variable [CountablyTightSpace X]

/-- A discrete family of nonempty closed sets admits an injection into ω₁. -/
theorem embed_family (h : AllGuesses) {d : Stage → X} (hd : DenseRange d)
    {I : Type u} {C : I → Set X} (hc : ∀ i, IsClosed (C i)) (hn : ∀ i, (C i).Nonempty)
    (hC : DiamondMetaLindelof.IsDiscreteFamily C) : Nonempty (I ↪ Stage) := by
  choose x hx using hn
  choose b hb using fun i ↦ closure_stage hd (x i)
  refine embed_of_countable_fibres b fun a ↦ (countable_meeting h d hc hC a).mono ?_
  rintro i (rfl : b i = a)
  exact ⟨x i, hx i, hb i⟩

/-- Diamond on all stationary subsets of ω₁ suffices for meta-Lindelöfness
under countable tightness, countable paracompactness and submetacompactness,
provided density is at most the continuum. -/
theorem metaLindelof_of_tight [SubmetacompactSpace X] (h : AllGuesses)
    (hs : Cardinals.density X ≤ 𝔠) : MetaLindelofSpace X := by
  refine metaLindelof_of_expansions (ch_of_guesses h) ?_ hs
  intro d hd I C G hc hn hC ho hG
  obtain ⟨e⟩ := embed_family h hd hc hn hC
  refine expansion_of_embedding ?_ e hc hC ho hG
  intro F U hf hF hu hU
  exact expansion_of_test (ch_of_guesses h) h
    (fun _ hw ↦ countable_on hd hw) hf hF hu hU

/-- The stationary systems version, with no additional cardinal arithmetic assumption. -/
theorem metaLindelof [SubmetacompactSpace X] (h : DiamondForStationarySystems)
    (hs : Cardinals.density X ≤ 𝔠) : MetaLindelofSpace X :=
  metaLindelof_of_tight (guesses_of_stat h) hs

end TopologyByExample.DiamondCovers
