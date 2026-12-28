/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarQSet.Stage
public import TopologyByExample.Forcing.HechlerSouslin.Colour
public import TopologyByExample.Forcing.PnRows.SetNames
public import TopologyByExample.Forcing.Iteration.FiniteSupport.TraceTables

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
  {Z F B D : ZFSet.{u}}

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
  obtain ⟨C, hC, hCc, ht⟩ := htr.exists_tables hccc hJ hJc hD
  obtain ⟨ρ, hρ, hs⟩ := exists_countable_bound hC hCc
    (R := fun X ξ ↦ ∀ y ∈ Z, (∀ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, At F X y n v) →
      Hits B ξ (At F X y)) (by unfold At Hits; zfdef) fun X hX ↦ hu X (trans hC hX)
  refine ⟨ρ, hρ, fun p hp y hy htot ↦ ?_⟩
  obtain ⟨X, hx, hX⟩ := ht p hp
  obtain ⟨ξ, hξ, hh⟩ := hs X hx
  have hj {n v U : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hv : v ∈ ZFSet.omega) (hU : U ∈ F) :
      ZFSet.pair n (ZFSet.pair v U) ∈ ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega F) :=
    ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hv, hU⟩⟩
  have hh : Hits B ξ (At F X y) := hh y hy fun n hn ↦ by
    obtain ⟨a, ha, hap, v, hv, U, hU, hUy, hd⟩ := htot n hn
    exact ⟨v, hv, U, hU, hUy, (hX _ (hj hn hv hU)).1 a ha hap hd⟩
  intro m hm
  obtain ⟨n, hn, hmn, v, hv, ⟨U, hU, hUy, hx⟩, h⟩ :=
    hh.up hinc (isOrdinal_aleph1In.isTransitive _ hρ hξ) hρ hξ m hm
  obtain ⟨a, ha, hc, hD⟩ := (hX _ (hj hn hv hU)).2 hx
  exact ⟨n, hn, hmn, v, hv, ⟨a, ha, hc, U, hU, hUy, hD⟩, h⟩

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
  have ht : HasCountableTraces N P := CountableTraces.hasCountableTraces rfl htr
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
