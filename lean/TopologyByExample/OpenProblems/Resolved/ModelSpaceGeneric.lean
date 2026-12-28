/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModelSpaceSets
public import TopologyByExample.Forcing.Extension.Decisions
public import TopologyByExample.Forcing.Forces.Atomic
public import TopologyByExample.Forcing.Poset.Generic

/-!
# The generic sets

Let `P` be a set of conditions in a countable transitive model `M` that approximate sets of points.
We define the sets given by a generic filter, and we show that every set of the extension that
consists of elements of a fixed set of `M` has a name which is a relation in `M` between conditions
and elements.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

open Forcing TransitiveModel PureDelta0

/-- The forcing poset given by the conditions. -/
@[expose] noncomputable def framePoset {M : CTM.{0}} {P L : ZFSet.{0}} (hP : P ∈ M.carrier)
    (hL : L ∈ M.carrier) (h : IsPoset P L) : ForcingPoset M.carrier where
  P := P
  le := L
  one := h.2.2.2.choose
  P_mem := hP
  le_mem := hL
  one_mem := trans hP h.2.2.2.choose_spec.1
  one_mem_P := h.2.2.2.choose_spec.1
  le_subset := by
    intro t ht
    obtain ⟨q, hq, p, hp, rfl⟩ := h.1 t ht
    exact ZFSet.pair_mem_prod.mpr ⟨hq, hp⟩
  le_refl := h.2.1
  le_trans := by
    intro p q r hpq hqr
    have hm {a b : ZFSet.{0}} (hab : ZFSet.pair a b ∈ L) : a ∈ P ∧ b ∈ P := by
      obtain ⟨q, hq, p, hp, he⟩ := h.1 _ hab
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hq, hp⟩
    exact h.2.2.1 p (hm hpq).1 q (hm hpq).2 r (hm hqr).2 hpq hqr
  le_one := h.2.2.2.choose_spec.2

/-- A set of the extension has a name that is a relation in the ground model between conditions and
elements of a given set. -/
theorem exists_relation (M : CTM.{0}) (poset : ForcingPoset M.carrier) {G : Set ZFSet.{0}}
    (hG : IsGeneric poset G) {g A : ZFSet.{0}} (hg : g ∈ (M.extend poset hG).carrier)
    (hA : A ∈ M.carrier) : ∃ R ∈ M.carrier, Closed M.carrier poset.P poset.le R ∧
      ∀ x ∈ A, x ∈ g ↔ ∃ p ∈ G, ZFSet.pair p x ∈ R := by
  obtain ⟨τ, hτ, hτn, rfl⟩ := hg
  let R := ZFSet.sep (fun t ↦ ∃ p ∈ poset.P, ∃ x ∈ A, t = ZFSet.pair p x ∧ x ∈ A ∧
    ForcesMem poset p (check poset.one x) τ) (ZFSet.prod poset.P A)
  have hR : R ∈ M.carrier := by
    refine sep_mem_of_definable ?_ (prod_mem poset.P_mem hA)
    have h₁ := ((definable3_forcesMem_check M poset hA).reindex
      (fun | 0 => 2 | 1 => 0 | 2 => 1 | n => n)).spec hτ
    refine (DefinablePred.bex_const trans poset.P_mem (DefinablePred.bex_const trans hA
      ((Delta0Pred.isPair trans nonempty 1 0 2).toDefinable.and h₁))).of_iff fun ρ _ ↦ ?_
    rfl
  have hRm {p x : ZFSet.{0}} (hx : x ∈ A) : ZFSet.pair p x ∈ R ↔
      p ∈ poset.P ∧ ForcesMem poset p (check poset.one x) τ := by
    simp only [R, ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.pair_inj]
    constructor
    · rintro ⟨-, p', hp', x', -, ⟨rfl, rfl⟩, -, h⟩
      exact ⟨hp', h⟩
    · rintro ⟨hp, h⟩
      exact ⟨⟨hp, hx⟩, p, hp, x, hx, ⟨rfl, rfl⟩, hx, h⟩
  refine ⟨R, hR, fun p _ q hq hqp x _ hx ↦ ?_, fun x hx ↦ ?_⟩
  · have hxA : x ∈ A := (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hx).1).2
    exact (hRm hxA).mpr ⟨hq, ((hRm hxA).mp hx).2.mono hqp⟩
  · have h := truth_mem hG (check_mem poset.one_mem (trans hA hx)) hτ
      (isName_check poset.one_mem_P x) hτn
    rw [val_check hG.one_mem] at h
    rw [h]
    exact ⟨fun ⟨p, hp, h⟩ ↦ ⟨p, hp, (hRm hx).mpr ⟨hG.subset hp, h⟩⟩,
      fun ⟨p, hp, h⟩ ↦ ⟨p, hp, ((hRm hx).mp h).2⟩⟩

/-- The sets given by a filter `G`. -/
noncomputable def genericSets (κ T G : ZFSet.{0}) : ZFSet.{0} :=
  ZFSet.sep (fun t ↦ ∃ p ∈ G, ∃ α ∈ κ, ∃ n ∈ ZFSet.omega, ∃ x ∈ κ,
    t = ZFSet.pair (ZFSet.pair α n) x ∧ In₄ T p α n x)
    (ZFSet.prod (ZFSet.prod κ ZFSet.omega) κ)

theorem genericSets_mem {M : Set ZFSet.{0}} [TransitiveModel M] {κ T G : ZFSet.{0}} (hκ : κ ∈ M)
    (hT : T ∈ M) (hG : G ∈ M) : genericSets κ T G ∈ M := by
  refine sep_mem_of_definable ?_ (prod_mem (prod_mem hκ omega_mem) hκ)
  have h₁ : PureDelta0 fun ρ : ℕ → ZFSet.{0} ↦ ρ 4 = ZFSet.pair (ZFSet.pair (ρ 2) (ρ 1)) (ρ 0) :=
    (PureDelta0.bex_pair 4 ((isPair 4 3 1).and (eq 0 2))).of_iff fun ρ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨_, _, h, h₁, h₂⟩ ↦ h₁ ▸ h₂ ▸ h, fun h ↦ ⟨_, _, h, rfl, rfl⟩⟩
  exact (bex 1 (bex 3 (bex 5 (bex 5 (h₁.and (mem₄ 3 2 1 0 8)))))).toDefinable1
    [G, κ, ZFSet.omega, T] (by simp [hG, hκ, hT, omega_mem])

theorem inH_genericSets {κ T G α n x : ZFSet.{0}} (hα : α ∈ κ) (hn : n ∈ ZFSet.omega)
    (hx : x ∈ κ) : InH (genericSets κ T G) α n x ↔ ∃ p ∈ G, In₄ T p α n x := by
  simp only [InH, genericSets, ZFSet.mem_sep, ZFSet.pair_mem_prod, ZFSet.pair_inj]
  constructor
  · rintro ⟨-, p, hp, α', -, n', -, x', -, ⟨⟨rfl, rfl⟩, rfl⟩, h⟩
    exact ⟨p, hp, h⟩
  · rintro ⟨p, hp, h⟩
    exact ⟨⟨⟨hα, hn⟩, hx⟩, p, hp, α, hα, n, hn, x, hx, ⟨⟨rfl, rfl⟩, rfl⟩, h⟩

end TopologyByExample.OpenProblems.Resolved.GenericSpace
