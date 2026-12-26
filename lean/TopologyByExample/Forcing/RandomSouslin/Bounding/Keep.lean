/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Bounding
public import TopologyByExample.Forcing.RandomSouslin.Unbounded
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Types
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.RandomEscape.Thin

/-!
# Posets which keep an unbounded family

Let `B` be an increasing unbounded family of length `ω₁`. A poset keeps `B` if some member of `B`
is hit infinitely often by each name for a function, whatever the condition. This holds for a ccc
poset in which each uncountable family of conditions has an uncountable subfamily and a condition
`r` such that every member of a given countable set compatible with `r` is compatible with all
members of the subfamily. In particular it holds for countable posets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CanjarIteration Codes

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- Each uncountable family of conditions has an uncountable subfamily and a condition `r` such
that the members of a given countable set compatible with `r` are compatible with all members of the
subfamily. -/
@[expose] def HasUniformFamilies (N : Set ZFSet.{u}) [TransitiveModel N] (Q : ForcingPoset N) :
    Prop :=
  ∀ C ∈ N, C ⊆ Q.P → IsCountableIn N C → ∀ q ∈ N, ZFSet.IsFunc (aleph1In N) Q.P q → ∀ J ∈ N,
    J ⊆ aleph1In N → IsCofinalAleph1In N J → ∃ K ∈ N, K ⊆ J ∧ IsCofinalAleph1In N K ∧
      ∃ r ∈ Q.P, ∀ z ∈ C, Q.Compat z r → ∀ ξ ∈ K, Q.Compat z (apply q ξ)

/-- For each name for a function some member of the family `B` is hit infinitely often, whatever
the condition. -/
@[expose] def KeepsFamily (N : Set ZFSet.{u}) [TransitiveModel N] (Q : ForcingPoset N)
    (B : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, (∀ p ∈ Q.P, ∀ n ∈ ZFSet.omega, ∃ r, Q.Le r p ∧ ∃ v ∈ ZFSet.omega,
    ZFSet.pair r (ZFSet.pair n v) ∈ D) → ∃ ρ ∈ aleph1In N, ∀ p ∈ Q.P, ∀ m ∈ ZFSet.omega,
      ∃ n ∈ ZFSet.omega, m ⊆ n ∧ ∃ r ∈ Q.P, ∃ v ∈ ZFSet.omega,
        ZFSet.pair r (ZFSet.pair n v) ∈ D ∧ ZFSet.pair ρ (ZFSet.pair n v) ∈ B ∧ Q.Compat r p

/-- A countable poset has uniform families of conditions. -/
theorem hasUniformFamilies_of_countable {Q : ForcingPoset N} (hQ : IsCountableIn N Q.P) :
    HasUniformFamilies N Q := by
  intro C _ hCQ _ q hq hqf J hJ hJs hJu
  have hd : Definable2 N (fun ξ p ↦ apply q ξ = p) :=
    DefinablePred.eq' (DefTerm.apply (.const hq) (.var 0)) (.var 1)
  obtain ⟨p, hp, hKu⟩ := hJu.exists_fibre hJ hJs Q.P_mem hQ hd fun ξ hξ ↦
    ⟨_, apply_mem_codomain hqf (hJs hξ), rfl⟩
  have hK : ZFSet.sep (fun ξ ↦ apply q ξ = p) J ∈ N :=
    sep_mem' hJ (DefinablePred.eq' (DefTerm.apply (.const hq) (.var 0)) (.const (trans Q.P_mem hp)))
  refine ⟨_, hK, ZFSet.sep_subset, hKu, p, hp, fun z _ h ξ hξ ↦ ?_⟩
  rwa [(ZFSet.mem_sep.mp hξ).2]

