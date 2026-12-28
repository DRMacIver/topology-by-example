/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Bookkeeping
public import TopologyByExample.Forcing.RandomTreeIteration.SmallNumbers
public import TopologyByExample.Forcing.RandomTreeIteration.Step
public import TopologyByExample.Forcing.TightnessKept.Steps
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.MixedIteration.Souslin
import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.RandomTreeIteration.Book
import TopologyByExample.Forcing.RandomTreeIteration.Reals
import TopologyByExample.Forcing.RandomTreeIteration.Runs
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.SouslinFree.Model
import TopologyByExample.Forcing.TightnessKept.Stems
import TopologyByExample.Forcing.Universe.Partition

/-!
# Souslin's hypothesis with large covering and uniformity numbers and no uncountable `Q`-set

Start from a model of the generalised continuum hypothesis and iterate with finite supports in `ω₂`
steps. The bookkeeping uses all Souslin trees, and all other stages use the poset of sequences that
avoid narrow sets. In the last model there is no Souslin tree, and `cov(ℳ)` and `non(ℳ)` are larger
than `ℵ₁`.

A Luzin set in the ground model has long constant runs. The iteration preserves this, hence
`𝔟 = 𝔰 = ℵ₁`. An injective sequence of `ℵ₁` reals belongs to an earlier model. The continuum
hypothesis holds there, so the sequence catches its own rows outside some unbounded set, and it
still does so in the last model. Hence there is no uncountable `Q`-set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile Hechler Narrow

/-- There is an iteration whose stages are nice or use the poset of sequences that avoid narrow
sets, such that all nice relations of the last model occur and `non(ℳ)` and `cov(ℳ)` are larger
than `ℵ₁` in the last model. The stages of the second kind are locally compatible. -/
theorem exists_nice_or_narrow (M : CTM.{u}) (hGCH : GCHIn M.carrier) {d : EscapeData.{u}}
    (hd : d.In M.carrier) (hdW : d.W = aleph1In M.carrier) {I : ZFSet.{u}} (hI : I ∈ M.carrier)
    (s : Prop) :
    ∃ B : Book M, B.Returns d (finSubsetsIn M.carrier (aleph1In M.carrier)) I s ∧
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
        Nice d (finSubsetsIn M.carrier (aleph1In M.carrier)) I s (M.extend _ hK).carrier
          (B.rel hβ K) ∨
        (∃ J ∈ (M.extend _ hK).carrier, ∃ V ∈ (M.extend _ hK).carrier,
          IsCountableIn (M.extend _ hK).carrier J ∧
            LocallyCompatible (aleph1In M.carrier) (B.rel hβ K) J V) ∧
        ∃ c ∈ (M.extend _ hK).carrier,
          Clustered (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) c ∧
            ∀ A : Set ZFSet.{u}, A.Finite → ∀ n, (∀ ξ ∈ A, ZFSet.pair ξ n ∈ c) →
              ∃ ρ ∈ aleph1In M.carrier, ∀ ξ ∈ A, ZFSet.pair ρ ξ ∈ B.rel hβ K) ∧
      ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
        ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
          ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hW := aleph1In_mem (M := M.carrier)
  obtain ⟨J, hJ, hJi⟩ := isCountableIn_rndBinSeqs (M := M.carrier)
  have hL : levels J ∈ M.carrier := by
    refine pairSep_mem (((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and ((PureDelta0.ball 2
      (PureDelta0.mem_dom 0 1)).and (PureDelta0.ball_dom 0 (PureDelta0.mem 0 3))))).toDefinable2
        (M := M.carrier) [rndBinSeqs, J] ?_).of_iff fun _ _ ↦ Iff.rfl) omega_mem omega_mem
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨rndBinSeqs_mem, hJ⟩
  obtain ⟨Φ, hΦ, hspec⟩ := Narrow.exists_property.{u}
  obtain ⟨B, hB, hBr, hBl⟩ := Book.exists_nice_or (d := d)
    (Fn := finSubsetsIn M.carrier (aleph1In M.carrier)) (I := I) M hGCH s (by
      simp only [niceParams, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hd.W, hd.Z, hd.F, finSubsetsIn_mem hW, hI, omega_mem, empty_mem _,
        prod_mem hd.W hI⟩) hdW hΦ
    (p := ZFSet.pair ZFSet.omega (ZFSet.pair FS (levels J)))
    (pair_mem omega_mem (pair_mem FS_mem hL)) fun B α hα K hK ↦ by
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      obtain ⟨R, hR, hRs, h⟩ := exists_isCopy (B.chIn_stage hCH hα hK) (hMK hL)
      rw [ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)) hK] at hRs h
      exact ⟨R, hR, hRs, (hspec _ _ _ _ (hMK hL)).mpr h⟩
  have hcopy {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
      (h : ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K, Φ (M.extend _ hK).carrier
        (FSBook.env (B.rel hβ K) (aleph1In M.carrier)
          (ZFSet.pair ZFSet.omega (ZFSet.pair FS (levels J))))) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hβ)) K) :
      ∃ e ∈ (M.extend _ hK).carrier, IsCopy (M.extend _ hK).carrier ZFSet.omega FS (levels J)
        (B.rel hβ K) (aleph1In M.carrier) e :=
    (hspec (M.extend _ hK).carrier _ _ _ (subset_genericExtension _ hK.one_mem hL)).mp (h K hK)
  refine ⟨B, hBr, fun β hβ K hK ↦ ?_, fun G hG ↦ ?_⟩
  · refine (hB β hβ).imp (fun h ↦ h K hK) fun h ↦ ?_
    obtain ⟨e, he, hc⟩ := hcopy hβ h K hK
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    exact ⟨hc.exists_locallyCompatible (hMK hL) (hMK hW) (fsEvalRel_mem_ext
      (N := (M.extend _ hK).carrier) hMK (apply_mem_codomain B.func hβ)
        (genericSet_mem_genericExtension _ hK.toIsFilter)) he,
      (good_of_isCopy hL hβ (hcopy hβ h)).2 K hK⟩
  · refine not_meagreUniformity_and_not_meagreCovering hJ hJi hL (fun γ hγ ↦ ?_) hG
    obtain ⟨α, hα, hγα, h⟩ := hBl γ hγ
    exact ⟨α, hα, hγα, hcopy hα h⟩

