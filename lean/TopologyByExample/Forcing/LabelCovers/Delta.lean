/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Poset
public import TopologyByExample.Forcing.LabelCovers.Definable
import TopologyByExample.Forcing.HereditaryRows.Limits
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Common roots and petals of a fixed finite size

The vertices outside the root eventually exceed each fixed countable ordinal. We retain the
original indices so that thinning out a family of conditions preserves the order of its labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

/-- A cofinal list of conditions with a common root and eventually high petals. -/
structure Petals (V : Set ZFSet.{u}) [TransitiveModel V] (R J p r k : ZFSet.{u}) : Prop where
  /-- The index set is in the model. -/
  mem : J ∈ V
  /-- Indices are countable ordinals. -/
  sub : J ⊆ aleph1In V
  /-- The list is unbounded. -/
  cofinal : IsCofinalAleph1In V J
  /-- The list of conditions belongs to the model. -/
  family : p ∈ V
  /-- The root belongs to the model. -/
  base : r ∈ V
  /-- The assigned sets are conditions. -/
  free : ∀ i ∈ J, apply p i ∈ FreePoset.freeParts V R
  /-- The common part. -/
  root : ∀ i ∈ J, r ⊆ apply p i
  /-- The size of each petal is finite. -/
  nat : k ∈ ZFSet.omega
  /-- The petals have a common size. -/
  size : ∀ i ∈ J, HasBijectionIn V k (apply p i \ r)
  /-- The petals eventually lie above any given countable ordinal. -/
  high : ∀ α ∈ aleph1In V, ∃ β ∈ aleph1In V,
    ∀ i ∈ J, β ∈ i → ∀ x ∈ apply p i \ r, α ∈ x

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R J p r k i : ZFSet.{u}}

/-- Thin out to a family with a common root and petals of one size. -/
theorem exists_petals (hJ : J ∈ V) (hs : J ⊆ aleph1In V) (hu : IsCofinalAleph1In V J)
    (hp : p ∈ V) {X : ZFSet.{u}} (hf : ZFSet.IsFunc J X p)
    (hc : ∀ i ∈ J, apply p i ∈ FreePoset.freeParts V R) :
    ∃ I ⊆ J, ∃ r k, Petals V R I p r k := by
  have hpf := isFunction_of_isFunc hf
  obtain ⟨I, hI, hIJ, hiu, r, hr, hroot, hh⟩ := exists_root hJ hs hu hp (fun i hi ↦ by
    obtain ⟨hm, hsub, hfin, -⟩ := FreePoset.mem_freeParts.mp (hc i hi)
    exact ⟨_, hm, pair_apply_mem_of_isFunc hf hi, hsub, hfin⟩)
    fun _ _ _ h h' ↦ hpf.2 _ _ _ h h'
  have hK : Definable2 V fun i k ↦ HasBijectionIn V k (apply p i \ r) := by
    have hd := definable_hasBijectionIn (V := V)
    zfdef [hd, def_sdiff (V := V), closed_sdiff (V := V)]
  obtain ⟨k, hk, hku⟩ := hiu.exists_fibre hI (fun _ h ↦ hs (hIJ h)) omega_mem
    (hasInjectionIn_refl omega_mem) hK fun i hi ↦ by
      obtain ⟨hm, -, hfin, -⟩ := FreePoset.mem_freeParts.mp (hc i (hIJ hi))
      obtain ⟨n, hn⟩ := isFiniteIn_of_finite (sdiff_mem hm hr)
        (hfin.subset fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1)
      exact ⟨_, zfNat_mem_omega n, hn⟩
  let K := ZFSet.sep (fun i ↦ HasBijectionIn V k (apply p i \ r)) I
  have hkV := trans (omega_mem (M := V)) hk
  have hKJ : K ⊆ J := fun _ h ↦ hIJ (ZFSet.mem_sep.mp h).1
  refine ⟨K, hKJ, r, k, sep_mem_of_definable (by zfdef [hK]) hI, fun _ h ↦ hs (hKJ h),
    hku, hp, hr, fun i hi ↦ hc i (hKJ hi),
    fun i hi ↦ hroot i (ZFSet.mem_sep.mp hi).1 _ (pair_apply_mem_of_isFunc hf (hKJ hi)),
    hk, fun _ hi ↦ (ZFSet.mem_sep.mp hi).2, fun α hα ↦ ?_⟩
  obtain ⟨β, hβ, hb⟩ := hh α hα
  refine ⟨β, hβ, fun i hi hbi x hx ↦ ?_⟩
  exact hb i (ZFSet.mem_sep.mp hi).1 hbi _ (pair_apply_mem_of_isFunc hf (hKJ hi))
    x (ZFSet.mem_sdiff.mp hx).1 (ZFSet.mem_sdiff.mp hx).2

/-- Every petal is a finite set of countable ordinals. -/
theorem Petals.finite (h : Petals V R J p r k) (hi : i ∈ J) :
    apply p i \ r ∈ finSubsetsIn V (aleph1In V) := by
  obtain ⟨-, hs, hf, -⟩ := FreePoset.mem_freeParts.mp (h.free i hi)
  exact mem_finSubsetsIn_of_subset aleph1In_mem (mem_finSubsetsIn_of_finite aleph1In_mem hf hs)
    fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1

end TopologyByExample.Forcing.LabelCovers
