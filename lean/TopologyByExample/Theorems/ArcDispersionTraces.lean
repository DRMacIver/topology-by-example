/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CountableDispersionSet
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Traces on a dispersion set distinguish endpoints of arcs

In an arbitrary space an embedded arc joining two points supplies open
neighbourhoods whose traces on that arc are disjoint. Every open subarc
meets a dispersion set. Together these facts distinguish the endpoints
using only the neighbourhood traces on the dispersion set.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Topology
open scoped unitInterval

namespace TopologyByExample.ArcDispersionTraces

variable {X : Type*} [TopologicalSpace X] {D : Set X}

/-- Each open neighbourhood of the initial point meets the dispersion set
on the arc. -/
private theorem meets {x y : X} (p : Path x y) (hp : IsEmbedding p)
    (hd : IsTotallyDisconnected Dᶜ) {U : Set X} (hu : IsOpen U) (hx : x ∈ U) :
    ∃ t : I, p t ∈ U ∧ p t ∈ D := by
  have h0 : (0 : I) ∈ p ⁻¹' U := by simpa using hx
  obtain ⟨a, b, h0w, hw, hs⟩ := exists_Icc_mem_subset_of_mem_nhds
    ((hu.preimage p.continuous).mem_nhds h0)
  by_contra hn
  have hsub : p '' Icc a b ⊆ Dᶜ := by
    rintro _ ⟨t, ht, rfl⟩
    exact fun e ↦ hn ⟨t, hs ht, e⟩
  have hsingle := hd _ hsub (isPreconnected_Icc.image p p.continuous.continuousOn)
  have hN : Icc a b ∈ 𝓝[≠] (0 : I) := mem_nhdsWithin_of_mem_nhds hw
  obtain ⟨t, ht, ht'⟩ := Filter.nonempty_of_mem (Filter.inter_mem hN self_mem_nhdsWithin)
  exact ht' (hp.injective (hsingle (mem_image_of_mem _ ht) (mem_image_of_mem _ h0w)))

/-- In an arc-connected space the traces of open neighbourhoods on any
dispersion set determine the point. No separation axiom is needed. -/
public theorem injective [ArcConnectedSpace X] (hd : IsTotallyDisconnected Dᶜ) :
    Function.Injective fun x : X ↦
      {s : Set D | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Subtype.val ⁻¹' U = s} := by
  intro x y he
  by_contra hn
  obtain ⟨p, hp⟩ := ArcConnectedSpace.exists_arc x y hn
  obtain ⟨A, B, ho, ho', ha, hb, hdis⟩ := t2_separation (zero_ne_one : (0 : I) ≠ 1)
  obtain ⟨U, hu, rfl⟩ := hp.isInducing.isOpen_iff.mp ho
  obtain ⟨V, hv, rfl⟩ := hp.isInducing.isOpen_iff.mp ho'
  have hx : x ∈ U := by simpa using ha
  have hy : y ∈ V := by simpa using hb
  have hw : ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      (Subtype.val : D → X) ⁻¹' W = Subtype.val ⁻¹' V := by
    exact (Set.ext_iff.mp he _).mpr ⟨V, hv, hy, rfl⟩
  obtain ⟨W, hw, hxw, htr⟩ := hw
  obtain ⟨t, ⟨ht, ht'⟩, hd'⟩ := meets p hp hd (hu.inter hw) ⟨hx, hxw⟩
  have htV : (⟨p t, hd'⟩ : D) ∈ Subtype.val ⁻¹' V := by rw [← htr]; exact ht'
  exact disjoint_left.mp hdis (show t ∈ p ⁻¹' U from ht) htV

/-- There are at most two to the continuum many possible trace families. -/
public theorem bound [ArcConnectedSpace X] [HasCountableDispersionSet X] :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
  obtain ⟨D, hD, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  calc
    Cardinal.mk X ≤ Cardinal.mk (Set (Set D)) := Cardinal.mk_le_of_injective (injective hd)
    _ = 2 ^ ((2 : Cardinal) ^ Cardinal.mk D) := by rw [Cardinal.mk_set, Cardinal.mk_set]
    _ ≤ 2 ^ ((2 : Cardinal) ^ Cardinal.aleph0) := Cardinal.power_le_power_left two_ne_zero
      (Cardinal.power_le_power_left two_ne_zero (Cardinal.le_aleph0_iff_set_countable.mpr hD))
    _ = 2 ^ Cardinal.continuum := by rw [Cardinal.two_power_aleph0]

assert_standard_axioms bound

end TopologyByExample.ArcDispersionTraces
