/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Measure

/-!
# Selecting colours on measure-one sets

For fewer than κ colours, at least one colour occurs almost everywhere.
Apply this to the last variable of the colouring of triples, then to the
last variable of the resulting colouring of pairs, and finally to the
colouring of singletons.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TriplePartition

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ U I C f : ZFSet.{u}}

/-- A smaller set of colours suffices to get a measure-one class. -/
theorem Measure.colour (m : Measure M κ U) (hc : C ∈ M)
    (hs : ∃ α ∈ κ, HasInjectionIn M C α) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Definable2 M R) (h : ∀ x ∈ κ, ∃ c ∈ C, R x c) :
    ∃ c ∈ C, Large U (fun x ↦ R x c) := by
  obtain ⟨α, ha, hi⟩ := hs
  obtain ⟨c, hc', -⟩ := h _ m.large
  obtain ⟨g, hg, hgf, hgs⟩ := hasSurjectionIn_of_hasInjectionIn hc (trans m.mem ha) hc' hi
  by_contra! hn
  have hd : Definable2 M (fun i x ↦ ¬ R x (apply g i)) := by zfdef [hr]
  have hl := m.all ha hd fun i hin ↦ by
    have him := trans (trans m.mem ha) hin
    have hd' : Definable1 M fun x ↦ R x (apply g i) := by zfdef [hr]
    exact (m.decide hd').resolve_left (hn _ (apply_mem_codomain hgf hin))
  obtain ⟨x, hx, ht⟩ := m.witness hl
  obtain ⟨c, hcc, hxc⟩ := h x hx
  obtain ⟨i, hi, hix⟩ := hgs c hcc
  exact ht i hi ((apply_eq_of_mem (isFunction_of_isFunc hgf) hix).symm ▸ hxc)

/-- Choose such colours simultaneously for an internal indexed family. -/
theorem Measure.colours (m : Measure M κ U) (hi : I ∈ M) (hc : C ∈ M)
    (hs : ∃ α ∈ κ, HasInjectionIn M C α)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Definable3 M R) (h : ∀ i ∈ I, ∀ x ∈ κ, ∃ c ∈ C, R i x c) :
    ∃ g ∈ M, IsFunc I C g ∧ ∀ i ∈ I, Large U (fun x ↦ R i x (apply g i)) := by
  have hu := m.ultra.mem
  have hd : Definable2 M fun i c ↦ Large U (fun x ↦ R i x c) := by
    unfold Large
    zfdef [hr]
  exact exists_selector_of_definable hi hc hd fun i h' ↦
    have hm := trans hi h'
    m.colour hc hs (R := R i) (by zfdef [hr]) (h i h')

/-- Three successive choices of a colour in the last variable. -/
structure Tables (M : Set ZFSet.{u}) (κ U C f g h c : ZFSet.{u}) : Prop where
  pairs : g ∈ M
  singles : h ∈ M
  colour : c ∈ C
  first : Large U fun x ↦ apply h x = c
  second : ∀ x ∈ κ, Large U fun y ↦ apply g (pair x y) = apply h x
  third : ∀ x ∈ κ, ∀ y ∈ κ, Large U fun z ↦ apply f (pair x (pair y z)) = apply g (pair x y)

theorem Measure.tables (m : Measure M κ U) (hc : C ∈ M)
    (hs : ∃ α ∈ κ, HasInjectionIn M C α) (hf : f ∈ M)
    (hff : IsFunc (prod κ (prod κ κ)) C f) : ∃ g h c, Tables M κ U C f g h c := by
  have hk := m.mem
  let R (i z c : ZFSet.{u}) := ∃ x ∈ κ, ∃ y ∈ κ, i = pair x y ∧ apply f (pair x (pair y z)) = c
  have hr : Definable3 M R := by unfold R; zfdef
  obtain ⟨g, hg, hgf, hg'⟩ := m.colours (prod_mem hk hk) hc hs hr fun i hi z hz ↦ by
    obtain ⟨x, hx, y, hy, rfl⟩ := mem_prod.mp hi
    exact ⟨_, apply_mem_codomain hff (pair_mem_prod.mpr ⟨hx, pair_mem_prod.mpr ⟨hy, hz⟩⟩),
      x, hx, y, hy, rfl, rfl⟩
  obtain ⟨h, hh, hhf, hh'⟩ := m.colours hk hc hs
    (R := fun x y c ↦ apply g (pair x y) = c) (by zfdef)
    fun _ hx _ hy ↦ ⟨_, apply_mem_codomain hgf (pair_mem_prod.mpr ⟨hx, hy⟩), rfl⟩
  obtain ⟨c, hc', he⟩ := m.colour hc hs (R := fun x c ↦ apply h x = c) (by zfdef)
    fun _ hx ↦ ⟨_, apply_mem_codomain hhf hx, rfl⟩
  refine ⟨g, h, c, hg, hh, hc', he, hh', fun x hx y hy ↦ ?_⟩
  refine (hg' _ (pair_mem_prod.mpr ⟨hx, hy⟩)).mono ?_
  rintro z ⟨_, _, _, _, hxy, h⟩
  obtain ⟨rfl, rfl⟩ := pair_inj.mp hxy
  exact h

end TopologyByExample.Forcing.TriplePartition
