/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitFree.Basic

/-!
# Edges on a shared prefix

An edge with target on a given branch can be read on that branch.
Translating all the branches and reindexing the tests leaves the union
of the edges unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitFree

open TransitiveModel Orbit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A C j S S' g h α β x : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

private theorem translate_sub (hh : h ∈ Γ) (hc : h ⊆ C)
    (he : ∀ g ∈ Γ, g ⊆ C → apply S' g = apply S (add g h)) :
    amalgam V (add A h) C j S' ⊆ amalgam V A C j S := by
  intro z hz
  obtain ⟨x, hx, y, hy, rfl, g, hg, hgc, α, hα, β, hβ, hx', hy', h⟩ :=
    ZFSet.mem_pairSep.mp hz
  refine ZFSet.mem_pairSep.mpr ⟨x, hx, y, hy, rfl, _, add_fin aleph1In_mem hg hh,
    add_sub hgc hc, α, hα, β, hβ, ?_, ?_, by rwa [← he g hg hgc]⟩
  · rwa [vertex, add_comm g, ← add_assoc]
  · rwa [vertex, add_comm g, ← add_assoc]

/-- A change of reference branch permutes the witnesses for edges. -/
theorem amalgam_translate (hh : h ∈ Γ) (hc : h ⊆ C)
    (he : ∀ g ∈ Γ, g ⊆ C → apply S' g = apply S (add g h)) :
    amalgam V (add A h) C j S' = amalgam V A C j S := by
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ translate_sub hh hc he hz, ?_⟩
  have h' : ∀ g ∈ Γ, g ⊆ C → apply S g = apply S' (add g h) := by
    intro g hg hgc
    rw [he _ (add_fin aleph1In_mem hg hh) (add_sub hgc hc), add_right_cancel]
  have hs := translate_sub (A := add A h) (j := j) hh hc h'
  rw [add_right_cancel] at hs
  exact fun hz ↦ hs hz

namespace Data

theorem level (d : Data V A C j S) (hg : g ∈ Γ) (hh : h ∈ Γ) (ha : α ∈ W) (hb : β ∈ W)
    (he : vertex A j g α = vertex A j h β) : α = β :=
  (ZFSet.pair_inj.mp (d.inj _ hg _ hh _ ha _ hb he)).1

/-- Two equal labels give the same flips through their common level. -/
theorem flips (d : Data V A C j S) (hg : g ∈ Γ) (hh : h ∈ Γ) (hb : β ∈ W)
    (he : vertex A j g β = vertex A j h β) (hx : x ∈ insert β β) :
    x ∈ g ↔ x ∈ h := by
  have hp := (ZFSet.pair_inj.mp (d.inj _ hg _ hh _ hb _ hb he)).2
  have hiff : x ∈ add A g ∩ insert β β ↔ x ∈ add A h ∩ insert β β := by rw [hp]
  simp only [ZFSet.mem_inter, hx, and_true, mem_add] at hiff
  tauto

/-- All earlier labels agree as well. -/
theorem earlier (d : Data V A C j S) (hg : g ∈ Γ) (hh : h ∈ Γ) (hb : β ∈ W)
    (he : vertex A j g β = vertex A j h β) (ha : α ∈ β) :
    vertex A j g α = vertex A j h α := by
  suffices add A g ∩ insert α α = add A h ∩ insert α α by rw [vertex, vertex, this]
  apply ZFSet.ext
  intro x
  by_cases h : x ∈ insert α α
  · have hxb : x ∈ β := by
      rcases ZFSet.mem_insert_iff.mp h with rfl | h'
      exacts [ha, (isOrdinal_aleph1In.mem hb).isTransitive _ ha h']
    simp only [ZFSet.mem_inter, mem_add, d.flips hg hh hb he (ZFSet.mem_insert_of_mem _ hxb)]
  simp [h]

/-- Read an edge on any allowed branch on which its target occurs. -/
theorem pull (d : Data V A C j S) (hg : g ∈ Γ) (hc : g ⊆ C) (hb : β ∈ W)
    (h : ZFSet.pair x (vertex A j g β) ∈ amalgam V A C j S) :
    ∃ α ∈ β, x = vertex A j g α ∧ ZFSet.pair α β ∈ apply S g := by
  obtain ⟨-, -, k, hk, hkc, α, -, γ, hγ, rfl, he, hr⟩ := pair_mem_pairSep.mp h
  obtain rfl := d.level hg hk hb hγ he
  have hlt := (d.thin _ hk hkc).lt _ _ hr
  exact ⟨α, hlt, d.earlier hk hg hb he.symm hlt,
    d.edge _ hk hkc _ hg hc _ hb (d.inj _ hk _ hg _ hb _ hb he.symm) _ hlt hr⟩

end Data

end TopologyByExample.Forcing.OrbitFree
