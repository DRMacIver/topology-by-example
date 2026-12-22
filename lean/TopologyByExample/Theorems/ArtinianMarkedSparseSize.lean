/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedSparse
public import TopologyByExample.Theorems.ArtinianMarkedBounded
public import TopologyByExample.Theorems.ArtinianMarkedLayers
import Mathlib.Tactic.NormNum

/-!
# Exceptional fibres over an infinite quotient with a finite group

When finitely many fibres have a common finite size and all others
are singletons, the cardinal bounds and the finiteness of the group
are unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

/-- Common conclusions for a nonempty finite collection of exceptional
fibres over an infinite quotient with finite homeomorphism group. -/
structure Sparse (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    (n : ℕ) : Prop where
  /-- The prescribed T₀ quotient. -/
  quotient : Nonempty (SeparationQuotient Y ≃ₜ X)
  /-- The Artinian property on the total space. -/
  artinian : ArtinianSpace Y
  /-- The T₀ property fails. -/
  not_t0 : ¬T0Space Y
  /-- The underlying size is unchanged. -/
  size : #Y = #X
  /-- Finitely many open sets would force a finite quotient. -/
  opens : ¬Finite (Opens Y)
  /-- Second countability requires the quotient to be countable. -/
  second : SecondCountableTopology Y ↔ Countable X
  /-- Weight corresponds to the size of the quotient. -/
  weight : WeightAtMostContinuum Y ↔ #X ≤ 𝔠
  /-- Local finiteness passes in both directions. -/
  locallyFinite : LocallyFiniteSpace Y ↔ LocallyFiniteSpace X
  /-- Local countability passes in both directions. -/
  locallyCountable : LocallyCountableSpace Y ↔ LocallyCountableSpace X
  /-- Pseudonormality is unchanged. -/
  pseudo : PseudonormalSpace Y ↔ PseudonormalSpace X
  /-- A cut point projects to one of the quotient. -/
  cut : ¬HasCutPoint X → ¬HasCutPoint Y
  /-- Local injective path connectedness fails. -/
  paths : ¬LocallyInjectivelyPathConnectedSpace Y
  /-- Finiteness of the quotient group suffices. -/
  group : FiniteHomeomorphismGroup Y
  /-- Three-element fibres supply noncommuting permutations. -/
  nonabelian : 3 ≤ n → ¬AbelianHomeomorphismGroup Y
  /-- Independent transpositions over a rigid quotient commute. -/
  abelian : n = 2 → RigidSpace X → AbelianHomeomorphismGroup Y

variable [T0Space X] [ArtinianSpace X] [Infinite X] [FiniteHomeomorphismGroup X]

/-- A finite nonempty exceptional set with a constant finite size on it. -/
theorem sparse (h : IndiscreteFibres m p) {n : ℕ} (hn : 2 ≤ n)
    (hm : ∀ x, m x ≠ 1 → m x = n) (hs : {x | m x ≠ 1}.Finite)
    {e : X} (he : m e ≠ 1) : Sparse X Y n := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  have h₂ : (2 : Cardinal.{u}) ≤ n := by exact_mod_cast hn
  have hb (x) : m x ≤ n := by
    by_cases hx : m x = 1
    · exact hx.trans_le (Cardinal.one_lt_two.le.trans h₂)
    exact (hm _ hx).le
  have hf (x) : m x < ℵ₀ := (hb x).trans_lt natCast_lt_aleph0
  have hX := aleph0_le_mk X
  refine ⟨⟨h.quotientHomeomorph⟩, h.artinian_iff.mpr inferInstance,
    fun hy ↦ he (h.t0_iff.mp hy e), ?_, ?_, h.second_iff, h.weight_iff,
    h.locallyFinite_iff.trans (and_iff_left hf),
    h.locallyCountable_iff.trans (and_iff_left (fun x ↦ (hf x).le)),
    pseudo_countable h (fun x ↦ (hf x).le), no_cut h, ?_, group_finite h hs hf, ?_, ?_⟩
  · exact le_antisymm ((h.cardinality_le hX).mpr
      ⟨le_rfl, fun x ↦ (hf x).le.trans hX⟩) (mk_le_of_surjective h.surjective)
  · intro hfin
    have := h.finiteOpens_iff.mp hfin
    exact _root_.not_finite X
  · obtain ⟨_, _, hd, -⟩ := two_middle (X := X)
    obtain ⟨a, _, _, ha, hna, -⟩ := choose hd
    intro hl
    exact hna (h.local_paths_iff.mp hl a ha ((hf a).trans aleph0_lt_continuum)).1
  · intro hn'
    apply nonabelian h (x := e)
    rw [hm _ he]
    exact_mod_cast hn'
  rintro rfl _
  apply small_abelian h
  simpa using hb

end TopologyByExample.MarkedFibres.InfiniteBase
