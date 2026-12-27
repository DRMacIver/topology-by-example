/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinColumns

/-!
# Stability at all infinite cardinals

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open Cardinals SigmaStability

variable {I J M X Y Z : Type} [TopologicalSpace M]
  [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] {κ : Cardinal.{0}}

/-- For a partner of small network weight, the proper presentation
bounds every surjective image admitting a small Hausdorff injection. -/
theorem small_partner [T2Space Z] (h : Presented X) (hk : ℵ₀ ≤ κ)
    (hm : networkWeight M ≤ κ) {f : X × M → Y} (hf : Continuous f)
    (hs : Function.Surjective f) {i : Y → Z} (hi : Continuous i)
    (hinj : Function.Injective i) (hz : networkWeight Z ≤ κ) :
    networkWeight Y ≤ κ := by
  obtain ⟨F, D, _, _, p, g, _, hp, hg, hg'⟩ := h
  have hc : Continuous (Prod.map g (id : M → M)) := hg.prodMap continuous_id
  obtain ⟨B, hb, ht⟩ := network_on (hp.prodMap isProperMap_id)
    (hf.comp hc) hinj (hi.comp (hf.comp hc)) hk
    (network_prod hk (CountableNetwork.weight.trans hk) hm) hz
  refine (networkWeight_le_iff hk).mpr ⟨B, fun y ↦ ?_, ht⟩
  obtain ⟨⟨x, m⟩, rfl⟩ := hs y
  obtain ⟨t, rfl⟩ := hg' x
  exact hb (t, m)

/-- The product with a countable power of the finite-support P-group
is stable at every infinite cardinal for Urysohn targets. -/
theorem stable [Countable J] [T25Space Z] (h : Presented X) (hk : ℵ₀ ≤ κ)
    {f : X × Power I J → Y} (hf : Continuous f) (hs : Function.Surjective f)
    {i : Y → Z} (hi : Continuous i) (hinj : Function.Injective i)
    (hz : Cardinals.weight Z ≤ κ) : networkWeight Y ≤ κ := by
  have : LindelofSpace (X × Power I J) := lindelof I J X h
  obtain ⟨A, ha, he⟩ := columns hk hz (hi.comp hf)
  let g (p : X × onColumns J A) := f (p.1, p.2.val)
  have hg : Continuous g := hf.comp (continuous_fst.prodMk (continuous_subtypeVal.comp
    continuous_snd))
  refine small_partner h hk (network_columns J hk ha) hg ?_ hi hinj
    ((networkWeight_le_weight _).trans hz)
  intro y
  obtain ⟨⟨m, x⟩, rfl⟩ := hs y
  exact ⟨(m, retract A x), hinj (he _ _ _ (match_retract _ _)).symm⟩

end TopologyByExample.Leptin
