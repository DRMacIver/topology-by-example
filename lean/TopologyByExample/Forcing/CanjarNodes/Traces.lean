/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarQSet.Stage
public import TopologyByExample.Forcing.HechlerSouslin.Colour
public import TopologyByExample.Forcing.PnRows.SetNames
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.Layer029
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Countable traces preserve labelled unboundedness

Thin the conditions for each possible entry of a name to a maximal antichain.
For each trace on their countable union, take the relation of entries which
are compatible with that trace. One section of the increasing family escapes
all these relations simultaneously, at every label where they are total.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarQSet

open TransitiveModel CanjarIteration

variable {N : Set ZFSet.{u}} [TransitiveModel N] {Q : ForcingPoset N}
  {Z F B D J : ZFSet.{u}}

private theorem readers (hccc : HasCCC N Q) (hJ : J ∈ N) (hc : IsCountableIn N J)
    (hD : D ∈ N) :
    ∃ A ∈ N, A ⊆ Q.P ∧ IsCountableIn N A ∧
      ∀ j ∈ J, ∀ p ∈ Q.P, ZFSet.pair p j ∈ D → ∃ q ∈ A, ZFSet.pair q j ∈ D ∧ Q.Compat q p := by
  have hP := Q.P_mem
  have hle := Q.le_mem
  have hA := antichainsIn_mem Q
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N) (P := fun j A ↦
      (∀ a ∈ A, ZFSet.pair a j ∈ D) ∧ ∀ p ∈ Q.P, ZFSet.pair p j ∈ D → ∃ a ∈ A, ∃ r ∈ Q.P,
        ZFSet.pair r p ∈ Q.le ∧ ZFSet.pair r a ∈ Q.le) hJ hA (by zfdef) fun j hj ↦ by
    have hjN := trans hJ hj
    have hS : ZFSet.sep (fun p ↦ ZFSet.pair p j ∈ D) Q.P ∈ N :=
      sep_mem_of_definable (by zfdef) hP
    obtain ⟨A, hA, hAS, hAm⟩ := exists_max_antichain_in_subset Q hS ZFSet.sep_subset
    exact ⟨A, hA, fun a ha ↦ (ZFSet.mem_sep.mp (hAS ha)).2, fun p hp h ↦
      hAm p (ZFSet.mem_sep.mpr ⟨hp, h⟩)⟩
  have hr := ran_mem hf
  have hrA {a} (ha : a ∈ ran f) : a ∈ antichainsIn N Q := by
    obtain ⟨j, hj⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hff.1 hj)).2
  refine ⟨_, sUnion_mem hr, fun q hq ↦ ?_, isCountableIn_sUnion_of_isCountableIn hr
    (hasInjectionIn_trans hr hJ omega_mem (hasInjectionIn_ran_of_func hJ hf hff) hc)
    (fun a ha ↦ ?_), fun j hj p hp hd ↦ ?_⟩
  · obtain ⟨a, ha, hq⟩ := ZFSet.mem_sUnion.mp hq
    exact ((mem_antichainsIn Q).mp (hrA ha)).2.1 hq
  · obtain ⟨ha', hanti⟩ := (mem_antichainsIn Q).mp (hrA ha)
    exact hccc a ha' hanti
  · obtain ⟨q, hq, r, hr, hrp, hrq⟩ := (hfs j hj).2 p hp hd
    have hj' := pair_apply_mem (isFunction_of_isFunc hff) (dom_eq_of_isFunc hff ▸ hj)
    exact ⟨q, ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨j, hj'⟩, hq⟩, (hfs j hj).1 q hq,
      r, hr, hrq, hrp⟩

