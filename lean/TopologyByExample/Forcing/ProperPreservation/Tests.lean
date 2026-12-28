/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Sections
public import TopologyByExample.Forcing.SouslinFree.Countable.Iterand
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Submodels.BoundedSeparation

/-!
# Countably many tests for posets with the countable chain condition

A poset adds a set of natural numbers `x` which meets all rows of a relation `e`. Let `r` be a
relation between natural numbers, and consider the sets `H` in the ground model which are closed
under `r`. Suppose that there are countably many sets in the ground model such that every such `H`
which meets those which meet all rows also meets `x`. If the poset satisfies the countable chain
condition then it preserves the closed sets which meet all sets in a countable elementary submodel
which meet all rows.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel RowHitting
open LaverHitting (choices)

/-- With each number the set `H` contains all numbers related to it by `r`. -/
def ClosedUnder (r H : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair i j ∈ r → i ∈ H → j ∈ H

/-- Every set is closed under the empty relation. -/
theorem closedUnder_empty (H : ZFSet.{u}) : ClosedUnder ∅ H :=
  fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim

/-- Generic conditions for countable elementary submodels which contain `e` and `r` can be found
which retain a given set `H` meeting all members of the submodel that meet every row of `e`. -/
def RowPreservingAt (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V)
    (e r H : ZFSet.{u}) : Prop :=
  ∀ {θ N T : ZFSet.{u}}, θ ∈ V → IsRegularCardinalIn V θ → aleph1In V ∈ θ →
    powersetIn V Q.P ∈ heredCardLtIn V θ →
    IsCountableElemSubmodel V N (heredCardLtIn V θ) → Q.P ∈ N → Q.le ∈ N → e ∈ N → r ∈ N →
    MeetsSet e ZFSet.omega → (∀ W ∈ N, MeetsSet e W → ∃ i ∈ W, i ∈ H) →
    T ∈ N → T ∈ Q.P →
    ∃ S, Q.Le S T ∧ IsNGenericIn V Q N S ∧
      ∀ D ∈ N, SetTable Q e D → IsPredenseBelow Q (choices Q D H) S

/-- The preservation property for the sets closed under `r`. -/
def RowPreservingOn (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V)
    (e r : ZFSet.{u}) : Prop :=
  ∀ H ∈ V, ClosedUnder r H → RowPreservingAt V Q e r H

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {e r : ZFSet.{u}}

/-- A row preserving poset preserves in particular the closed sets. -/
theorem _root_.TopologyByExample.Forcing.RowHitting.RowPreservingFor.on
    (h : RowPreservingFor V Q e) : RowPreservingOn V Q e r :=
  fun _ hH _ _ _ _ h1 h2 h3 h4 h5 h6 h7 h8 _ h9 hit ↦ h h1 h2 h3 h4 h5 h6 h7 h8 h9 hH hit

/-- Every set is closed under the empty relation. -/
theorem RowPreservingOn.rowPreservingFor (h : RowPreservingOn V Q e ∅) :
    RowPreservingFor V Q e := by
  intro θ N H T h1 h2 h3 h4 h5 h6 h7 h8 h9 hH hit
  have hω := h2.1.1.isTransitive.mem_trans omega_mem_aleph1In h3
  exact h H hH (closedUnder_empty H) h1 h2 h3 h4 h5 h6 h7 h8
    (elemSubmodel_empty_mem h1 h2 hω h5.2.2 ⟨_, h6⟩) h9 hit

end TopologyByExample.Forcing.ProperPreservation

namespace TopologyByExample.Forcing.IndexedRows

open TransitiveModel ProperPreservation
open LaverHitting (choices)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {J e r H : ZFSet.{u}}

/-- For each table there is a countable family of tests, given as the sections of a set `U`. Every
closed set meeting all tests which meet all rows meets the set named by the table. -/
def HasTests (J : ZFSet.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V)
    (e r : ZFSet.{u}) :
    Prop :=
  ∀ D ∈ V, SetTable J Q e D → ∃ I ∈ V, IsCountableIn V I ∧ ∃ U ∈ V, ∀ H ∈ V, ClosedUnder r H →
    (∀ a ∈ I, MeetsSet J e (natSection U a) → ∃ i ∈ natSection U a, i ∈ H) →
    ∀ ξ ∈ Q.P, ∃ a ∈ choices Q D H, Q.Compat ξ a

/-- The set `B` codes a sequence of tests. -/
private def Tests (T : Set ZFSet.{u}) (w J P le D e r B : ZFSet.{u}) : Prop :=
  ∀ H ∈ T, H ⊆ w → (∀ i ∈ w, ∀ j ∈ w, ZFSet.pair i j ∈ r → i ∈ H → j ∈ H) →
    (∀ n ∈ w, (∀ m ∈ J, ∃ i ∈ w, ZFSet.pair m i ∈ e ∧ ZFSet.pair n i ∈ B) →
      ∃ i ∈ w, ZFSet.pair n i ∈ B ∧ i ∈ H) →
    ∀ ξ ∈ P, ∃ d ∈ P, ∃ i ∈ H, ZFSet.pair d i ∈ D ∧
      ∃ t ∈ P, ZFSet.pair t ξ ∈ le ∧ ZFSet.pair t d ∈ le

private theorem pure_tests : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
    Tests T (ρ 1) (ρ 7) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 0) := by
  unfold Tests
  open CanjarIteration in pure_terms

