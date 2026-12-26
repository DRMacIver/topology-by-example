/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle004
import Mathlib.SetTheory.Cardinal.Pigeonhole

/-!
# Closure traces on arbitrary subsets of Toronto spaces

Bound the set of points in closures of nondense subsets of a given
small set, using either direct counting or the labels introduced by
the closure trace theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample.TorontoTraces

universe u

variable {X : Type u} [TopologicalSpace X]

variable [TorontoSpace X] [Infinite X]

/-- The points outside A in the closure of a nondense subset of A. -/
def attracted (A : Set X) : Set X :=
  {x | x ∉ A ∧ ∃ B : Set A, closure (Subtype.val '' B) ≠ Set.univ ∧
      x ∈ closure (Subtype.val '' B)}

omit [TopologicalSpace X] [TorontoSpace X] in
private theorem small_fibres {A : Set X} {Y : Type u} (f : A → Y)
    (hreg : (#X).IsRegular) (hy : #Y < #X)
    (hf : ∀ y, #(f ⁻¹' {y}) < #X) : #A < #X := by
  apply (mk_set_le _).lt_of_ne
  intro he
  obtain ⟨y, h⟩ := infinite_pigeonhole f (by rw [he]; exact aleph0_le_mk X)
    (by rwa [he, hreg.cof_ord])
  exact (hf y).ne (h.trans he)

private theorem small_attracted_of_traces (hi : ¬HasIsolatedPoint X)
    (hreg : (#X).IsRegular) {A : Set X} (h : #(range (TorontoBeta.label A)) < #X) :
    #(attracted A) < #X := by
  let f (x : attracted A) := rangeFactorization (TorontoBeta.label A) x
  apply small_fibres f hreg h
  intro y
  by_cases he : (f ⁻¹' {y}).Nonempty
  · obtain ⟨x, hx⟩ := he
    obtain ⟨B, hn, hB⟩ := x.property.2
    have hs : Subtype.val '' (f ⁻¹' {y}) ⊆ closure (Subtype.val '' B) := by
      rintro _ ⟨z, hz, rfl⟩
      have htx : TorontoBeta.label A x = TorontoBeta.label A z :=
        congrArg Subtype.val ((show f x = y from hx).trans (show f z = y from hz).symm)
      exact show B ∈ TorontoBeta.label A z from htx ▸ (show B ∈ TorontoBeta.label A x from hB)
    rw [← mk_image_eq (f := Subtype.val) Subtype.val_injective]
    exact (mk_le_mk_of_subset hs).trans_lt (TorontoBeta.small_closed hi isClosed_closure hn)
  rw [mk_set_eq_zero_iff.mpr (Set.not_nonempty_iff_eq_empty.mp he)]
  exact aleph0_pos.trans_le (aleph0_le_mk X)

/-- If the cardinality of X is regular and A has strictly fewer subsets
than X has, fewer than the cardinality of X points outside A belong to
closures of nondense subsets of A. -/
theorem small_attracted (hi : ¬HasIsolatedPoint X) (hreg : (#X).IsRegular)
    {A : Set X} (h : (2 : Cardinal) ^ #A < (2 : Cardinal) ^ #X) : #(attracted A) < #X := by
  classical
  rcases lt_or_ge (2 ^ #A) (#X) with hA | hA
  · choose f hf using fun x : attracted A ↦ x.property.2
    apply small_fibres f hreg (by rwa [mk_set])
    intro B
    have hs : Subtype.val '' (f ⁻¹' {B}) ⊆ closure (Subtype.val '' B) := by
      rintro _ ⟨z, hz, rfl⟩
      exact (show f z = B from hz) ▸ (hf z).2
    by_cases hn : closure (Subtype.val '' B) = Set.univ
    · have he : f ⁻¹' {B} = ∅ := Set.eq_empty_of_forall_notMem fun z hz ↦
        (hf z).1 (by rwa [show f z = B from hz])
      rw [mk_set_eq_zero_iff.mpr he]
      exact aleph0_pos.trans_le (aleph0_le_mk X)
    rw [← mk_image_eq (f := Subtype.val) Subtype.val_injective]
    exact (mk_le_mk_of_subset hs).trans_lt (TorontoBeta.small_closed hi isClosed_closure hn)
  have hinf : ℵ₀ ≤ #A := le_of_not_gt fun ha ↦
    (power_lt_aleph0 ofNat_lt_aleph0 ha).not_ge ((aleph0_le_mk X).trans hA)
  apply small_attracted_of_traces hi hreg
  apply TorontoBeta.few_of_function_bound A (lt_of_not_ge fun ha ↦
    h.not_ge (power_le_power_left two_ne_zero ha))
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right hA).trans_lt (by rwa [← power_mul, mul_eq_self hinf])

omit [TopologicalSpace X] [TorontoSpace X] in
/-- GCH implies the cardinal gap used for counting closure traces. -/
theorem gap_gch (hgch : Cardinals.GCH.{u}) {A : Set X} (h : #A < #X) :
    (2 : Cardinal) ^ #A < (2 : Cardinal) ^ #X := by
  apply lt_of_le_of_lt _ (Cardinal.cantor _)
  rcases lt_or_ge (#A) ℵ₀ with hA | hA
  · exact (power_lt_aleph0 ofNat_lt_aleph0 hA).le.trans (aleph0_le_mk X)
  rw [hgch _ hA]
  exact Order.succ_le_of_lt h

end TopologyByExample.TorontoTraces
