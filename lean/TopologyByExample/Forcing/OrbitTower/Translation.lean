/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Normal
public import TopologyByExample.Forcing.OrbitTower.Parameters

/-!
# Renaming the conditions in tower promises

A change of branch acts on a name for a set of numbers by changing the
conditions witnessing each membership. To translate a set of promises we
rename each of its names without changing the level of any promise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTower

open TransitiveModel Tower

variable {f ν L L' y : ZFSet.{u}}

/-- Map the second entries of the pairs in a relation. -/
def mapRight (F : ZFSet.{u} → ZFSet.{u}) (R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun z : {z : dom R × ran R // ZFSet.pair z.1.val z.2.val ∈ R} ↦
    ZFSet.pair z.val.1.val (F z.val.2.val)

theorem mem_mapRight {F : ZFSet.{u} → ZFSet.{u}} :
    y ∈ mapRight F L ↔ ∃ i t, ZFSet.pair i t ∈ L ∧ y = ZFSet.pair i (F t) := by
  rw [mapRight, ZFSet.mem_range]
  constructor
  · rintro ⟨z, rfl⟩
    exact ⟨_, _, z.property, rfl⟩
  rintro ⟨i, t, h, rfl⟩
  exact ⟨⟨(⟨i, mem_dom.mpr ⟨t, h⟩⟩, ⟨t, mem_ran.mpr ⟨i, h⟩⟩), h⟩, rfl⟩

/-- Replace every condition in the name by its image under the change of branch. -/
def rename (f ν : ZFSet.{u}) : ZFSet.{u} := mapRight (apply f) ν

theorem mem_rename :
    y ∈ rename f ν ↔ ∃ i t, ZFSet.pair i t ∈ ν ∧ y = ZFSet.pair i (apply f t) :=
  mem_mapRight

/-- Translate the promises, leaving their levels unchanged. -/
def translate (f L : ZFSet.{u}) : ZFSet.{u} := mapRight (rename f) L

theorem mem_translate :
    y ∈ translate f L ↔ ∃ ζ ν, ZFSet.pair ζ ν ∈ L ∧ y = ZFSet.pair ζ (rename f ν) :=
  mem_mapRight

theorem translate_empty (f : ZFSet.{u}) : translate f ∅ = ∅ := by
  refine (ZFSet.eq_empty _).mpr fun _ hy ↦ ?_
  obtain ⟨_, _, hx, -⟩ := mem_translate.mp hy
  exact ZFSet.notMem_empty _ hx

theorem translate_mono (f : ZFSet.{u}) (h : L ⊆ L') : translate f L ⊆ translate f L' := by
  intro y hy
  obtain ⟨ζ, ν, hx, rfl⟩ := mem_translate.mp hy
  exact mem_translate.mpr ⟨ζ, ν, h hx, rfl⟩

theorem translate_low (f L γ : ZFSet.{u}) :
    translate f (low L γ) = low (translate f L) γ := by
  ext y
  constructor
  · intro hy
    obtain ⟨ζ, ν, hx, rfl⟩ := mem_translate.mp hy
    obtain ⟨h, hζ⟩ := pair_mem_low.mp hx
    exact pair_mem_low.mpr ⟨mem_translate.mpr ⟨ζ, ν, h, rfl⟩, hζ⟩
  intro hy
  obtain ⟨ζ, ν, hx, rfl⟩ := mem_translate.mp (low_subset hy)
  exact mem_translate.mpr ⟨ζ, ν, pair_mem_low.mpr ⟨hx, (pair_mem_low.mp hy).2⟩, rfl⟩

/-- The label action preserves stems and translates their promise sets. -/
structure Stable (V : Set ZFSet.{u}) [TransitiveModel V] (D : MixedTower.Code.{u}) (A : ZFSet.{u})
    (u : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) : Prop where
  sets : ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ L ∈ D.X, translate (apply A g) L ∈ D.X
  stem : ∀ β ∈ D.T, ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ i ∈ aleph1In V,
    D.st β (apply (u g β) i) = D.st β i
  prom : ∀ β ∈ D.T, ∀ g ∈ finSubsetsIn V (aleph1In V), ∀ i ∈ aleph1In V,
    D.pr β (apply (u g β) i) = translate (apply A g) (D.pr β i)

end TopologyByExample.Forcing.OrbitTower
