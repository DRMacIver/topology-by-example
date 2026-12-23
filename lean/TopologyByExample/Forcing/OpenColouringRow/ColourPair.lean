/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
public import TopologyByExample.Forcing.OpenColouringRow.ColouringTraces
import TopologyByExample.Forcing.IndependentSplitting.Covering
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerSouslin.Trees

/-!
# Pairs of colouring posets without a ccc product

Let the pairs of elements of `ω₁` be divided into two classes. A model in which the colouring
posets of both classes are ccc does not satisfy Martin's axiom at `ℵ₁`: a colouring of `ω₁` with
countably many colours for the first class would give an uncountable set all of whose pairs belong
to the second class, and so an uncountable antichain of the second poset
(`IsColourPair.not_martinAxiomAleph1In`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.KeptPair

open TransitiveModel CoherentTree CccPrecaliber

/-- Any `ℵ₁` dense subsets of the poset are met by a filter of the model. -/
@[expose] def HasFilters (N : Set ZFSet.{u}) [TransitiveModel N] (Q : ForcingPoset N) : Prop :=
  ∀ 𝒟 ∈ N, HasInjectionIn N 𝒟 (aleph1In N) → (∀ D ∈ 𝒟, Q.IsDense D) →
    ∃ H ∈ N, H ⊆ Q.P ∧ Q.one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D

variable {N : Set ZFSet.{u}} [TransitiveModel N] {X D : ZFSet.{u}}

/-- If the colouring poset of an irreflexive relation on an uncountable set has filters for `ℵ₁`
dense sets, then there is an uncountable set without related elements. -/
theorem exists_free {hX : X ∈ N} {hD : D ∈ N} (hXi : HasInjectionIn N X (aleph1In N))
    (hXu : ¬ IsCountableIn N X) (hirr : ∀ x, ZFSet.pair x x ∉ D)
    (hF : HasFilters N (colourPoset N X D hX hD)) :
    ∃ A ∈ N, A ⊆ X ∧ ¬ IsCountableIn N A ∧ ∀ x ∈ A, ∀ y ∈ A, ZFSet.pair x y ∉ D := by
  obtain ⟨F, hFN, hFi, hFx, hFm⟩ := HechlerSouslin.exists_family hX hD hXi
  obtain ⟨H, hH, hHP, -, -, hdir, hmeet⟩ := hF F hFN hFi fun A hA ↦ by
    obtain ⟨x, hx, rfl⟩ := hFm A hA
    exact coloured_dense hx (hirr x)
  have hU : ZFSet.sUnion H ∈ N := sUnion_mem hH
  obtain ⟨n, hn, hnu⟩ := exists_uncountable_class hX (omega_mem (M := N)) isCountableIn_omega hXu
    (R := fun x n ↦ ZFSet.pair x n ∈ ZFSet.sUnion H) (by zfdef) fun x hx ↦ by
      obtain ⟨p, hp, h⟩ := hmeet _ (hFx x hx)
      obtain ⟨-, n, hn, h⟩ := ZFSet.mem_sep.mp h
      exact ⟨n, hn, ZFSet.mem_sUnion.mpr ⟨p, hp, h⟩⟩
  have hnN := trans (M := N) omega_mem hn
  refine ⟨_, sep_mem_of_definable (by zfdef) hX, ZFSet.sep_subset, hnu, fun x hx y hy hxy ↦ ?_⟩
  obtain ⟨hx, hxn⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨hy, hyn⟩ := ZFSet.mem_sep.mp hy
  obtain ⟨p, hp, hxp⟩ := ZFSet.mem_sUnion.mp hxn
  obtain ⟨q, hq, hyq⟩ := ZFSet.mem_sUnion.mp hyn
  obtain ⟨r, hr, hrp, hrq⟩ := hdir p hp q hq
  exact ((mem_colourConditions hX).mp (hHP hr)).2.2.2 _ ((colourPoset_le_iff.mp hrp).2.2 hxp) _
    ((colourPoset_le_iff.mp hrq).2.2 hyq) (mem_colourOrder.mpr ⟨x, hx, y, hy, n, hn, rfl, rfl, hxy⟩)

/-- The colouring poset of a relation on `ω₁`. -/
noncomputable abbrev colPoset (N : Set ZFSet.{u}) [TransitiveModel N] (D : ZFSet.{u})
    (hD : D ∈ N) : ForcingPoset N :=
  colourPoset N (aleph1In N) D aleph1In_mem hD

/-- Two relations which cover the pairs of elements of `ω₁`, have countable rows and give ccc
colouring posets. -/
structure IsColourPair (N : Set ZFSet.{u}) [TransitiveModel N] (D : Bool → ZFSet.{u}) : Prop where
  mem : ∀ i, D i ∈ N
  irrefl : ∀ i x, ZFSet.pair x x ∉ D i
  joined : ∀ x ∈ aleph1In N, ∀ y ∈ aleph1In N, x ≠ y →
    Joined (D true) x y ∨ Joined (D false) x y
  rows : ∀ i, CountableRows (aleph1In N) (D i)
  ccc : ∀ i, HasCCC N (colPoset N (D i) (mem i))

/-- Martin's axiom fails at `ℵ₁` if there are two such relations. -/
theorem IsColourPair.not_martinAxiomAleph1In {D : Bool → ZFSet.{u}} (h : IsColourPair N D) :
    ¬ MartinAxiomAleph1In N := by
  intro hMA
  have h1 := aleph1In_mem (M := N)
  have hi := hasInjectionIn_of_subset h1 (fun _ (h : _ ∈ aleph1In N) ↦ h)
  obtain ⟨A, hA, hAs, hAu, hfree⟩ := exists_free (hX := h1) (hD := h.mem true) hi
    not_isCountableIn_aleph1In (h.irrefl true)
      fun 𝒟 h𝒟 h𝒟i h𝒟d ↦ hMA _ (h.ccc true) (hasInjectionIn_colourPoset hi) 𝒟 h𝒟 h𝒟i h𝒟d
  -- the conditions which colour one member of the set
  have h0 := empty_mem N
  have h0w : (∅ : ZFSet.{u}) ∈ ZFSet.omega := ZFSet.omega_zero
  have hP := (colPoset N (D false) (h.mem false)).P_mem
  let P := colourConditions N (aleph1In N) (D false)
  have hPN : P ∈ N := hP
  let R (a p : ZFSet.{u}) : Prop := ∀ z ∈ N, z ∈ p ↔ z = ZFSet.pair a ∅
  have hR : Definable2 N R := by
    unfold R
    zfdef
  have hRe {a p : ZFSet.{u}} (ha : a ∈ N) (hp : p ∈ N) (h : R a p) : p = {ZFSet.pair a ∅} :=
    ZFSet.ext fun z ↦ by
      rw [ZFSet.mem_singleton]
      exact ⟨fun hz ↦ (h z (trans hp hz)).mp hz, fun hz ↦ (h z (hz ▸ pair_mem ha h0)).mpr hz⟩
  let B := ZFSet.sep (fun p ↦ ∃ a ∈ A, R a p) P
  have hB : B ∈ N := sep_mem_of_definable (by zfdef [hR]) hPN
  have hs {a : ZFSet.{u}} (ha : a ∈ A) : {ZFSet.pair a ∅} ∈ P := by
    have hz := ZFSet.pair_mem_prod.mpr ⟨hAs ha, h0w⟩
    refine (mem_colourConditions h1).mpr ⟨singleton_mem (pair_mem (trans hA ha) h0), fun z hz' ↦
      ZFSet.mem_singleton.mp hz' ▸ hz, CohenSymmetry.finite_in
        (singleton_mem (pair_mem (trans hA ha) h0)) ((Set.finite_singleton _).subset fun z hz ↦
          ZFSet.mem_singleton.mp hz), fun x hx y hy hxy ↦ ?_⟩
    obtain ⟨b, -, c, -, n, -, rfl, rfl, hD⟩ := mem_colourOrder.mp hxy
    rw [(ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hx)).1,
      (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).1] at hD
    exact h.irrefl false _ hD
  refine hAu (SouslinPair.countable_of_relation hA hB (h.ccc false B hB ⟨ZFSet.sep_subset,
    fun p hp q hq hne hc ↦ ?_⟩) hR (fun a ha ↦ ⟨_, ZFSet.mem_sep.mpr ⟨hs ha, a, ha, ?_⟩, ?_⟩)
      fun a ha a' ha' p hp hr hr' ↦ ?_)
  · obtain ⟨hpP, a, ha, hap⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨hqP, b, hb, hbq⟩ := ZFSet.mem_sep.mp hq
    obtain rfl := hRe (trans hA ha) (trans hPN hpP) hap
    obtain rfl := hRe (trans hA hb) (trans hPN hqP) hbq
    obtain ⟨r, hr, hrp, hrq⟩ := hc
    have hr := ((mem_colourConditions h1).mp hr).2.2.2
    have h2 := (colourPoset_le_iff.mp hrp).2.2 (ZFSet.mem_singleton.mpr rfl)
    have h3 := (colourPoset_le_iff.mp hrq).2.2 (ZFSet.mem_singleton.mpr rfl)
    have hab : a ≠ b := fun h ↦ hne (h ▸ rfl)
    rcases h.joined a (hAs ha) b (hAs hb) hab with (h | h) | (h | h)
    · exact hfree a ha b hb h
    · exact hfree b hb a ha h
    · exact hr _ h2 _ h3 (mem_colourOrder.mpr ⟨a, hAs ha, b, hAs hb, ∅, h0w, rfl, rfl, h⟩)
    · exact hr _ h3 _ h2 (mem_colourOrder.mpr ⟨b, hAs hb, a, hAs ha, ∅, h0w, rfl, rfl, h⟩)
  · exact fun z _ ↦ ZFSet.mem_singleton
  · exact fun z _ ↦ ZFSet.mem_singleton
  · have hpN := trans hB hp
    have h := (hRe (trans hA ha) hpN hr).symm.trans (hRe (trans hA ha') hpN hr')
    exact (ZFSet.pair_inj.mp (ZFSet.singleton_injective h)).1

/-- The conditions of the colouring poset are the same in a larger model with the same `ω₁`. -/
theorem colourConditions_eq {M : Set ZFSet.{u}} [TransitiveModel M] (hMN : M ⊆ N)
    (hX : X ∈ M) : colourConditions N X D = colourConditions M X D := by
  have hP := prod_mem hX (omega_mem (M := M))
  have h : b3FinSubsetsIn N (ZFSet.prod X ZFSet.omega) =
      b3FinSubsetsIn M (ZFSet.prod X ZFSet.omega) := ZFSet.ext fun p ↦
    ⟨fun h ↦ IndependentSplitting.fin_of_subset hP (finite_of_mem_fin (hMN hP) h)
      ((mem_b3FinSubsetsIn (hMN hP)).mp h).2.1, fun h ↦ IndependentSplitting.fin_of_subset (hMN hP)
        (finite_of_mem_fin hP h) ((mem_b3FinSubsetsIn hP).mp h).2.1⟩
  unfold colourConditions
  rw [h]

end TopologyByExample.Forcing.KeptPair
