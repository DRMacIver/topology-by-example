/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GenericLSpace.KeepsTight
public import TopologyByExample.Forcing.GenericLSpace.UniformTraces
public import TopologyByExample.Forcing.HechlerIteration.Book
public import TopologyByExample.Forcing.HechlerSouslin.Colour
public import TopologyByExample.Forcing.Iteration.FiniteSupport.BoundedPreorder
public import TopologyByExample.Forcing.Poset.Meets

/-!
# The class of orders which keep a set of approximation systems

Let `Y` be a set of approximation systems with labels in `J`. A preorder on `ω₁` with greatest
element `∅` belongs to the class if it has bounded antichains and uniform traces and keeps all
systems in `Y`. The class is given by a first-order property which passes to smaller models with the
same `ω₁`.

This file was written by Claude (Anthropic's AI model) and extended by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Runs Approximation

/-- A preorder on `O` with greatest element `∅` which has bounded antichains and uniform traces,
and keeps the systems in `Y` with labels in `J`. -/
structure KeepingOrder (T : Set ZFSet.{u}) (J Y O R : ZFSet.{u}) : Prop
    extends BoundedPreorder T O R where
  traces : UniformTraces T O R
  keeps : ∀ U ∈ T, ∀ w ∈ T, ZFSet.pair U w ∈ Y → ∀ A ∈ T, ∀ P ∈ T, w = ZFSet.pair A P →
    KeepsSequences T O R J U A P

/-- The class as a property of assignments: the relation, its field, and the pair of the set of
labels and the set of systems. -/
@[expose] def InClass (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ J Y, ρ 2 = ZFSet.pair J Y ∧ KeepingOrder T J Y (ρ 1) (ρ 0)

/-- The property for a given pair of sets. -/
theorem inClass_iff {T : Set ZFSet.{u}} {J Y O R : ZFSet.{u}} :
    InClass T (FSBook.env R O (ZFSet.pair J Y)) ↔ KeepingOrder T J Y O R := by
  refine ⟨fun ⟨J', Y', he, h⟩ ↦ ?_, fun h ↦ ⟨J, Y, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair J Y = _ from he)
  exact h

/-- The class is given by a first-order property. -/
theorem pureFormula_inClass : PureFormula (InClass.{u}) := by
  -- `D, P, A, w, U, Y, J, R, O`
  have h7 := PureDelta0.bex.{u} 8 (PureDelta0.ball 9 (PureDelta0.ball 6 (PureDelta0.ball 9
    ((PureDelta0.pair_mem 2 1 4).imp ((delta0_tr 5 1 3 0).imp (PureDelta0.bex 12
      (PureDelta0.bex 9 ((PureDelta0.pair_mem 1 0 6).and ((delta0_tr 8 0 5 2).and
        (pureDelta0_meets 14 13 4 1))))))))))
  have h8 := ((PureDelta0.pair_mem 1 0 2).toPureFormula.imp
    (((PureDelta0.isPair 1 0 2).toPureFormula.imp h7.toPureFormula.all).all.all)).all.all
  exact (PureFormula.bex_pair 2 ((pureFormula_boundedPreorder' 2 3).and
    ((pureFormula_uniformTraces 3 2).and h8))).of_iff fun _ _ _ _ ↦
      exists₂_congr fun _ _ ↦ and_congr_right fun _ ↦
        ⟨fun ⟨a, b, c⟩ ↦ ⟨a, b, c⟩, fun ⟨a, b, c⟩ ↦ ⟨a, b, c⟩⟩

/-- The class passes to smaller models. -/
theorem KeepingOrder.anti {T T' : Set ZFSet.{u}} (hs : T ⊆ T') {J Y O R : ZFSet.{u}}
    (h : KeepingOrder T' J Y O R) : KeepingOrder T J Y O R :=
  ⟨h.toBoundedPreorder.anti hs, h.traces.anti hs, fun U hU w hw hUw A hA P hP e ↦
    (h.keeps U (hs hU) w (hs hw) hUw A (hs hA) P (hs hP) e).anti hs⟩

/-- Every system in `Y` is tight in `N`. -/
@[expose] def AllTight (N : Set ZFSet.{u}) [TransitiveModel N] (J Y : ZFSet.{u}) : Prop :=
  ∀ U A P, ZFSet.pair U (ZFSet.pair A P) ∈ Y → IsTight N J U A P

/-- The members of `Y` are approximation systems. -/
structure IsSystems (N : Set ZFSet.{u}) [TransitiveModel N] (J Y : ZFSet.{u}) : Prop where
  mem_label : J ∈ N
  mem : Y ∈ N
  shape : ∀ y ∈ Y, ∃ U A P, y = ZFSet.pair U (ZFSet.pair A P)
  approx : ∀ U A P, ZFSet.pair U (ZFSet.pair A P) ∈ Y → ∃ C, IsApprox N J U C A P

/-- Systems of a model are systems of its extensions with the same `ω₁`. -/
theorem IsSystems.mono {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
    {J Y : ZFSet.{u}} (h : IsSystems N J Y) (hs : N ⊆ N') (h1 : aleph1In N' = aleph1In N) :
    IsSystems N' J Y :=
  ⟨hs h.mem_label, hs h.mem, h.shape, fun U A P hy ↦ (h.approx U A P hy).imp
    fun _ h ↦ h.mono hs h1⟩

section Posets

variable {N : Set ZFSet.{u}} [TransitiveModel N] {J Y U A P W : ZFSet.{u}}

/-- The poset `Q` keeps an approximation system: for each set `D` of pairs of a condition and an
object there is a countable ordinal `β` such that if `(r, o) ∈ D` and `o` passes through `(β, t)`,
then `r` is compatible with some `s` for which `(s, o') ∈ D`, where `o'` approximates `(β, t)`. -/
@[expose] def KeepsSystem (Q : ForcingPoset N) (J U A P : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, ∃ β ∈ aleph1In N, ∀ r ∈ Q.P, ∀ o ∈ U, ∀ t ∈ J, ZFSet.pair r o ∈ D → Tr P o β t →
    ∃ s ∈ Q.P, ∃ o' ∈ U, ZFSet.pair s o' ∈ D ∧ Tr A o' β t ∧ Q.Compat r s

/-- The order on `ω₁` induced by a map onto a poset which keeps a system keeps it as well. -/
theorem KeepsSystem.keeps {Q : ForcingPoset N} (hQ : KeepsSystem Q J U A P) (hU : U ∈ N)
    {π l : ZFSet.{u}} (hπ : π ∈ N) (hπf : ZFSet.IsFunc (aleph1In N) Q.P π)
    (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    KeepsSequences N (aleph1In N) l J U A P := by
  intro D hD
  have h1 := aleph1In_mem (M := N)
  have hπi := isFunction_of_isFunc hπf
  have hπa {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : ZFSet.pair ξ (apply π ξ) ∈ π :=
    pair_apply_mem hπi ((dom_eq_of_isFunc hπf).symm ▸ hξ)
  obtain ⟨β, hβ, h⟩ := hQ (ZFSet.pairSep (fun r o ↦ ∃ ξ ∈ aleph1In N, ZFSet.pair ξ r ∈ π ∧
    ZFSet.pair ξ o ∈ D) Q.P U) (pairSep_mem (((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and
      (PureDelta0.pair_mem 0 2 5))).toDefinable2 (M := N) [aleph1In N, π, D]
        (by simp [h1, hπ, hD])).of_iff fun _ _ ↦ Iff.rfl) Q.P_mem hU)
  refine ⟨β, hβ, fun ξ hξ o ho t ht hoD hoP ↦ ?_⟩
  obtain ⟨s, hs, o', ho', hso, hoA, r, hr, h2, h3⟩ := h _ (apply_mem_codomain hπf hξ) o ho t ht
    (ZFSet.mem_pairSep.mpr ⟨_, apply_mem_codomain hπf hξ, o, ho, rfl, ξ, hξ, hπa hξ, hoD⟩) hoP
  obtain ⟨_, -, _, -, he, ξ', hξ', hπξ, hξD⟩ := ZFSet.mem_pairSep.mp hso
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨ρ, hρ, rfl⟩ := hπs r hr
  obtain rfl := apply_eq_of_mem hπi hπξ
  exact ⟨ξ', hξ', o', ho', hξD, hoA, ρ, hρ, (hl ρ hρ ξ hξ).mpr h2, (hl ρ hρ ξ' hξ').mpr h3⟩

/-- The order on `ω₁` induced by a map onto a ccc poset with uniform families which keeps the
systems belongs to the class. -/
theorem keepingOrder_of_poset {Q : ForcingPoset N} (hQ : HasCCC N Q)
    (hQt : HasUniformFamilies N Q)
    (hQk : ∀ U A P, ZFSet.pair U (ZFSet.pair A P) ∈ Y → KeepsSystem Q J U A P)
    {π l : ZFSet.{u}} (hπ : π ∈ N) (hπf : ZFSet.IsFunc (aleph1In N) Q.P π)
    (hπ0 : apply π ∅ = Q.one) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) : KeepingOrder N J Y (aleph1In N) l := by
  refine ⟨boundedPreorder_of_map hQ hπ hπf hπ0 hπs hl, hQt.pullback hπ hπf hπs hl, ?_⟩
  rintro U hU _ - hy A - P - rfl
  exact (hQk U A P hy).keeps hU hπ hπf hπs hl

/-- The full relation belongs to the class if all systems are tight. -/
theorem keepingOrder_full_of_allTight (hY : IsSystems N J Y) (ht : AllTight N J Y) :
    KeepingOrder N J Y (aleph1In N) (ZFSet.prod (aleph1In N) (aleph1In N)) := by
  have h1 := aleph1In_mem (M := N)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hm {ξ η : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) (hη : η ∈ aleph1In N) :
      Meets (aleph1In N) (ZFSet.prod (aleph1In N) (aleph1In N)) ξ η :=
    ⟨∅, h0, ZFSet.pair_mem_prod.mpr ⟨h0, hξ⟩, ZFSet.pair_mem_prod.mpr ⟨h0, hη⟩⟩
  refine ⟨boundedPreorder_prod h0, countableTraces_full.uniform (prod_mem h1 h1), ?_⟩
  rintro U - _ - hy A - P - rfl
  obtain ⟨C, hC⟩ := hY.approx U A P hy
  have hz : ({∅} : ZFSet.{u}) ⊆ ZFSet.omega := fun x hx ↦
    ZFSet.mem_singleton.mp hx ▸ ZFSet.omega_zero
  refine keeps_of_linked hC (ht U A P hy) (c := ZFSet.prod (aleph1In N) {∅})
    (prod_mem h1 (singleton_mem (empty_mem N))) ⟨fun z hz' ↦ ?_, fun ξ hξ ↦ ⟨∅,
      ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩ fun _ _ ξ hξ η hη _ _ ↦ hm hξ hη
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz'
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hz hb⟩

end Posets

end TopologyByExample.Forcing
