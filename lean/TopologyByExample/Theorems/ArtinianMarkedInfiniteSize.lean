/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.ArtinianMarkedInfinite
import Mathlib.Tactic.NormNum

/-!
# Size and group properties of marked infinite spaces

The largest fibre determines the absolute and local cardinal tests
together with the corresponding tests on the quotient. Countable
fibres preserve pseudonormality in both directions.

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

/-- Conclusions independent of the placement of exceptional fibres. -/
structure Large (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    (κ : Cardinal.{u}) : Prop where
  /-- The prescribed Kolmogorov quotient. -/
  quotient : Nonempty (SeparationQuotient Y ≃ₜ X)
  /-- The Artinian property is preserved. -/
  artinian : ArtinianSpace Y
  /-- There are indistinguishable pairs. -/
  not_t0 : ¬T0Space Y
  /-- The larger of the quotient size and the fibre size. -/
  size : #Y = max #X κ
  /-- Infinite quotient implies an infinite topology. -/
  opens : ¬Finite (Opens Y)
  /-- A countable base amounts to a countable quotient. -/
  second : SecondCountableTopology Y ↔ Countable X
  /-- Weight is bounded by the continuum exactly when the quotient is. -/
  weight : WeightAtMostContinuum Y ↔ #X ≤ 𝔠
  /-- Local finiteness fails at each infinite fibre. -/
  not_locallyFinite : ¬LocallyFiniteSpace Y
  /-- Local countability requires local countability of the quotient
  and countability of each fibre. -/
  locallyCountable : LocallyCountableSpace Y ↔ LocallyCountableSpace X ∧ κ ≤ ℵ₀
  /-- No new cut point is introduced. -/
  cut : ¬HasCutPoint X → ¬HasCutPoint Y
  /-- An infinite fibre forces noncommutativity. -/
  nonabelian : ¬AbelianHomeomorphismGroup Y
  /-- An infinite fibre gives permutations of infinite order. -/
  nontorsion : ¬TorsionHomeomorphismGroup Y
  /-- Pseudonormality is unchanged when the fibres are countable. -/
  pseudo_countable : κ ≤ ℵ₀ → (PseudonormalSpace Y ↔ PseudonormalSpace X)

variable [ArtinianSpace X]

/-- Countable fibres preserve pseudonormality across the quotient. -/
theorem pseudo_countable (h : IndiscreteFibres m p) (hm : ∀ x, m x ≤ ℵ₀) :
    PseudonormalSpace Y ↔ PseudonormalSpace X := by
  have i : IndiscreteFibres (fun _ ↦ 1) (id : X → X) :=
    ⟨IsInducing.id, surjective_id, fun x ↦ mk_singleton x⟩
  rw [h.pseudonormal_iff, i.pseudonormal_iff]
  exact ⟨fun H x y z hx hy hc _ ↦ H x y z hx hy hc (fun a _ ↦ hm a),
    fun H x y z hx hy hc _ ↦ H x y z hx hy hc (fun _ _ ↦ one_le_aleph0)⟩

variable [T0Space X] [Infinite X]

/-- All the size and group conclusions from a largest infinite fibre. -/
theorem large (h : IndiscreteFibres m p) {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ)
    (hb : ∀ x, m x ≤ κ) {e : X} (he : m e = κ) : Large X Y κ := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  have hl : ℵ₀ ≤ m e := hk.trans_eq he.symm
  obtain ⟨hn, ht⟩ := h.infinite_actions hl
  refine ⟨⟨h.quotientHomeomorph⟩, h.artinian_iff.mpr inferInstance, ?_, ?_, ?_,
    h.second_iff, h.weight_iff, ?_, ?_, ?_, hn, ht, ?_⟩
  · intro hy
    exact one_lt_aleph0.not_ge (hl.trans_eq (h.t0_iff.mp hy e))
  · exact le_antisymm ((h.cardinality_le (hk.trans (le_max_right _ _))).mpr
      ⟨le_max_left _ _, fun x ↦ (hb x).trans (le_max_right _ _)⟩)
      (max_le (mk_le_of_surjective h.surjective) (he.symm.trans_le (h.fibre_le e)))
  · intro hfin
    have := h.finiteOpens_iff.mp hfin
    exact _root_.not_finite X
  · exact fun hf ↦ hl.not_gt ((h.locallyFinite_iff.mp hf).2 e)
  · rw [h.locallyCountable_iff]
    exact and_congr_right fun _ ↦ ⟨fun hh ↦ he.symm.trans_le (hh e),
      fun hh x ↦ (hb x).trans hh⟩
  · intro hx hy
    obtain ⟨_, x, hn, -⟩ := h.cut_iff.mp hy
    exact hx ⟨x, hn⟩
  intro hc
  exact pseudo_countable h fun x ↦ (hb x).trans hc

end TopologyByExample.MarkedFibres.InfiniteBase
