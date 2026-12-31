/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Book
public import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.TowerAutomorphisms.Coding
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Listing potential Hechler conditions in the ground model

At each prefix of a finite support iteration, list all pairs of a stem and a countable
name for a subset of the product of the finite sequences with the natural numbers. The
first pair is empty. Only the domain of the iteration is used, so the list can be fixed
before choosing any of the iterands.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {β A : ZFSet.{u}}

/-- The possible countable names for graphs of bounds. -/
def bounds (V : Set ZFSet.{u}) [TransitiveModel V] (β : ZFSet.{u}) : ZFSet.{u} :=
  cntSubsetsIn V (ZFSet.prod (fsDomain V β) (ZFSet.prod natSeqs ZFSet.omega))

theorem bounds_mem (hβ : β ∈ V) : bounds V β ∈ V :=
  cntSubsetsIn_mem (prod_mem (fsDomain_mem hβ) (prod_mem natSeqs_mem omega_mem))

/-- A fixed enumeration of pairs of stems and names for bounds at each stage. -/
structure Listing (V : Set ZFSet.{u}) [TransitiveModel V] (A : ZFSet.{u}) : Prop where
  mem : A ∈ V
  zero : ∀ β ∈ aleph2In V, apply (apply A β) ∅ = ZFSet.pair ∅ ∅
  total : ∀ β ∈ aleph2In V, ∀ i ∈ aleph1In V, ∃ s ∈ natSeqs, ∃ ν ∈ bounds V β,
    apply (apply A β) i = ZFSet.pair s ν
  surj : ∀ β ∈ aleph2In V, ∀ s ∈ natSeqs, ∀ ν ∈ bounds V β, ∃ i ∈ aleph1In V,
    apply (apply A β) i = ZFSet.pair s ν

private theorem bounds_inj (hc : CHIn V) (hβ : β ∈ aleph2In V) :
    HasInjectionIn V (ZFSet.prod natSeqs (bounds V β)) (aleph1In V) := by
  have hβV := trans aleph2In_mem hβ
  have h₁ := aleph1In_mem (M := V)
  have hC := isCardinalIn_aleph1In (M := V)
  have hω : ZFSet.omega.{u} ⊆ aleph1In V := omega_subset_aleph1In
  have hS : natSeqs.{u} ∈ V := natSeqs_mem
  have hωV := omega_mem (M := V)
  have hW := hasInjectionIn_of_subset hωV hω
  have hF := hasInjectionIn_trans hS hωV h₁ isCountableIn_finSeqs_omega hW
  have hP := prod_mem hS hωV
  have hD := fsDomain_mem (M := V) hβV
  exact hasInjectionIn_prod_of_bounds h₁ hC hω hS (bounds_mem hβV) hF
    (oca_ch_cntSubsets_inj hc (prod_mem hD hP) (hasInjectionIn_prod_of_bounds h₁ hC hω
      hD hP (hasInjectionIn_fsDomain_aleph1 hβ) (hasInjectionIn_prod_of_bounds h₁ hC hω
        hS hωV hF hW)))

private def Fits (V : Set ZFSet.{u}) [TransitiveModel V] (β y : ZFSet.{u}) : Prop :=
  ∃ s ∈ natSeqs, ∃ ν ∈ bounds V (aleph2In V), y = ZFSet.pair s ν ∧ ∀ p ∈ dom ν, dom p ⊆ β

private theorem fits_iff (hβ : β ∈ aleph2In V) (y : ZFSet.{u}) :
    Fits V β y ↔ y ∈ ZFSet.prod natSeqs (bounds V β) := by
  have hS : ZFSet.prod natSeqs ZFSet.omega.{u} ∈ V := prod_mem natSeqs_mem omega_mem
  have h₂ := aleph2In_mem (M := V)
  have hB {A} := mem_cntSubsetsIn (A := A) (prod_mem (fsDomain_mem (trans h₂ hβ)) hS)
  have hT {A} := mem_cntSubsetsIn (A := A) (prod_mem (fsDomain_mem h₂) hS)
  have hdom {p} := mem_fsDomain_iff_dom_subset (p := p) (trans h₂ hβ) h₂
    (isOrdinal_aleph2In.isTransitive _ hβ)
  constructor
  · rintro ⟨s, hs, ν, hν, rfl, hd⟩
    obtain ⟨hm, hu, hc⟩ := hT.mp hν
    refine ZFSet.pair_mem_prod.mpr ⟨hs, hB.mpr ⟨hm, fun x hx ↦ ?_, hc⟩⟩
    obtain ⟨p, hp, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hu hx)
    exact ZFSet.pair_mem_prod.mpr ⟨hdom.mpr ⟨hp, hd p (mem_dom.mpr ⟨v, hx⟩)⟩, hv⟩
  intro hy
  obtain ⟨s, hs, ν, hν, rfl⟩ := ZFSet.mem_prod.mp hy
  obtain ⟨hm, hu, hc⟩ := hB.mp hν
  refine ⟨s, hs, ν, hT.mpr ⟨hm, fun x hx ↦ ?_, hc⟩, rfl, fun p hp ↦ ?_⟩
  · obtain ⟨p, hp, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hu hx)
    exact ZFSet.pair_mem_prod.mpr ⟨(hdom.mp hp).1, hv⟩
  obtain ⟨x, hx⟩ := mem_dom.mp hp
  exact (hdom.mp (ZFSet.pair_mem_prod.mp (hu hx)).1).2