/-- One section works simultaneously for all conditions and all labels. -/
theorem select_section (hccc : HasCCC N Q) (htr : HasCountableTraces N Q) (hF : F ∈ N)
    (hc : IsCountableIn N F) (hZ : Z ∈ N) (hB : B ∈ N) (hinc : Increasing (aleph1In N) B)
    (hu : LabelledUnbounded N (aleph1In N) B Z F) (hD : D ∈ N) :
    ∃ ρ ∈ aleph1In N, ∀ p ∈ Q.P, ∀ y ∈ Z,
      (∀ n ∈ ZFSet.omega.{u}, ∃ q ∈ Q.P, Q.Le q p ∧ ∃ v ∈ ZFSet.omega.{u},
        ∃ U ∈ F, (∀ k ∈ U, k ∉ y) ∧ ZFSet.pair q (ZFSet.pair n (ZFSet.pair v U)) ∈ D) →
      Hits B ρ (fun n v ↦ ∃ q ∈ Q.P, Q.Compat q p ∧ ∃ U ∈ F, (∀ k ∈ U, k ∉ y) ∧
        ZFSet.pair q (ZFSet.pair n (ZFSet.pair v U)) ∈ D) := by
  have hw : ZFSet.omega ∈ N := omega_mem
  have hJ := prod_mem hw (prod_mem hw hF)
  have hJc := isCountableIn_prod hw (prod_mem hw hF) isCountableIn_omega
    (isCountableIn_prod hw hF isCountableIn_omega hc)
  obtain ⟨A, hA, hAP, hAc, hread⟩ := readers hccc hJ hJc hD
  obtain ⟨L, hL, hLP, hLc, ht⟩ := htr A hA hAP hAc
  have hP := Q.P_mem
  have hl := Q.le_mem
  let C (q : ZFSet.{u}) := ZFSet.sep (fun j ↦ ∃ a ∈ A, ZFSet.pair a j ∈ D ∧
    ∃ r ∈ Q.P, ZFSet.pair r a ∈ Q.le ∧ ZFSet.pair r q ∈ Q.le)
      (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega F))
  have hC {q} (hq : q ∈ L) : C q ∈ N := by
    have hqN := trans hL hq
    exact sep_mem_of_definable (by zfdef) hJ
  have hpow := powersetIn_mem hJ
  obtain ⟨ρ, hρ, hs⟩ := exists_countable_bound hL hLc
    (R := fun q ξ ↦ ∃ X ∈ powersetIn N (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega F)),
      (∀ j ∈ ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega F), j ∈ X ↔ ∃ a ∈ A,
        ZFSet.pair a j ∈ D ∧ ∃ r ∈ Q.P, ZFSet.pair r a ∈ Q.le ∧ ZFSet.pair r q ∈ Q.le) ∧
      ∀ y ∈ Z, (∀ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, At F X y n v) →
        Hits B ξ (At F X y)) (by unfold At Hits; zfdef) fun q hq ↦ by
      obtain ⟨ξ, hξ, h⟩ := hu _ (hC hq)
      exact ⟨ξ, hξ, _, (mem_powersetIn hJ).mpr ⟨hC hq, ZFSet.sep_subset⟩,
        fun _ hj ↦ ZFSet.mem_sep.trans (and_iff_right hj), h⟩
  refine ⟨ρ, hρ, fun p hp y hy htot ↦ ?_⟩
  obtain ⟨q, hq, he⟩ := ht p hp
  obtain ⟨ξ, hξ, X, -, hX, hh⟩ := hs q hq
  have hj {n v U : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hv : v ∈ ZFSet.omega) (hU : U ∈ F) :
      ZFSet.pair n (ZFSet.pair v U) ∈ ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega F) :=
    ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hv, hU⟩⟩
  have hh : Hits B ξ (At F X y) := hh y hy fun n hn ↦ by
    obtain ⟨a, ha, hap, v, hv, U, hU, hUy, hd⟩ := htot n hn
    obtain ⟨k, hk, hkD, r, hr, hrk, hra⟩ := hread _ (hj hn hv hU) _ ha hd
    exact ⟨v, hv, U, hU, hUy, (hX _ (hj hn hv hU)).mpr ⟨k, hk, hkD, (he _ hk).mp
      ⟨r, hr, hrk, hra.trans hap⟩⟩⟩
  intro m hm
  obtain ⟨n, hn, hmn, v, hv, ⟨U, hU, hUy, hx⟩, h⟩ :=
    hh.up hinc (isOrdinal_aleph1In.isTransitive _ hρ hξ) hρ hξ m hm
  obtain ⟨a, ha, hD, hc⟩ := (hX _ (hj hn hv hU)).mp hx
  exact ⟨n, hn, hmn, v, hv, ⟨a, hAP ha, (he a ha).mpr hc, U, hU, hUy, hD⟩, h⟩

/-- The countable traces of a killing order suffice at a successor stage. -/
theorem keep_of_countableTraces {R : ZFSet.{u}} (hR : R ∈ N)
    (hs : R ⊆ ZFSet.prod (aleph1In N) (aleph1In N))
    (hc : Book.IsCccOrder N (aleph1In N) R)
    (htr : CountableTraces (aleph1In N) R)
    (hF : F ∈ N) (hFc : IsCountableIn N F) (hZ : Z ∈ N) (hB : B ∈ N)
    (hinc : Increasing (aleph1In N) B) (hu : LabelledUnbounded N (aleph1In N) B Z F) :
    Keep N (aleph1In N) B Z F R := by
  let P : ForcingPoset N := {
    P := aleph1In N
    le := R
    one := ∅
    P_mem := aleph1In_mem
    le_mem := hR
    one_mem := empty_mem N
    one_mem_P := omega_subset_aleph1In ZFSet.omega_zero
    le_subset := hs
    le_refl := hc.refl
    le_trans := hc.trans
    le_one := hc.top }
  have hp : HasCCC N P := fun A hA ha ↦ hc.ccc A hA ha.1 ha.2
  have ht : HasCountableTraces N P := by
    intro A hA hA1 hAc
    obtain ⟨δ, hδ, h⟩ := exists_bound_of_isCountableIn_aleph1 hA hA1 hAc
    obtain ⟨γ, hγ, hg⟩ := htr δ hδ
    refine ⟨_, trans aleph1In_mem hγ, isOrdinal_aleph1In.isTransitive _ hγ,
      isCountableIn_of_mem_aleph1In hγ, fun p hp ↦ ?_⟩
    obtain ⟨q, hq, he⟩ := hg p hp
    exact ⟨q, hq, fun a ha ↦ he a (h a ha)⟩
  intro D hD
  obtain ⟨ρ, hρ, h⟩ := select_section hp ht hF hFc hZ hB hinc hu hD
  refine ⟨ρ, hρ, fun y hy ξ hξ hd η hη he m hm ↦ ?_⟩
  obtain ⟨n, hn, hmn, v, hv, ⟨θ, hθ, hcomp, hU⟩, hb⟩ := h η hη y hy (hd η hη he) m hm
  exact ⟨n, hn, hmn, θ, hθ, v, hv, hU, hb, hcomp⟩

