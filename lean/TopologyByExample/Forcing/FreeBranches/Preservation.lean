/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.LocalTests
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Submodels.BoundedSeparation

/-!
# Row preservation from countably many local tests

A master condition sees a condition from the submodel with local tests for each
table from the submodel. By elementarity one may also take the sequence of tests in
the submodel. All of its sections belong to the submodel, so hitting the relevant
sets there makes the choices predense below the master condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel RowHitting ProperPreservation

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {e r : ZFSet.{u}}

private def Tested (T : Set ZFSet.{u}) (w p l D e r C : ZFSet.{u}) : Prop :=
  (∀ d ∈ C, d ∈ p ∧ ∃ B ∈ T, TestsBelow T w p l D e r d B) ∧
    ∀ d ∈ p, ∀ B ∈ T, TestsBelow T w p l D e r d B → d ∈ C

private theorem pure_tested : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
    Tested T (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 0) := by
  unfold Tested TestsBelow Passes Answer
  pure_formula

private theorem pure_below : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦
    TestsBelow T (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 0) := by
  unfold TestsBelow Passes Answer
  pure_formula

private theorem exists_tested {θ D : ZFSet.{u}} (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ)
    (hω : ZFSet.omega ∈ θ) (hP : Q.P ∈ heredCardLtIn V θ)
    (hωθ : ZFSet.omega ∈ heredCardLtIn V θ) (hD : D ∈ V) (he : e ∈ V) (hr' : r ∈ V) :
    ∃ X ∈ heredCardLtIn V θ,
      Tested {z | z ∈ heredCardLtIn V θ} ZFSet.omega Q.P Q.le D e r X := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  let R := powersetIn V ZFSet.omega
  let S := powersetIn V (ZFSet.prod ZFSet.omega ZFSet.omega)
  let X := ZFSet.sep (fun d ↦ ∃ B ∈ S, ∀ x ∈ Q.P, ZFSet.pair x d ∈ Q.le →
    ∀ H ∈ R, Passes ZFSet.omega e r B H → Answer Q.P Q.le D H x) Q.P
  have hX : X ∈ V := by
    have hR : R ∈ V := powersetIn_mem hw
    have hS : S ∈ V := powersetIn_mem (prod_mem hw hw)
    have := Q.le_mem
    have := Q.P_mem
    exact sep_mem_of_definable (by unfold Passes Answer; zfdef) Q.P_mem
  have hHV {x} (hx : x ∈ heredCardLtIn V θ) :=
    ((mem_heredCardLtIn hθ hr.1).mp hx).1
  refine ⟨X, subset_mem_heredCardLtIn_of_mem hθ hr.1 hX hP ZFSet.sep_subset,
    fun d hd ↦ ?_, fun d hd B hB ht ↦ ?_⟩
  · obtain ⟨hd, B, hB, ht⟩ := ZFSet.mem_sep.mp hd
    obtain ⟨hB, hs⟩ := (mem_powersetIn (prod_mem hw hw)).mp hB
    exact ⟨hd, B, subset_mem_heredCardLtIn_of_mem hθ hr.1 hB
      (prod_mem_heredCardLtIn hθ hr hω hωθ hωθ) hs, fun _ hz ↦ ZFSet.mem_prod.mp (hs hz),
      fun x hx hxd H hH hp ↦ ht x hx hxd H ((mem_powersetIn hw).mpr ⟨hHV hH, hp.1⟩) hp⟩
  · refine ZFSet.mem_sep.mpr ⟨hd, B, (mem_powersetIn (prod_mem hw hw)).mpr
      ⟨hHV hB, fun z hz ↦ ZFSet.mem_prod.mpr (ht.1 z hz)⟩, fun x hx hxd H hH hp ↦ ?_⟩
    obtain ⟨hH, hs⟩ := (mem_powersetIn hw).mp hH
    exact ht.2 x hx hxd H (subset_mem_heredCardLtIn_of_mem hθ hr.1 hH hωθ hs) hp

/-- Properness and countably many tests locally suffice for row preservation. -/
theorem LocalTests.rowPreservingOn (h : LocalTests V Q.P Q.le e r) (hQ : IsProperIn V Q)
    (he' : e ∈ V) (hr' : r ∈ V) : RowPreservingOn V Q e r := by
  intro H hH hHc θ N T hθ hreg h1 hpow hN hP hle he hr _ hit hT hTP
  have hω := hreg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  have hwN := elemSubmodel_omega_mem hθ hreg hω hN.2.2 ⟨_, hP⟩
  have hωN := elemSubmodel_omega_subset hθ hreg hω hN.2.2 ⟨_, hP⟩
  have htr := heredCardLtIn_isTransitive hθ hreg.1
  have hwθ := hN.2.2.1 hwN
  have hHV {x} (hx : x ∈ heredCardLtIn V θ) :=
    ((mem_heredCardLtIn hθ hreg.1).mp hx).1
  obtain ⟨S, -, hST, hgen⟩ := hQ θ hθ hreg h1 hpow N hN hP hle T hTP hT
  refine ⟨S, hST, hgen, fun D hD ht ξ hξ ↦ ?_⟩
  have hDV := hHV (hN.2.2.1 hD)
  obtain ⟨X, hX, htX⟩ := exists_tested (Q := Q) hθ hreg hω (hN.2.2.1 hP) hwθ hDV he' hr'
  obtain ⟨φ, hφ⟩ := pure_tested.{u}
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => ZFSet.omega | 1 => Q.P | 2 => Q.le | 3 => D | 4 => e | _ => r
  have hρ (i) : ρ i ∈ N := by rcases i with _ | _ | _ | _ | _ | i <;> assumption
  have hφ' {C : ZFSet.{u}} (hC : C ∈ heredCardLtIn V θ) :=
    hφ {z | z ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ htr _ hu hv) (envCons C ρ)
      fun i ↦ by cases i <;> [exact hC; exact hN.2.2.1 (hρ _)]
  obtain ⟨C, hC, hCt⟩ := elemSubmodel_witness hN.2.2 hρ ⟨X, hX, (hφ' hX).mpr htX⟩
  have hCt : Tested {z | z ∈ heredCardLtIn V θ} ZFSet.omega Q.P Q.le D e r C :=
    (hφ' (hN.2.2.1 hC)).mp hCt
  obtain ⟨d, hdC, t, ht', htξ, htd⟩ := hgen.2 C hC (fun d hd ↦ (hCt.1 d hd).1) (fun p hp ↦ by
    obtain ⟨d, hd, hdp, B, hB, hBs, hg⟩ := h D hDV ht p hp
    have hBθ := subset_mem_heredCardLtIn_of_mem hθ hreg.1 hB
      (prod_mem_heredCardLtIn hθ hreg hω hwθ hwθ) (fun z hz ↦ ZFSet.mem_prod.mpr (hBs z hz))
    exact ⟨d, hCt.2 d hd B hBθ ⟨hBs, fun x hx hxd H hH ↦ hg x hx hxd H (hHV hH)⟩, hdp⟩) ξ hξ
  obtain ⟨hdC, hdN⟩ := ZFSet.mem_inter.mp hdC
  obtain ⟨ψ, hψ⟩ := pure_below.{u}
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => ZFSet.omega | 1 => Q.P | 2 => Q.le | 3 => D | 4 => e | 5 => r | _ => d
  have hσ (i) : σ i ∈ N := by rcases i with _ | _ | _ | _ | _ | _ | i <;> assumption
  have hψ' {B : ZFSet.{u}} (hB : B ∈ heredCardLtIn V θ) :=
    hψ {z | z ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ htr _ hu hv) (envCons B σ)
      fun i ↦ by cases i <;> [exact hB; exact hN.2.2.1 (hσ _)]
  obtain ⟨-, B₀, hB₀, hB₀'⟩ := hCt.1 d hdC
  obtain ⟨B, hB, hBt⟩ := elemSubmodel_witness hN.2.2 hσ ⟨B₀, hB₀, (hψ' hB₀).mpr hB₀'⟩
  have hBt : TestsBelow {z | z ∈ heredCardLtIn V θ} ZFSet.omega Q.P Q.le D e r d B :=
    (hψ' (hN.2.2.1 hB)).mp hBt
  have hHω := subset_mem_heredCardLtIn_of_mem hθ hreg.1 (inter_mem hH omega_mem) hwθ
    fun _ h ↦ (ZFSet.mem_inter.mp h).2
  have hp : Passes ZFSet.omega e r B (H ∩ ZFSet.omega) := by
    refine ⟨fun _ h ↦ (ZFSet.mem_inter.mp h).2, fun i hi j hj hij hiH ↦ ZFSet.mem_inter.mpr
      ⟨hHc i hi j hj hij (ZFSet.mem_inter.mp hiH).1, hj⟩, fun n hn hm ↦ ?_⟩
    have hsN : natSection B n ∈ N := by
      refine elemSubmodel_sep_mem_of_pureDelta0 hθ hreg hω hN hwN (PureDelta0.pair_mem 1 0 2)
        [n, B] ?_ fun _ _ ↦ Iff.rfl
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl)
      exacts [hωN hn, hB]
    obtain ⟨i, hi, hiH⟩ := hit _ hsN ⟨ZFSet.sep_subset, fun m hm' ↦ by
      obtain ⟨i, hi, hie, hni⟩ := hm m hm'
      exact ⟨i, mem_natSection.mpr ⟨hi, hni⟩, hie⟩⟩
    obtain ⟨hi, hni⟩ := mem_natSection.mp hi
    exact ⟨i, hi, hni, ZFSet.mem_inter.mpr ⟨hiH, hi⟩⟩
  obtain ⟨a, ha, i, hi, hai, b, hb, hbt, hba⟩ := hBt.2 t ht' htd _ hHω hp
  exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, i, (ZFSet.mem_inter.mp hi).1, hai⟩, b, hb,
    ForcingPoset.Le.trans hbt htξ, hba⟩

end TopologyByExample.Forcing.FreeBranches
