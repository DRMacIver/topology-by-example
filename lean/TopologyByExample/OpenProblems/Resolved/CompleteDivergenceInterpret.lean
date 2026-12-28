/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceReject
public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceSentence

/-!
# Interpretation of the table in the extension

For the construction following A. Dow's *Compact C-closed spaces need not be
sequential*, evaluate the internal predicates in the final generic extension
and combine reflection and diagonalization for arbitrary positive sets.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Run

open TopologyByExample.Forcing TransitiveModel Iteration Vote

variable (W : Run.{u}) {i j k r : ZFSet.{u}}

/-- The parameters in the final model. -/
abbrev chart : Chart.{u} :=
  ⟨W.N.carrier, ZFSet.omega, W.O, b3FinSubsetsIn W.N.carrier W.O,
    W.D.S.f, W.D.L, W.D.e, W.D.A, W.g⟩

/-- The height is in the extension. -/
theorem height_mem : W.O ∈ W.N.carrier :=
  subset_genericExtension _ W.generic.one_mem aleph1In_mem

/-- Interpretation of the ordinal and finite sets. -/
theorem base : W.chart.Base := by
  refine ⟨rfl, isOrdinal_aleph1In, ?_, ?_, fun s hs ↦ ?_⟩
  · change ¬IsCountableIn W.N.carrier W.O
    rw [← W.omega_one]
    exact not_isCountableIn_aleph1In
  · change ∀ i ∈ W.O, IsCountableIn W.N.carrier i
    rw [← W.omega_one]
    exact fun _ hi ↦ isCountableIn_of_mem_aleph1In hi
  · change s ∈ b3FinSubsetsIn W.N.carrier W.O ↔ s ⊆ W.O ∧
      ∃ n ∈ ZFSet.omega, HasBijectionIn W.N.carrier n s
    rw [finite_iff, mem_b3FinSubsetsIn W.height_mem, and_iff_right (show s ∈ W.N.carrier from hs)]

/-- The internal agreement predicate for any input. -/
theorem exit_miss (hj : j ∈ W.O) :
    W.chart.Exit r i j ↔ j ∉ W.miss r i := by
  rw [miss, ZFSet.mem_sep, and_iff_right hj, not_not]
  rfl

/-- A row is represented by its tagged natural number. -/
theorem row_miss (hk : k ∈ ZFSet.omega) (hj : j ∈ W.O) :
    W.chart.Row r k j ↔ j ∉ W.miss r (ZFSet.pair W.O k) := by
  rw [← W.exit_miss hj]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h,
    fun h ↦ ⟨_, pair_mem W.height_mem (trans omega_mem hk), rfl, h⟩⟩

private theorem bright (hj : j ∈ W.O) :
    W.chart.Bright r i j ↔ W.value r i j = true := by
  rw [Chart.Bright, W.exit_miss hj, W.mismatch, not_not, ← bit_true]
  cases bit r j <;> cases W.value r i j <;> decide

private theorem light (hk : k ∈ ZFSet.omega) (hj : j ∈ W.O) :
    W.chart.Light r k j ↔ W.value r (ZFSet.pair W.O k) j = true := by
  rw [Chart.Light, W.row_miss hk hj, W.mismatch, not_not, ← bit_true]
  cases bit r j <;> cases W.value r (ZFSet.pair W.O k) j <;> decide

/-- Both kinds of output are determined by the strict prefix. -/
theorem coherent (hr : W.Branch r) : W.chart.Coherent r := by
  intro s hm hs j hj he
  constructor
  · intro k hk
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    rw [W.light hk hj, W.light hk hj, W.invariant hr ⟨hm, hs⟩ (.inr ⟨k, rfl⟩) hj
      (.inr (not_ord_pair _ _)) he]
  · intro i hi
    rw [W.bright hj, W.bright hj, W.invariant hr ⟨hm, hs⟩
      (.inl (isOrdinal_aleph1In.isTransitive _ hj hi)) hj (.inl hi) he]

