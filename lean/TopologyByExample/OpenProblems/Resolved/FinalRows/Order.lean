/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Hypothesis

/-!
# The countable conditions for a matrix of binary sequences

A condition is a countable partial graph together with a countable set of
promises. A promise gives an exceptional set of rows and a family of lists.
Only finite assignments on active rows outside the exception set need
witnesses. Extension adds entries and promises.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FinalRows

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {Y F B L r x p q : ZFSet.{u}} {hy : Y ∈ V}

/-- A countable set of exceptional rows and a countable family of lists. -/
def promises (V : Set ZFSet.{u}) [TransitiveModel V] (Y : ZFSet.{u}) :=
  ZFSet.prod (cntSubsetsIn V (aleph1In V)) (cntSubsetsIn V (lists V (patterns V Y)))

theorem assignments_mem (hy : Y ∈ V) : assignments V Y ∈ V :=
  finPartialFunsIn_mem aleph1In_mem (lists_mem (patterns_mem hy))

theorem promises_mem (hy : Y ∈ V) : promises V Y ∈ V :=
  prod_mem (cntSubsetsIn_mem aleph1In_mem) (cntSubsetsIn_mem (lists_mem (patterns_mem hy)))

/-- All conditions over a given set of coordinates per row. -/
def conditions (V : Set ZFSet.{u}) [TransitiveModel V] (Y : ZFSet.{u}) :=
  ZFSet.sep (fun p ↦ Valid (assignments V Y) (fst p) (snd p))
    (ZFSet.prod (cntPartialFunsIn V (ZFSet.prod (aleph1In V) Y) (zfNat 2))
      (cntSubsetsIn V (promises V Y)))

theorem conditions_mem (hy : Y ∈ V) : conditions V Y ∈ V := by
  refine sep_mem_of_definable ?_ (prod_mem
    (cntPartialFunsIn_mem (prod_mem aleph1In_mem hy) two_mem) (cntSubsetsIn_mem (promises_mem hy)))
  have hh := assignments_mem hy
  have hw := omega_mem (M := V)
  unfold Valid Eligible Hit Active Contains
  zfdef [definable_fst (V := V), definable_snd (V := V)] <;>
    first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h

/-- The two pieces of a condition and their compatibility. -/
structure Good (V : Set ZFSet.{u}) [TransitiveModel V] (Y F B : ZFSet.{u}) : Prop where
  fm : F ∈ V
  sub : F ⊆ ZFSet.prod (ZFSet.prod (aleph1In V) Y) (zfNat 2)
  fn : IsFunction F
  fc : IsCountableIn V (dom F)
  bm : B ∈ V
  bp : B ⊆ promises V Y
  bc : IsCountableIn V B
  valid : Valid (assignments V Y) F B

theorem pair_mem_conditions (hy : Y ∈ V) :
    ZFSet.pair F B ∈ conditions V Y ↔ Good V Y F B := by
  rw [conditions, ZFSet.mem_sep, ZFSet.pair_mem_prod, fst_pair, snd_pair,
    mem_cntPartialFunsIn (prod_mem aleph1In_mem hy) two_mem,
    mem_cntSubsetsIn (promises_mem hy)]
  exact ⟨fun ⟨⟨⟨a, b, c, d⟩, e, f, g⟩, h⟩ ↦ ⟨a, b, c, d, e, f, g, h⟩,
    fun h ↦ ⟨⟨⟨h.fm, h.sub, h.fn, h.fc⟩, h.bm, h.bp, h.bc⟩, h.valid⟩⟩

/-- The matrix forcing, with stronger conditions on the left. -/
def order (hy : Y ∈ V) : ForcingPoset V :=
  ForcingPoset.ofRelation (R := fun p q ↦ fst q ⊆ fst p ∧ snd q ⊆ snd p)
    (conditions_mem hy)
    (o := ZFSet.pair ∅ ∅)
    ((pair_mem_conditions hy).mpr ⟨empty_mem V, ZFSet.empty_subset _, isFunction_empty,
      by rw [dom_empty]; exact isCountableIn_empty, empty_mem V, ZFSet.empty_subset _,
      isCountableIn_empty, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩)
    (by
      zfdef [definable_fst (V := V), definable_snd (V := V)] <;>
        first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h)
    (fun _ _ ↦ ⟨subset_rfl, subset_rfl⟩)
    (fun _ _ _ _ _ _ h g ↦ ⟨fun _ hx ↦ h.1 (g.1 hx), fun _ hx ↦ h.2 (g.2 hx)⟩)
    (fun _ _ ↦ by rw [fst_pair, snd_pair]; exact ⟨ZFSet.empty_subset _, ZFSet.empty_subset _⟩)

theorem le_iff : (order hy).Le q p ↔
    q ∈ (order hy).P ∧ p ∈ (order hy).P ∧ fst p ⊆ fst q ∧ snd p ⊆ snd q :=
  ForcingPoset.mem_relation

theorem Good.mem (h : Good V Y F B) (hy : Y ∈ V) :
    ZFSet.pair F B ∈ (order hy).P := (pair_mem_conditions hy).mpr h

theorem good (hp : p ∈ (order hy).P) : Good V Y (fst p) (snd p) := by
  change p ∈ conditions V Y at hp
  obtain ⟨f, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
  rw [fst_pair, snd_pair]
  exact (pair_mem_conditions hy).mp hp

theorem pair_eq (hp : p ∈ (order hy).P) : ZFSet.pair (fst p) (snd p) = p := by
  change p ∈ conditions V Y at hp
  obtain ⟨f, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
  rw [fst_pair, snd_pair]

theorem graph_sub (h : (order hy).Le q p) : fst p ⊆ fst q := (le_iff.mp h).2.2.1

theorem promises_sub (h : (order hy).Le q p) : snd p ⊆ snd q := (le_iff.mp h).2.2.2

end TopologyByExample.Forcing.FinalRows
