/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.StringSpec
public import TopologyByExample.Forcing.AlphaModels.LevelMeasures
public import TopologyByExample.Forcing.ProperModels.Assembly
public import TopologyByExample.Forcing.ProperModels.TreeIterand
import TopologyByExample.Forcing.AlphaModels.LevelPosets
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperIteration.CH

/-!
# The poset of strings, Souslin trees and the splitting number

A countable support iteration of length `ω₂` which alternates the poset of strings with the poset
destroying Souslin trees keeps the property of the ground model that countably many suitable sets of
finite measures are met by the hitting set of one set of natural numbers. Applied to point measures,
this shows that the infinite sets of the ground model remain a splitting family. So `𝔰 = ℵ₁` in the
last model if the ground model satisfies the continuum hypothesis.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open TransitiveModel PartitionTight Hechler RandomGuess Encodable CreatureQSet
open RowHitting LevelHitting ProperIteration

private theorem isInfiniteSubOmega_natSet {a : Set ℕ} :
    IsInfiniteSubOmega (natSet.{u} a) ↔ ∀ m : ℕ, ∃ j ∈ a, m < j := by
  constructor
  · intro h m
    obtain ⟨j, hj, hmj⟩ := h.2 _ (zfNat_mem_omega m)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (natSet_subset a hj)
    exact ⟨j, zfNat_mem_natSet.mp hj, zfNat_mem_iff.mp hmj⟩
  · refine fun h ↦ ⟨natSet_subset a, fun m hm ↦ ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨j, hj, hmj⟩ := h m
    exact ⟨_, zfNat_mem_natSet.mpr hj, zfNat_mem_iff.mpr hmj⟩

private theorem mem_of_lin {j : ℕ} {x : Set ℕ} (h : Lin zeroCode zeroCode ([j], 1) 3 x) :
    j ∈ x := by
  by_contra hj
  have h := h.2.2.2.2
  norm_num [net, zeroCode, side, hj] at h

