/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.FarRelationIn
public import TopologyByExample.Forcing.SouslinExtension.Basic
import all TopologyByExample.Forcing.SequentialModels.FarRelationIn
import TopologyByExample.Forcing.SequentialModels.FarCore
import TopologyByExample.Forcing.SequentialModels.DenseFamilies
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.SouslinExtension.Sequences
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.TreePoset.Promise
import TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import TopologyByExample.Forcing.Examples.PFAImpliesOCA

/-!
# Free sequences of pairs in the extension by a Souslin tree

Let `S` be a Souslin tree in a transitive model `N` which has no tower of length `ω₁`. Suppose
that each relation of being far in `N` which is splitting below some infinite set has a free
sequence in every extension of `N` by a branch of `S`. Then in these extensions every splitting
relation of being far has a free sequence.

For the proof let `R` be such a relation in the extension. A node `t` decides that some pairs belong
to `R`, and the interpolating parts of the set of these pairs form a relation `R_t` in `N`. As `S`
adds no countable sets, `R` is the union of the relations `R_t` for `t` in the branch. If one of
these is splitting below some infinite set then it has a free sequence, which is one for `R`.
Otherwise for each of these nodes the infinite sets which are not split by `R_t` are dense, and
there is an infinite set in `N` which is not split by any of these `R_t`, hence not by `R`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The set `b` meets both members of some pair in `R` in unbounded sets. -/
@[expose] def IsSplitBy (w p R b : ZFSet.{u}) : Prop :=
  ∃ A ∈ p, ∃ B ∈ p, ZFSet.pair A B ∈ R ∧
    (∀ k ∈ w, ∃ n ∈ b, k ∈ n ∧ n ∈ A) ∧ ∀ k ∈ w, ∃ n ∈ b, k ∈ n ∧ n ∈ B

/-- Every relation of being far in the model `N` which splits all infinite subsets of some infinite
set has a free sequence of length `ω₁` in each extension of `N` by a branch of the Souslin tree
`S`. -/
@[expose] def FarSequencesOverTree (N : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) : Prop :=
  ∀ R ∈ N.carrier, IsFarOn ZFSet.omega (powersetIn N.carrier ZFSet.omega) R →
    ∀ b ∈ powersetIn N.carrier ZFSet.omega, IsInfiniteSubOmega b →
      (∀ c ∈ powersetIn N.carrier ZFSet.omega, c ⊆ b → IsInfiniteSubOmega c →
        IsSplitBy ZFSet.omega (powersetIn N.carrier ZFSet.omega) R c) →
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (b3SouslinTreePoset S hS hT) G),
        ∃ A ∈ (N.extend _ hG).carrier, ∃ B ∈ (N.extend _ hG).carrier,
          IsFreeSequenceOn (N.extend _ hG).carrier (aleph1In N.carrier)
            (powersetIn N.carrier ZFSet.omega) ZFSet.omega R A B

