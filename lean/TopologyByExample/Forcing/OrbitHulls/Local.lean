/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Columns
public import TopologyByExample.Forcing.Submodels.CountableModel
public import TopologyByExample.Forcing.Boolean.Elementary.Model
import TopologyByExample.Forcing.Boolean.Elementary.Components

/-!
# The change at the height of a submodel

Each condition belonging to the submodel has all of its coordinates there.
The height of the submodel is above the bound for the first label and lies
in the prescribed set at each later coordinate. Thus the change at just this
height fixes the condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitHulls

open TransitiveModel Elementary

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R D π N z j e C Y A b f θ K p : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "κ" => aleph2In V

theorem elem (hm : PPointLimit.Model V θ K) (hf : f ∈ K) : ElemModel V θ K :=
  ⟨⟨hm.mem, hm.regular, hm.large⟩, hm.elem.1, hm.elem.2.2, f, hf⟩

theorem fixed_of_mem (l : Orbit.Layout V R D π N z j e C Y) (a : Orbit.Table V π e C Y A)
    (hm : PPointLimit.Model V θ K) (hf : f ∈ K)
    (hbK : b ∈ K) (hy : Orbit.BoundedAt V Y C b)
    (hb : ∀ i ∈ W, apply f i ∈ W ∧ ∀ δ ∈ W, apply f i ∈ δ → apply (apply π {δ}) i = i)
    (hc : ∀ α ∈ κ, α ∈ K → K ∩ W ∈ apply C α)
    (hp : p ∈ fsDomain V κ) (hpk : p ∈ K) :
    apply (apply A {K ∩ W}) p = p := by
  have h := elem hm hf
  have hg := singleton_mem_finSubsetsIn aleph1In_mem hm.height_mem
  have hpd := (mem_fsDomain aleph2In_mem).mp hp
  have hdk := hm.countable_subset (h.dom_mem hpk)
    (isCountableIn_of_isFiniteIn (dom_mem hpd.1) hpd.2.2.2)
  refine Orbit.Table.eq_of_same hp (a.point hg hp) (a.support hg hp) fun β hβ ↦ ?_
  rw [a.value hg hp hβ]
  have hi := Orbit.Table.label_mem hp hβ
  have hk := hdk hβ
  by_cases h0 : β = ∅
  · subst β
    rw [Orbit.labels_zero]
    exact (hb _ hi).2 _ hm.height_mem
      (ZFSet.mem_inter.mpr ⟨h.lookup hf (h.lookup hpk hk), (hb _ hi).1⟩)
  have hβκ := (ZFSet.pair_mem_prod.mp (hpd.2.1 (pair_apply_mem hpd.2.2.1 hβ))).1
  by_cases hs : β ∈ dom Y
  · rw [Orbit.labels_local h0 hs]
    obtain ⟨hm, hfix⟩ := hy β hs _ hi
    exact hfix _ (hc _ hβκ hk) (ZFSet.mem_inter.mpr ⟨h.lookup hbK (h.lookup hpk hk), hm⟩)
  exact l.fixed h0 hs (fun x hx ↦ (ZFSet.mem_singleton.mp hx) ▸ hc _ hβκ hk) hi

/-- At arguments in the submodel, all conditions of a nice name in the
submodel are themselves members. -/
theorem entries {L i r : ZFSet.{u}} (hm : PPointLimit.Model V θ K)
    (hl : L ∈ fsNicePreorders V) (hk : L ∈ K)
    (hi : i ∈ K ∩ W) (hr : r ∈ K ∩ W) (hp : p ∈ apply L (ZFSet.pair i r)) :
    p ∈ fsDomain V κ ∧ p ∈ K := by
  obtain ⟨hiK, hi⟩ := ZFSet.mem_inter.mp hi
  obtain ⟨hrK, hr⟩ := ZFSet.mem_inter.mp hr
  have hd := fsDomain_mem (aleph2In_mem (M := V))
  have hf := ((mem_funsIn (prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem hd)).mp hl).2
  obtain ⟨-, hs, hc⟩ :=
    (mem_cntSubsetsIn hd).mp (apply_mem_codomain hf (ZFSet.pair_mem_prod.mpr ⟨hi, hr⟩))
  exact ⟨hs hp, hm.countable_subset ((elem hm hk).lookup hk (hm.pair hiK hrK)) hc hp⟩

end TopologyByExample.Forcing.OrbitHulls
