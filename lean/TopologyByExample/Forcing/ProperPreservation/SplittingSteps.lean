/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Splitting
public import TopologyByExample.Forcing.ProperPreservation.Tests
public import TopologyByExample.Forcing.ProperModels.HechlerPoset
import TopologyByExample.Forcing.LaverHitting.Master
import TopologyByExample.Forcing.HechlerIteration.Step
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Laver and Hechler forcing preserve splitting families

Laver forcing and Hechler forcing preserve the sets which meet all infinite sets of a countable
elementary submodel. So countable support iterations of these posets, also in alternation with the
poset of countable trees with promises, satisfy `𝔰 = ℵ₁` over a model of CH.

The step for Laver forcing is the fusion argument written by Codex (OpenAI's AI model) under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel RowHitting PartitionForcing Hechler ProperIteration
open LaverHitting (choices)

section OneStep

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Laver forcing preserves the sets which meet all infinite sets of a countable model. -/
theorem rowPreservingFor_laver : RowPreservingFor V (laverPoset V) tailRows := by
  intro θ N H T hθ hr h1 _ hN hP hle _ _ hH hit hT hTP
  have hω := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  obtain ⟨S, hS, hg, hD⟩ := LaverHitting.Context.master ⟨hθ, hr, hω, hN, hP, hle⟩ hH
    (fun X hX hXi ↦ hit X hX (meetsSet_tailRows.mpr hXi)) hT (mem_laverP.mp hTP)
  refine ⟨S, hS, hg, fun D hDN h ↦ hD D hDN fun R hR m hm ↦ ?_⟩
  obtain ⟨i, hi, hmi, h⟩ := h R hR m hm
  exact ⟨i, hi, (mem_tailRows.mp hmi).2.2, h⟩

/-- A poset which is a copy of Hechler forcing has countably many tests for each infinite set. -/
theorem hasTests_hechler {Q : ForcingPoset V} {e : ZFSet.{u}} (he : e ∈ V)
    (h : Hechler.IsCopy V Q.le Q.P e) : HasTests V Q tailRows ∅ := by
  intro D hD ht
  have hP := Q.P_mem
  have hle := Q.le_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hF : FS.{u} ∈ V := FS_mem
  have h1 : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := trans hω (zfNat_mem_omega 2)
  let Pos := ZFSet.pairSep (fun j ξ ↦ ∃ a ∈ Q.P, ZFSet.pair a j ∈ D ∧ ZFSet.pair ξ a ∈ Q.le)
    ZFSet.omega Q.P
  let Neg := ZFSet.pairSep (fun j ξ ↦ ∀ a ∈ Q.P, ZFSet.pair a j ∈ D →
    ¬ ∃ t ∈ Q.P, ZFSet.pair t ξ ∈ Q.le ∧ ZFSet.pair t a ∈ Q.le) ZFSet.omega Q.P
  have hNeg : Neg ∈ V := pairSep_mem (by zfdef) hω hP
  have hpos {j ξ : ZFSet.{u}} : ZFSet.pair j ξ ∈ Pos ↔ j ∈ ZFSet.omega ∧ ξ ∈ Q.P ∧
      ∃ a ∈ Q.P, ZFSet.pair a j ∈ D ∧ ZFSet.pair ξ a ∈ Q.le := Filling.pair_mem_pairSep
  have hneg {j ξ : ZFSet.{u}} : ZFSet.pair j ξ ∈ Neg ↔ j ∈ ZFSet.omega ∧ ξ ∈ Q.P ∧
      ∀ a ∈ Q.P, ZFSet.pair a j ∈ D → ¬ ∃ t ∈ Q.P, ZFSet.pair t ξ ∈ Q.le ∧
        ZFSet.pair t a ∈ Q.le := Filling.pair_mem_pairSep
  have hl {ξ η : ZFSet.{u}} (h : ZFSet.pair ξ η ∈ Q.le) := ZFSet.pair_mem_prod.mp (Q.le_subset h)
  obtain ⟨A, hA, B, hB, hAB⟩ := exists_test_sets h hP he hNeg (Pos := Pos) (ξ₀ := Q.one)
    (fun j ξ η hξ hη ↦ hneg.mpr ⟨(hneg.mp hξ).1, (hl hη).1, fun a ha haj ⟨t, ht, h1, h2⟩ ↦
      (hneg.mp hξ).2.2 a ha haj ⟨t, ht, Q.le_trans h1 hη, h2⟩⟩)
    (fun j ξ η hξ hη ↦ by
      obtain ⟨hj, -, a, ha, haj, hξa⟩ := hpos.mp hξ
      exact hpos.mpr ⟨hj, (hl hη).1, a, ha, haj, Q.le_trans hη hξa⟩)
    (fun j ξ hξ hξ' ↦ by
      obtain ⟨-, hξP, a, ha, haj, hξa⟩ := hpos.mp hξ'
      exact (hneg.mp hξ).2.2 a ha haj ⟨ξ, hξP, Q.le_refl _ hξP, hξa⟩) Q.le_subset
    fun ξ hξ m hm ↦ by
      obtain ⟨j, hj, hmj, a, ha, haξ, haj⟩ := ht ξ (hl hξ).1 m hm
      exact ⟨a, haξ, j, hj, (mem_tailRows.mp hmj).2.2,
        hpos.mpr ⟨hj, ha, a, ha, haj, Q.le_refl _ ha⟩⟩
  -- The tests are the tails of the sections of the two sets.
  let I := ZFSet.prod (zfNat.{u} 2) (ZFSet.prod FS ZFSet.omega)
  have hI : I ∈ V := prod_mem h2 (prod_mem hF hω)
  let U := ZFSet.pairSep (fun q i ↦ ∃ c ∈ zfNat.{u} 2, ∃ t ∈ FS.{u}, ∃ m ∈ ZFSet.omega.{u},
    q = ZFSet.pair c (ZFSet.pair t m) ∧ m ∈ i ∧ (c = ∅ ∧ ZFSet.pair t i ∈ A ∨
      c = zfNat 1 ∧ ZFSet.pair t i ∈ B)) I ZFSet.omega
  have hU : U ∈ V := pairSep_mem (by zfdef) hI hω
  have hmU {c t m i : ZFSet.{u}} (hc : c ∈ zfNat.{u} 2) (ht : t ∈ FS.{u})
      (hm : m ∈ ZFSet.omega.{u}) (hi : i ∈ ZFSet.omega.{u}) :
      ZFSet.pair (ZFSet.pair c (ZFSet.pair t m)) i ∈ U ↔ m ∈ i ∧
        (c = ∅ ∧ ZFSet.pair t i ∈ A ∨ c = zfNat 1 ∧ ZFSet.pair t i ∈ B) := by
    refine Filling.pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr
      ⟨hc, ZFSet.pair_mem_prod.mpr ⟨ht, hm⟩⟩, hi, c, hc, t, ht, m, hm, rfl, h⟩⟩
    rintro ⟨-, -, c', -, t', -, m', -, hq, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hq
    obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
    rwa [h1, h2, h3]
  refine ⟨I, hI, isCountableIn_prod h2 (prod_mem hF hω)
    (hasInjectionIn_of_subset h2 (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)))
    (isCountableIn_prod hF hω isCountableIn_finSeqs_omega isCountableIn_omega), U, hU,
    fun H _ _ hit ξ hξ ↦ ?_⟩
  have hmeets {c C : ZFSet.{u}} (hc : c ∈ zfNat.{u} 2) (hC : ∀ t i, (c = ∅ ∧ ZFSet.pair t i ∈ A ∨
      c = zfNat 1 ∧ ZFSet.pair t i ∈ B) ↔ ZFSet.pair t i ∈ C) :
      Meets C FS (H ∩ ZFSet.omega) := by
    intro t ht ho m hm
    obtain ⟨i, hi, hiH⟩ := hit (ZFSet.pair c (ZFSet.pair t m)) (ZFSet.pair_mem_prod.mpr
      ⟨hc, ZFSet.pair_mem_prod.mpr ⟨ht, hm⟩⟩) ⟨ZFSet.sep_subset, fun n hn ↦ by
        obtain ⟨i, hi, hmi, hti⟩ := ho _ (omega_union hm hn)
        exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, (hmU hc ht hm hi).mpr ⟨mem_of_subset_of_mem hm hi
          (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hmi, (hC t i).mpr hti⟩⟩, mem_tailRows.mpr
            ⟨hn, hi, mem_of_subset_of_mem hn hi (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hmi⟩⟩⟩
    obtain ⟨hiω, hiU⟩ := ZFSet.mem_sep.mp hi
    obtain ⟨hmi, h⟩ := (hmU hc ht hm hiω).mp hiU
    exact ⟨i, hiω, hmi, ZFSet.mem_inter.mpr ⟨hiH, hiω⟩, (hC t i).mp h⟩
  have h01 : (∅ : ZFSet.{u}) ≠ zfNat 1 := empty_ne_zfNat_one
  obtain ⟨j, hj, -, hjN⟩ := hAB _
    (hmeets empty_mem_zfNat_two fun t i ↦ by simp [h01])
    (hmeets one_mem_zfNat_two fun t i ↦ by simp [h01.symm]) ξ (Q.le_one ξ hξ) ∅ ZFSet.omega_zero
  obtain ⟨hjH, hjω⟩ := ZFSet.mem_inter.mp hj
  have hno : ¬ ∀ a ∈ Q.P, ZFSet.pair a j ∈ D → ¬ ∃ t ∈ Q.P, ZFSet.pair t ξ ∈ Q.le ∧
      ZFSet.pair t a ∈ Q.le := fun h ↦ hjN (hneg.mpr ⟨hjω, hξ, h⟩)
  push Not at hno
  obtain ⟨a, ha, haj, hc⟩ := hno
  exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, j, hjH, haj⟩, hc⟩

end OneStep

section Models

variable {M : CTM.{u}}

/-- The Laver iterands preserve the sets which meet all infinite sets of a countable model. -/
theorem supplies_laver_rowPreservingFor :
    Supplies (laverIterSpec M) fun N Q ↦ RowPreservingFor N.carrier Q tailRows :=
  supplies_laver.mono fun _ _ h ↦ h ▸ rowPreservingFor_laver

/-- The Hechler iterands preserve the sets which meet all infinite sets of a countable model. -/
theorem supplies_hechler_rowPreservingFor {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) :
    Supplies (hechlerSpec M hκ ho) fun N Q ↦ RowPreservingFor N.carrier Q tailRows :=
  (hechlerBounded M _ _).supplies hκ ho fun _ hN ↦ by
    obtain ⟨e, he, hc⟩ := exists_isCopy_hechler _ _ hN
    exact ((hasTests_hechler he hc).rowPreservingOn (hasCCC_hechler _ _ hN)).rowPreservingFor

variable (hκ : aleph2In M.carrier ∈ M.carrier) (ho : ZFSet.IsOrdinal (aleph2In M.carrier))

/-- **Laver forcing.** Alternating Laver forcing with the tree poset gives `𝔰 = ℵ₁`. -/
theorem laver_treePoset_splittingNumberEqAleph1In (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (alternate (laverIterSpec M) (TreePoset.iterSpec M hκ ho))
      (ZFSet.mem_insert _ _)) G) :
    SplittingNumberEqAleph1In (M.extend _ hG).carrier :=
  splittingNumberEqAleph1In_alternate_treePoset hκ ho hCH
    (supplies_laver.mono fun _ _ h ↦ h ▸ isPicIn_laver) supplies_laver_rowPreservingFor hG

/-- **Hechler forcing.** Alternating Hechler forcing with the tree poset gives `𝔰 = ℵ₁`. -/
theorem hechler_treePoset_splittingNumberEqAleph1In (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (alternate (hechlerSpec M hκ ho) (TreePoset.iterSpec M hκ ho))
      (ZFSet.mem_insert _ _)) G) :
    SplittingNumberEqAleph1In (M.extend _ hG).carrier :=
  splittingNumberEqAleph1In_alternate_treePoset hκ ho hCH (supplies_hechler_isPicIn M hκ ho)
    (supplies_hechler_rowPreservingFor hκ ho) hG

end Models

end TopologyByExample.Forcing.ProperPreservation
