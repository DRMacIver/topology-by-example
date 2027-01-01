/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Branchless
public import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.PartitionForcing.Definability
import Mathlib.Data.Set.Card

/-!
# Branches and finite levels

A subtree closed under restriction above a fixed level cannot have both
finite levels and unbounded height in a tree without cofinal branches.
After pruning the bounded cones, choose a countable elementary model
and minimize the number of extensions to its height. A split in the model
would decrease this number.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel PPointLimit TreePoset

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {T L x y z H α : ZFSet.{u}}

private theorem comparable (ht : T ∈ V) (hs : IsBinarySouslinTreeIn V T)
    (hx : x ∈ T) (hy : y ∈ T) (hz : z ∈ T) (hxz : x ⊆ z) (hyz : y ⊆ z) :
    x ⊆ y ∨ y ⊆ x :=
  souslin_compat_comparable ht hs ⟨z, hz, (souslinTreePoset_le_iff ht hs).mpr ⟨hz, hx, hxz⟩,
    (souslinTreePoset_le_iff ht hs).mpr ⟨hz, hy, hyz⟩⟩

private theorem Branchless.splits (hb : Branchless W T) (hw : V ⊆ W)
    (ht : T ∈ V) (hs : IsBinarySouslinTreeIn V T) (hl : L ∈ W) (hlt : L ⊆ T)
    (hx : x ∈ L) (he : ∀ β ∈ aleph1In W, ∃ y ∈ L, x ⊆ y ∧ β ⊆ dom y) :
    ∃ y ∈ L, ∃ z ∈ L, x ⊆ y ∧ x ⊆ z ∧ ¬ y ⊆ z ∧ ¬ z ⊆ y := by
  by_contra hn
  have hxw := trans hl hx
  let B := ZFSet.sep (fun t ↦ ∃ y ∈ L, x ⊆ y ∧ t ⊆ y) T
  have hv : B ∈ W := sep_mem_of_definable (by zfdef) (hw ht)
  refine hb B hv ⟨fun _ hy ↦ ZFSet.sep_subset hy, fun y hy z hz ↦ ?_,
    fun y hy z hz hzy ↦ ?_, fun β hβ ↦ ?_⟩
  · obtain ⟨hy, u, hu, hxu, hyu⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨hz, v, hv, hxv, hzv⟩ := ZFSet.mem_sep.mp hz
    by_cases huv : u ⊆ v
    · exact comparable ht hs hy hz (hlt hv) (fun _ h ↦ huv (hyu h)) hzv
    have hvu : v ⊆ u := by_contra fun h ↦ hn ⟨_, hu, _, hv, hxu, hxv, huv, h⟩
    exact comparable ht hs hy hz (hlt hu) hyu (fun _ h ↦ hvu (hzv h))
  · obtain ⟨-, u, hu, hxu, hyu⟩ := ZFSet.mem_sep.mp hy
    exact ZFSet.mem_sep.mpr ⟨hz, _, hu, hxu, fun _ h ↦ hyu (hzy h)⟩
  obtain ⟨y, hy, hxy, hβy⟩ := he _ hβ
  exact ⟨_, ZFSet.mem_sep.mpr ⟨hlt hy, _, hy, hxy, fun _ h ↦ h⟩, hβy⟩