/-- The tests can be indexed by the natural numbers. -/
private theorem HasTests.exists_code (h : HasTests J V Q e r) {D : ZFSet.{u}} (hD : D ∈ V)
    (ht : SetTable J Q e D) : ∃ B ∈ V, B ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧ ∀ T ⊆ V,
      Tests T ZFSet.omega J Q.P Q.le D e r B := by
  obtain ⟨I, hI, ⟨g, hg, hgi⟩, U, hU, h⟩ := h D hD ht
  let B := ZFSet.pairSep (fun n i ↦ ∀ a ∈ I, ZFSet.pair a n ∈ g → ZFSet.pair a i ∈ U)
    ZFSet.omega ZFSet.omega
  refine ⟨B, pairSep_mem (by zfdef) omega_mem omega_mem, fun z hz ↦ ?_,
    fun T hT H hH hHω hHc hit ξ hξ ↦ ?_⟩
  · obtain ⟨n, hn, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩
  suffices h' : ∀ a ∈ I, MeetsSet J e (natSection U a) → ∃ i ∈ natSection U a, i ∈ H by
    obtain ⟨a, ha, hc⟩ := h H (hT hH) hHc h' ξ hξ
    obtain ⟨haP, i, hi, hai⟩ := ZFSet.mem_sep.mp ha
    exact ⟨a, haP, i, hi, hai, hc⟩
  intro a ha hm
  obtain ⟨n, hn, -⟩ := hgi.1.2 a ha
  have hnω := (ZFSet.pair_mem_prod.mp (hgi.1.1 hn)).2
  have hB {i : ZFSet.{u}} (hi : i ∈ ZFSet.omega) : ZFSet.pair n i ∈ B ↔ ZFSet.pair a i ∈ U := by
    refine pair_mem_pairSep.trans ⟨fun h ↦ h.2.2 a ha hn, fun h ↦ ⟨hnω, hi, ?_⟩⟩
    exact fun a' ha' hn' ↦ hgi.2 a ha a' ha' n hnω hn hn' ▸ h
  obtain ⟨i, hi, hiB, hiH⟩ := hit n hnω fun m hm' ↦ by
    obtain ⟨i, hi, hie⟩ := hm.2 m hm'
    obtain ⟨hi, hai⟩ := mem_natSection.mp hi
    exact ⟨i, hi, hie, (hB hi).mpr hai⟩
  exact ⟨i, mem_natSection.mpr ⟨hi, (hB hi).mp hiB⟩, hiH⟩