/-- CH suffices to list all potential Hechler conditions at all stages. -/
theorem exists_listing (hc : CHIn V) : ∃ A, Listing V A := by
  have hS : natSeqs.{u} ∈ V := natSeqs_mem
  have h₁ := aleph1In_mem (M := V)
  have h₂ := aleph2In_mem (M := V)
  have hT := bounds_mem h₂
  let Y := ZFSet.prod natSeqs (bounds V (aleph2In V))
  have hY : Y ∈ V := prod_mem hS hT
  have hFt : Definable2 V (Fits V) := by unfold Fits; zfdef
  let P (β e : ZFSet.{u}) := ZFSet.pair ∅ (ZFSet.pair ∅ ∅) ∈ e ∧
    (∀ i ∈ aleph1In V, ∀ y ∈ Y, ZFSet.pair i y ∈ e → Fits V β y) ∧
    ∀ y ∈ Y, Fits V β y → ∃ i ∈ aleph1In V, ZFSet.pair i y ∈ e
  obtain ⟨A, hA, hf, hh⟩ := exists_selector_of_definable h₂ (funsIn_mem h₁ hY)
    (P := P) (by unfold P; zfdef [hFt]) fun β hβ ↦ by
      have he : (∅ : ZFSet.{u}) ∈ bounds V β :=
        (mem_cntSubsetsIn (prod_mem (fsDomain_mem (trans h₂ hβ)) (prod_mem hS omega_mem))).mpr
          ⟨empty_mem _, ZFSet.empty_subset _, isCountableIn_empty⟩
      have hsub : ZFSet.prod natSeqs (bounds V β) ⊆ Y := by
        intro y hy
        obtain ⟨s, hs, ν, hν, rfl, -⟩ := (fits_iff hβ y).mpr hy
        exact ZFSet.pair_mem_prod.mpr ⟨hs, hν⟩
      obtain ⟨e, heV, hef, hz, h, ht⟩ := Tower.exists_enum
        (prod_mem hS (bounds_mem (trans h₂ hβ))) hsub
        (ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, he⟩) (bounds_inj hc hβ)
      exact ⟨e, (mem_funsIn h₁ hY).mpr ⟨heV, hef⟩, hz,
        fun _ _ _ _ h' ↦ (fits_iff hβ _).mpr (h _ _ h'),
        fun _ _ h' ↦ ht _ ((fits_iff hβ _).mp h')⟩
  have hF {β} (hβ : β ∈ aleph2In V) := ((mem_funsIn h₁ hY).mp (apply_mem_codomain hf hβ)).2
  refine ⟨A, hA, fun β hβ ↦ apply_eq_of_mem (isFunction_of_isFunc (hF hβ)) (hh β hβ).1,
    fun β hβ i hi ↦ ?_, fun β hβ s hs ν hν ↦ ?_⟩
  · have hi' := apply_mem_codomain (hF hβ) hi
    exact ZFSet.mem_prod.mp ((fits_iff hβ _).mp ((hh β hβ).2.1 i hi _ hi'
      (pair_apply_mem (isFunction_of_isFunc (hF hβ)) ((dom_eq_of_isFunc (hF hβ)).symm ▸ hi))))
  · have hy := (fits_iff hβ _).mpr (ZFSet.pair_mem_prod.mpr ⟨hs, hν⟩)
    obtain ⟨s', hs', ν', hν', he, -⟩ := id hy
    obtain ⟨i, hi, h⟩ := (hh β hβ).2.2 _ (he.symm ▸ ZFSet.pair_mem_prod.mpr ⟨hs', hν'⟩) hy
    exact ⟨i, hi, apply_eq_of_mem (isFunction_of_isFunc (hF hβ)) h⟩

end TopologyByExample.Forcing.Hechler
