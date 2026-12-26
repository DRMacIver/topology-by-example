/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Step
public import TopologyByExample.Forcing.TightnessKept.Steps
public import TopologyByExample.Forcing.QSetIteration.Bookkeeping
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Examples.CichonCohen
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.MixedIteration.Souslin
import TopologyByExample.Forcing.QSetIteration.Apply
import TopologyByExample.Forcing.RandomTreeIteration.Book
import TopologyByExample.Forcing.RandomTreeIteration.Reals
import TopologyByExample.Forcing.RandomTreeIteration.Runs
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.SouslinFree.Model
import TopologyByExample.Forcing.TightnessKept.Stems
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting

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

/-- A larger set of possible values for the spines. -/
theorem Spined.mono_values {N : Set ZFSet.{u}} {W I I' r E : ZFSet.{u}}
    (h : Spined N W I r E) (hI : I ⊆ I') : Spined N W I' r E := fun e he ↦ by
  obtain ⟨σ, hσ, hσf, h⟩ := h e he
  refine ⟨σ, hσ, ⟨fun z hz ↦ ?_, hσf.2⟩, h⟩
  obtain ⟨k, hk, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hσf.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hk, hI hi⟩

/-- A real belongs to a model which contains the set of its initial segments. -/
theorem isFunc_of_segments_mem {N K : Set ZFSet.{u}} [TransitiveModel N]
    [TransitiveModel K] {W x : ZFSet.{u}} (hW : W ∈ N) (hx : ZFSet.IsFunc W (cantorRealsIn K) x)
    (h : segments W x ∈ N) : ZFSet.IsFunc W (cantorRealsIn N) x := by
  refine ⟨fun z hz ↦ ?_, hx.2⟩
  obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hx.1 hz)
  have hxy := hz
  have hyf := (mem_cantorRealsIn.mp hy).2
  let S := ZFSet.sep (fun t ↦ ZFSet.pair ξ t ∈ segments W x) rndBinSeqs
  have hS : S ∈ N := sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := N)
    [ξ, segments W x] (by simp [trans hW hξ, h])).of_iff fun _ _ ↦ Iff.rfl) rndBinSeqs_mem
  have he : y = ZFSet.sUnion S := by
    ext z
    rw [ZFSet.mem_sUnion]
    constructor
    · intro hz
      obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hyf.1 hz)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
      have ht := restrict_mem_rndBinSeqs_of_cantor hyf (n + 1)
      exact ⟨_, ZFSet.mem_sep.mpr ⟨ht, mem_segments.mpr ⟨hξ, ht, y, hxy,
        fun _ h ↦ (mem_restrict.mp h).1⟩⟩, pair_mem_restrict.mpr ⟨hz, ZFSet.mem_insert _ _⟩⟩
    · rintro ⟨t, ht, hzt⟩
      obtain ⟨-, -, y', hy', hty⟩ := mem_segments.mp (ZFSet.mem_sep.mp ht).2
      obtain rfl := (isFunction_of_isFunc hx).2 _ _ _ hy' hxy
      exact hty hzt
  exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_cantorRealsIn.mpr ⟨he ▸ sUnion_mem hS, hyf⟩⟩

/-- A countable set which contains the finite binary sequences and the pairs of numbers. -/
@[expose] noncomputable def questions : ZFSet.{u} :=
  rndBinSeqs ∪ ZFSet.prod ZFSet.omega ZFSet.omega

theorem questions_mem {N : Set ZFSet.{u}} [TransitiveModel N] : questions.{u} ∈ N :=
  union_mem rndBinSeqs_mem (prod_mem omega_mem omega_mem)

theorem isCountableIn_questions {N : Set ZFSet.{u}} [TransitiveModel N] :
    IsCountableIn N questions.{u} :=
  isCountableIn_union rndBinSeqs_mem (prod_mem omega_mem omega_mem) isCountableIn_rndBinSeqs
    (hasInjectionIn_card_prod_self omega_mem (isCardinalIn_alephNatIn 0) fun _ h ↦ h)

