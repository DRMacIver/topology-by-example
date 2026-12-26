/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.LevelStep
public import TopologyByExample.Forcing.ProperPreservation.Tests
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.Internal.HTheta

/-!
# Tests for posets with the countable chain condition

Let `F` be a family of sets of natural numbers. A poset with the countable chain condition keeps the
members of `F` hitting sets for all relations of a sequence together, if for each table there are
countably many tests such that each member of `F` which meets the tests also meets the set named by
the table (`HasLevelTests.rowsPreservingAt`). The tests may belong to other relations of the
sequence than the table.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LevelHitting

open TransitiveModel RowHitting ProperPreservation

/-- The set `B` codes a sequence of tests. Each member of `F` which meets all tests that meet all
rows of some relation of the sequence `L` also meets the set named by the table `D`. -/
@[expose] def LevelTests (w P le D L F B : ZFSet.{u}) : Prop :=
  ∀ H ∈ F, (∀ n ∈ w, (∃ b ∈ w, ∀ m ∈ w, ∃ i ∈ w, ZFSet.pair b (ZFSet.pair m i) ∈ L ∧
      ZFSet.pair n i ∈ B) → ∃ i ∈ w, ZFSet.pair n i ∈ B ∧ i ∈ H) →
    ∀ ξ ∈ P, ∃ d ∈ P, ∃ i ∈ H, ZFSet.pair d i ∈ D ∧
      ∃ t ∈ P, ZFSet.pair t ξ ∈ le ∧ ZFSet.pair t d ∈ le

private theorem pure_tests : PureFormula fun _ (ρ : ℕ → ZFSet.{u}) ↦
    LevelTests (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 0) := by
  have h := PureDelta0.ball.{u} 6 (((PureDelta0.ball 2 ((PureDelta0.bex 3 (.ball 4 (.bex 5
    ((IndexedRows.pureDelta0_triple 2 1 0 10).and (PureDelta0.pair_mem 3 0 5))))).imp
      (.bex 3 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.mem 0 2)))))).imp
    (.ball 3 (.bex 4 (.bex 2 ((PureDelta0.pair_mem 1 0 8).and (.bex 6
      ((PureDelta0.pair_mem 0 3 8).and (PureDelta0.pair_mem 0 2 8))))))))
  exact h.toPureFormula

/-- For each table there is a countable sequence of tests for the family `F`. -/
@[expose] def HasLevelTests (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V)
    (L F : ZFSet.{u}) : Prop :=
  ∀ b ∈ ZFSet.omega, ∀ D ∈ V, SetTable Q (level L b) D →
    ∃ B ∈ V, B ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧ LevelTests ZFSet.omega Q.P Q.le D L F B

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {L F H : ZFSet.{u}}

/-- **Preservation from countably many tests.** -/
theorem HasLevelTests.rowsPreservingAt (hccc : HasCCC V Q) (h : HasLevelTests V Q L F)
    (hH : H ∈ F) : RowsPreservingAt V Q L F H := by
  intro θ N T hθ hreg h1 _ hN hP hle hL hF hit _ hTP
  have hω := hreg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have hwN := elemSubmodel_omega_mem hθ hreg hω hN.2.2 ⟨_, hP⟩
  have hωN := elemSubmodel_omega_subset hθ hreg hω hN.2.2 ⟨_, hP⟩
  have htr := heredCardLtIn_isTransitive hθ hreg.1
  have hHV {x : ZFSet.{u}} (hx : x ∈ heredCardLtIn V θ) : x ∈ V :=
    ((mem_heredCardLtIn hθ hreg.1).mp hx).1
  have hgen : IsNGenericIn V Q N T := by
    refine ⟨hTP, fun D hDN hDs hD r hr ↦ ?_⟩
    obtain ⟨A, hAN, hA, hAD⟩ :=
      elemSubmodel_exists_maxAntichain_in hθ hreg hN.2.2 Q hP hle hDN hDs hD
    have hAsub := elemSubmodel_countable_subset hθ hreg hω hN.2.2 hAN
      (hccc A (hHV (hN.2.2.1 hAN)) hA.1)
    obtain ⟨a, ha, hc⟩ := hA.2 r hr.mem_left
    exact ⟨a, ZFSet.mem_inter.mpr ⟨hAD ha, hAsub ha⟩, hc⟩
  refine ⟨T, Q.le_refl _ hTP, hgen, fun b hb D hD ht ξ hξ ↦ ?_⟩
  -- By elementarity there is a sequence of tests in the submodel.
  obtain ⟨B, hB, hBs, hBt⟩ := h b hb D (hHV (hN.2.2.1 hD)) ht
  obtain ⟨φ, hφ⟩ := pure_tests.{u}
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => ZFSet.omega | 1 => Q.P | 2 => Q.le | 3 => D | 4 => L | _ => F
  have hρ (i) : ρ i ∈ N := by rcases i with _ | _ | _ | _ | _ | i <;> assumption
  have hφ' {X : ZFSet.{u}} (hX : X ∈ heredCardLtIn V θ) :=
    hφ {z | z ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ htr _ hu hv) (envCons X ρ)
      fun i ↦ by cases i <;> [exact hX; exact hN.2.2.1 (hρ _)]
  have hBθ : B ∈ heredCardLtIn V θ := subset_mem_heredCardLtIn_of_mem hθ hreg.1 hB
    (prod_mem_heredCardLtIn hθ hreg hω (hN.2.2.1 hwN) (hN.2.2.1 hwN)) hBs
  obtain ⟨C, hC, hCt⟩ := elemSubmodel_witness hN.2.2 hρ ⟨B, hBθ, (hφ' hBθ).mpr hBt⟩
  have hCt : LevelTests ZFSet.omega Q.P Q.le D L F C := (hφ' (hN.2.2.1 hC)).mp hCt
  suffices h' : ∀ n ∈ ZFSet.omega, (∃ b ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega,
      ZFSet.pair b (ZFSet.pair m i) ∈ L ∧ ZFSet.pair n i ∈ C) →
        ∃ i ∈ ZFSet.omega, ZFSet.pair n i ∈ C ∧ i ∈ H by
    obtain ⟨d, hd, i, hi, hdi, hc⟩ := hCt H hH h' ξ hξ.mem_left
    exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, i, hi, hdi⟩, hc⟩
  rintro n hn ⟨b, hb, hm⟩
  have hsN : sec C n ∈ N := by
    refine elemSubmodel_sep_mem_of_pureDelta0 hθ hreg hω hN hwN (PureDelta0.pair_mem 1 0 2)
      [n, C] ?_ fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl)
    exacts [hωN hn, hC]
  obtain ⟨i, hi, hiH⟩ := hit b hb _ hsN ⟨ZFSet.sep_subset, fun m hm' ↦ by
    obtain ⟨i, hi, hie, hni⟩ := hm m hm'
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, hni⟩, pair_level.mpr ⟨⟨hm', hi⟩, hie⟩⟩⟩
  obtain ⟨hi, hni⟩ := ZFSet.mem_sep.mp hi
  exact ⟨i, hi, hni, hiH⟩

end TopologyByExample.Forcing.LevelHitting
