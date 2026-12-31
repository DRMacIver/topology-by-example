/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Orthogonal ideals of ground sets

To separate two orthogonal families, enlarge the first one to the orthogonal of the
second, then the second to the orthogonal of the enlarged first. Both families now
admit unions and deletions within the ground model. These operations will give
common extensions of compatible pairs and dense sets for the separation forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitSplit

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A D x y : ZFSet.{u}}

/-- An integer bounds all common elements. -/
@[expose] def Apart (x y : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, ∀ m ∈ x, m ∈ y → m ∈ k

theorem Apart.symm (h : Apart x y) : Apart y x := by
  obtain ⟨k, hk, he⟩ := h
  exact ⟨k, hk, fun m hy hx ↦ he m hx hy⟩

theorem Apart.finite (h : Apart x y) : {m | m ∈ x ∧ m ∈ y}.Finite := by
  obtain ⟨k, hk, he⟩ := h
  exact (finite_of_mem_omega hk).subset fun m hm ↦ he m hm.1 hm.2

/-- An ideal of subsets of the integers in a transitive model. -/
structure Ideal (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u}) : Prop where
  mem : A ∈ V
  sub : A ⊆ powersetIn V ZFSet.omega
  zero : ∅ ∈ A
  union : ∀ x ∈ A, ∀ y ∈ A, x ∪ y ∈ A
  diff : ∀ x ∈ A, ∀ y ∈ V, x \ y ∈ A

private noncomputable def perp (V : Set ZFSet.{u}) [TransitiveModel V] (D : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∀ y ∈ D, Apart x y) (powersetIn V ZFSet.omega)

private theorem mem_perp : x ∈ perp V D ↔
    x ∈ powersetIn V ZFSet.omega ∧ ∀ y ∈ D, Apart x y :=
  ZFSet.mem_sep

private theorem ideal_perp (hd : D ∈ V) : Ideal V (perp V D) where
  mem := sep_mem_of_definable (by unfold Apart; zfdef) (powersetIn_mem omega_mem)
  sub _ hx := (mem_perp.mp hx).1
  zero := mem_perp.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨empty_mem V, by simp⟩,
    fun _ _ ↦ ⟨∅, ZFSet.omega_zero, by simp⟩⟩
  union := by
    intro x hx y hy
    obtain ⟨hx', he⟩ := mem_perp.mp hx
    obtain ⟨hy', hf⟩ := mem_perp.mp hy
    obtain ⟨hxV, hxs⟩ := (mem_powersetIn omega_mem).mp hx'
    obtain ⟨hyV, hys⟩ := (mem_powersetIn omega_mem).mp hy'
    refine mem_perp.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨union_mem hxV hyV,
      fun _ hu ↦ (ZFSet.mem_union.mp hu).elim (hxs ·) (hys ·)⟩, ?_⟩
    intro z hz
    obtain ⟨k, hk, hk'⟩ := he z hz
    obtain ⟨l, hl, hl'⟩ := hf z hz
    refine ⟨_, union_mem_omega hk hl, fun m hm hmz ↦ ZFSet.mem_union.mpr ?_⟩
    exact (ZFSet.mem_union.mp hm).imp (fun h ↦ hk' m h hmz) (fun h ↦ hl' m h hmz)
  diff := by
    intro x hx y hy
    obtain ⟨hx', he⟩ := mem_perp.mp hx
    obtain ⟨hxV, hxs⟩ := (mem_powersetIn omega_mem).mp hx'
    refine mem_perp.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨sdiff_mem hxV hy,
      fun _ hu ↦ hxs (ZFSet.mem_sdiff.mp hu).1⟩, ?_⟩
    intro z hz
    obtain ⟨k, hk, hk'⟩ := he z hz
    exact ⟨k, hk, fun m hm ↦ hk' m (ZFSet.mem_sdiff.mp hm).1⟩

/-- Enlarge the two families without losing orthogonality. -/
theorem exists_ideals (ha : A ∈ V) (has : ∀ x ∈ A, x ⊆ ZFSet.omega)
    (hd : D ∈ V) (hds : ∀ y ∈ D, y ⊆ ZFSet.omega)
    (he : ∀ x ∈ A, ∀ y ∈ D, {m | m ∈ x ∩ y}.Finite) :
    ∃ U T, Ideal V U ∧ Ideal V T ∧ A ⊆ U ∧ D ⊆ T ∧ ∀ x ∈ U, ∀ y ∈ T, Apart x y := by
  have hu := ideal_perp hd
  refine ⟨_, _, hu, ideal_perp hu.mem, ?_, ?_, ?_⟩
  · intro x hx
    refine mem_perp.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨trans ha hx, has x hx⟩, ?_⟩
    intro y hy
    obtain ⟨k, hk, hb⟩ := exists_omega_bound_finite (he x hx y hy)
      fun _ hm ↦ has x hx (ZFSet.mem_inter.mp hm).1
    exact ⟨k, hk, fun m hmx hmy ↦ hb m (ZFSet.mem_inter.mpr ⟨hmx, hmy⟩)⟩
  · intro y hy
    exact mem_perp.mpr ⟨(mem_powersetIn omega_mem).mpr ⟨trans hd hy, hds y hy⟩,
      fun _ hx ↦ ((mem_perp.mp hx).2 y hy).symm⟩
  · exact fun x hx _ hy ↦ ((mem_perp.mp hy).2 x hx).symm

end TopologyByExample.Forcing.OrbitSplit
