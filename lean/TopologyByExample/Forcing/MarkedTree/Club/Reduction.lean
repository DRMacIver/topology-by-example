/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Club.Eligible

/-!
# Applying reflected eligibility

Reflect eligibility at the submodel height to a sufficiently high ancestor.
Its witness agrees with the given condition below this ancestor, so the
finite reduction can be used in the reflected table requirement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MarkedTree.Club

open TransitiveModel PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N T S E D p c d ξ : ZFSet.{u}}

local notation "κ" => aleph1In V
local notation "δ" => Model.height V N
local notation "P" => conditions V κ T S

private theorem reflect_above (h : Model V θ N) (hE : E ∈ N) (he : δ ∈ E)
    (hS : S ∈ N) (hr : Reflects N δ (ancestors T δ)) (hξ : ξ ∈ δ) :
    ∃ d ∈ E, Below T d δ ∧ ξ ∈ d ∧ (δ ∈ S → d ∈ S) := by
  have hne : ∃ x, x ∈ N := ⟨_, hE⟩
  have hx := (ZFSet.mem_inter.mp hξ).1
  by_cases hs : δ ∈ S
  · have hf : ZFSet.sep (fun d ↦ ξ ∈ d ∧ d ∈ S) E ∈ N := sep_mem_model h hE (by bdef hne)
    obtain ⟨d, hd, hd'⟩ := hr _ hf (ZFSet.mem_sep.mpr ⟨he, hξ, hs⟩)
    obtain ⟨hdE, hξd, hdS⟩ := ZFSet.mem_sep.mp hd'
    exact ⟨d, hdE, mem_ancestors.mp hd, hξd, fun _ ↦ hdS⟩
  · have hf : ZFSet.sep (fun d ↦ ξ ∈ d) E ∈ N := sep_mem_model h hE (by bdef hne)
    obtain ⟨d, hd, hd'⟩ := hr _ hf (ZFSet.mem_sep.mpr ⟨he, hξ⟩)
    obtain ⟨hdE, hξd⟩ := ZFSet.mem_sep.mp hd'
    exact ⟨d, hdE, mem_ancestors.mp hd, hξd, fun h ↦ (hs h).elim⟩

private theorem of_eligible (ht : Labels κ T) (hp : Cond κ T S p) (hδ : δ ∈ κ)
    (hh : ZFSet.pair δ δ ∈ p) (hd : Below T d δ) (hS : δ ∈ S → d ∈ S)
    (hb : part p δ ∪ intervals κ T S p δ ⊆ ZFSet.prod d d)
    (he : Eligible P D (tree κ T) (part p δ) d) :
    ∃ a ∈ ancestors T δ, ∃ w ∈ P, ZFSet.pair w a ∈ D ∧
      w ⊆ ZFSet.prod δ δ ∧ Cond κ T S (p ∪ w) := by
  obtain ⟨s, hs, hh', -, hcs, hsc, hrefl⟩ := he
  have hs' := (mem_conditions aleph1In_mem).mp hs
  have hc : Cut κ T S p δ d (part p δ) :=
    ⟨isOrdinal_aleph1In, hp, hh, rfl, hd, fun h ↦ (hs'.admits hh').1 rfl (hS h), hb⟩
  have hpart : part s d = part p δ := by
    ext z
    rw [part, ZFSet.mem_inter]
    constructor
    · rintro ⟨hz, hz'⟩
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz'
      exact hsc x hx y hy hz
    · exact fun hz ↦ ⟨hcs _ hz, hb (ZFSet.mem_union.mpr (.inl hz))⟩
  obtain ⟨v, hv, hvs, hsv, hvw⟩ := hc.reduction ht hs' hpart
  obtain ⟨a, ha, hat, w, hw, hws, hsub, hwD⟩ :=
    hrefl v ((mem_conditions aleph1In_mem).mpr hv) (supported.mpr hvs)
      ⟨_, (mem_conditions aleph1In_mem).mpr hsv, fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz),
        fun _ hz ↦ ZFSet.mem_union.mpr (.inr hz)⟩
  have hab := (mem_tree isOrdinal_aleph1In (mem_aleph1_trans hd.1 hδ)).mp hat
  have hl := (isOrdinal_aleph1In.mem hδ).isTransitive _ hd.1
  refine ⟨a, mem_ancestors.mpr ⟨hl ha, hab.2.trans hd.2⟩, w, hw, hwD, ?_,
    hvw w ((mem_conditions aleph1In_mem).mp hw) (supported.mp hws)
      (fun _ hz ↦ hsub _ hz)⟩
  intro z hz
  obtain ⟨x, hx, y, hy, rfl⟩ := hws z hz
  exact ZFSet.pair_mem_prod.mpr ⟨hl hx, hl hy⟩

/-- A table entry at the submodel height reflects to a compatible entry at a
proper ancestor, with condition in the submodel. -/
theorem reflect_entry (h : Model V θ N) (hκ : κ ∈ N) (hP : P ∈ N) (hT : T ∈ N)
    (ht : Labels κ T) (hS : S ∈ N) (hr : Reflects N δ (ancestors T δ))
    (hD : D ∈ N) (hc : ClosedDown P D) (hp : Cond κ T S p) (hh : ZFSet.pair δ δ ∈ p)
    (hd : ZFSet.pair p δ ∈ D) :
    ∃ a ∈ ancestors T δ, ∃ w ∈ P, ZFSet.pair w a ∈ D ∧
      w ⊆ ZFSet.prod δ δ ∧ Cond κ T S (p ∪ w) := by
  have hb := tree_mem_model h hκ isOrdinal_aleph1In hT ht
  have hcN : part p δ ∈ N :=
    (supported_iff h hκ (hp.mono (q := part p δ)
      fun _ hz ↦ (ZFSet.mem_inter.mp hz).1)).mpr fun _ hz ↦ (ZFSet.mem_inter.mp hz).2
  have hE := eligible_mem h hκ hP hD hb hcN
  have he := height_eligible h hκ hP hD hr hc hp hh hd
  obtain ⟨ξ, hξ, hbound⟩ := part_bound isOrdinal_aleph1In ht hp (height_limit h hκ) hh
  obtain ⟨d, hdE, hbelow, hξd, hs⟩ :=
    reflect_above h hE (ZFSet.mem_sep.mpr ⟨h.height_mem, he⟩) hS hr hξ
  obtain ⟨hdκ, he'⟩ := ZFSet.mem_sep.mp hdE
  refine of_eligible ht hp h.height_mem hh hbelow hs ?_ he'
  intro z hz
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hbound hz)
  have hs := (isOrdinal_aleph1In.mem hdκ).isTransitive _ hξd
  exact ZFSet.pair_mem_prod.mpr ⟨hs hx, hs hy⟩

end TopologyByExample.Forcing.MarkedTree.Club
