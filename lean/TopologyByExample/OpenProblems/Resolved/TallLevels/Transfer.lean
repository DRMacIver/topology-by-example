/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TallLevels.Certificate
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
import Mathlib.Tactic

/-!
# Transferring the partial order to an ordinal type

Transport the relation supplied by the forcing principle along the
order isomorphism with a von Neumann ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TallLevels

open Set Filter Topology
open Cardinal hiding univ

open Forcing Forcing.TallOrder

/-- A partial order respecting ordinal comparison and with rich sets of predecessors. -/
structure System (o : Ordinal.{0}) where
  /-- The partial order. -/
  le : o.ToType → o.ToType → Prop
  refl : ∀ x, le x x
  trans : ∀ {x y z}, le x y → le y z → le x z
  ord : ∀ {x y}, le x y → x ≤ y
  meet : ∀ {x y z}, le z x → le z y →
    ∃ b, le b x ∧ le b y ∧ ∀ w, le w x → le w y → le w b
  reach : ∀ a, ∃ b, ∀ y, b ≤ y → ∀ F : Set o.ToType, F.Finite → F ⊆ Iio y →
    ∃ z, a < z ∧ z < y ∧ le z y ∧ ∀ t ∈ F, ¬ le z t

theorem transfer {o : Ordinal.{0}}
    (h : InModel (Set.univ : Set ZFSet.{0}) o.toZFSet) : Nonempty (System o) := by
  obtain ⟨p, _, hs, hd, he⟩ := h
  let e := toZFSetOrderIso o
  have hm (x : o.ToType) : (e x : ZFSet.{0}) ∈ o.toZFSet := (e x).property
  let L (x y : o.ToType) := Rel p (e x) (e y)
  refine ⟨L, fun x ↦ hs.refl (hd.symm ▸ hm x), fun h₁ h₂ ↦ hs.trans h₁ h₂,
    fun h₁ ↦ toZFSetOrderIso_subset_iff.mp (hs.ord h₁), ?_, fun a ↦ ?_⟩
  · intro x y z h₁ h₂
    obtain ⟨b, hb, hb', hh⟩ := hs.glb h₁ h₂
    obtain ⟨t, rfl⟩ := exists_toZFSetOrderIso_eq (hs.ends hb).1
    exact ⟨t, hb, hb', fun w ↦ hh (e w)⟩
  obtain ⟨d, hd, h⟩ := he _ (hm a)
  obtain ⟨b, rfl⟩ := exists_toZFSetOrderIso_eq hd
  refine ⟨b, fun y hy F hf hF ↦ ?_⟩
  let S := (fun t ↦ (e t : ZFSet.{0})) '' F
  obtain ⟨B, hb, hfin, hmem⟩ := exists_isFiniteIn_of_finite (M := Set.univ)
    (K := S) (hf.image _) fun _ _ ↦ Set.mem_univ _
  have sub : B ⊆ (e y : ZFSet.{0}) := by
    intro t ht
    obtain ⟨v, hv, rfl⟩ := (hmem t).mp ht
    exact toZFSetOrderIso_mem_iff.mpr (hF hv)
  obtain ⟨z, hz, h₁, h₂, h₃⟩ := h _ (hm y) (toZFSetOrderIso_subset_iff.mpr hy) B hb sub hfin
  obtain ⟨w, rfl⟩ := exists_toZFSetOrderIso_eq ((ZFSet.isOrdinal_toZFSet o).subset_of_mem
    (hm y) hz)
  exact ⟨w, toZFSetOrderIso_mem_iff.mp h₁, toZFSetOrderIso_mem_iff.mp hz, h₂,
    fun t ht ↦ h₃ _ ((hmem _).mpr ⟨t, ht, rfl⟩)⟩

end TopologyByExample.OpenProblems.Resolved.TallLevels
