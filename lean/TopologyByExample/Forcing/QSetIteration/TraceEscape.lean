/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Escape
public import TopologyByExample.Forcing.Iteration.FiniteSupport.TraceTables
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Extension.Decisions
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Preserving escape by countable traces

Each new open set admits countably many ground approximations. A missed point
remains missed by some approximation containing the open set, so every bad
index for the new code was already bad for one of the old codes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A sequence escaping dense open sets with parameters still escapes them after
ccc forcing with countable traces. -/
theorem EscapeData.Escapes.extend_traces {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {d : EscapeData.{u}} (h : d.Escapes M.carrier) (hd : d.In M.carrier)
    (hw : d.W = aleph1In M.carrier) (hc : IsCountableIn M.carrier d.F)
    (hccc : HasCCC M.carrier P) (htr : HasCountableTraces M.carrier P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) : d.Escapes (M.extend _ hG).carrier := by
  intro X hX
  have hS := rndBinSeqs_mem (M := M.carrier)
  have hF := hd.F
  have hZ := hd.Z
  have hl := hd.l
  have hL := hd.L
  have hW := hd.W
  have hJ := prod_mem hS hF
  obtain ⟨D, hD, hm, he⟩ := exists_decisions M P hG hX hJ
  obtain ⟨C, hC, hCc, ht⟩ := htr.exists_tables hccc hJ
    (isCountableIn_prod hS hF isCountableIn_rndBinSeqs hc) hD
  obtain ⟨β, hβ, hb⟩ := exists_countable_bound hC hCc
    (R := fun Y γ ↦ ∀ ξ ∈ d.W, ∀ y ∈ d.Z, WideAt d.F Y y → ∀ x ∈ d.L,
      ZFSet.pair ξ x ∈ d.l → Misses d.F Y x y → γ ∉ ξ)
    (by unfold WideAt Misses Avoids; zfdef) fun Y hY ↦ by
      obtain ⟨γ, hγ, hs⟩ := h Y (trans hC hY)
      exact ⟨γ, hw ▸ hγ, fun ξ hξ y hy hw x hx hl hm ↦ hs ξ y ⟨hξ, hy, hw, x, hx, hl, hm⟩⟩
  refine ⟨β, hw.symm ▸ hβ, ?_⟩
  rintro ξ y ⟨hξ, hy, hwide, x, hx, hl, hmiss⟩ hβξ
  have hxM := trans hd.L hx
  have hyM := trans hd.Z hy
  obtain ⟨p, hp, -, hdec⟩ := hG.exists_decides hG.one_mem
    (Q := fun p ↦ ∃ t ∈ rndBinSeqs, ∃ O ∈ d.F, t ⊆ x ∧ Avoids O y ∧
      ZFSet.pair p (ZFSet.pair t O) ∈ D) (by unfold Avoids; zfdef)
  rcases hdec with ⟨t, ht, O, hO, htx, ha, hd⟩ | hn
  · exact hmiss t ht O hO ((he _ (ZFSet.pair_mem_prod.mpr ⟨ht, hO⟩)).mpr ⟨p, hp, hd⟩) htx ha
  obtain ⟨Y, hyC, hY⟩ := ht p (hG.subset hp)
  obtain ⟨γ, hγ, hs⟩ := hb Y hyC
  refine hs ξ hξ y hy ?_ x hx hl ?_ ((isOrdinal_aleph1In.mem (hw ▸ hξ)).isTransitive _ hβξ hγ)
  · intro s hs
    obtain ⟨t, ht, hst, O, hO, ha, htO⟩ := hwide s hs
    have hj := ZFSet.pair_mem_prod.mpr ⟨ht, hO⟩
    obtain ⟨a, haG, hD⟩ := (he _ hj).mp htO
    obtain ⟨r, hr, hrp, hra⟩ := hG.directed hp haG
    exact ⟨t, ht, hst, O, hO, ha, (hY _ hj).1 _ (hG.subset hr) hrp (hm _ _ _ hra hD)⟩
  · intro t ht O hO htO htx ha
    obtain ⟨a, -, ⟨r, hr, hra, hrp⟩, hD⟩ := (hY _ (ZFSet.pair_mem_prod.mpr ⟨ht, hO⟩)).2 htO
    exact hn _ hr hrp ⟨t, ht, O, hO, htx, ha, hm _ _ _ hra hD⟩

end TopologyByExample.Forcing