/-- The iteration of Souslin trees and posets of sequences that avoid narrow sets. -/
private theorem exists_iteration (M : CTM.{u}) (hGCH : GCHIn M.carrier) :
    ∃ B : Book M, B.Ready (plainData M.carrier) questions True ∧ B.Tempered questions ∧
      ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
        ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
          ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  have hd : (plainData M.carrier).In M.carrier := plainData_in
  obtain ⟨B, hBr, hB, hm⟩ := exists_nice_or_narrow M hGCH hd rfl questions_mem True
  refine ⟨B, ?_, fun β hβ _ K hK ↦ ?_, hm⟩
  · exact
      { data := hd
        index := rfl
        small := hasInjectionIn_of_subset hd.Z fun x hx ↦
          (ZFSet.mem_singleton.mp hx) ▸ omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
        zero_label := ZFSet.mem_singleton.mpr rfl
        zero_finite := ZFSet.mem_singleton.mpr rfl
        questions := questions_mem
        returns := Book.Returns.values hBr }
  · rcases hB β hβ K hK with ⟨c, hc, e, -, -, h⟩ | ⟨-, c, hc, h, -⟩
    · exact .inr (h.imp (fun h ↦ ⟨c, hc, coloured_of_linked h.1⟩) (·.2))
    · exact .inl ⟨c, hc, h⟩

/-- There is a model of Souslin's hypothesis without uncountable `Q`-sets in which `𝔟 = 𝔰 = ℵ₁`,
`non(ℳ), cov(ℳ) > ℵ₁` and `2^ℵ₀ = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_noSouslin_noQSet_smallBounding :
    ∃ N : CTM.{u}, ¬ ExistsBinarySouslinTreeIn N.carrier ∧ ¬ ExistsQSetIn N.carrier ∧
      BoundingNumberEqAleph1In N.carrier ∧ SplittingNumberEqAleph1In N.carrier ∧
      ¬ MeagreUniformityEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, -, hGCH, -⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨B, hready, htemp, hmeagre⟩ := exists_iteration M hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  obtain ⟨hnon, hcov⟩ := hmeagre G hG
  obtain ⟨hb, hs, hQ⟩ := B.small_of_catches hCH hG fun γ hγ hK r hr E hEm hE hs h ↦
    Book.catches_extend_spined questions_mem isCountableIn_questions htemp hE
      (B.index_lt hγ) hK hr hEm hs h _ (isOrdinal_aleph2In.isTransitive _ hγ) B.index_top G hG rfl
  obtain ⟨hc, hp⟩ := B.cardinals_of_not_meagreCovering hGCH hG hcov
  exact ⟨_, hready.not_existsBinarySouslinTreeIn trivial isCountableIn_questions hG, hQ, hb, hs,
    hnon, hcov, hc, hp⟩

/-- `𝔰 = 𝔟 = ℵ₁` and `𝔡, cov(ℳ), non(ℳ) > ℵ₁`, with `2^ℵ₁ = 𝔠`, Souslin's hypothesis and no
uncountable `Q`-set. -/
theorem UniverseProfile.realised_noSouslin_narrow :
    (withoutTree false true false true true true false false).Realised.{u} := by
  obtain ⟨M, hST, hQ, hb, hs, hn, hcov, hc, hp⟩ := exists_ctm_noSouslin_noQSet_smallBounding.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hd : ¬ DominatingNumberEqAleph1In M.carrier := fun h ↦ hcov
    (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In h)
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  refine realised_withoutTree M ?_ hST hQ
  constructor <;> simp [withoutTree, withTree, *]

end TopologyByExample.Forcing
