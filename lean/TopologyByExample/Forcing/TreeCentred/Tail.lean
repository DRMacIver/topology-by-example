/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Souslin
public import TopologyByExample.Forcing.HereditaryRows.StageFilters
public import TopologyByExample.Forcing.MixedIteration.CccOrder
public import TopologyByExample.Forcing.TreeCentred.Obstacles
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.HereditaryRows.FreeReduction
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Adding free sets to relations with countable bounded sets

Removing some pairs starting in a countable initial segment gives a thin
subrelation, so the corresponding free set order is ccc. The uncountable
free set it adds contains an uncountable free set for the original relation.
For an Aronszajn order this gives an uncountable antichain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel TreePoset FreePoset

/-- A free set forcing for a nonempty thin subrelation agreeing with `S`
above a countable initial segment. -/
@[expose] def FreeTail (V : Set ZFSet.{u}) [TransitiveModel V] (R S : ZFSet.{u}) : Prop :=
  ∃ T ∈ V, T ≠ ∅ ∧ T ⊆ S ∧ Thin V T ∧
    (∃ γ ∈ aleph1In V, ∀ x ∈ aleph1In V, ∀ y ∈ aleph1In V,
      x ∉ γ → ZFSet.pair x y ∈ S → ZFSet.pair x y ∈ T) ∧
    ∃ e ∈ V, IsCopy (freeParts V T) (promises V T) R (aleph1In V) e

theorem uniform_freeTail : Uniform.{u} fun V _ ρ ↦ FreeTail V (ρ 0) (ρ 1) := by
  unfold FreeTail promises
  uform_auto [uniform_isCopy, uniform_thin, term_free, term_bounded, term_fin]

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R S : ZFSet.{u}}

/-- All pairs are increasing, and a pair occurs above each cut. -/
@[expose] def HighPairs (O S : ZFSet.{u}) : Prop :=
  (∀ p ∈ S, ∃ x ∈ O, ∃ y ∈ O, p = ZFSet.pair x y ∧ x ∈ y) ∧
  ∀ γ ∈ O, ∃ x ∈ O, ∃ y ∈ O, γ ∈ x ∧ ZFSet.pair x y ∈ S

theorem HighPairs.lt {O x y : ZFSet.{u}} (h : HighPairs O S)
    (hp : ZFSet.pair x y ∈ S) : x ∈ y := by
  obtain ⟨_, _, _, _, he, hxy⟩ := h.1 _ hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact hxy

theorem IsAronszajnOrder.highPairs (h : IsAronszajnOrder V (aleph1In V) S) :
    HighPairs (aleph1In V) S := by
  refine ⟨h.1.lt, fun γ hγ ↦ ?_⟩
  obtain ⟨δ, hδ, hd⟩ := h.2 _ hγ
  obtain ⟨y, hy, hδy, -⟩ := exists_mem_aleph1In_above hδ hδ
  obtain ⟨x, -, hγx, hp⟩ := hd _ hy hδy
  exact ⟨x, (h.1.mem hp).1, y, hy, hγx, hp⟩

/-- The free set step is available under CH when all bounded sets are countable. -/
theorem HighPairs.exists_freeTail (h : HighPairs (aleph1In V) S)
    (hb : ∀ A ∈ V, A ⊆ aleph1In V → BoundedSetIn V (aleph1In V) S A → IsCountableIn V A)
    (hS : S ∈ V) (hCH : CHIn V) :
    ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ FreeTail V R S := by
  obtain ⟨T, ht, hts, z, hz, hzo, hzc, hst⟩ := exists_thin hS hb
  obtain ⟨γ, hγ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hz hzo hzc
  have tail : ∀ x ∈ aleph1In V, ∀ y ∈ aleph1In V, x ∉ γ → ZFSet.pair x y ∈ S →
      ZFSet.pair x y ∈ T := fun x hx y hy hn hp ↦
    hst x hx y hy (h.lt hp) (fun hz ↦ hn (hb x hz)) hp
  obtain ⟨x, hx, y, hy, hγx, hp⟩ := h.2 _ hγ
  have hn : T ≠ ∅ := fun he ↦ ZFSet.notMem_empty _ (he ▸ tail x hx y hy
    (ZFSet.mem_asymm hγx) hp)
  obtain ⟨R, hR, hs, hc⟩ := ht.exists_isCopy hCH
  exact ⟨R, hR, hs, T, ht.mem, hn, hts, ht, ⟨γ, hγ, tail⟩, hc⟩

/-- Under CH every Aronszajn order admits a free set iteration step. -/
theorem IsAronszajnOrder.exists_freeTail (h : IsAronszajnOrder V (aleph1In V) S)
    (hS : S ∈ V) (hCH : CHIn V) :
    ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ FreeTail V R S :=
  h.highPairs.exists_freeTail (fun _ ↦ h.1.countable_bounded) hS hCH

theorem IsSouslinOrder.exists_freeTail (h : IsSouslinOrder V (aleph1In V) S)
    (hS : S ∈ V) (hCH : CHIn V) :
    ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ FreeTail V R S :=
  (h.isAronszajnOrder hS).exists_freeTail hS hCH