private theorem isCountableIn_ran {V : ZFSet.{u}} (hV : V ∈ N) (hVc : IsCountableIn N V) :
    IsCountableIn N (ran V) := by
  have hVN {x : ZFSet.{u}} (hx : x ∈ V) : x ∈ N := trans hV hx
  obtain ⟨F, hF, hFf, h⟩ := exists_selector_of_definable (M := N) (I := ran V) (B := V)
    (P := fun r x ↦ ∃ y ∈ dom V, x = ZFSet.pair y r) (ran_mem hV) hV
    (DefinablePred.bex' (P := fun y ρ ↦ ρ 1 = ZFSet.pair y (ρ 0)) (.const (dom_mem hV))
      (DefinablePred.eq' (.var 2) (.pair (.var 0) (.var 1)))) fun r hr ↦ by
        obtain ⟨y, hy⟩ := mem_ran.mp hr
        exact ⟨_, hy, y, mem_dom.mpr ⟨r, hy⟩, rfl⟩
  refine hasInjectionIn_trans (ran_mem hV) hV omega_mem ⟨F, hF, hFf, ?_⟩ hVc
  intro r hr s hs x _ h1 h2
  obtain ⟨y, -, hy⟩ := h r hr
  obtain ⟨z, -, hz⟩ := h s hs
  have hf := isFunction_of_isFunc hFf
  rw [apply_eq_of_mem hf h1] at hy
  rw [apply_eq_of_mem hf h2] at hz
  exact (ZFSet.pair_inj.mp (hy.symm.trans hz)).2

/-- A ccc poset with uniform families of conditions keeps every increasing unbounded family. -/
theorem keepsFamily_of_hasUniformFamilies {Q : ForcingPoset N} {B : ZFSet.{u}} (hB : B ∈ N)
    (hinc : Increasing (aleph1In N) B) (hu : Unbounded N (aleph1In N) B) (hccc : HasCCC N Q)
    (hQ : HasUniformFamilies N Q) : KeepsFamily N Q B := by
  intro D hD htot
  by_contra hno
  push Not at hno
  have hP := Q.P_mem
  have hle := Q.le_mem
  have hW : aleph1In N ∈ N := aleph1In_mem
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hc : Definable2 N Q.Compat := (Q.delta0_compat 0 1).toDefinable
  -- countably many conditions suffice
  let U := ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, ∃ r ∈ Q.P,
    x = ZFSet.pair (ZFSet.pair n v) r ∧ ZFSet.pair r (ZFSet.pair n v) ∈ D)
      (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) Q.P)
  have hU : U ∈ N := by
    refine sep_mem' (prod_mem (prod_mem hω hω) hP) ?_
    zfdef
  obtain ⟨V, hV, hVU, hVs, hVc, hVt⟩ := RandomEscape.thin_predense Q hccc hU fun n hn p hp ↦ by
    obtain ⟨r, hr, v, hv, h⟩ := htot p hp n hn
    exact ⟨v, hv, r, hr.mem_left, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩, hr.mem_left⟩, n, hn, v, hv, r, hr.mem_left, rfl, h⟩,
        (ForcingPoset.Compat.of_le hr).symm⟩
  have hVD {n v r : ZFSet.{u}} (h : ZFSet.pair (ZFSet.pair n v) r ∈ V) :
      r ∈ Q.P ∧ ZFSet.pair r (ZFSet.pair n v) ∈ D := by
    obtain ⟨-, n', -, v', -, r', hr, he, h⟩ := ZFSet.mem_sep.mp (hVU h)
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    exact ⟨hr, h⟩
  have hCQ : ran V ⊆ Q.P := fun r hr ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hr
    exact (ZFSet.pair_mem_prod.mp (hVs hx)).2
  -- a condition for each member of the family
  let Bad (ρ p m : ZFSet.{u}) : Prop := ∀ n ∈ ZFSet.omega.{u}, m ⊆ n → ∀ r ∈ Q.P,
    ∀ v ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n v) r ∈ V →
      ZFSet.pair ρ (ZFSet.pair n v) ∈ B → ¬ Q.Compat r p
  have hBad : Definable3 N Bad := by
    refine DefinablePred.ball' (P := fun n ρ ↦ ρ 2 ⊆ n → ∀ r ∈ Q.P, ∀ v ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair n v) r ∈ V → ZFSet.pair (ρ 0) (ZFSet.pair n v) ∈ B →
        ¬ Q.Compat r (ρ 1)) (.const hω) (.imp (.subset' (.var 3) (.var 0)) ?_)
    refine DefinablePred.ball' (P := fun r ρ ↦ ∀ v ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair (ρ 0) v) r ∈ V → ZFSet.pair (ρ 1) (ZFSet.pair (ρ 0) v) ∈ B →
        ¬ Q.Compat r (ρ 2)) (.const hP) ?_
    refine DefinablePred.ball' (P := fun v ρ ↦
      ZFSet.pair (ZFSet.pair (ρ 1) v) (ρ 0) ∈ V → ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) v) ∈ B →
        ¬ Q.Compat (ρ 0) (ρ 3)) (.const hω) ?_
    exact DefinablePred.imp (.mem' (.pair (.pair (.var 2) (.var 0)) (.var 1)) (.const hV))
      (DefinablePred.imp (DefinablePred.mem' (.pair (.var 3) (.pair (.var 2) (.var 0))) (.const hB))
        (hc.app (.var 1) (.var 4)).not)
  have hex (ρ : ZFSet.{u}) (hρ : ρ ∈ aleph1In N) :
      ∃ m ∈ ZFSet.omega.{u}, ∃ p ∈ Q.P, Bad ρ p m := by
    obtain ⟨p, hp, m, hm, h⟩ := hno ρ hρ
    exact ⟨m, hm, p, hp, fun n hn hmn r hr v hv hrV hρB ↦ h n hn hmn r hr v hv (hVD hrV).2 hρB⟩
  have hd1 : Definable2 N (fun ρ m ↦ ∃ p ∈ Q.P, Bad ρ p m) :=
    DefinablePred.bex' (P := fun p ρ ↦ Bad (ρ 0) p (ρ 1)) (.const hP)
      (hBad.app (.var 1) (.var 0) (.var 2))
  obtain ⟨m, hm, hJu⟩ := isCofinalAleph1In_aleph1In.exists_fibre hW (fun _ h ↦ h) hω
    isCountableIn_omega hd1 hex
  have hmN := trans hω hm
  set J := ZFSet.sep (fun ρ ↦ ∃ p ∈ Q.P, Bad ρ p m) (aleph1In N)
  have hJ : J ∈ N := sep_mem' hW (hd1.app (.var 0) (.const hmN))
  obtain ⟨q, hq, hqf, hqs⟩ := exists_selector_of_definable (M := N) hW hP
    (P := fun ρ p ↦ ρ ∈ J → Bad ρ p m) (DefinablePred.imp (DefinablePred.mem' (.var 0) (.const hJ))
      (hBad.app (.var 0) (.var 1) (.const hmN))) fun ρ _ ↦ by
        by_cases h : ρ ∈ J
        · obtain ⟨-, p, hp, h⟩ := ZFSet.mem_sep.mp h
          exact ⟨p, hp, fun _ ↦ h⟩
        · exact ⟨_, Q.one_mem_P, fun h' ↦ (h h').elim⟩
  obtain ⟨K, hK, hKJ, hKu, r, hr, hKr⟩ := hQ (ran V) (ran_mem hV) hCQ
    (isCountableIn_ran hV hVc) q hq hqf J hJ ZFSet.sep_subset hJu
  have hrN := trans hP hr
  -- the values allowed by `r`
  let X := ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, x = ZFSet.pair n v ∧
    ∃ z ∈ Q.P, ZFSet.pair (ZFSet.pair n v) z ∈ V ∧ Q.Compat z r)
      (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hX : X ∈ N := by
    refine sep_mem' (prod_mem hω hω) ?_
    refine DefinablePred.bex' (P := fun n ρ ↦ ∃ v ∈ ZFSet.omega.{u}, ρ 0 = ZFSet.pair n v ∧
      ∃ z ∈ Q.P, ZFSet.pair (ZFSet.pair n v) z ∈ V ∧ Q.Compat z r) (.const hω) ?_
    refine DefinablePred.bex' (P := fun v ρ ↦ ρ 1 = ZFSet.pair (ρ 0) v ∧
      ∃ z ∈ Q.P, ZFSet.pair (ZFSet.pair (ρ 0) v) z ∈ V ∧ Q.Compat z r) (.const hω) ?_
    refine DefinablePred.and (DefinablePred.eq' (.var 2) (.pair (.var 1) (.var 0))) ?_
    refine DefinablePred.bex' (P := fun z ρ ↦ ZFSet.pair (ZFSet.pair (ρ 1)
      (ρ 0)) z ∈ V ∧ Q.Compat z r)
      (.const hP) (DefinablePred.and ?_ (hc.app (.var 0) (.const hrN)))
    exact DefinablePred.mem' (.pair (.pair (.var 2) (.var 1)) (.var 0)) (.const hV)
  obtain ⟨ξ, hξ, hhit⟩ := hu X hX fun n hn ↦ by
    obtain ⟨v, hv, z, hz, hzV, hzr⟩ := hVt n hn r hr
    exact ⟨v, hv, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩, n, hn, v, hv, rfl, z, hz,
      hzV, hzr.symm⟩⟩
  obtain ⟨η, hη, hξη⟩ := hKu ξ hξ
  have hηW := ZFSet.sep_subset (hKJ hη)
  obtain ⟨n, hn, hmn, v, hv, hnv, hηB⟩ := Hits.up (P := fun n v ↦ ZFSet.pair n v ∈ X) hinc hξ hηW
    hξη hhit m hm
  obtain ⟨-, n', -, v', -, he, z, hz, hzV, hzr⟩ := ZFSet.mem_sep.mp hnv
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact hqs η hηW (hKJ hη) n hn hmn z hz v hv hzV hηB
    (hKr z (mem_ran.mpr ⟨_, hzV⟩) hzr η hη)

end TopologyByExample.Forcing