/-- The agreement tests identify the first exit. -/
theorem first_exit (hr : W.Branch r) : W.chart.First r := by
  intro i hi
  refine ⟨fails_self hi, fun j hj ↦ ?_⟩
  have hj' := isOrdinal_aleph1In.isTransitive _ hi hj
  rw [W.exit_miss hj', (W.solves hr (.inl hi)).2 j hj']
  rintro (he | ⟨h, -⟩)
  · exact ZFSet.mem_irrefl _ (he ▸ hj)
  · exact h.elim (ZFSet.mem_asymm hj) (fun hn ↦ hn (isOrdinal_aleph1In.mem hi))

/-- Natural row rejection expressed in the class. -/
theorem chart_rejects (hr : W.Branch r) : W.chart.Rejects r := by
  intro Y hy hs hu ht
  apply W.rejects hr hy hs hu
  intro j hj
  obtain ⟨m, hm, hh⟩ := ht _ hj
  exact ⟨_, hm, fun k hk h1 h2 ↦ (W.row_miss hk hj).mp (hh k hk h1 h2)⟩

private theorem truncate (hr : W.Branch r) {Y : ZFSet.{u}} (hy : W.Branch Y)
    (hp : Promise.Positive W.N.carrier W.O (W.R r) Y) :
    ∃ d ∈ W.O, Promise.Positive W.N.carrier W.O (W.R r) (Y ∩ d) := by
  by_cases hu : ∀ x ∈ W.O, ∃ i ∈ Y, x ∈ i
  · exact W.reflects hr hy hu
  push Not at hu
  obtain ⟨x, hx, hu⟩ := hu
  refine ⟨_, isLimitOrdinal_aleph1In.2.2 x hx, fun J hJ ↦ ?_⟩
  obtain ⟨i, hi, hh⟩ := hp J hJ
  refine ⟨i, ZFSet.mem_inter.mpr ⟨hi, ZFSet.mem_insert_iff.mpr ?_⟩, hh⟩
  exact Or.symm ((ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (hy.2 hi))
    (isOrdinal_aleph1In.mem hx)).imp_right fun h ↦ h.resolve_right (hu _ hi))

/-- The reflection and diagonalization assertions imply full internal selection. -/
theorem chart_selects (hr : W.Branch r) : W.chart.Selects r := by
  intro Y hy hs hp
  have hp' : Promise.Positive W.N.carrier W.O (W.R r) Y := by
    intro J hJ
    obtain ⟨i, hi, ht⟩ := hp J hJ
    exact ⟨_, hi, fun j hj ↦ (relation_iff W.D (hs hi)
      (((mem_finSubsetsIn_iff W.height_mem).mp hJ).1 hj)).mpr (ht j hj)⟩
  obtain ⟨d, hd, hh⟩ := W.truncate hr ⟨hy, hs⟩ hp'
  have hd' := trans W.height_mem hd
  obtain ⟨Z, hz, hzy, hi, ht⟩ := W.diagonalizes hr.1 hr.2 hd (inter_mem hy hd')
    (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hh
  refine ⟨_, hz, fun _ h ↦ (ZFSet.mem_inter.mp (hzy h)).1,
    fun h ↦ hi (((mem_b3FinSubsetsIn W.height_mem).mp h).2.2), fun j hj ↦ ?_⟩
  obtain ⟨s, hm, hv⟩ := ht j hj
  obtain ⟨h1, h2, h3⟩ := (mem_b3FinSubsetsIn hd').mp hm
  exact ⟨_, (mem_b3FinSubsetsIn W.height_mem).mpr ⟨h1, fun _ h ↦
    isOrdinal_aleph1In.isTransitive _ hd (h2 h), h3⟩, fun i hi hn ↦
      (relation_iff W.D (hs (ZFSet.mem_inter.mp (hzy hi)).1) hj).mp (hv i hi hn)⟩

end TopologyByExample.OpenProblems.Resolved.Dow.Run