/-- A free sequence for a relation is one for each larger relation. -/
theorem IsFreeSequenceOn.mono {T : Set ZFSet.{u}} {o p w R R' A B : ZFSet.{u}}
    (h : IsFreeSequenceOn T o p w R A B) (hR : R ⊆ R') : IsFreeSequenceOn T o p w R' A B :=
  ⟨h.1, h.2.1, fun ξ hξ a ha b hb h1 h2 ↦ hR (h.2.2.1 ξ hξ a ha b hb h1 h2), h.2.2.2⟩

section Countable

open PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R z : ZFSet.{u}}

/-- Each pair in an interpolating relation belongs to a countable interpolating part. -/
private theorem exists_countable_interpolating (hR : R ∈ V)
    (hi : IsInterpolatingOn ZFSet.omega (powersetIn V ZFSet.omega) R) (hz : z ∈ R)
    (hzZ : z ∈ ZFSet.prod (powersetIn V ZFSet.omega) (powersetIn V ZFSet.omega)) :
    ∃ F ∈ V, z ∈ F ∧ IsCountableIn V F ∧ F ⊆ R ∧
      F ⊆ ZFSet.prod (powersetIn V ZFSet.omega) (powersetIn V ZFSet.omega) ∧
      IsInterpolatingOn ZFSet.omega (powersetIn V ZFSet.omega) F := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := powersetIn_mem hω
  obtain ⟨θ, K, hK, hl⟩ := TreePoset.exists_model_list (V := V)
    [R, powersetIn V ZFSet.omega, ZFSet.omega, z] (by simp [hR, hP, hω, trans hR hz])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
  obtain ⟨hRK, hPK, hωK, hzK⟩ := hl
  have hne : ∃ a, a ∈ K := ⟨_, hRK⟩
  have hKV := hK.elem.1
  have hRZ := inter_mem hR (prod_mem hP hP)
  have hm {A B : ZFSet.{u}} : ZFSet.pair A B ∈ (R ∩ ZFSet.prod (powersetIn V ZFSet.omega)
      (powersetIn V ZFSet.omega)) ∩ K ↔ (ZFSet.pair A B ∈ R ∧ A ∈ powersetIn V ZFSet.omega ∧
        B ∈ powersetIn V ZFSet.omega) ∧ ZFSet.pair A B ∈ K := by
    rw [ZFSet.mem_inter, ZFSet.mem_inter, ZFSet.pair_mem_prod]
  refine ⟨_, inter_mem hRZ hKV, ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨hz, hzZ⟩, hzK⟩,
    isCountableIn_of_subset (inter_mem hRZ hKV) hKV (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
      hK.elem.2.1, fun _ h ↦ (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp h).1).1,
    fun _ h ↦ (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp h).1).2, fun A hA B hB h ↦ ?_⟩
  obtain ⟨⟨h, -⟩, hABK⟩ := hm.mp h
  obtain ⟨hAK, hBK⟩ := elemSubmodel_pair_proj_mem hK.mem hK.regular hK.elem.2.2 hABK
  have hp {x y : ZFSet.{u}} (hx : x ∈ K) (hy : y ∈ K) : ZFSet.pair x y ∈ K :=
    elemSubmodel_pair_mem hK.mem hK.regular hK.omega hK.elem.2.2 hx hy
  obtain ⟨C, hC, h1, D, hD, hDC, h2⟩ := hi A hA B hB h
  obtain ⟨C, hCK, hC, h1, D, hD, hDC, h2⟩ := exists_mem_model hK hωK
    (R := fun C ↦ C ∈ powersetIn V ZFSet.omega ∧ ZFSet.pair A C ∈ R ∧
      ∃ D ∈ powersetIn V ZFSet.omega, (∀ n ∈ ZFSet.omega, (n ∈ D → ¬ n ∈ C) ∧ (¬ n ∈ C → n ∈ D)) ∧
        ZFSet.pair D B ∈ R)
    (by bdef hne) (trans hP hC) ((mem_powersetIn hω).mp hC).2
    ⟨hC, h1, D, hD, fun n hn ↦ ⟨(hDC n hn).mp, (hDC n hn).mpr⟩, h2⟩
  obtain ⟨D, hDK, hD, hDC, h2⟩ := exists_mem_model hK hωK
    (R := fun D ↦ D ∈ powersetIn V ZFSet.omega ∧
      (∀ n ∈ ZFSet.omega, (n ∈ D → ¬ n ∈ C) ∧ (¬ n ∈ C → n ∈ D)) ∧ ZFSet.pair D B ∈ R)
    (by bdef hne) (trans hP hD) ((mem_powersetIn hω).mp hD).2 ⟨hD, hDC, h2⟩
  exact ⟨C, hC, hm.mpr ⟨⟨h1, hA, hC⟩, hp hAK hCK⟩, D, hD, fun n hn ↦ ⟨(hDC n hn).1, (hDC n hn).2⟩,
    hm.mpr ⟨⟨h2, hD, hB⟩, hp hDK hBK⟩⟩

end Countable

variable (N : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ N.carrier)
  (hT : IsBinarySouslinTreeIn N.carrier S)