/-- **Preservation from countably many tests.** A poset with the countable chain condition and with
countably many tests for each table preserves the closed sets. -/
theorem HasTests.retains (hccc : HasCCC V Q) (h : HasTests J V Q e r) (hHc : ClosedUnder r H) :
    Retains J V Q e r H := by
  intro θ N T hθ hreg h1 _ hN hP hle hJ he hrN _ hH hit hT hTP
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
  refine ⟨T, Q.le_refl _ hTP, hgen, fun D hD ht ξ hξ ↦ ?_⟩
  -- By elementarity there is a sequence of tests in the submodel.
  obtain ⟨B, hB, hBs, hBt⟩ := h.exists_code (hHV (hN.2.2.1 hD)) ht
  obtain ⟨φ, hφ⟩ := pure_tests.{u}
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => ZFSet.omega | 1 => Q.P | 2 => Q.le | 3 => D | 4 => e | 5 => r | _ => J
  have hρ (i) : ρ i ∈ N := by rcases i with _ | _ | _ | _ | _ | _ | i <;> assumption
  have hφ' {X : ZFSet.{u}} (hX : X ∈ heredCardLtIn V θ) :=
    hφ {z | z ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ htr _ hu hv) (envCons X ρ)
      fun i ↦ by cases i <;> [exact hX; exact hN.2.2.1 (hρ _)]
  have hBθ : B ∈ heredCardLtIn V θ := subset_mem_heredCardLtIn_of_mem hθ hreg.1 hB
    (prod_mem_heredCardLtIn hθ hreg hω (hN.2.2.1 hwN) (hN.2.2.1 hwN)) hBs
  obtain ⟨C, hC, hCt⟩ := elemSubmodel_witness hN.2.2 hρ ⟨B, hBθ, (hφ' hBθ).mpr (hBt _ fun _ ↦ hHV)⟩
  have hCt : Tests {z | z ∈ heredCardLtIn V θ} ZFSet.omega J Q.P Q.le D e r C :=
    (hφ' (hN.2.2.1 hC)).mp hCt
  have hHω : H ∩ ZFSet.omega ∈ heredCardLtIn V θ := subset_mem_heredCardLtIn_of_mem hθ hreg.1
    (inter_mem hH omega_mem) (hN.2.2.1 hwN) fun _ h ↦ (ZFSet.mem_inter.mp h).2
  suffices h' : ∀ n ∈ ZFSet.omega, (∀ m ∈ J, ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ e ∧
      ZFSet.pair n i ∈ C) → ∃ i ∈ ZFSet.omega, ZFSet.pair n i ∈ C ∧ i ∈ H ∩ ZFSet.omega by
    obtain ⟨d, hd, i, hi, hdi, hc⟩ := hCt _ hHω (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
      (fun i hi j hj hij hiH ↦ ZFSet.mem_inter.mpr
        ⟨hHc i hi j hj hij (ZFSet.mem_inter.mp hiH).1, hj⟩) h' ξ hξ.mem_left
    exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, i, (ZFSet.mem_inter.mp hi).1, hdi⟩, hc⟩
  intro n hn hm
  have hsN : natSection C n ∈ N := by
    refine elemSubmodel_sep_mem_of_pureDelta0 hθ hreg hω hN hwN (PureDelta0.pair_mem 1 0 2)
      [n, C] ?_ fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl)
    exacts [hωN hn, hC]
  obtain ⟨i, hi, hiH⟩ := hit _ hsN ⟨ZFSet.sep_subset, fun m hm' ↦ by
    obtain ⟨i, hi, hie, hni⟩ := hm m hm'
    exact ⟨i, mem_natSection.mpr ⟨hi, hni⟩, hie⟩⟩
  obtain ⟨hi, hni⟩ := mem_natSection.mp hi
  exact ⟨i, hi, hni, ZFSet.mem_inter.mpr ⟨hiH, hi⟩⟩

end TopologyByExample.Forcing.IndexedRows

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel RowHitting
open LaverHitting (choices)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {e r : ZFSet.{u}}

/-- For each table there is a countable family of tests, given as the sections of a set `U`. Every
closed set meeting all tests which meet all rows meets the set named by the table. -/
def HasTests (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) (e r : ZFSet.{u}) :
    Prop :=
  ∀ D ∈ V, SetTable Q e D → ∃ I ∈ V, IsCountableIn V I ∧ ∃ U ∈ V, ∀ H ∈ V, ClosedUnder r H →
    (∀ a ∈ I, MeetsSet e (natSection U a) → ∃ i ∈ natSection U a, i ∈ H) →
    ∀ ξ ∈ Q.P, ∃ a ∈ choices Q D H, Q.Compat ξ a

/-- When the indices are natural numbers the index set is in every relevant submodel. -/
theorem RowPreservingOn.of_retains
    (h : ∀ H, ClosedUnder r H → IndexedRows.Retains ZFSet.omega V Q e r H) :
    RowPreservingOn V Q e r := by
  intro H hH hHc θ N T hθ hreg h1 hpow hN hP hle he hr hm hit ht htP
  have hw := hreg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have hωN := elemSubmodel_omega_mem hθ hreg hw hN.2.2 ⟨_, hP⟩
  exact h H hHc hθ hreg h1 hpow hN hP hle hωN he hr hm hH hit ht htP

/-- **Preservation from countably many tests.** A poset with the countable chain condition and with
countably many tests for each table preserves the closed sets. -/
theorem HasTests.rowPreservingOn (hccc : HasCCC V Q) (h : HasTests V Q e r) :
    RowPreservingOn V Q e r :=
  .of_retains fun _ ↦ IndexedRows.HasTests.retains hccc h

end TopologyByExample.Forcing.ProperPreservation
