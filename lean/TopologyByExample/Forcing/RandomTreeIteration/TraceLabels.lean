/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.TraceTables
public import TopologyByExample.Forcing.RandomTreeIteration.Labels
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable traces preserve catching with labels

A question asks whether a given point is covered by a row with a label avoiding a
given finite set. Record the questions for which a negative decision is compatible
with a condition. There are only countably many such tables. Choose one giving
unboundedly many rows, and catch these in the ground model. A question answered
positively by one of these rows cannot be in the table. Thus positive answers are
dense below every condition with that table.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {Q : ForcingPoset N}
  {I Z F r E : ZFSet.{u}}

/-- At a ccc stage with countable traces, countably many questions suffice
for catching with arbitrary sets of labels. -/
theorem HasCountableTraces.keepsLabels (ht : HasCountableTraces N Q) (hc : HasCCC N Q)
    (hI : I ∈ N) (hZ : Z ∈ N) (hF : F ∈ N) (hJ : IsCountableIn N (ZFSet.prod I F))
    (hr : r ∈ N) (hE : ∀ e ∈ E, e ⊆ I) (h : CatchesLabelled (aleph1In N) Z F r E N) :
    ∀ T ∈ N, (∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ Q.le → ZFSet.pair ζ i ∈ T → ZFSet.pair ζ' i ∈ T) →
      ∀ η ∈ Q.P, ∃ q ∈ Q.P, ZFSet.pair q η ∈ Q.le ∧
        (LabelCoversAt Q.P (aleph1In N) Z F r E Q.le T q ∨
         LabelBoundsAt Q.P (aleph1In N) Z Q.le T q) := by
  intro T hT hdown η hη
  have hW := aleph1In_mem (M := N)
  have hP := Q.P_mem
  have hR := Q.le_mem
  have hηN := trans hP hη
  let J := ZFSet.prod I F
  have hj : J ∈ N := prod_mem hI hF
  let Asked (q j : ZFSet.{u}) := ∃ i ∈ I, ∃ U ∈ F, j = ZFSet.pair i U ∧
    ∃ ξ ∈ aleph1In N, ∃ y ∈ Z, ZFSet.pair q (ZFSet.pair ξ y) ∈ T ∧ ZFSet.pair ξ i ∈ r ∧ Avoids U y
  let No (p j : ZFSet.{u}) := ∀ q ∈ Q.P, ZFSet.pair q p ∈ Q.le → ¬ Asked q j
  let D := ZFSet.pairSep No Q.P J
  have hd : D ∈ N := pairSep_mem (by unfold No Asked Avoids; zfdef) hP hj
  obtain ⟨C, hC, hCc, ht⟩ := ht.exists_tables hc hj hJ hd
  let Table (p X : ZFSet.{u}) := ∀ j ∈ J,
    (∀ q ∈ Q.P, ZFSet.pair q p ∈ Q.le → ZFSet.pair q j ∈ D → j ∈ X) ∧
    (j ∈ X → ∃ q ∈ Q.P, (∃ z ∈ Q.P, ZFSet.pair z q ∈ Q.le ∧ ZFSet.pair z p ∈ Q.le) ∧
      ZFSet.pair q j ∈ D)
  let Row (X ξ y : ZFSet.{u}) := ∃ p ∈ Q.P, ZFSet.pair p η ∈ Q.le ∧
    ZFSet.pair p (ZFSet.pair ξ y) ∈ T ∧ Table p X
  by_cases hu : ∃ X ∈ C, ∀ β ∈ aleph1In N, ∃ ξ ∈ aleph1In N, ∃ y ∈ Z, Row X ξ y ∧ β ∈ ξ
  swap
  · push Not at hu
    obtain ⟨γ, hγ, hb⟩ := exists_countable_bound hC hCc (R := fun X β ↦
      ∀ ξ ∈ aleph1In N, ∀ y ∈ Z, Row X ξ y → β ∉ ξ) (by unfold Row Table; zfdef) hu
    refine ⟨η, hη, Q.le_refl η hη, .inr ⟨γ, hγ, fun p hp he ξ hξ y hy hpy hγξ ↦ ?_⟩⟩
    obtain ⟨X, hX, ht⟩ := ht p hp
    obtain ⟨β, hβ, hno⟩ := hb X hX
    exact hno ξ hξ y hy ⟨p, hp, he, hpy, ht⟩ ((isOrdinal_aleph1In.mem hξ).isTransitive _ hγξ hβ)
  obtain ⟨X, hX, hu⟩ := hu
  have hXN := trans hC hX
  have hY : ZFSet.pairSep (Row X) (aleph1In N) Z ∈ N :=
    pairSep_mem (by unfold Row Table; zfdef) hW hZ
  obtain ⟨ξ, y, hrow, e, he, hcov⟩ := h _ hY (fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩) fun β hβ ↦ by
    obtain ⟨ξ, hξ, y, hy, hr, he⟩ := hu β hβ
    exact ⟨ξ, y, pair_mem_pairSep.mpr ⟨hξ, hy, hr⟩, he⟩
  obtain ⟨hξ, hy, p, hp, hpη, hpy, ht⟩ := pair_mem_pairSep.mp hrow
  refine ⟨p, hp, hpη, .inl ⟨ξ, hξ, y, hy, hpy, e, he, fun U hU ha i hi q hq hqp ↦ ?_⟩⟩
  have hi' := hE e he hi
  have hJ' := ZFSet.pair_mem_prod.mpr ⟨hi', hU⟩
  by_contra hn
  have hD : ZFSet.pair q (ZFSet.pair i U) ∈ D := by
    refine pair_mem_pairSep.mpr ⟨hq, hJ', fun s hs hsq he ↦ ?_⟩
    obtain ⟨i', -, U', -, he, ht⟩ := he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hn ⟨s, hs, hsq, ht⟩
  have hjX := (ht _ hJ').1 q hq hqp hD
  obtain ⟨ξ', y', hrow', hr', ha'⟩ := hcov U hU ha i hi
  obtain ⟨hξ', hy', p', -, -, hpy', ht'⟩ := pair_mem_pairSep.mp hrow'
  obtain ⟨q', -, ⟨s, hs, hsq, hsp⟩, hd'⟩ := (ht' _ hJ').2 hjX
  exact (pair_mem_pairSep.mp hd').2.2 s hs hsq
    ⟨i, hi', U, hU, rfl, ξ', hξ', y', hy', hdown _ _ _ hsp hpy', hr', ha'⟩

end TopologyByExample.Forcing