/-- There is an iteration whose stages are nice or use the poset of sequences that avoid narrow
sets, such that all nice relations of the last model occur and `non(ℳ)` and `cov(ℳ)` are larger
than `ℵ₁` in the last model. The stages of the second kind are locally compatible. -/
theorem exists_nice_or_narrow (M : CTM.{u}) (hGCH : GCHIn M.carrier) {d : EscapeData.{u}}
    (hd : d.In M.carrier) (hdW : d.W = aleph1In M.carrier) {I : ZFSet.{u}} (hI : I ∈ M.carrier)
    (s : Prop) :
    ∃ B : Book M, B.Returns d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I s ∧
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
        Nice d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I s (M.extend _ hK).carrier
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
    (Fn := b3FinSubsetsIn M.carrier (aleph1In M.carrier)) (I := I) M hGCH s (by
      simp only [niceParams, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hd.W, hd.Z, hd.F, b3FinSubsetsIn_mem hW, hI, omega_mem, empty_mem _,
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
  have hW := aleph1In_mem (M := M.carrier)
  have hI := rndBinSeqs_mem (M := M.carrier)
  have hIc := isCountableIn_rndBinSeqs (M := M.carrier)
  have hBq : rndBinSeqs.{u} ⊆ questions := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have hpq : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ⊆ questions :=
    fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  obtain ⟨B, hready, htemp, hmeagre⟩ := exists_iteration M hGCH
  let P := B.poset B.index_top
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  obtain ⟨hnon, hcov⟩ := hmeagre G hG
  let N := M.extend P hG
  have h1 : aleph1In N.carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  -- Every earlier stage is a submodel in which the continuum hypothesis holds.
  have hstage {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) :
      IsGeneric (B.poset (B.index_lt hγ)) (B.res G γ) :=
    Book.res_generic B.index_top (B.index_lt hγ) (isOrdinal_aleph2In.isTransitive _ hγ) hG
  have hcatch {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {r E : ZFSet.{u}}
      (hE : ∀ e ∈ E, e ⊆ questions) (hr : r ∈ (M.extend _ (hstage hγ)).carrier)
      (hEm : E ∈ (M.extend _ (hstage hγ)).carrier)
      (hs : Spined (M.extend _ (hstage hγ)).carrier (aleph1In M.carrier) questions r E)
      (h : Catches (aleph1In M.carrier) r E (M.extend _ (hstage hγ)).carrier) :
      Catches (aleph1In M.carrier) r E N.carrier :=
    Book.catches_extend_spined questions_mem isCountableIn_questions htemp hE (B.index_lt hγ)
      (hstage hγ) hr hEm hs h _ (isOrdinal_aleph2In.isTransitive _ hγ) B.index_top G hG rfl
  have hstage1 {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) :
      aleph1In (M.extend _ (hstage hγ)).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hγ)) (hstage hγ)
  -- No Souslin tree is left.
  have hST : ¬ ExistsBinarySouslinTreeIn N.carrier := by
    rintro ⟨T, hTN, hT⟩
    obtain ⟨𝒟, h𝒟, h𝒟i, h𝒟d, hno⟩ := hT.exists_not_filter hTN
    obtain ⟨H, hH, hHT, -, -, hHd, hHm⟩ := exists_filter_dense hready hG
      (b3SouslinTreePoset T hTN hT) (b3SouslinTreePoset_hasCCC T hTN hT)
      (souslinTree_empty_and_inj hTN hT).2
      (.inr ⟨trivial, settlingPoset_souslinTree hTN hT questions_mem isCountableIn_questions⟩)
      h𝒟 h𝒟i h𝒟d
    exact hno H hH hHT hHd hHm
  have h0 : ∅ ∈ aleph2In M.carrier := omega_subset_alephNatIn 2 (zfNat_mem_omega 0)
  obtain ⟨hb, hs⟩ : BoundingNumberEqAleph1In N.carrier ∧ SplittingNumberEqAleph1In N.carrier := by
    obtain ⟨x, hx, hxf, hc⟩ := exists_catches_cones (B.chIn_stage hCH h0 (hstage h0))
    have hKN := Book.extend_mono B.index_top (B.index_lt h0)
      (isOrdinal_aleph2In.isTransitive _ h0) hG (hstage h0)
    have hruns : HasRuns N.carrier x := hasRuns_of_catches
      (N₀ := (M.extend _ (hstage h0)).carrier) fun k hk b hb ↦ by
        have h := hc.runs hk hb
        have hr := runs_mem (aleph1In_mem (M := (M.extend _ (hstage h0)).carrier)) hx
          (trans (trans omega_mem (zfNat_mem_omega 2)) hb)
        rw [hstage1 h0] at h hr
        rw [h1]
        exact hcatch h0 (fun e he ↦ (subset_of_mem_starts he).trans hpq) hr (starts_mem hk)
          (spined_runs.mono_values hpq) h
    have hxf' : ZFSet.IsFunc (aleph1In N.carrier) (cantorRealsIn N.carrier) x := by
      rw [h1, ← hstage1 h0]
      refine ⟨fun z hz ↦ ?_, hxf.2⟩
      obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hxf.1 hz)
      obtain ⟨hy, hyf⟩ := mem_cantorRealsIn.mp hy
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_cantorRealsIn.mpr ⟨hKN hy, hyf⟩⟩
    exact ⟨hruns.boundingNumberEqAleph1In (hKN hx) hxf',
      hruns.splittingNumberEqAleph1In (hKN hx) hxf'⟩
  have hQ : ¬ ExistsQSetIn N.carrier := by
    rintro ⟨X, hX, hXu, hXQ⟩
    obtain ⟨x, hx, hxi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX hXu
    have hr := segments_mem (N := N.carrier) aleph1In_mem hx
    have hxf : ZFSet.IsFunc (aleph1In M.carrier) (cantorRealsIn N.carrier) x := by
      rw [← h1]
      refine ⟨fun z hz ↦ ?_, hxi.1.2⟩
      obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hxi.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, hXQ.1 hy⟩
    rw [h1] at hr
    obtain ⟨γ, hγ, h⟩ := Book.exists_stage_forall hG [segments (aleph1In M.carrier) x] fun Y hY ↦ by
      obtain rfl := List.mem_singleton.mp hY
      exact ⟨hr, _, prod_mem hW hI, hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In
        omega_subset_aleph1In hW hI (hasInjectionIn_refl hW)
        (hasInjectionIn_trans hI omega_mem hW hIc
          (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)), segments_subset⟩
    have hrK := h (hstage hγ) _ (List.mem_singleton.mpr rfl)
    have hKN := Book.extend_mono B.index_top (B.index_lt hγ)
      (isOrdinal_aleph2In.isTransitive _ hγ) hG (hstage hγ)
    have hMK : M.carrier ⊆ (M.extend _ (hstage hγ)).carrier :=
      subset_genericExtension _ (hstage hγ).one_mem
    obtain ⟨A, hA, hAW, hAu, hc⟩ := exists_catches_rowsOff (B.chIn_stage hCH hγ (hstage hγ))
      rndBinSeqs_mem isCountableIn_rndBinSeqs hrK
    rw [hstage1 hγ] at hAW hAu hc
    have h := hcatch hγ (fun e he ↦ (subset_of_mem_rowsOff he).trans hBq) hrK
      (rowsOff_mem (hMK hW) rndBinSeqs_mem hrK hA)
      ((spined_rowsOff (isFunc_of_segments_mem (hMK hW) hxf hrK)).mono_values hBq) hc
    exact Catches.not_isQSetIn hx hxi (hKN hA) (h1.symm ▸ hAW) (h1.symm ▸ hAu) (h1.symm ▸ h) hXQ
  have hnCH : ¬ CHIn N.carrier := mt chIn_implies_meagreCoveringEqAleph1In hcov
  have h2 : HasInjectionIn N.carrier (aleph2In N.carrier) (powersetIn N.carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hnCH
  obtain ⟨h3, h4, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  exact ⟨N, hST, hQ, hb, hs, hnon, hcov, ⟨h2, h3⟩, hasInjectionIn_trans
    (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem) h4 h2⟩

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
