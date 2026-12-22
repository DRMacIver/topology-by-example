/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NetworkPiCharacter
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.FiniteT0

/-!
# Convergent sequences from countable character on a dense set

An infinite neighbourhood at each stage of a countable decreasing local basis
allows an injective sequence converging to its centre. In the absence of such
sequences the points of countable character have finite neighbourhoods. In a
semiregular Baire space with a σ-locally finite network these points are dense.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.NetworkSequences

variable {X : Type*} [TopologicalSpace X]

/-- At a point of countable character, infinite neighbourhoods give an injective
sequence converging to that point. -/
theorem sequence_at {x : X} (hc : (𝓝 x).IsCountablyGenerated)
    (hi : ∀ U ∈ 𝓝 x, U.Infinite) : ∃ f : ℕ → X, Function.Injective f ∧ Tendsto f atTop (𝓝 x) := by
  obtain ⟨B, hb⟩ := (𝓝 x).exists_antitone_basis
  have step (n : ℕ) (g : ∀ i : ℕ, i < n → X) :
      ∃ y ∈ B n, ∀ i (h : i < n), y ≠ g i h := by
    obtain ⟨y, hy, hne⟩ :=
      ((hi _ (hb.mem n)).sdiff (finite_range (fun j : Fin n ↦ g j j.isLt))).nonempty
    exact ⟨y, hy, fun i h he ↦ hne ⟨⟨i, h⟩, he.symm⟩⟩
  choose pick hmem hne using step
  let f : ℕ → X := wellFounded_lt.fix pick
  have hf (n : ℕ) : f n = pick n (fun i _ ↦ f i) := wellFounded_lt.fix_eq pick n
  have hdiff {m n : ℕ} (h : m < n) : f n ≠ f m := by
    rw [hf n]
    exact hne _ _ m h
  refine ⟨f, fun m n he ↦ le_antisymm (le_of_not_gt (fun h ↦ hdiff h he))
    (le_of_not_gt (fun h ↦ hdiff h he.symm)), hb.tendsto fun n ↦ ?_⟩
  rw [hf n]
  exact hmem _ _

/-- Without injective convergent sequences, each point of countable character
has a finite neighbourhood. -/
theorem finite_mem {x : X} (hc : (𝓝 x).IsCountablyGenerated)
    (hn : ¬HasNontrivialConvergentSequence X) : ∃ U ∈ 𝓝 x, U.Finite := by
  by_contra! h
  obtain ⟨f, hf, ht⟩ := sequence_at hc h
  exact hn ⟨f, x, hf, ht⟩

/-- First countability in the absence of injective convergent sequences implies
local finiteness. -/
theorem locallyFinite [FirstCountableTopology X] (hn : ¬HasNontrivialConvergentSequence X) :
    LocallyFiniteSpace X :=
  ⟨fun _ ↦ finite_mem inferInstance hn⟩

variable [BaireSpace X] [SemiregularSpace X] [SigmaLocallyFiniteNetwork X]

/-- A finite nonempty open set can be found inside any nonempty open set
when there is no injective convergent sequence. -/
theorem finite_open (hn : ¬HasNontrivialConvergentSequence X) {U : Set X}
    (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ V : Set X, V ⊆ U ∧ IsOpen V ∧ V.Nonempty ∧ V.Finite := by
  obtain ⟨x, hx, hc⟩ := NetworkPiCharacter.dense.inter_open_nonempty U hu hne
  obtain ⟨W, hw, hf⟩ := finite_mem hc hn
  exact ⟨U ∩ interior W, inter_subset_left, hu.inter isOpen_interior,
    ⟨x, hx, mem_interior_iff_mem_nhds.mpr hw⟩, hf.subset (inter_subset_right.trans interior_subset)⟩

/-- Every nonempty open T₀ subspace contains an isolated point of the ambient space. -/
theorem isolated_in_open (hn : ¬HasNontrivialConvergentSequence X) {U : Set X}
    [T0Space U] (hu : IsOpen U) (hne : U.Nonempty) : ∃ x ∈ U, IsOpen ({x} : Set X) := by
  obtain ⟨V, hvu, hv, hne', hf⟩ := finite_open hn hu hne
  have : Finite V := hf.to_subtype
  have : T0Space V := (IsEmbedding.inclusion hvu).t0Space
  obtain ⟨x, hx⟩ :=
    (FiniteT0.hasIsolatedPoint_iff_nonempty.mpr hne'.to_subtype).exists_isOpen_singleton
  exact ⟨x, hvu x.property, by simpa only [image_singleton] using hv.isOpenMap_subtypeVal _ hx⟩

/-- Under T₀ separation the isolated points are dense. -/
theorem dense_isolated [T0Space X] (hn : ¬HasNontrivialConvergentSequence X) :
    Dense {x : X | IsOpen ({x} : Set X)} :=
  fun x ↦ mem_closure_iff.mpr fun _ hu hx ↦ isolated_in_open hn hu ⟨x, hx⟩

/-- A nonempty semiregular T₀ Baire space without isolated points and with
a σ-locally finite network contains an injective convergent sequence. -/
theorem sequence [T0Space X] (hne : ¬IsEmpty X) (hi : ¬HasIsolatedPoint X) :
    HasNontrivialConvergentSequence X := by
  by_contra hn
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  obtain ⟨y, _, hy⟩ := isolated_in_open hn isOpen_univ ⟨x, mem_univ x⟩
  exact hi ⟨y, hy⟩

end TopologyByExample.NetworkSequences