/-- The free set order has a presentation with all obstructions chains of `S`. -/
theorem FreeTail.presentation (h : FreeTail V R S) : ∃ z ∈ V, TreeCopy V S R z := by
  obtain ⟨T, hT, hn, hs, ht, -, e, he, hc⟩ := h
  have ha := freeParts_mem hT
  have hb := promises_mem hT
  exact ⟨_, pair_mem (pair_mem hT he) (pair_mem ha hb),
    ⟨T, hT, e, he, _, ha, _, hb, rfl, .inr ⟨hn, ht, rfl, rfl, hc⟩⟩,
    T, hT, e, he, _, ha, _, hb, rfl, hn, hs⟩

theorem FreeTail.ccc (h : FreeTail V R S) (hs : R ⊆ ZFSet.prod (aleph1In V) (aleph1In V)) :
    Book.IsCccOrder V (aleph1In V) R := by
  obtain ⟨T, -, -, -, ht, -, e, he, hc⟩ := h
  refine ⟨fun _ ↦ hc.refl, fun _ ↦ hc.le_zero, fun x y z hxy hyz ↦ ?_,
    fun _ ↦ hc.countable_antichain ht he⟩
  obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.mp (hs hxy)
  exact hc.trans hx hy (ZFSet.pair_mem_prod.mp (hs hyz)).2 hxy hyz

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ZFSet.{u} → ZFSet.{u} → Prop}

/-- The listed tree has an uncountable antichain if the rule for its
companions selects a free set order in earlier models. -/
theorem exists_antichain_of_freeTail (hB : B.SchedulesCompanions Q)
    (hg : ∀ α ∈ aleph2In M.carrier, B.Good α) (hG : IsGeneric (B.poset B.index_top) G)
    (hS : S ∈ (M.extend _ hG).carrier)
    (ht : HighPairs (aleph1In (M.extend _ hG).carrier) S)
    (hQ : ∀ {V : Set ZFSet.{u}} [TransitiveModel V] {R}, V ⊆ (M.extend _ hG).carrier →
      aleph1In (M.extend _ hG).carrier = aleph1In V → Q V R S → FreeTail V R S) :
    ∃ A ∈ (M.extend _ hG).carrier, A ⊆ aleph1In (M.extend _ hG).carrier ∧
      ¬ IsCountableIn (M.extend _ hG).carrier A ∧ ∀ x ∈ A, ∀ y ∈ A, ZFSet.pair x y ∉ S := by
  have h1 := B.aleph1_stage B.index_top hG
  have hSs : S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := fun p hp ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ht.1 p hp
    exact h1 ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  obtain ⟨α, hα, hK, -, -, hc⟩ := hB.exists_stage hG hS hSs hS hSs
  have hm := Book.extend_mono B.index_top (B.index_lt hα)
    (isOrdinal_aleph2In.isTransitive _ hα) hG hK
  have ho := h1.trans (B.aleph1_stage (B.index_lt hα) hK).symm
  obtain ⟨U, -, -, -, hu, ⟨γ, hγ, hsu⟩, e, he, hc⟩ := hQ hm ho hc
  obtain ⟨A, hA, hAO, hn, hf⟩ := Book.exists_free_set hG hα (hg α hα) hK hu he hc
  rw [← ho] at hγ hsu
  have hγ' := TransitiveModel.trans (aleph1In_mem (M := (M.extend _ hG).carrier)) hγ
  have hd := sdiff_mem hA hγ'
  refine ⟨_, hd, fun _ h ↦ hAO (ZFSet.mem_sdiff.mp h).1, fun hd' ↦ ?_, fun x hx y hy hp ↦ ?_⟩
  case refine_2 =>
    obtain ⟨hx, hnx⟩ := ZFSet.mem_sdiff.mp hx
    have hy := (ZFSet.mem_sdiff.mp hy).1
    exact hf _ hx _ hy (ht.lt hp) (hsu _ (hAO hx) _ (hAO hy) hnx hp)
  refine hn (isCountableIn_of_subset hA (union_mem hd hγ') (fun x hx ↦ ?_)
    (isCountableIn_union hd hγ' hd' (isCountableIn_of_mem_aleph1In hγ)))
  by_cases h : x ∈ γ
  exacts [ZFSet.mem_union.mpr (.inr h), ZFSet.mem_union.mpr (.inl (ZFSet.mem_sdiff.mpr ⟨hx, h⟩))]

/-- Iterating free set orders on tails of all Souslin orders destroys all Souslin trees. -/
theorem not_existsBinarySouslinTreeIn_of_freeTail (hB : B.SchedulesCompanions Q)
    (hQ : ∀ {V : Set ZFSet.{u}} [TransitiveModel V] {R S}, Q V R S →
      IsSouslinOrder V (aleph1In V) S → FreeTail V R S)
    (hg : ∀ α ∈ aleph2In M.carrier, B.Good α) (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  rintro ⟨T, hT, hTS⟩
  obtain ⟨S, hS, ht⟩ := exists_souslinOrder hT hTS
  obtain ⟨A, hA, hs, hn, ha⟩ := exists_antichain_of_freeTail hB hg hG hS
    (ht.isAronszajnOrder hS).highPairs
    fun hm ho h ↦ hQ h (ho ▸ ht.anti hm)
  exact hn (ht.countable_antichain hA hs ha)

assert_standard_axioms IsSouslinOrder.exists_freeTail
assert_standard_axioms not_existsBinarySouslinTreeIn_of_freeTail

end TopologyByExample.Forcing.PnRows
