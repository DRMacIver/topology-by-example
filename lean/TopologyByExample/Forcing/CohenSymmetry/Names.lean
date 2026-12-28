/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AddOmegaTwo.Closed
public import TopologyByExample.Forcing.CohenSymmetry.Bounds
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Preservation.Antichains
import TopologyByExample.Forcing.HighSplitting.Support

/-!
# Countable supports for Cohen names

A nice name is represented by a function assigning an antichain to each
element of a ground set. For a countable ground set both the list of
witnesses and the support are countable in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ D F p d i m b : ZFSet.{u}}

/-- The conditions occurring as witnesses in the antichains of a nice name. -/
def witnesses (F : ZFSet.{u}) := ZFSet.sUnion (ran F)

/-- First coordinates of all bit assignments by the given family of conditions. -/
def coordinates (W : ZFSet.{u}) := dom (dom (ZFSet.sUnion W))

/-- The Cohen support of an antichain representation. -/
def support (F : ZFSet.{u}) := coordinates (witnesses F)

/-- Characterisation by actual occurrences, independent of unused coordinates. -/
theorem mem_coordinates {W : ZFSet.{u}} :
    i ∈ coordinates W ↔ ∃ p ∈ W, ∃ m b, ZFSet.pair (ZFSet.pair i m) b ∈ p := by
  simp only [coordinates, mem_dom, ZFSet.mem_sUnion]
  exact ⟨fun ⟨m, b, p, hp, h⟩ ↦ ⟨p, hp, m, b, h⟩,
    fun ⟨p, hp, m, b, h⟩ ↦ ⟨m, b, p, hp, h⟩⟩

/-- The coordinate set of an internal family belongs to the model. -/
theorem coordinates_mem {W : ZFSet.{u}} (hw : W ∈ M) : coordinates W ∈ M :=
  dom_mem (dom_mem (sUnion_mem hw))

/-- A bit assignment of a condition has a valid coordinate, integer and value. -/
theorem bit_bounds (hk : κ ∈ M) (hp : p ∈ (cohenPoset M κ hk).P)
    (h : ZFSet.pair (ZFSet.pair i m) b ∈ p) : (i ∈ κ ∧ m ∈ ZFSet.omega) ∧ b ∈ zfNat 2 := by
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_mem_prod.mp (((mem_cohenPoset_P hk).mp hp).2.1 h)
  exact ⟨ZFSet.pair_mem_prod.mp h₁, h₂⟩

/-- The coordinates of a countable family of finite conditions are countable. -/
theorem coordinates_countable (hk : κ ∈ M) {W : ZFSet.{u}} (hw : W ∈ M)
    (hc : IsCountableIn M W) (hsub : W ⊆ (cohenPoset M κ hk).P) :
    coordinates W ∈ cntSubsetsIn M κ := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hs : dom (ZFSet.sUnion W) ⊆ ZFSet.prod κ ZFSet.omega := fun _ hx ↦ by
    obtain ⟨b, hb⟩ := mem_dom.mp hx
    obtain ⟨p, hp, h⟩ := ZFSet.mem_sUnion.mp hb
    exact (ZFSet.pair_mem_prod.mp (((mem_cohenPoset_P hk).mp (hsub hp)).2.1 h)).1
  have hu : IsCountableIn M (dom (ZFSet.sUnion W)) :=
    hasInjectionIn_dom_sUnion hω (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) hw hc
      (fun p hp ↦ isCountableIn_of_isFiniteIn (dom_mem (trans hw hp))
        ((mem_cohenPoset_P hk).mp (hsub hp)).2.2.2)
  refine (mem_cntSubsetsIn hk).mpr ⟨coordinates_mem hw, fun _ hx ↦ ?_,
    (Singular.isCountableIn_fields (dom_mem (sUnion_mem hw)) hs hu).1⟩
  obtain ⟨_, hy⟩ := mem_dom.mp hx
  exact (ZFSet.pair_mem_prod.mp (hs hy)).1

/-- Characterisation of the conditions appearing in a nice name. -/
theorem mem_witnesses {B : ZFSet.{u}} (hf : ZFSet.IsFunc D B F) :
    p ∈ witnesses F ↔ ∃ d ∈ D, p ∈ apply F d := by
  rw [witnesses, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨a, ha, hp⟩
    obtain ⟨d, hd, rfl⟩ := (range_iff hf).mp ha
    exact ⟨d, hd, hp⟩
  exact fun ⟨d, hd, hp⟩ ↦ ⟨_, mem_ran.mpr ⟨d, pair_apply_mem_of_isFunc hf hd⟩, hp⟩

/-- Internal countability of all witnesses and of their coordinate support. -/
theorem nice_support (hk : κ ∈ M) (hd : D ∈ M) (hc : IsCountableIn M D)
    (hf : F ∈ funsIn M D (antichainsIn M (cohenPoset M κ hk))) :
    witnesses F ∈ cntSubsetsIn M (cohenPoset M κ hk).P ∧
      support F ∈ cntSubsetsIn M κ := by
  let P := cohenPoset M κ hk
  obtain ⟨hfm, hff⟩ := (mem_funsIn hd (antichainsIn_mem P)).mp hf
  have ha (s : ZFSet.{u}) (hs : s ∈ ran F) : s ∈ M ∧ P.IsAntichain s := by
    obtain ⟨d, hd, rfl⟩ := (range_iff hff).mp hs
    exact (mem_antichainsIn P).mp (apply_mem_codomain hff hd)
  have hw : witnesses F ∈ M := sUnion_mem (ran_mem hfm)
  have hsub : witnesses F ⊆ P.P := fun _ h ↦ by
    obtain ⟨s, hs, hp⟩ := ZFSet.mem_sUnion.mp h
    exact (ha s hs).2.1 hp
  have hcnt : IsCountableIn M (witnesses F) :=
    isCountableIn_sUnion_of_isCountableIn (ran_mem hfm)
      (isCountableIn_of_hasInjectionIn (ran_mem hfm) hd
        (hasInjectionIn_ran_of_func hd hfm hff) hc)
      (fun s hs ↦ cohenPoset_hasCCC hk s (ha s hs).1 (ha s hs).2)
  exact ⟨(mem_cntSubsetsIn P.P_mem).mpr ⟨hw, hsub, hcnt⟩, coordinates_countable hk hw hcnt hsub⟩

/-- Nice representations of names on arbitrary countable ground sets. One
representation evaluates correctly for every generic filter. -/
theorem countable_nice_name (N : CTM.{u}) (hk : κ ∈ N.carrier)
    (hd : D ∈ N.carrier) (hc : IsCountableIn N.carrier D)
    {τ : ZFSet.{u}} (ht : τ ∈ N.carrier) (hn : IsName (cohenPoset N.carrier κ hk).P τ) :
    ∃ F ∈ funsIn N.carrier D (antichainsIn N.carrier (cohenPoset N.carrier κ hk)),
      support F ∈ cntSubsetsIn N.carrier κ ∧ ∀ d ∈ D, ∀ G : Set ZFSet.{u},
        IsGeneric (cohenPoset N.carrier κ hk) G →
          (d ∈ val G τ ↔ ∃ p ∈ apply F d, p ∈ G) := by
  obtain ⟨F, hf, _, h⟩ := ccc_nice_antichain_map N (cohenPoset N.carrier κ hk) hd ht hn
  exact ⟨F, hf, (nice_support hk hd hc hf).2, h⟩

end TopologyByExample.Forcing.CohenSymmetry
