/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Delta
public import TopologyByExample.Forcing.LabelCovers.Bounds
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse

/-!
# The countable chain condition for finite free sets

Apply the block test to the singleton filter bases on the petals of a putative uncountable
antichain. The resulting bound allows the choice of two compatible conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R J p r k i j : ZFSet.{u}}

/-- A missing edge from an earlier petal to a later one suffices when all vertices
of the first precede all vertices of the second. -/
theorem Petals.compat (h : Petals V R J p r k) (hR : R ∈ V) (hi : i ∈ J) (hj : j ∈ J)
    (hm : Misses R (apply p i \ r) (apply p j \ r))
    (hlt : ∀ x ∈ apply p i \ r, ∀ y ∈ apply p j \ r, x ∈ y) :
    (poset hR).Compat (apply p i) (apply p j) :=
  compat_of_misses (h.free i hi) (h.free j hj)
    (fun _ hx hy ↦ ZFSet.mem_sdiff.mpr ⟨hx, fun he ↦ hy (h.root j hj he)⟩)
    (fun _ hx hy ↦ ZFSet.mem_sdiff.mpr ⟨hx, fun he ↦ hy (h.root i hi he)⟩) hm
    fun y hy x hx hyx ↦ (ZFSet.mem_asymm hyx (hlt x hx y hy)).elim

private theorem singleton_block (h : Petals V R J p r k) {α β : ZFSet.{u}} (hi : i ∈ J)
    (hb : apply p i \ r ⊆ β) (ha : ∀ x ∈ apply p i \ r, α ∈ x) :
    Block V k α β {{apply p i \ r}} := by
  let s := apply p i \ r
  have hm : {s} ∈ ({{s}} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  refine ⟨⟨_, hm, trivial⟩, fun A hA ↦ ?_, fun A hA B hB ↦ ?_, fun A hA t ht ↦ ?_⟩
  · obtain rfl := ZFSet.mem_singleton.mp hA
    exact ⟨_, ZFSet.mem_singleton.mpr rfl, trivial⟩
  · obtain rfl := ZFSet.mem_singleton.mp hA
    obtain rfl := ZFSet.mem_singleton.mp hB
    exact ⟨_, hm, subset_rfl, subset_rfl⟩
  · obtain rfl := ZFSet.mem_singleton.mp hA
    obtain rfl := ZFSet.mem_singleton.mp ht
    exact ⟨hb, fun x hx ↦ ZFSet.mem_asymm (ha x hx), h.size i hi⟩

/-- Two different members of a cofinal family of petals are compatible. -/
theorem Petals.exists_compat (h : Petals V R J p r k) (hR : R ∈ V) (hb : Blocks V R) :
    ∃ i ∈ J, ∃ j ∈ J, i ∈ j ∧ (poset hR).Compat (apply p i) (apply p j) := by
  let P (β D : ZFSet.{u}) : Prop :=
    ∃ i ∈ J, i ∈ β ∧ apply p i \ r ⊆ β ∧ D = {{apply p i \ r}}
  have hP : Definable2 V P := by
    have hJ := h.mem
    have hp := h.family
    have hr := h.base
    zfdef [def_sdiff (V := V), closed_sdiff (V := V)]
  obtain ⟨ξ, hξ, hbound⟩ := hb.uniform h.nat hP fun α hα ↦ by
    obtain ⟨δ, hδ, hd⟩ := h.high α hα
    obtain ⟨i, hi, hdi⟩ := h.cofinal δ hδ
    have hf := h.finite hi
    obtain ⟨β, hβ, he⟩ := bound_fin (insert_mem_finSubsetsIn aleph1In_mem (h.sub hi) hf)
    have hsub : apply p i \ r ⊆ β := fun _ hx ↦ he (ZFSet.mem_insert_of_mem _ hx)
    exact ⟨β, hβ, _, singleton_mem (singleton_mem (mem_of_mem_finSubsetsIn aleph1In_mem hf)),
      ⟨i, hi, he (ZFSet.mem_insert _ _), hsub, rfl⟩, singleton_block h hi hsub (hd i hi hdi)⟩
  obtain ⟨δ, hδ, hd⟩ := h.high ξ hξ
  obtain ⟨γ, hγ, hδγ, hξγ⟩ := bound_pair hδ hξ
  obtain ⟨j, hj, hγj⟩ := h.cofinal γ hγ
  have hj' := h.sub hj
  obtain ⟨β, hβ, D, -, ⟨i, hi, hib, hs, rfl⟩, hA⟩ := hbound _ (h.finite hj)
  obtain ⟨s, hs', hm⟩ := hA _ (ZFSet.mem_singleton.mpr rfl)
  obtain rfl := ZFSet.mem_singleton.mp hs'
  refine ⟨i, hi, j, hj, mem_aleph1In_trans hj' (mem_aleph1In_trans hξ hib hβ)
    (mem_aleph1In_trans hj' hξγ hγj), h.compat hR hi hj hm fun x hx y hy ↦ ?_⟩
  exact mem_aleph1In_trans (subset_of_mem_finSubsetsIn aleph1In_mem (h.finite hj) hy)
    (mem_aleph1In_trans hξ (hs hx) hβ) (hd j hj (mem_aleph1In_trans hj' hδγ hγj) y hy)

/-- The block condition implies the countable chain condition for the poset of finite
free sets. -/
theorem ccc (hR : R ∈ V) (h : Blocks V R) : HasCCC V (poset hR) := by
  intro A hA ha
  by_contra hno
  obtain ⟨p, hp, hf⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hno
  obtain ⟨J, hs, r, k, hj⟩ := exists_petals aleph1In_mem subset_rfl
    isCofinalAleph1In_aleph1In hp hf.1 (R := R) fun _ h ↦ ha.1 (apply_mem_codomain hf.1 h)
  obtain ⟨i, hi, j, hj, hij, hcom⟩ := hj.exists_compat hR h
  refine ha.2 _ (apply_mem_codomain hf.1 (hs hi)) _ (apply_mem_codomain hf.1 (hs hj))
    (fun he ↦ ?_) hcom
  exact ZFSet.mem_irrefl _ (hf.apply_inj (hs hi) (hs hj) he ▸ hij)

end TopologyByExample.Forcing.LabelCovers
