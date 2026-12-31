/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.ThinSets.Promises

/-!
# Countable sets in a family of P-ideals

For a family of ideals on a common space, its sum consists of the countable
subsets of the product whose sections belong to the corresponding ideals.
Here we establish closure under finite unions and taking subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets

open TransitiveModel

/-- A family of P-ideals on `X` indexed by `Y`, with definable membership. -/
structure IdealFamily (V : Set ZFSet.{u}) [TransitiveModel V] (Y X : ZFSet.{u}) where
  index : Y ∈ V
  space : X ∈ V
  /-- The ideal at a given index. -/
  I : ZFSet.{u} → ZFSet.{u}
  definable : Definable2 V fun i a ↦ a ∈ I i
  valid : ∀ ⦃i⦄, i ∈ Y → IsPIdeal V X (I i)

/-- The section of a relation at `i`, within `X`. -/
def fibre (X i a : ZFSet.{u}) := ZFSet.sep (fun x ↦ ZFSet.pair i x ∈ a) X

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Y X a b i x : ZFSet.{u}}

theorem mem_fibre : x ∈ fibre X i a ↔ x ∈ X ∧ ZFSet.pair i x ∈ a := ZFSet.mem_sep

theorem fibre_mem (hX : X ∈ V) (hi : i ∈ V) (ha : a ∈ V) : fibre X i a ∈ V :=
  sep_mem_of_definable (by zfdef) hX

namespace IdealFamily

variable (S : IdealFamily V Y X)

/-- The members of the sum of the given family. -/
def sum : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ ∀ i ∈ Y, fibre X i a ∈ S.I i) (cntSubsetsIn V (ZFSet.prod Y X))

include S

theorem prod_mem : ZFSet.prod Y X ∈ V := TransitiveModel.prod_mem S.index S.space

theorem mem_sum :
    a ∈ S.sum ↔ a ∈ V ∧ a ⊆ ZFSet.prod Y X ∧ IsCountableIn V a ∧
      ∀ i ∈ Y, fibre X i a ∈ S.I i := by
  rw [sum, ZFSet.mem_sep, mem_cntSubsetsIn S.prod_mem]
  tauto

theorem sum_mem : S.sum ∈ V := by
  refine sep_mem_of_definable ?_ (cntSubsetsIn_mem S.prod_mem)
  have hY := S.index
  have hX := S.space
  have hd := S.definable
  let R (i a : ZFSet.{u}) := a ∈ S.I i
  have hr : Definable2 V R := hd
  change Definable1 V fun a ↦ ∀ i ∈ Y, R i (fibre X i a)
  unfold fibre
  zfdef [hr]

theorem sub (ha : a ∈ S.sum) : a ⊆ ZFSet.prod Y X := ((S.mem_sum).mp ha).2.1

theorem countable (ha : a ∈ S.sum) : IsCountableIn V a := (S.mem_sum.mp ha).2.2.1

theorem project (ha : a ∈ S.sum) (hi : i ∈ Y) : fibre X i a ∈ S.I i :=
  (S.mem_sum.mp ha).2.2.2 i hi

theorem empty : ∅ ∈ S.sum := by
  refine S.mem_sum.mpr ⟨empty_mem _, ZFSet.empty_subset _, isCountableIn_empty, fun i hi ↦ ?_⟩
  exact (S.valid hi).mono (fibre_mem S.space (trans S.index hi) (empty_mem _))
    (fun _ hx ↦ (ZFSet.notMem_empty _ (mem_fibre.mp hx).2).elim) (S.valid hi).empty

theorem adjoin (hx : x ∈ ZFSet.prod Y X) (ha : a ∈ S.sum) : insert x a ∈ S.sum := by
  have hv := trans S.prod_mem hx
  have hm := trans S.sum_mem ha
  refine S.mem_sum.mpr ⟨insert_mem hv hm, fun y hy ↦ (ZFSet.mem_insert_iff.mp hy).elim
    (fun e ↦ e ▸ hx) (fun h ↦ S.sub ha h), isCountableIn_insert hv hm (S.countable ha), ?_⟩
  obtain ⟨j, -, z, hz, rfl⟩ := ZFSet.mem_prod.mp hx
  intro i hi
  apply (S.valid hi).mono (fibre_mem S.space (trans S.index hi) (insert_mem hv hm)) _
    ((S.valid hi).adjoin hz (S.project ha hi))
  intro y hy
  obtain ⟨hy, h⟩ := mem_fibre.mp hy
  exact ZFSet.mem_insert_iff.mpr ((ZFSet.mem_insert_iff.mp h).imp
    (fun e ↦ (ZFSet.pair_inj.mp e).2) fun h ↦ mem_fibre.mpr ⟨hy, h⟩)

theorem add (ha : a ∈ S.sum) (hb : b ∈ S.sum) : a ∪ b ∈ S.sum := by
  have h₁ := trans S.sum_mem ha
  have h₂ := trans S.sum_mem hb
  refine S.mem_sum.mpr ⟨union_mem h₁ h₂, fun y hy ↦ (ZFSet.mem_union.mp hy).elim
    (fun h ↦ S.sub ha h) (fun h ↦ S.sub hb h),
    isCountableIn_union h₁ h₂ (S.countable ha) (S.countable hb), fun i hi ↦ ?_⟩
  refine (S.valid hi).mono (fibre_mem S.space (trans S.index hi) (union_mem h₁ h₂)) ?_
    ((S.valid hi).add (S.project ha hi) (S.project hb hi))
  intro x hx
  obtain ⟨hx, h⟩ := mem_fibre.mp hx
  exact ZFSet.mem_union.mpr ((ZFSet.mem_union.mp h).imp (fun h ↦ mem_fibre.mpr ⟨hx, h⟩)
    (fun h ↦ mem_fibre.mpr ⟨hx, h⟩))

theorem mono (ha : a ∈ V) (hs : a ⊆ b) (hb : b ∈ S.sum) : a ∈ S.sum :=
  S.mem_sum.mpr ⟨ha, hs.trans (S.sub hb), isCountableIn_of_subset ha (trans S.sum_mem hb) hs
    (S.countable hb), fun _ hi ↦ (S.valid hi).mono (fibre_mem S.space (trans S.index hi) ha)
    (fun _ hx ↦ mem_fibre.mpr ((mem_fibre.mp hx).imp_right fun h ↦ hs h)) (S.project hb hi)⟩

end IdealFamily

end TopologyByExample.Forcing.ThinSets