/-- A pruned tree of finite width on each level has a nonsplitting cone. -/
private theorem Branchless.no_pruned (hb : Branchless W T) (hw : V ⊆ W)
    (h₁ : aleph1In W = aleph1In V) (ht : T ∈ V) (hs : IsBinarySouslinTreeIn V T)
    (hl : L ∈ W) (hlt : L ⊆ T) (hne : ∃ x, x ∈ L)
    (hf : ∀ β ∈ aleph1In W, {x | x ∈ L ∧ dom x = β}.Finite)
    (he : ∀ x ∈ L, ∀ β ∈ aleph1In W, dom x ⊆ β → ∃ y ∈ L, x ⊆ y ∧ dom y = β) :
    False := by
  classical
  obtain ⟨θ, K, hk, hk'⟩ := exists_model_list (V := W) [L, ZFSet.prod L L] (by
    simp [hl, prod_mem hl hl])
  let δ := Model.height W K
  let D (x : ZFSet.{u}) := {y | y ∈ L ∧ dom y = δ ∧ x ⊆ y}
  have hd (x) : (D x).Finite := (hf δ hk.height_mem).subset fun _ h ↦ ⟨h.1, h.2.1⟩
  have hd₁ {x} (hx : x ∈ L) : dom x ∈ aleph1In W := h₁.symm ▸ hs.isOrdinal_dom (hlt hx)
  have low {x} (hx : x ∈ L) (hxk : x ∈ K) : dom x ⊆ δ :=
    (isOrdinal_aleph1In.mem hk.height_mem).isTransitive _
      (mem_height (model_dom_mem hk hxk) (hd₁ hx))
  have h : ∃ n, ∃ x ∈ L, x ∈ K ∧ (D x).ncard = n := by
    obtain ⟨x, hxk, hx⟩ := hk.pick (hk' L (by simp)) hne
    exact ⟨_, _, hx, hxk, rfl⟩
  obtain ⟨x, hx, hxk, heq⟩ := Nat.find_spec h
  have hsplit := hb.splits hw ht hs hl hlt hx fun β hβ ↦ by
    obtain ⟨γ, hγ, hxγ, hβγ⟩ := exists_aleph1In_upper (hd₁ hx) hβ
    obtain ⟨y, hy, hxy, hyd⟩ := he _ hx _ hγ hxγ
    exact ⟨_, hy, hxy, hyd.symm ▸ hβγ⟩
  obtain ⟨y, hy, z, hz, hxy, hxz, hnyz, hnzy⟩ := hsplit
  have hp : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ y z, ρ 0 = ZFSet.pair y z ∧
      ρ 1 ⊆ y ∧ ρ 1 ⊆ z ∧ ¬ y ⊆ z ∧ ¬ z ⊆ y) :=
    .bex_pair 0 ((PureDelta0.subset 3 1).and ((PureDelta0.subset 3 0).and
      ((PureDelta0.subset 1 0).not.and (PureDelta0.subset 0 1).not)))
  obtain ⟨_, hv, hL, y, z, rfl, hxy, hxz, hnyz, hnzy⟩ :=
    hk.witness (hk' (ZFSet.prod L L) (by simp)) hp [x] (by simp [hxk]) (fun _ _ ↦ Iff.rfl)
      ⟨_, ZFSet.pair_mem_prod.mpr ⟨hy, hz⟩, y, z, rfl, hxy, hxz, hnyz, hnzy⟩
  obtain ⟨hy, hz⟩ := ZFSet.pair_mem_prod.mp hL
  obtain ⟨hyk, hzk⟩ := hk.unpair hv
  obtain ⟨u, hu, hzu, hud⟩ := he _ hz _ hk.height_mem (low hz hzk)
  have hlt : D y ⊂ D x := by
    refine ⟨fun _ h ↦ ⟨h.1, h.2.1, fun _ hh ↦ h.2.2 (hxy hh)⟩, fun h ↦ ?_⟩
    have hh : u ∈ D x := ⟨hu, hud, fun _ h ↦ hzu (hxz h)⟩
    exact (comparable ht hs (hlt hy) (hlt hz) (hlt hu) (h hh).2.2 hzu).elim hnyz hnzy
  exact Nat.find_min h (heq ▸ Set.ncard_lt_ncard hlt (hd x)) ⟨_, hy, hyk, rfl⟩

/-- In a larger model where the tree still has no cofinal branch, any family
closed under restriction above a fixed height and finite at each level is bounded. -/
theorem Branchless.bounded_of_finite (hb : Branchless W T) (hw : V ⊆ W)
    (h₁ : aleph1In W = aleph1In V) (ht : T ∈ V) (hs : IsBinarySouslinTreeIn V T)
    (hh : H ∈ W) (hht : H ⊆ T) (hα : α ∈ aleph1In V)
    (hle : ∀ x ∈ H, α ⊆ dom x)
    (hf : ∀ β ∈ aleph1In V, {x | x ∈ H ∧ dom x = β}.Finite)
    (hc : ∀ x ∈ H, ∀ β ∈ aleph1In V, α ⊆ β → β ⊆ dom x →
      ∃ y ∈ H, dom y = β ∧ y ⊆ x) :
    ∃ γ ∈ aleph1In V, ∀ x ∈ H, ¬ γ ⊆ dom x := by
  classical
  let live x := ∀ γ ∈ aleph1In V, ∃ y ∈ H, x ⊆ y ∧ γ ⊆ dom y
  let L := ZFSet.sep live H
  have hω := hw (aleph1In_mem (M := V))
  have hl : L ∈ W := sep_mem_of_definable (by unfold live; zfdef) hh
  have extend {x β} (hx : live x) (hβ : β ∈ aleph1In V) (hαβ : α ⊆ β) (hxβ : dom x ⊆ β) :
      ∃ y ∈ L, x ⊆ y ∧ dom y = β := by
    by_contra hn
    let C := {y | y ∈ H ∧ dom y = β ∧ x ⊆ y}
    have hcf : C.Finite := (hf β hβ).subset fun _ h ↦ ⟨h.1, h.2.1⟩
    have bound (y) (hy : y ∈ C) : ∃ γ ∈ aleph1In V, ∀ z ∈ H, y ⊆ z → ¬ γ ⊆ dom z := by
      have hy' : ¬ live y := fun h ↦ hn ⟨_, ZFSet.mem_sep.mpr ⟨hy.1, h⟩, hy.2.2, hy.2.1⟩
      unfold live at hy'
      push Not at hy'
      exact hy'
    choose! f hf' hstop using bound
    obtain ⟨δ, hδ, hδ'⟩ := exists_aleph1In_above_finite (M := V) (hcf.image f) (by
      rintro _ ⟨x, hx, rfl⟩
      exact hf' x hx)
    obtain ⟨γ, hγ, hβγ, hδγ⟩ := exists_aleph1In_upper hβ hδ
    obtain ⟨z, hz, hxz, hγz⟩ := hx _ hγ
    obtain ⟨y, hy, hyd, hyz⟩ := hc _ hz β hβ hαβ fun _ h ↦ hγz (hβγ h)
    have hyc : y ∈ C := ⟨hy, hyd, subset_of_dom_subset (tree_isFunction hs (hht hz))
      hxz hyz (hyd.symm ▸ hxβ)⟩
    have hi := (isOrdinal_aleph1In.mem hδ).isTransitive _ (hδ' _ ⟨y, hyc, rfl⟩)
    exact hstop y hyc _ hz hyz fun _ h ↦ hγz (hδγ (hi h))
  by_contra! hun
  have hem : live ∅ := fun γ hγ ↦ by
    obtain ⟨x, hx, hx'⟩ := hun _ hγ
    exact ⟨_, hx, ZFSet.empty_subset _, hx'⟩
  obtain ⟨y, hy, -⟩ := extend hem hα (fun _ h ↦ h) (by
    intro i hi
    obtain ⟨b, hb⟩ := mem_dom.mp hi
    exact (ZFSet.notMem_empty _ hb).elim)
  refine hb.no_pruned hw h₁ ht hs hl (fun _ h ↦ hht (ZFSet.sep_subset h))
    ⟨_, hy⟩ (fun β hβ ↦ (hf β (h₁ ▸ hβ)).subset fun _ h ↦
      ⟨ZFSet.sep_subset h.1, h.2⟩) fun x hx β hβ hle' ↦ ?_
  obtain ⟨hx, hx'⟩ := ZFSet.mem_sep.mp hx
  exact extend hx' (h₁ ▸ hβ) (fun _ h ↦ hle' (hle _ hx h)) hle'

end TopologyByExample.Forcing.CoherentTree
