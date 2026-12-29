/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.TraceTables
public import TopologyByExample.Forcing.TraceAut.Basic
import TopologyByExample.Forcing.LabelCovers.Definable

/-!
# Countable traces give countably generated cuts

Use a table of decisions for the *complement* of the new real `x`. At
a generic condition, the complement of the possible decisions lies in
`x`. These ground sets are cofinal in the cut, by genericity, and there
are only countably many, by countable traces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {U V : Set ZFSet.{u}} [TransitiveModel U] [TransitiveModel V]

theorem subsets_mono (hu : U ⊆ V) : subsets U ⊆ subsets V := by
  intro x hx
  obtain ⟨hm, hs⟩ := mem_subsets.mp hx
  exact mem_subsets.mpr ⟨hu hm, hs⟩

/-- A countable basis for the old ideal determined by a new subset of `ω`. -/
theorem basis_of_traces (hu : U ⊆ V) {Q : ForcingPoset U}
    (hc : HasCCC U Q) (ht : HasCountableTraces U Q)
    {H x D : ZFSet.{u}} (hh : H ⊆ Q.P)
    (hdir : ∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q)
    (hgen : ∀ E ∈ U, (∀ p ∈ Q.P, ∃ q ∈ E, q ∈ Q.P ∧ Q.Le q p) → ∃ p ∈ H, p ∈ E)
    (hx : x ∈ subsets V) (hd : D ∈ U)
    (hm : ∀ p q n, Q.Le q p → ZFSet.pair p n ∈ D → ZFSet.pair q n ∈ D)
    (he : ∀ n ∈ ZFSet.omega, n ∈ ZFSet.omega \ x ↔ ∃ p ∈ H, ZFSet.pair p n ∈ D) :
    ∃ C ∈ V, Basis V (subsets U) x C := by
  obtain ⟨L, hl, hlc, hrep⟩ := ht.exists_tables hc omega_mem isCountableIn_omega hd
  have hv := hu hl
  have hxm := (mem_subsets.mp hx).1
  let C := ZFSet.sep (fun y ↦ y ⊆ x ∧ ∃ X ∈ L, y = ZFSet.omega \ X) (subsets U)
  have hC : C ∈ V := sep_mem_of_definable (by
    zfdef [LabelCovers.def_sdiff, LabelCovers.closed_sdiff]) (hu subsets_mem)
  refine ⟨C, hC, ZFSet.sep_subset, ?_, fun _ hy ↦ AlmostSubset.of_subset
    (ZFSet.mem_sep.mp hy).2.1, fun a ha hax ↦ ?_⟩
  · have hlv : IsCountableIn V L := by
      obtain ⟨e, hem, hf⟩ := hlc
      exact ⟨e, hu hem, hf⟩
    exact isCountableIn_of_injective hC hv hlv (R := fun i y ↦ y = ZFSet.omega \ i)
      (by zfdef [LabelCovers.def_sdiff, LabelCovers.closed_sdiff])
      (fun _ hy ↦ (ZFSet.mem_sep.mp hy).2.2) (fun _ _ _ _ _ _ e f ↦ e.trans f.symm)
  obtain ⟨aU, haω⟩ := mem_subsets.mp ha
  obtain ⟨m, hmw, hmx⟩ := hax
  let Bad (p : ZFSet.{u}) := ∃ n ∈ a, m ∈ n ∧ ZFSet.pair p n ∈ D
  let E := ZFSet.sep (fun p ↦ Bad p ∨ ∀ q ∈ Q.P, ZFSet.pair q p ∈ Q.le → ¬ Bad q) Q.P
  have hE : E ∈ U := by
    have := Q.P_mem
    have := Q.le_mem
    have := trans (omega_mem (M := U)) hmw
    exact sep_mem_of_definable (by unfold Bad; zfdef) Q.P_mem
  obtain ⟨p, hp, hpE⟩ := hgen E hE fun p hp ↦ by
    by_cases h : ∃ q ∈ Q.P, Q.Le q p ∧ Bad q
    · obtain ⟨q, hq, hqp, hq'⟩ := h
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl hq'⟩, hq, hqp⟩
    exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun q hq hqp hq' ↦ h ⟨q, hq, hqp, hq'⟩⟩,
      hp, .refl hp⟩
  have hno := (ZFSet.mem_sep.mp hpE).2.resolve_left fun ⟨n, hn, hmn, hpn⟩ ↦
    (ZFSet.mem_sdiff.mp ((he n (haω hn)).mpr ⟨p, hp, hpn⟩)).2 (hmx n hn hmn)
  obtain ⟨X, hX, hr⟩ := hrep p (hh hp)
  have hsub : ZFSet.omega \ X ⊆ x := by
    intro n hn
    obtain ⟨hnω, hnn⟩ := ZFSet.mem_sdiff.mp hn
    by_contra hnx
    obtain ⟨q, hq, hqn⟩ := (he n hnω).mp (ZFSet.mem_sdiff.mpr ⟨hnω, hnx⟩)
    obtain ⟨r, hrr, hrp, hrq⟩ := hdir p hp q hq
    exact hnn ((hr n hnω).1 r (hh hrr) hrp (hm _ _ _ hrq hqn))
  have hmX : ZFSet.omega \ X ∈ subsets U :=
    mem_subsets.mpr ⟨sdiff_mem omega_mem (trans hl hX), fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩
  refine ⟨_, ZFSet.mem_sep.mpr ⟨hmX, hsub, X, hX, rfl⟩, m, hmw,
    fun n hn hmn ↦ ZFSet.mem_sdiff.mpr ⟨haω hn, fun hnX ↦ ?_⟩⟩
  obtain ⟨q, -, ⟨r, hrr, hrq, hrp⟩, hqn⟩ := (hr n (haω hn)).2 hnX
  exact hno r hrr hrp ⟨n, hn, hmn, hm _ _ _ hrq hqn⟩

end TopologyByExample.Forcing.TraceAut
