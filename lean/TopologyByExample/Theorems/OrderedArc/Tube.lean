/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Compactness.Compact
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Thickening a family of sets ordered by returns

A compact set of space-time points on which the map always
advances the time has an open neighbourhood with the same
property. On short intervals use one open set of positions
for all times.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.OrderedArc

open scoped unitInterval

variable {X : Type} [TopologicalSpace X] {O : Set X} {f : X → X}
  {V G : Set (I × X)}

/-- Every return goes strictly forward in the prescribed time. -/
def OrderedBy (f : X → X) (G : Set (I × X)) : Prop :=
  ∀ a ∈ G, ∀ b ∈ G, f a.2 = b.2 → a.1 < b.1

/-- Thicken all time slices together, retaining strict order even
between different slices. -/
theorem OrderedBy.thicken [T2Space X] (h : OrderedBy f G) (hc : IsCompact G) (hf : Continuous f)
    (ho : IsOpen O) (hs : ∀ p ∈ G, p.2 ∈ O) :
    ∃ V : Set (I × X), IsOpen V ∧ G ⊆ V ∧ (∀ p ∈ V, p.2 ∈ O) ∧ OrderedBy f V := by
  let R : Set ((I × X) × (I × X)) := {p | f p.1.2 = p.2.2 ∧ p.2.1 ≤ p.1.1}
  have hr : IsClosed R := (isClosed_eq (hf.comp continuous_fst.snd) continuous_snd.snd).inter
    (isClosed_le continuous_snd.fst continuous_fst.fst)
  have hd : G ×ˢ G ⊆ Rᶜ :=
    fun p hp he ↦ (h p.1 hp.1 p.2 hp.2 he.1).not_ge he.2
  obtain ⟨U, W, hu, hw, hU, hW, hd'⟩ :=
    generalized_tube_lemma hc hc hr.isOpen_compl hd
  refine ⟨(U ∩ W) ∩ Prod.snd ⁻¹' O, (hu.inter hw).inter (ho.preimage continuous_snd),
    fun p hp ↦ ⟨⟨hU hp, hW hp⟩, hs p hp⟩, fun _ hp ↦ hp.2, ?_⟩
  intro a ha b hb hab
  exact lt_of_not_ge fun hba ↦ hd' (show (a, b) ∈ U ×ˢ W from ⟨ha.1.1, hb.1.2⟩) ⟨hab, hba⟩

/-- One slice can be enlarged uniformly in the time and position
coordinates. -/
theorem open_slice (hv : IsOpen V) (hc : IsCompact G) (h : G ⊆ V) (t : I) :
    ∃ U : Set I, ∃ S : Set X, IsOpen U ∧ t ∈ U ∧ IsOpen S ∧ U ×ˢ S ⊆ V ∧
      ∀ x, (t, x) ∈ G → x ∈ S := by
  let D := Prod.snd '' (G ∩ Prod.fst ⁻¹' {t})
  have hd : IsCompact D :=
    (hc.inter_right (isClosed_singleton.preimage continuous_fst)).image continuous_snd
  have hsub : {t} ×ˢ D ⊆ V := by
    rintro ⟨u, x⟩ ⟨hu, ⟨v, y⟩, ⟨hy, hv⟩, hx⟩
    change u = t at hu
    change v = t at hv
    change y = x at hx
    subst u v x
    exact h hy
  obtain ⟨U, S, hu, hs, hU, hS, hv'⟩ :=
    generalized_tube_lemma isCompact_singleton hd hv hsub
  exact ⟨U, S, hu, hU rfl, hs, hv', fun x hx ↦ hS ⟨(t, x), ⟨hx, rfl⟩, rfl⟩⟩

assert_standard_axioms OrderedBy.thicken

end TopologyByExample.FixedPointIndex.OrderedArc
