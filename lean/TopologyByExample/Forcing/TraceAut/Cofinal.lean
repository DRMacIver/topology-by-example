/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Basic
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Combining countable cofinal families

Cuts pass up a chain of algebras by transitivity, and an increasing union of
countable cofinality retains the property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {A B C I f x : ZFSet.{u}}

theorem countable_ran (hf : f ∈ V) (ha : A ∈ V) (h : ZFSet.IsFunc A B f)
    (hc : IsCountableIn V A) : IsCountableIn V (ran f) := by
  refine isCountableIn_of_injective (ran_mem hf) ha hc
    (R := fun i x ↦ apply f i = x) (by zfdef) ?_ fun _ _ _ _ _ _ e e' ↦ e.symm.trans e'
  intro y hy
  obtain ⟨i, hi⟩ := mem_ran.mp hy
  exact ⟨_, (ZFSet.pair_mem_prod.mp (h.1 hi)).1, apply_eq_of_mem (isFunction_of_isFunc h) hi⟩

theorem definable_basis : Definable3 V (Basis V) := by
  unfold Basis
  zfdef [definable1_isCountableIn, definable2_almostSubset]

theorem definable_cuts : Definable2 V (Cuts V) := by
  unfold Cuts
  zfdef [definable_basis]

/-- Cover the cut by countably many families, each cofinally controlled by a
countable part of the cut. -/
theorem basis_cover (ha : A ∈ V) (hx : x ∈ subsets V) (hi : I ∈ V) (hc : IsCountableIn V I)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 V P)
    (h : ∀ i ∈ I, ∃ C ∈ V, C ⊆ A ∧ IsCountableIn V C ∧ (∀ c ∈ C, AlmostSubset c x) ∧
      ∀ a ∈ A, P i a → ∃ c ∈ C, AlmostSubset a c)
    (hcover : ∀ a ∈ A, AlmostSubset a x → ∃ i ∈ I, P i a) :
    ∃ C ∈ V, Basis V A x C := by
  have hxm := (mem_subsets.mp hx).1
  let F (i C : ZFSet.{u}) := IsCountableIn V C ∧ (∀ c ∈ C, AlmostSubset c x) ∧
    ∀ a ∈ A, P i a → ∃ c ∈ C, AlmostSubset a c
  have hd : Definable2 V F := by
    unfold F
    zfdef [definable1_isCountableIn, definable2_almostSubset, hP]
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hi (powersetIn_mem ha) hd
    (fun i h' ↦ by
      obtain ⟨C, hm, hs, h⟩ := h _ h'
      exact ⟨_, (mem_powersetIn ha).mpr ⟨hm, hs⟩, h⟩)
  have hfi := isFunction_of_isFunc hff
  have hF : ∀ D ∈ ran f, D ⊆ A ∧ IsCountableIn V D ∧ ∀ c ∈ D, AlmostSubset c x := by
    intro D hD
    obtain ⟨i, he⟩ := mem_ran.mp hD
    obtain ⟨hI, hd⟩ := ZFSet.pair_mem_prod.mp (hff.1 he)
    obtain rfl := apply_eq_of_mem hfi he
    exact ⟨((mem_powersetIn ha).mp hd).2, (hfs i hI).1, (hfs i hI).2.1⟩
  refine ⟨_, sUnion_mem (ran_mem hf), fun a ha ↦ ?_,
    isCountableIn_sUnion_of_isCountableIn (ran_mem hf) (countable_ran hf hi hff hc)
      (fun D hD ↦ (hF D hD).2.1), fun a ha ↦ ?_, fun a ha hax ↦ ?_⟩
  · obtain ⟨D, hD, he⟩ := ZFSet.mem_sUnion.mp ha
    exact (hF D hD).1 he
  · obtain ⟨D, hD, he⟩ := ZFSet.mem_sUnion.mp ha
    exact (hF D hD).2.2 _ he
  obtain ⟨i, hI, hia⟩ := hcover a ha hax
  obtain ⟨c, hci, hac⟩ := (hfs i hI).2.2 a ha hia
  exact ⟨c, ZFSet.mem_sUnion.mpr ⟨_, apply_mem_ran_of_isFunc hff hI, hci⟩, hac⟩

theorem Cuts.refl (ha : A ⊆ subsets V) : Cuts V A A := by
  intro x hx
  have hm := (mem_subsets.mp (ha hx)).1
  refine ⟨_, singleton_mem hm, fun a h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hx,
    isCountableIn_singleton hm, fun a h ↦ ?_, fun a _ h ↦ ⟨_, ZFSet.mem_singleton.mpr rfl, h⟩⟩
  obtain rfl := ZFSet.mem_singleton.mp h
  exact AlmostSubset.of_subset subset_rfl

theorem Cuts.trans (h : Cuts V A B) (h' : Cuts V B C)
    (ha : A ∈ V) (has : A ⊆ B) (hbs : B ⊆ subsets V) (hcs : C ⊆ subsets V) : Cuts V A C := by
  intro x hx
  obtain ⟨I, hi, hs, hc, hb, hp⟩ := h' x hx
  refine basis_cover ha (hcs hx) hi hc (P := fun i a ↦ AlmostSubset a i)
    (by zfdef [definable2_almostSubset]) (fun i hi ↦ ?_) fun a ha ↦ hp _ (has ha)
  obtain ⟨D, hd, hs', hc', hb', hp'⟩ := h i (hs hi)
  exact ⟨D, hd, hs', hc', fun a ha ↦ (hb' a ha).trans (hb i hi)
    (mem_subsets.mp (hbs (has (hs' ha)))).2, hp'⟩


theorem Cuts.cover (ha : A ∈ V) (hi : I ∈ V) (hc : IsCountableIn V I)
    {B : ZFSet.{u} → ZFSet.{u}} (hB : Definable2 V fun i a ↦ a ∈ B i)
    (hs : ∀ i ∈ I, B i ⊆ A) (h : ∀ i ∈ I, Cuts V (B i) (subsets V))
    (hcover : ∀ a ∈ A, ∃ i ∈ I, a ∈ B i) : Cuts V A (subsets V) := by
  intro x hx
  have hxm := (mem_subsets.mp hx).1
  refine basis_cover ha hx hi hc (P := fun i a ↦ a ∈ B i ∧ AlmostSubset a x)
    (by zfdef [hB, definable2_almostSubset]) (fun i h' ↦ ?_) fun a ha hax ↦ ?_
  · obtain ⟨D, hd, hs', hc', hb', hp'⟩ := h i h' x hx
    exact ⟨D, hd, fun _ h ↦ hs _ h' (hs' h), hc', hb', fun a _ h ↦ hp' _ h.1 h.2⟩
  obtain ⟨i, hi, h⟩ := hcover _ ha
  exact ⟨i, hi, h, hax⟩

end TopologyByExample.Forcing.TraceAut
