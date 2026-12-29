/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitStacks.Cuts
public import TopologyByExample.Forcing.NSVTower.Definitions
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# A tower along every path

Use the ordinary tower `U` to supply a new infinite part at each node `j`.
All previous rows are almost contained in `U j`, so adding the next difference
does not affect the old disjointness requirements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitStacks

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R U i j f : ZFSet.{u}}

local notation "W" => aleph1In V

private theorem succ_le (hi : i ∈ j) (hj : j ∈ W) :
    insert i i ∈ j ∨ insert i i = j := by
  have h := isOrdinal_aleph1In.isTransitive _ hj hi
  rcases (isOrdinal_aleph1In.mem (isLimitOrdinal_aleph1In.2.2 i h)).mem_trichotomous
      (isOrdinal_aleph1In.mem hj) with hl | he | hg
  · exact .inl hl
  · exact .inr he
  exact (ZFSet.mem_insert_iff.mp hg).elim
    (fun e ↦ (ZFSet.mem_irrefl _ (e ▸ hi)).elim) (fun h ↦ (ZFSet.mem_asymm h hi).elim)

private theorem Run.bounded (h : Run V R U j f) (hu : IsIncOmega1TowerIn V U)
    (hj : j ∈ W) (hi : i ∈ j) : AlmostSubset (apply f i) (apply U j) := by
  have hs := h.step hi
  have hb : AlmostSubset (apply f i) (apply U (insert i i)) := .of_subset hs.2.1
  rcases succ_le hi hj with hl | he
  · exact hb.trans (hu.2.2 _ (h.sub hl) _ hj hl).1 hs.1.1
  rwa [he] at hb

private theorem Run.next (h : Run V R U j f) (ht : Tree R) (hr : R ∈ V)
    (hum : U ∈ V) (hu : IsIncOmega1TowerIn V U) (hf : f ∈ V) (hj : j ∈ W) :
    ∃ Y ∈ powersetIn V ZFSet.omega, Step W R U j f Y := by
  have hj' := isLimitOrdinal_aleph1In.2.2 _ hj
  have hjv := trans aleph1In_mem hj
  have huj := apply_mem hum hjv
  have huj' := apply_mem hum (trans aleph1In_mem hj')
  have hs := (hu.2.1 _ hj').1
  obtain ⟨hle, hstrict⟩ := hu.2.2 _ hj _ hj' (ZFSet.mem_insert _ _)
  obtain ⟨Z, hz, -, hp, hq⟩ := h.separator ht hr hf hj
  let Y := (Z ∩ apply U (insert j j)) ∪ (apply U (insert j j) \ apply U j)
  have hym : Y ∈ V := union_mem (inter_mem hz huj') (sdiff_mem huj' huj)
  have hy : Y ⊆ apply U (insert j j) := by
    intro n hn
    rcases ZFSet.mem_union.mp hn with h₁ | h₂
    · exact (ZFSet.mem_inter.mp h₁).2
    exact (ZFSet.mem_sdiff.mp h₂).1
  have hyo := hy.trans hs
  have hnew : ¬ AlmostSubset Y (apply U j) := by
    rintro ⟨m, hm, hh⟩
    exact hstrict ⟨m, hm, fun n hn hmn ↦ by_contra fun hn' ↦
      hn' (hh n (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sdiff.mpr ⟨hn, hn'⟩))) hmn)⟩
  have hi : IsInfiniteSubOmega Y := by
    refine ⟨hyo, fun m hm ↦ ?_⟩
    by_contra! hn
    exact hnew ⟨m, hm, fun n hy hmn ↦ (hn _ hy hmn).elim⟩
  refine ⟨Y, (mem_powersetIn omega_mem).mpr ⟨hym, hyo⟩, hi, hy, fun i hi he ↦ ?_⟩
  have hb := h.bounded hu hj hi
  have hω := (h.step hi).1.1
  refine ⟨⟨?_, fun ha ↦ hnew (ha.trans hb hyo)⟩, fun v _ w hw hv ha ↦ ?_⟩
  · obtain ⟨m, hm, hh⟩ := (hp i he).inter (hb.trans hle hω) hω
    exact ⟨m, hm, fun n hn hl ↦ ZFSet.mem_union.mpr (.inl (hh _ hn hl))⟩
  obtain ⟨a, ha', hh⟩ := hq i he v w hw hv ha
  obtain ⟨b, hb', hc⟩ := h.bounded hu hj hw
  obtain ⟨m, hm, hmax⟩ := omega_max ha' hb'
  refine ⟨m, hm, fun n hn hl ↦ ?_⟩
  obtain ⟨hn₁, hn₂⟩ := ZFSet.mem_inter.mp hn
  obtain ⟨hny, hni⟩ := ZFSet.mem_sdiff.mp hn₁
  obtain ⟨hl₁, hl₂⟩ := hmax _ (hyo hny) hl
  have hnu := hc _ (ZFSet.mem_sdiff.mp hn₂).1 hl₂
  have hnz := (ZFSet.mem_union.mp hny).resolve_right fun hh ↦ (ZFSet.mem_sdiff.mp hh).2 hnu
  exact hh _ (ZFSet.mem_inter.mpr
    ⟨ZFSet.mem_sdiff.mpr ⟨(ZFSet.mem_inter.mp hnz).1, hni⟩, hn₂⟩) hl₁

/-- Extend any strictly increasing `ω₁`-tower to a system of rows indexed by the tree. -/
theorem Tree.exists_run (ht : Tree R) (hr : R ∈ V) (hum : U ∈ V) (hu : IsIncOmega1TowerIn V U) :
    ∃ f ∈ V, Run V R U W f := by
  have hw := aleph1In_mem (M := V)
  have hp := powersetIn_mem (omega_mem (M := V))
  obtain ⟨f, hf, hh⟩ := exists_ord_seq_of_step hw isOrdinal_aleph1In hp
    ((mem_powersetIn omega_mem).mpr ⟨omega_mem, subset_rfl⟩) (definable_step hw hr hum)
    fun j hj f hf hff hprev ↦
      Run.next ⟨isOrdinal_aleph1In.isTransitive _ hj, isOrdinal_aleph1In.mem hj, hff, hprev⟩
        ht hr hum hu hf hj
  obtain ⟨hm, hff⟩ := (mem_funsIn hw hp).mp hf
  exact ⟨f, hm, subset_rfl, isOrdinal_aleph1In, hff, hh⟩

end TopologyByExample.Forcing.OrbitStacks