/-- Preservation by a single forcing with countable traces. -/
theorem LabelledUnbounded.extend_traces {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hu : LabelledUnbounded M.carrier (aleph1In M.carrier) B Z F)
    (hccc : HasCCC M.carrier P) (htr : HasCountableTraces M.carrier P) (hF : F ∈ M.carrier)
    (hc : IsCountableIn M.carrier F) (hZ : Z ∈ M.carrier) (hB : B ∈ M.carrier)
    (hinc : Increasing (aleph1In M.carrier) B) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    LabelledUnbounded (M.extend _ hG).carrier (aleph1In M.carrier) B Z F := by
  intro X hX
  have hw := omega_mem (M := M.carrier)
  have hJ := prod_mem hw (prod_mem hw hF)
  have hP := P.P_mem
  have hl := P.le_mem
  obtain ⟨D, hD, hd, he⟩ := exists_decisions M P hG hX hJ
  obtain ⟨ρ, hρ, h⟩ := select_section hccc htr hF hc hZ hB hinc hu hD
  have hρM := trans aleph1In_mem hρ
  refine ⟨ρ, hρ, fun y hy htot m hm ↦ ?_⟩
  have hyM := trans hZ hy
  have hmM := trans hw hm
  let V (p n v : ZFSet.{u}) := ∃ U ∈ F, (∀ k ∈ U, k ∉ y) ∧
    ZFSet.pair p (ZFSet.pair n (ZFSet.pair v U)) ∈ D
  have hv {p q n v} (hpq : P.Le q p) (h : V p n v) : V q n v := by
    obtain ⟨U, hU, hUy, hD⟩ := h
    exact ⟨U, hU, hUy, hd _ _ _ hpq hD⟩
  have hj {n v U : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hv : v ∈ ZFSet.omega) (hU : U ∈ F) :=
    he _ (ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hv, hU⟩⟩)
  obtain ⟨p, hp, hd, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun p ↦ (∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ ∃ v ∈ ZFSet.omega.{u},
      V p n v ∧ ZFSet.pair ρ (ZFSet.pair n v) ∈ B) ∨
        ∃ n ∈ ZFSet.omega.{u}, ∀ q ∈ P.P, ZFSet.pair q p ∈ P.le →
          ¬ ∃ v ∈ ZFSet.omega.{u}, V q n v) (by unfold V; zfdef) fun p hp _ ↦ by
      by_cases ht : ∀ n ∈ ZFSet.omega.{u}, ∃ q ∈ P.P, P.Le q p ∧ ∃ v ∈ ZFSet.omega.{u}, V q n v
      · obtain ⟨n, hn, hmn, v, hv', ⟨q, -, ⟨r, hr, hrq, hrp⟩, hvq⟩, hb⟩ :=
          h p hp y hy ht m hm
        exact ⟨r, hr, hrp, .inl ⟨n, hn, hmn, v, hv', hv hrq hvq, hb⟩⟩
      · push Not at ht
        obtain ⟨n, hn, h⟩ := ht
        exact ⟨p, hp, P.le_refl p hp, .inr ⟨n, hn, fun q hq he ⟨v, hv, h'⟩ ↦ h q hq he v hv h'⟩⟩
  rcases hd with ⟨n, hn, hmn, v, hv, ⟨U, hU, hUy, hD⟩, hb⟩ | ⟨n, hn, hd⟩
  · exact ⟨n, hn, hmn, v, hv, ⟨U, hU, hUy, (hj hn hv hU).mpr ⟨p, hp, hD⟩⟩, hb⟩
  · obtain ⟨v, hv', U, hU, hUy, hX⟩ := htot _ hn
    obtain ⟨q, hq, hD⟩ := (hj hn hv' hU).mp hX
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    exact (hd r (hG.subset hr) hrp ⟨v, hv', hv hrq ⟨U, hU, hUy, hD⟩⟩).elim

end TopologyByExample.Forcing.CanjarQSet