/-- If the hitting sets of the sets of a model of the continuum hypothesis meet countably many
suitable sets of measures in an extension, then the infinite sets of the model are a splitting
family in the extension. -/
theorem splittingNumberEqAleph1In_of_catchesLevels {M V : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel V] (hMV : M ⊆ V) (h1 : aleph1In V = aleph1In M) (hCH : CHIn M)
    (h : CatchesLevels V measureRows (hitFamily M)) : SplittingNumberEqAleph1In V := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hwV : ZFSet.omega.{u} ∈ V := omega_mem
  have hpw : powersetIn M ZFSet.omega ∈ M := powersetIn_mem hw
  have h𝒱 : ArithClosed (reals V) := arithClosed_reals
  let 𝒮 := ZFSet.sep (fun a ↦ ∀ N ∈ ZFSet.omega.{u}, ∃ n ∈ a, N ∈ n) (powersetIn M ZFSet.omega)
  have h𝒮 : 𝒮 ∈ M := sep_mem_of_definable (by zfdef) hpw
  refine ⟨𝒮, hMV h𝒮, fun a ha ↦ ⟨((mem_powersetIn hw).mp (ZFSet.mem_sep.mp ha).1).2,
    (ZFSet.mem_sep.mp ha).2⟩, ?_, fun A hA hAi ↦ ?_⟩
  · obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans h𝒮 hpw aleph1In_mem
      (hasInjectionIn_of_subset h𝒮 ZFSet.sep_subset) hCH
    exact ⟨f, hMV hf, h1 ▸ hfi⟩
  obtain ⟨hAV, hAω⟩ := (mem_powersetIn hwV).mp hA
  obtain ⟨A, rfl⟩ := exists_natSet hAω
  have hAi := isInfiniteSubOmega_natSet.mp hAi
  have hAa : Ar (reals V) fun n : ℕ ↦ n ∈ A := by simpa [Ar] using (show A ∈ reals V from hAV)
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := V) Primrec₂.natPair
  -- the point masses beyond a number, on both sides
  let S : Set ℕ := {z | ∃ c m j : ℕ, z = Nat.pair (Nat.pair c m)
    (Nat.pair (Nat.pair c 2) (encode (([j], 1) : Code))) ∧ j ∈ A ∧ m < j}
  have hS : S ∈ reals V := by
    have hj : Primrec fun j : ℕ ↦ encode (([j], 1) : Code) :=
      Primrec.encode.comp (Primrec.pair (Primrec.list_cons.comp .id (.const [])) (.const 1))
    have : Ar (reals V) fun z : ℕ ↦ ∃ c m j : ℕ, z = Nat.pair (Nat.pair c m)
        (Nat.pair (Nat.pair c 2) (encode (([j], 1) : Code))) ∧ j ∈ A ∧ m < j := by
      arith h𝒱 [hAa, Primrec₂.natPair, hj]
    simpa [Ar, S] using this
  have hS' : natSet S ∈ V := hS
  let D := ZFSet.pairSep (fun n i ↦ ∃ z ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair n i) z ∈ π ∧
    z ∈ natSet S) ZFSet.omega ZFSet.omega
  have hDm {n i : ℕ} : ZFSet.pair (zfNat.{u} n) (zfNat i) ∈ D ↔ Nat.pair n i ∈ S := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨n', -, i', -, h, z, hz, hp, hzS⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      obtain ⟨z, rfl⟩ := mem_omega_iff.mp hz
      obtain rfl := (hpi _ _ _).mp hp
      exact zfNat_mem_natSet.mp hzS
    · exact fun h ↦ ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega i, rfl, _, zfNat_mem_omega _,
        (hpi _ _ _).mpr rfl, zfNat_mem_natSet.mpr h⟩
  obtain ⟨B, hB, hBD⟩ := h D (pairSep_mem (by zfdef) hwV hwV) fun n hn ↦ by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨_, zfNat_mem_omega (Nat.pair n.unpair.1 2), fun m hm ↦ ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨j, hj, hmj⟩ := hAi (max m n.unpair.2)
    refine ⟨_, zfNat_mem_omega _, mem_measureRows.mpr ⟨([j], 1), rfl, one_pos, le_rfl, ?_⟩,
      hDm.mpr ⟨n.unpair.1, n.unpair.2, j, by rw [Nat.pair_unpair], hj,
        (le_max_right _ _).trans_lt hmj⟩⟩
    simpa using ((le_max_left _ _).trans_lt hmj).le
  obtain ⟨a, ha, rfl⟩ := mem_hitFamily.mp hB
  have key (c m : ℕ) : ∃ j ∈ A, m < j ∧ j ∈ side' (Nat.pair c 2) a := by
    obtain ⟨i, hi, hiD, hiB⟩ := hBD _ (zfNat_mem_omega (Nat.pair c m))
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨c', m', j, he, hj, hmj⟩ := hDm.mp hiD
    obtain ⟨h2, rfl⟩ := Nat.pair_eq_pair.mp he
    obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp h2
    have hl := mem_hit.mp (zfNat_mem_natSet.mp hiB)
    rw [Nat.unpair_pair] at hl
    exact ⟨j, hj, hmj, mem_of_lin hl⟩
  have haM : natSet a ∈ M := ha
  refine ⟨natSet a, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hw).mpr ⟨haM, natSet_subset a⟩,
    (isInfiniteSubOmega_natSet.mpr fun m ↦ ?_).2⟩,
    ⟨fun z hz ↦ natSet_subset A (ZFSet.mem_inter.mp hz).1, fun m hm ↦ ?_⟩,
    ⟨fun z hz ↦ natSet_subset A (ZFSet.mem_sdiff.mp hz).1, fun m hm ↦ ?_⟩⟩
  · obtain ⟨j, -, hmj, hj⟩ := key 0 m
    rw [side'_zero] at hj
    exact ⟨j, hj, hmj⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨j, hjA, hmj, hj⟩ := key 0 m
    rw [side'_zero] at hj
    exact ⟨zfNat j, ZFSet.mem_inter.mpr ⟨zfNat_mem_natSet.mpr hjA, zfNat_mem_natSet.mpr hj⟩,
      zfNat_mem_iff.mpr hmj⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨j, hjA, hmj, hj⟩ := key 1 m
    rw [side'_one] at hj
    exact ⟨zfNat j, ZFSet.mem_sdiff.mpr ⟨zfNat_mem_natSet.mpr hjA, fun h ↦
      hj (zfNat_mem_natSet.mp h)⟩, zfNat_mem_iff.mpr hmj⟩

/-- The iterand destroying Souslin trees keeps all hitting sets for sequences of relations. -/
private theorem rowsPreservingAt_orderPoset {V : Set ZFSet.{u}} [TransitiveModel V]
    (w : ZFSet.{u}) {L c H : ZFSet.{u}} :
    RowsPreservingAt V (TreePoset.orderPoset V w) L c H := by
  by_cases hw : w = aleph1In V
  · rw [hw, TreePoset.orderPoset_aleph1]
    exact rowsPreservingAt_of_totallyProper totallyProper_treePoset
  · have h0 : ZFSet.pair ∅ ∅ ∈ V := pair_mem (empty_mem V) (empty_mem V)
    refine rowsPreservingAt_of_countable (hasInjectionIn_trans
      (TreePoset.orderPoset V w).P_mem (singleton_mem h0) omega_mem
        (hasInjectionIn_of_subset (TreePoset.orderPoset V w).P_mem fun x hx ↦ ?_)
          (isCountableIn_singleton h0))
    rcases TreePoset.orderPoset_le_iff.mp ((TreePoset.orderPoset V w).le_refl _ hx) with h | h
    exacts [(hw h.1).elim, ZFSet.mem_singleton.mpr h.2.1]

/-- The poset of strings as an iterand of length `ω₂`. -/
@[expose] noncomputable def stringSpec (M : CTM.{u}) : CSIterSpec M (aleph2In M.carrier) :=
  summablePoset.spec M aleph2In_mem isOrdinal_aleph2In

/-- **The splitting number remains small** if the poset of strings alternates with the poset
destroying Souslin trees. -/
theorem string_treePoset_splittingNumberEqAleph1In {M : CTM.{u}} (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (souslinFree (stringSpec M)) (ZFSet.mem_insert _ _)) G) :
    SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  have hAll : AllPic (souslinFree (stringSpec M)) :=
    allPic_souslinFree (summablePoset.supplies_isPicIn M _ _)
  refine splittingNumberEqAleph1In_of_catchesLevels (subset_genericExtension _ hG.one_mem)
    (hAll.alephNatIn_eq hCH hG 1) hCH (catchesLevels_iterate (c := hitFamily M.carrier) hAll.proper
      isLimitOrdinal_aleph2In.2.2 measureRows_mem hitFamily_mem levels_measureRows
      (fun γ hγ K hK B hB ↦ ?_) (ZFSet.mem_insert _ _) hG hitFamily_mem fun N hN hc ↦
        exists_hit hN hc)
  by_cases he : γ ∈ evens (aleph2In M.carrier)
  · obtain ⟨hccc, e, he, hcopy⟩ := mix_of_mem (evens_mem (stringSpec M).κ_mem)
      (summablePoset.supplies_isRealCopy M aleph2In_mem isOrdinal_aleph2In) hγ he hK
    have hCH' := ProperIteration.csIter_ch _ hCH hAll hγ hK
    refine (hasLevelTests_of_copy hCH' he hcopy fun H hH ↦ ?_).rowsPreservingAt hccc hB
    obtain ⟨a, ha, h⟩ := mem_hitFamily.mp hH
    exact ⟨a, subset_genericExtension _ hK.one_mem ha, h⟩
  · exact mix_of_notMem (evens_mem (stringSpec M).κ_mem) ((supplies_treePoset _ _).mono
      (Ψ := fun N Q ↦ RowsPreservingAt N.carrier Q measureRows (hitFamily M.carrier) B)
        fun _ _ h ↦ h ▸ rowsPreservingAt_orderPoset _) hγ he hK

end TopologyByExample.Forcing.SummableLaver