/-- The pairs decided by the conditions form a set in the model. -/
private theorem exists_decided (P : ForcingPoset N.carrier) {σ Z : ZFSet.{u}} (hσ : σ ∈ N.carrier)
    (hσn : IsName P.P σ) (hZ : Z ∈ N.carrier) : ∃ T ∈ N.carrier, ∀ t ∈ P.P, ∀ z,
      ZFSet.pair t z ∈ T ↔ z ∈ Z ∧ ∀ H, IsGeneric P H → t ∈ H → z ∈ val H σ := by
  let Q (p z : ZFSet.{u}) := z ∈ Z ∧ ForcesMem P p (check P.one z) σ
  have hQ : Definable2 N.carrier Q :=
    (((definable3_forcesMem_check N P hZ).reindex
      (fun | 0 => 1 | 1 => 0 | n => n)).spec hσ).of_iff fun _ _ ↦ Iff.rfl
  refine ⟨ZFSet.pairSep Q P.P Z, pairSep_mem hQ P.P_mem hZ, fun t ht z ↦ ?_⟩
  have hf (hz : z ∈ Z) : ForcesMem P t (check P.one z) σ ↔
      ∀ H, IsGeneric P H → t ∈ H → z ∈ val H σ := by
    rw [forcesMem_iff_forall_generic N P ht (check_mem P.one_mem (trans hZ hz)) hσ
      (isName_check P.one_mem_P z) hσn]
    exact forall₃_congr fun H hH _ ↦ by rw [val_check hH.one_mem]
  rw [ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, -, _, hz, he, -, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hz, (hf hz).mp h⟩
  · exact fun ⟨hz, h⟩ ↦ ⟨t, ht, z, hz, rfl, hz, (hf hz).mpr h⟩

include hT in
/-- **Free sequences in the extension by a Souslin tree.** If the model has no tower of length
`ω₁`, and in every extension by a branch of `S` there are free sequences for the relations of the
model which are splitting below some infinite set, then in these extensions every splitting
relation has a free sequence. -/
theorem splittingFarHasFreeSequenceIn_extend (ht : ¬ TowerNumberEqAleph1In N.carrier)
    (hF : FarSequencesOverTree N hS hT) {G : Set ZFSet.{u}}
    (hG : IsGeneric (b3SouslinTreePoset S hS hT) G) :
    SplittingFarHasFreeSequenceIn (N.extend _ hG).carrier := by
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hP := powersetIn_mem hω
  have hZ := prod_mem hP hP
  have hZ' := powersetIn_mem hZ
  have hle := @souslinTreePoset_le_iff N S hS hT
  have hPe := souslinTree_powersetIn_omega_eq N hS hT hG
  have h1e := souslinTree_aleph1In_eq N hS hT hG
  have hsub := subset_genericExtension (b3SouslinTreePoset S hS hT) hG.one_mem
  intro R hR hfar hsplit
  rw [hPe] at hfar hsplit ⊢
  rw [h1e]
  obtain ⟨σ, hσ, hσn, rfl⟩ := hR
  -- Below some node the name denotes a relation of being far.
  obtain ⟨t₀, ht₀, hfar₀⟩ := (isFarOn_def 0 1 2).toPureFormula.exists_forcing N _ hG
    (ρ := fun | 0 => check (b3SouslinTreePoset S hS hT).one ZFSet.omega
              | 1 => check (b3SouslinTreePoset S hS hT).one (powersetIn N.carrier ZFSet.omega)
              | _ => σ)
    (fun i ↦ by
      rcases i with _ | _ | i
      exacts [check_mem (ForcingPoset.one_mem _) hω, check_mem (ForcingPoset.one_mem _) hP, hσ])
    (fun i ↦ by
      rcases i with _ | _ | i
      exacts [isName_check (ForcingPoset.one_mem_P _) _, isName_check (ForcingPoset.one_mem_P _) _,
        hσn])
    (by simpa only [Function.comp_apply, val_check hG.one_mem] using hfar)
  replace hfar₀ (H) (hH : IsGeneric (b3SouslinTreePoset S hS hT) H) (h : t₀ ∈ H) :
      IsFarOn ZFSet.omega (powersetIn N.carrier ZFSet.omega) (val H σ) := by
    simpa only [Function.comp_apply, val_check hH.one_mem] using hfar₀ H hH h
  obtain ⟨T, hTN, hTm⟩ := exists_decided N (b3SouslinTreePoset S hS hT) hσ hσn hZ
  let E (t : ZFSet.{u}) := ZFSet.sep (fun z ↦ ZFSet.pair t z ∈ T)
    (ZFSet.prod (powersetIn N.carrier ZFSet.omega) (powersetIn N.carrier ZFSet.omega))
  have hE {t : ZFSet.{u}} (h : t ∈ S) : E t ∈ N.carrier := by
    have := trans hS h
    exact sep_mem_of_definable (by zfdef) hZ
  have hEm {t : ZFSet.{u}} (h : t ∈ S) (z : ZFSet.{u}) : z ∈ E t ↔
      z ∈ ZFSet.prod (powersetIn N.carrier ZFSet.omega) (powersetIn N.carrier ZFSet.omega) ∧
        ∀ H, IsGeneric (b3SouslinTreePoset S hS hT) H → t ∈ H → z ∈ val H σ := by
    rw [ZFSet.mem_sep, hTm t h]
    tauto
  have hpre {t : ZFSet.{u}} (h : t ∈ S) (htt : t₀ ⊆ t) :
      IsPreFarOn (powersetIn N.carrier ZFSet.omega) (E t) := by
    have hH (H) (hH : IsGeneric (b3SouslinTreePoset S hS hT) H) (h' : t ∈ H) :=
      hfar₀ H hH (hH.upward h' (hG.subset ht₀) (hle.mpr ⟨h, hG.subset ht₀, htt⟩))
    refine ⟨fun A hA B hB hz ↦ ?_, fun A hA B hB hz ↦ ?_, fun A hA A' hA' B hB hAA hz ↦ ?_,
      fun A hA A' hA' B hB C hC hCA hz hz' ↦ ?_⟩
    · exact (hEm h _).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hB, hA⟩, fun H h1 h2 ↦
        (hH H h1 h2).1 A hA B hB (((hEm h _).mp hz).2 H h1 h2)⟩
    · obtain ⟨H, h1, h2⟩ := exists_generic N (b3SouslinTreePoset S hS hT) h
      exact (hH H h1 h2).2.1 A hA B hB (((hEm h _).mp hz).2 H h1 h2)
    · exact (hEm h _).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hA, hB⟩, fun H h1 h2 ↦
        (hH H h1 h2).2.2.1 A hA A' hA' B hB hAA (((hEm h _).mp hz).2 H h1 h2)⟩
    · exact (hEm h _).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hC, hB⟩, fun H h1 h2 ↦
        (hH H h1 h2).2.2.2.1 A hA A' hA' B hB C hC hCA (((hEm h _).mp hz).2 H h1 h2)
          (((hEm h _).mp hz').2 H h1 h2)⟩
  -- The relation is the union of its interpolating parts decided by nodes in the branch.
  have hcov (z) (hz : z ∈ val G σ) (hzZ : z ∈ ZFSet.prod (powersetIn N.carrier ZFSet.omega)
      (powersetIn N.carrier ZFSet.omega)) :
      ∃ t ∈ G, t₀ ⊆ t ∧ z ∈ farCore N.carrier (E t) := by
    obtain ⟨F, hF, hzF, hFc, hFR, hFZ, hFi⟩ := exists_countable_interpolating
      (V := (N.extend _ hG).carrier) ⟨σ, hσ, hσn, rfl⟩ (hPe.symm ▸ hfar.2.2.2.2) hz
      (hPe.symm ▸ hzZ)
    rw [hPe] at hFZ hFi
    have hFN := (souslinTree_countable_mem N hS hT hG hZ hF hFc hFZ).1
    obtain ⟨s, hs, hsF⟩ := (PureDelta0.subset 0 1).toPureFormula.exists_forcing N _ hG
      (ρ := fun | 0 => check (b3SouslinTreePoset S hS hT).one F | _ => σ)
      (fun i ↦ by
        rcases i with _ | i
        exacts [check_mem (ForcingPoset.one_mem _) hFN, hσ])
      (fun i ↦ by
        rcases i with _ | i
        exacts [isName_check (ForcingPoset.one_mem_P _) _, hσn])
      (by simpa only [Function.comp_apply, val_check hG.one_mem] using hFR)
    obtain ⟨t, htG, hts, htt⟩ := hG.directed hs ht₀
    have htS := hG.subset htG
    refine ⟨t, htG, (hle.mp htt).2.2, subset_farCore hFN hFZ (fun x hx ↦ (hEm htS x).mpr
      ⟨hFZ hx, fun H hH h ↦ ?_⟩) hFi hzF⟩
    have := hsF H hH (hH.upward h (hG.subset hs) hts)
    simp only [Function.comp_apply, val_check hH.one_mem] at this
    exact this hx
  have hcore {t : ZFSet.{u}} (h : t ∈ G) : farCore N.carrier (E t) ⊆ val G σ := fun z hz ↦
    ((hEm (hG.subset h) z).mp (farCore_subset hz)).2 G hG h
  -- If one of these parts is splitting below some infinite set then we are done.
  by_cases hD : ∃ t ∈ G, t₀ ⊆ t ∧ ∃ b ∈ powersetIn N.carrier ZFSet.omega, IsInfiniteSubOmega b ∧
      ∀ c ∈ powersetIn N.carrier ZFSet.omega, c ⊆ b → IsInfiniteSubOmega c →
        IsSplitBy ZFSet.omega (powersetIn N.carrier ZFSet.omega) (farCore N.carrier (E t)) c
  · obtain ⟨t, htG, htt, b, hb, hbi, h⟩ := hD
    have htS := hG.subset htG
    obtain ⟨A, hA, B, hB, hAB⟩ := hF _ (farCore_mem (hE htS)) (isFarOn_farCore (hpre htS htt))
      b hb hbi h G hG
    exact ⟨A, hA, B, hB, hAB.mono (hcore htG)⟩
  push Not at hD
  exfalso
  -- Otherwise some infinite set is not split by any of these parts.
  let C := ZFSet.pairSep (fun t z ↦ ∃ F ∈ powersetIn N.carrier (ZFSet.prod
    (powersetIn N.carrier ZFSet.omega) (powersetIn N.carrier ZFSet.omega)), z ∈ F ∧
      (∀ x ∈ F, x ∈ ZFSet.prod (powersetIn N.carrier ZFSet.omega)
        (powersetIn N.carrier ZFSet.omega) ∧ ZFSet.pair t x ∈ T) ∧
      IsInterpolatingOn ZFSet.omega (powersetIn N.carrier ZFSet.omega) F) S
    (ZFSet.prod (powersetIn N.carrier ZFSet.omega) (powersetIn N.carrier ZFSet.omega))
  have hC : C ∈ N.carrier :=
    pairSep_mem (by zfdef [definable_isInterpolatingOn]) hS hZ
  have hCm {t z : ZFSet.{u}} (h : t ∈ S) : ZFSet.pair t z ∈ C ↔ z ∈ farCore N.carrier (E t) := by
    rw [ZFSet.mem_pairSep, farCore, ZFSet.mem_sep]
    simp only [E, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, -, _, hz, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hz, h⟩
    · exact fun ⟨hz, h'⟩ ↦ ⟨t, h, z, hz, rfl, h'⟩
  let W := ZFSet.pairSep (fun t a ↦ (∀ k ∈ ZFSet.omega.{u}, ∃ n ∈ a, k ∈ n) ∧
    ¬ ∃ A ∈ powersetIn N.carrier ZFSet.omega, ∃ B ∈ powersetIn N.carrier ZFSet.omega,
      ZFSet.pair t (ZFSet.pair A B) ∈ C ∧ (∀ k ∈ ZFSet.omega.{u}, ∃ n ∈ a, k ∈ n ∧ n ∈ A) ∧
        ∀ k ∈ ZFSet.omega.{u}, ∃ n ∈ a, k ∈ n ∧ n ∈ B) S (powersetIn N.carrier ZFSet.omega)
  have hW : W ∈ N.carrier := pairSep_mem (by zfdef) hS hP
  have hWm {t a : ZFSet.{u}} (h : t ∈ S) (ha : a ∈ powersetIn N.carrier ZFSet.omega) :
      ZFSet.pair t a ∈ W ↔ (∀ k ∈ ZFSet.omega.{u}, ∃ n ∈ a, k ∈ n) ∧
        ¬ IsSplitBy ZFSet.omega (powersetIn N.carrier ZFSet.omega) (farCore N.carrier (E t)) a := by
    rw [ZFSet.mem_pairSep, IsSplitBy]
    simp only [← hCm h]
    constructor
    · rintro ⟨_, -, _, -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h' ↦ ⟨t, h, a, ha, rfl, h'⟩
  let I := ZFSet.sep (fun t ↦ ∀ X ∈ powersetIn N.carrier ZFSet.omega,
    (∀ k ∈ ZFSet.omega.{u}, ∃ n ∈ X, k ∈ n) → ∃ a ∈ powersetIn N.carrier ZFSet.omega,
      (∀ k ∈ ZFSet.omega.{u}, ∃ n ∈ a, k ∈ n) ∧ a ⊆ X ∧ ZFSet.pair t a ∈ W) S
  have hI : I ∈ N.carrier := sep_mem_of_definable (by zfdef) hS
  have hinf {a : ZFSet.{u}} (ha : a ∈ powersetIn N.carrier ZFSet.omega)
      (h : ∀ k ∈ ZFSet.omega.{u}, ∃ n ∈ a, k ∈ n) : IsInfiniteSubOmega a :=
    ⟨((mem_powersetIn hω).mp ha).2, h⟩
  obtain ⟨a, ha, hai, haI⟩ := exists_almostSubset_of_dense ht hI (hasInjectionIn_trans hI hS
    aleph1In_mem (hasInjectionIn_of_subset hI ZFSet.sep_subset)
      (souslinTree_empty_and_inj hS hT).2) hW fun t h X hX hXi ↦ by
      obtain ⟨a, ha, hai, haX⟩ := (ZFSet.mem_sep.mp h).2 X hX hXi.2
      exact ⟨a, ha, hinf ha hai, haX⟩
  obtain ⟨A, hA, B, hB, hAB, haA, haB⟩ := hsplit a ha hai.2
  obtain ⟨t, htG, htt, hAB⟩ := hcov _ hAB (ZFSet.pair_mem_prod.mpr ⟨hA, hB⟩)
  have htS := hG.subset htG
  have htI : t ∈ I := ZFSet.mem_sep.mpr ⟨htS, fun X hX hXi ↦ by
    obtain ⟨c, hc, hcX, hci, hcs⟩ := hD t htG htt X hX (hinf hX hXi)
    exact ⟨c, hc, hci.2, hcX, (hWm htS hc).mpr ⟨hci.2, hcs⟩⟩⟩
  obtain ⟨c, hc, htc, m, hm, hmc⟩ := haI t htI
  refine ((hWm htS hc).mp htc).2 ⟨A, hA, B, hB, hAB, fun k hk ↦ ?_, fun k hk ↦ ?_⟩
  all_goals
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  · obtain ⟨n, hn, hmn, hnA⟩ := haA _ (zfNat_mem_omega (max m k))
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hai.1 hn)
    have := zfNat_mem_iff.mp hmn
    exact ⟨_, hmc _ hn (zfNat_mem_iff.mpr (by omega)), zfNat_mem_iff.mpr (by omega), hnA⟩
  · obtain ⟨n, hn, hmn, hnA⟩ := haB _ (zfNat_mem_omega (max m k))
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hai.1 hn)
    have := zfNat_mem_iff.mp hmn
    exact ⟨_, hmc _ hn (zfNat_mem_iff.mpr (by omega)), zfNat_mem_iff.mpr (by omega), hnA⟩

end TopologyByExample.Forcing
