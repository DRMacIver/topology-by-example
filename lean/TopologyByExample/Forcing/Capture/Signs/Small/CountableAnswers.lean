/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.WordTable

/-!
# Decisions for countable alphabets

We use the rectangle argument for Borel words without a bound
on the size of each coordinate alphabet. Countable combination
of the thresholds gives a decision for a countable choice of values.
The decision table and rectangle proofs follow those for finite alphabets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

namespace Origin

open TransitiveModel PartitionForcing CaptureTraces CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V] {c : Construction V}
  {S X B m n Y H F p j γ : ZFSet.{u}} {l : ℕ} {w : ℕ → ℕ}

/-- Relative to the initial vertex construction, a value can be decided
from any countable set of alternatives. -/
theorem decide_value (h : Words V c.X m Y H F) (hm : m ∈ ZFSet.omega)
    (hy : Y ∈ V) (hyc : IsCountableIn V Y)
    (hp : ZFSet.IsFunc m c.J p) (hj : j ∈ ZFSet.omega) :
    ∃ q, ZFSet.IsFunc m c.J q ∧ Below m q p ∧
      ∃ y ∈ Y, Ensures c m q (fibre (tuples V c.X m) F j y) := by
  by_contra! hno
  have hv := trans (omega_mem (M := V)) hm
  have ht := tuples_mem _ c.mem_X _ hv
  have hpv := func_mem hm c.forest.mem hp
  have hjv := trans (omega_mem (M := V)) hj
  have hd : Definable2 V fun y ξ ↦ Inside c m p
      (neg (tuples V c.X m) (fibre (tuples V c.X m) F j y)) ξ := by
    zfdef [def_neg, neg_mem, def_inside c hv, def_fibre ht h.mem, fibre_mem ht h.mem]
  obtain ⟨β, hβ, hb⟩ := bound_requests hy hyc hd fun y hye ↦ by
    have ha : fibre (tuples V c.X m) F j y ∈ borel V c.X m := h.fibres _ hj y hye
    exact (resolved c hm ha).omit hm hp (trans (borel_mem _ c.mem_X _ hv) ha)
      fun _ hq hle ↦ hno _ hq hle y hye
  obtain ⟨t, ht, ho⟩ := late_rectangle c hm hp hβ
  obtain ⟨ξ, hξ, ha⟩ := hb _ (apply_mem_codomain (h.value hy ht.1) hj)
  exact (mem_neg.mp (ha.later (sub_stage hβ hξ) _ ht ho)).2 (ZFSet.mem_sep.mpr ⟨ht.1, rfl⟩)

