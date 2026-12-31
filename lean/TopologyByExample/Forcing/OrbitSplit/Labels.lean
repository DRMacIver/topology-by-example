/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.OrbitSplit.Ideals
import TopologyByExample.Forcing.Cardinals.Hessenberg
import TopologyByExample.Forcing.Definability.Choice

/-!
# Ground labels for the separator order

Under the continuum hypothesis, a single enumeration with domain the first
uncountable ordinal suffices to list every pair from two orthogonal ideals.
Index zero lists the pair of empty sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitSplit

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {U T X Y : ZFSet.{u}}

/-- Joint enumeration of the two ideals by ground labels. -/
structure Labels (V : Set ZFSet.{u}) [TransitiveModel V] (U T X Y : ZFSet.{u}) : Prop where
  left : Ideal V U
  right : Ideal V T
  apart : ∀ x ∈ U, ∀ y ∈ T, Apart x y
  x_mem : X ∈ V
  y_mem : Y ∈ V
  x_func : ZFSet.IsFunc (aleph1In V) U X
  y_func : ZFSet.IsFunc (aleph1In V) T Y
  zero : apply X ∅ = ∅ ∧ apply Y ∅ = ∅
  onto : ∀ x ∈ U, ∀ y ∈ T, ∃ p ∈ aleph1In V, apply X p = x ∧ apply Y p = y

theorem Labels.flip (h : Labels V U T X Y) : Labels V T U Y X where
  left := h.right
  right := h.left
  apart _ hy _ hx := (h.apart _ hx _ hy).symm
  x_mem := h.y_mem
  y_mem := h.x_mem
  x_func := h.y_func
  y_func := h.x_func
  zero := h.zero.symm
  onto := by
    intro y hy x hx
    obtain ⟨p, hp, hx', hy'⟩ := h.onto x hx y hy
    exact ⟨p, hp, hy', hx'⟩

private theorem Ideal.small (h : Ideal V U) (hc : CHIn V) :
    HasInjectionIn V U (aleph1In V) :=
  hasInjectionIn_trans h.mem (powersetIn_mem omega_mem) aleph1In_mem
    (hasInjectionIn_of_subset h.mem h.sub) hc

/-- The labels can be chosen before the set of integers to which separation
is restricted is known. -/
theorem exists_labels (hc : CHIn V) (hu : Ideal V U) (ht : Ideal V T)
    (ha : ∀ x ∈ U, ∀ y ∈ T, Apart x y) : ∃ X Y, Labels V U T X Y := by
  have hw := aleph1In_mem (M := V)
  have hU := hu.mem
  have hT := ht.mem
  have h₀ := zero_mem_aleph1 (M := V)
  obtain ⟨e, he, ⟨hf, hs⟩, he₀⟩ := exists_surjection_apply_empty hw h₀ (prod_mem hU hT)
    (ZFSet.pair_mem_prod.mpr ⟨hu.zero, ht.zero⟩)
    (hasInjectionIn_prod_of_bounds hw isCardinalIn_aleph1In omega_subset_aleph1In
      hU hT (hu.small hc) (ht.small hc))
  obtain ⟨X, hx, hxf, hxe⟩ := exists_selector_of_definable hw hU
    (P := fun p x ↦ ∃ y ∈ T, apply e p = ZFSet.pair x y) (by zfdef)
    fun _ hp ↦ ZFSet.mem_prod.mp (apply_mem_codomain hf hp)
  obtain ⟨Y, hy, hyf, hye⟩ := exists_selector_of_definable hw hT
    (P := fun p y ↦ ∃ x ∈ U, apply e p = ZFSet.pair x y) (by zfdef) (by
      intro p hp
      obtain ⟨x, hx', y, hy', h⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hf hp)
      exact ⟨y, hy', x, hx', h⟩)
  have read {p x y} (hp : p ∈ aleph1In V) (h : apply e p = ZFSet.pair x y) :
      apply X p = x ∧ apply Y p = y := by
    obtain ⟨_, _, h₁⟩ := hxe _ hp
    obtain ⟨_, _, h₂⟩ := hye _ hp
    exact ⟨(ZFSet.pair_inj.mp (h₁.symm.trans h)).1, (ZFSet.pair_inj.mp (h₂.symm.trans h)).2⟩
  refine ⟨X, Y, hu, ht, ha, hx, hy, hxf, hyf, read h₀ he₀, ?_⟩
  intro x hx' y hy'
  obtain ⟨p, hp, h⟩ := hs _ (ZFSet.pair_mem_prod.mpr ⟨hx', hy'⟩)
  exact ⟨p, hp, read hp (apply_eq_of_mem (isFunction_of_isFunc hf) h)⟩

end TopologyByExample.Forcing.OrbitSplit
