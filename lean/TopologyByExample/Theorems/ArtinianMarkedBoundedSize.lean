/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedBounded
import TopologyByExample.Theorems.ArtinianMarkedPeriodic
import Mathlib.Tactic.NormNum

/-!
# Uniform finite fibres away from finitely many markers

Finite fibres keep the cardinality and local size of an infinite
quotient. An isolated non-closed point prevents local injective
path connectedness.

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

/-- Properties common to two- and three-element fibres outside a finite
collection of singleton fibres. -/
structure Bounded (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    (n : ℕ) : Prop where
  /-- The prescribed quotient. -/
  quotient : Nonempty (SeparationQuotient Y ≃ₜ X)
  /-- The Artinian property is preserved. -/
  artinian : ArtinianSpace Y
  /-- Nontrivial fibres occur. -/
  not_t0 : ¬T0Space Y
  /-- The size is that of the quotient. -/
  size : #Y = #X
  /-- The topology is infinite. -/
  opens : ¬Finite (Opens Y)
  /-- The quotient detects second countability. -/
  second : SecondCountableTopology Y ↔ Countable X
  /-- The weight comparison is computed on the quotient. -/
  weight : WeightAtMostContinuum Y ↔ #X ≤ 𝔠
  /-- Local finiteness is unchanged. -/
  locallyFinite : LocallyFiniteSpace Y ↔ LocallyFiniteSpace X
  /-- Local countability is unchanged. -/
  locallyCountable : LocallyCountableSpace Y ↔ LocallyCountableSpace X
  /-- Pseudonormality is unchanged. -/
  pseudo : PseudonormalSpace Y ↔ PseudonormalSpace X
  /-- No cut points are created. -/
  cut : ¬HasCutPoint X → ¬HasCutPoint Y
  /-- A small isolated fibre prevents local injective path connectedness. -/
  paths : ¬LocallyInjectivelyPathConnectedSpace Y
  /-- The group cannot be countable. -/
  uncountable : ¬CountableHomeomorphismGroup Y
  /-- Each homeomorphism group is torsion exactly when the other is. -/
  torsion : TorsionHomeomorphismGroup X ↔ TorsionHomeomorphismGroup Y
  /-- Three-point fibres force noncommutativity. -/
  nonabelian : 3 ≤ n → ¬AbelianHomeomorphismGroup Y
  /-- Two-point fibres over a rigid base suffice for commutativity. -/
  abelian : n = 2 → RigidSpace X → AbelianHomeomorphismGroup Y

variable [T0Space X] [ArtinianSpace X] [Infinite X]

/-- Uniformly bounded nontrivial fibres with only finitely many exceptions. -/
theorem bounded (h : IndiscreteFibres m p) {n : ℕ} (hn : 2 ≤ n)
    (hm : ∀ x, m x ≠ 1 → m x = n) (hs : {x | m x = 1}.Finite) :
    Bounded X Y n := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  have h₂ : (2 : Cardinal.{u}) ≤ n := by exact_mod_cast hn
  have hb (x) : m x ≤ n := by
    by_cases hx : m x = 1
    · rw [hx]
      exact Cardinal.one_lt_two.le.trans h₂
    exact (hm _ hx).le
  have hf (x) : m x < ℵ₀ := (hb x).trans_lt natCast_lt_aleph0
  obtain ⟨e, he⟩ := hs.exists_notMem
  have he' : m e ≠ 1 := he
  have hX : ℵ₀ ≤ #X := aleph0_le_mk X
  refine ⟨⟨h.quotientHomeomorph⟩, h.artinian_iff.mpr inferInstance,
    fun hy ↦ he' (h.t0_iff.mp hy e), ?_, ?_, h.second_iff, h.weight_iff, ?_, ?_,
    pseudo_countable h (fun x ↦ (hf x).le), ?_, ?_, ?_, periodic_iff h hs hm hb,
    ?_, ?_⟩
  · exact le_antisymm ((h.cardinality_le hX).mpr
      ⟨le_rfl, fun x ↦ (hf x).le.trans hX⟩) (mk_le_of_surjective h.surjective)
  · intro hfin
    have := h.finiteOpens_iff.mp hfin
    exact _root_.not_finite X
  · rw [h.locallyFinite_iff]
    exact and_iff_left hf
  · rw [h.locallyCountable_iff]
    exact and_iff_left (fun x ↦ (hf x).le)
  · intro hx hy
    obtain ⟨_, x, hcut, -⟩ := h.cut_iff.mp hy
    exact hx ⟨x, hcut⟩
  · obtain ⟨_, _, hd, -⟩ := two_middle (X := X)
    obtain ⟨a, _, _, ha, hna, -⟩ := choose hd
    intro hl
    exact hna (h.local_paths_iff.mp hl a ha ((hf a).trans aleph0_lt_continuum)).1
  · intro hc
    have ht := finite_exceptions h
    have : Finite X := finite_univ_iff.mp ((hs.union ht).subset fun x _ ↦
      show m x = 1 ∨ m x ≠ 1 from em _)
    exact _root_.not_finite X
  · intro hn'
    apply nonabelian h (x := e)
    rw [hm e he']
    exact_mod_cast hn'
  rintro rfl _
  apply small_abelian h
  simpa using hb

end TopologyByExample.MarkedFibres.InfiniteBase