/-- A Borel word gives a decision table on the full power. -/
theorem table (h : Words V c.X (zfNat l) Y H F)
    (hy : Y ∈ V) (hyc : IsCountableIn V Y)
    (p : ZFSet.{u}) :
    ∃ D, Table (c.forest.power l) p Y D ∧
      ∀ q j y, ZFSet.pair q (ZFSet.pair j y) ∈ D →
        Ensures c (zfNat l) q (fibre (tuples V c.X (zfNat l)) F j y) := by
  have hm := zfNat_mem_omega.{u} l
  have hv := trans (omega_mem (M := V)) hm
  have ht := tuples_mem _ c.mem_X _ hv
  let E q j y := Ensures c (zfNat l) q (fibre (tuples V c.X (zfNat l)) F j y)
  have he : Definable3 V E := by
    unfold E
    zfdef [def_ensures c hv, def_fibre ht h.mem, fibre_mem ht h.mem]
  let R q z := ∃ j ∈ ZFSet.omega.{u}, ∃ y ∈ Y, z = ZFSet.pair j y ∧ E q j y
  have hd : Definable2 V R := by unfold R; zfdef [he]
  let Q := c.forest.power l
  let D := ZFSet.pairSep R Q.P (ZFSet.prod ZFSet.omega Y)
  have hiff {q j y} : ZFSet.pair q (ZFSet.pair j y) ∈ D ↔
      q ∈ Q.P ∧ j ∈ ZFSet.omega ∧ y ∈ Y ∧ E q j y := by
    rw [Filling.pair_mem_pairSep, ZFSet.pair_mem_prod]
    refine ⟨?_, fun ⟨hq, hj, hy, h⟩ ↦ ⟨hq, ⟨hj, hy⟩, j, hj, y, hy, rfl, h⟩⟩
    rintro ⟨hq, ⟨hj, hy⟩, j', -, y', -, e, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨hq, hj, hy, h⟩
  refine ⟨D, ⟨pairSep_mem hd Q.P_mem (prod_mem omega_mem hy), hy, ?_, ?_, ?_, ?_⟩,
    fun _ _ _ h ↦ (hiff.mp h).2.2.2⟩
  · intro q j y h
    obtain ⟨hq, hj, hy, -⟩ := hiff.mp h
    exact ⟨hq, hj, hy⟩
  · intro q r j y h hle
    obtain ⟨-, hj, hy, h⟩ := hiff.mp h
    exact hiff.mpr ⟨hle.mem_left, hj, hy, h.below (c.forest.le_iff.mp hle).2.2⟩
  · intro q j x y h h'
    obtain ⟨hq, -, -, h⟩ := hiff.mp h
    exact unique_letter hm (c.forest.mem_power.mp hq) h (hiff.mp h').2.2.2
  intro j hj q hq
  have hf := c.forest.mem_power.mp hq.mem_left
  obtain ⟨r, hr, hrq, y, hy, h⟩ := decide_value h hm hy hyc hf hj
  exact ⟨r, c.forest.le_iff.mpr ⟨hr, hf, hrq⟩, y,
    hiff.mpr ⟨c.forest.mem_power.mpr hr, hj, hy, h⟩⟩

/-- Every rectangle admits a refinement and a slalom covering all the words
on sufficiently late distinct tuples in that refinement. -/
theorem rectangle (h : Words V c.X m Y H F) (hm : m ∈ ZFSet.omega)
    (hy : Y ∈ V) (hyc : IsCountableIn V Y) (hp : ZFSet.IsFunc m c.J p)
    (hw : Width V w γ) (hg : Grows w) (h₁ : ∀ n, 1 ≤ w n) :
    ∃ r, ZFSet.IsFunc m c.J r ∧ Below m r p ∧
      ∃ S, Slim V Y w S ∧ ∃ α ∈ aleph1In V, Captured c m F r S α := by
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨D, hd, he⟩ := table h hy hyc p
  obtain ⟨r, hr, S, hs, hh⟩ := c.hits hw hg h₁ hd (c.forest.mem_power.mpr hp)
  obtain ⟨hrf, -, hrp⟩ := c.forest.le_iff.mp hr
  have hv := trans (omega_mem (M := V)) hm
  have htv := tuples_mem _ c.mem_X _ hv
  have hF := h.mem
  have hS := hs.mem
  have hd : Definable2 V fun j t ↦ ZFSet.pair j (apply (apply F t) j) ∈ S := by
    zfdef [def_app, app_mem]
  obtain ⟨E, hev, -, hE⟩ := collect_sets omega_mem htv hd
  have hrv := func_mem hm c.forest.mem hrf
  have hi : Definable2 V fun j α ↦ Inside c (zfNat l) r (apply E j) α := by
    zfdef [def_inside c hv, def_app, app_mem]
  obtain ⟨β, hβ, hb⟩ := bound_requests omega_mem isCountableIn_omega hi fun j hj ↦ by
    refine dense_ensures c hm hrf (app_mem _ hev _ (trans omega_mem hj)) fun q hq hqr ↦ ?_
    obtain ⟨s, hsq, y, hy, hyS⟩ := hh j hj q (c.forest.le_iff.mpr ⟨hq, hrf, hqr⟩)
    obtain ⟨hsf, -, hle⟩ := c.forest.le_iff.mp hsq
    refine ⟨_, hsf, hle, (he s j y hy).mono fun t ht ↦ ?_⟩
    obtain ⟨ht, e⟩ := ZFSet.mem_sep.mp ht
    exact (hE _ hj _).mpr ⟨ht, e.symm ▸ hyS⟩
  refine ⟨_, hrf, hrp, _, hs, _, hβ, fun t ht ho z hz ↦ ?_⟩
  have hf := h.value hy ht.1
  obtain ⟨j, hj, y, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  obtain ⟨α, hα, h⟩ := hb _ hj
  rw [← apply_eq_of_mem (isFunction_of_isFunc hf) hz]
  exact ((hE _ hj _).mp (h.later (sub_stage hβ hα) _ ht ho)).2

end Origin

end TopologyByExample.Forcing.CaptureSmall
