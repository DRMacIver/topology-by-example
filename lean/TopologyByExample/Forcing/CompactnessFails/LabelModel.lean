/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.LabelFilter
public import TopologyByExample.Forcing.CompactnessFails.LabelGround
public import TopologyByExample.Forcing.CompactnessFails.WideLabels
import TopologyByExample.Forcing.RandomTreeIteration.QSet
import TopologyByExample.Forcing.CompactnessFails.ShortHechler
import TopologyByExample.Forcing.CompactnessFails.LabelReals
import TopologyByExample.Forcing.CompactnessFails.NarrowCopy
import TopologyByExample.Forcing.LongMixedTower.WideQSet
import TopologyByExample.Forcing.LongMixedTower.WideStages
import TopologyByExample.Forcing.CompactnessFails.WideRuns
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# The final model of the iteration with labels

Over a ground with an escaping sequence and a ccc poset `T` on a tree, the iteration with labels
gives a ccc extension with `𝔠 = 2^ℵ₁ = ℵ₂`, with `𝔟 = 𝔰 = ℵ₁ < cov(ℳ), non(ℳ)` and with an
uncountable `Q`-set. Posets of size at most `ℵ₁` which are admissible for the tree have filters that
meet any `ℵ₁` given dense sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel HechlerSouslin

namespace Frame.IsLabelled

variable {M : CTM.{u}} {book : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names book}
  {raw t L : ZFSet.{u}} {d : EscapeData.{u}}

/-- The stages have clustered or linked colourings, or are ccc with countable traces. -/
theorem isTempered (h : IsLabelled hb hbf raw t d L) (hdW : d.W = aleph1In M.carrier)
    (hL : L ∈ M.carrier) (hrf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names raw)
    (ht : t ∈ M.carrier) (h0t : ∅ ∈ t) : (wide M.carrier).IsTempered hb hbf d := by
  let I := wide M.carrier
  refine fun β hβ ↦ ⟨h.good hdW hβ, fun K hK ↦ ?_⟩
  let N := (M.extend _ hK).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M _ (h β hβ).1 hK
  have ho : aleph1In M.carrier ∈ N := hsub aleph1In_mem
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hS : I.eval (apply raw β) (genericSet (I.before hb hbf hβ) K) ∈ N :=
    I.eval_mem_ext hsub (apply_mem_codomain hrf hβ)
      (genericSet_mem_genericExtension _ hK.toIsFilter)
  rcases (h β hβ).2 K hK with ⟨hA, hR⟩ | ⟨-, e, he, hc⟩
  swap
  · obtain ⟨c, hcN, hc, -⟩ := hc.exists_clustered_of_mem (hsub hL) (hsub I.W_mem) he
    exact .inl ⟨c, hcN, hc⟩
  generalize I.eval (apply raw β) (genericSet (I.before hb hbf hβ) K) = S at hS hA hR
  have hm {ξ η : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) :
      ZFSet.pair ξ η ∈ S ∩ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ↔
        ZFSet.pair ξ η ∈ S :=
    ZFSet.mem_inter.trans (and_iff_left (ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩))
  have hmeet {ξ η : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) :
      Meets (aleph1In M.carrier) (S ∩ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) ξ η ↔
        Meets (aleph1In M.carrier) S ξ η :=
    exists_congr fun ρ ↦ and_congr_right fun hρ ↦ and_congr (hm hρ hξ) (hm hρ hη)
  refine .inr ⟨_, inter_mem hS (prod_mem ho ho), fun _ h ↦ (ZFSet.mem_inter.mp h).2, ?_, ?_⟩
  · refine hR.trans (ZFSet.ext fun z ↦ ?_)
    have hs (S' : ZFSet.{u}) (hz : z ∈ pad (aleph1In M.carrier) S' I.W) :
        ∃ a b, z = ZFSet.pair a b := by
      obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ⟨a, b, rfl⟩
    constructor
    · intro hz
      obtain ⟨a, b, rfl⟩ := hs _ hz
      rw [pair_mem_pad h0] at hz ⊢
      exact ⟨hz.1, hz.2.1, (hm (ret_mem h0) (ret_mem h0)).mpr hz.2.2⟩
    · intro hz
      obtain ⟨a, b, rfl⟩ := hs _ hz
      rw [pair_mem_pad h0] at hz ⊢
      exact ⟨hz.1, hz.2.1, (hm (ret_mem h0) (ret_mem h0)).mp hz.2.2⟩
  rcases hA with hA | ⟨c, hc, e, he, hce⟩
  · refine .inr ⟨fun A hA' hAW hAa ↦ ?_, fun δ hδ ↦ ?_⟩
    · have hr : RelCCC N (aleph1In N) S := by
        rw [← h1] at hA
        exact hA.relCCC (hsub ht) h0t
      rw [h1] at hr
      exact hr A hA' hAW fun x hx y hy hxy hz ↦ hAa x hx y hy hxy
        ((hmeet (hAW hx) (hAW hy)).mpr hz)
    · obtain ⟨δ', hδ', hall⟩ := hA.traces δ hδ
      refine ⟨δ', hδ', fun ζ hζ ↦ ?_⟩
      obtain ⟨ζ', hζ', hk⟩ := hall ζ hζ
      have hO := isOrdinal_aleph1In (M := M.carrier)
      refine ⟨ζ', hζ', fun κ hκ ↦ ?_⟩
      have hκ1 := hO.isTransitive _ hδ hκ
      rw [hmeet hκ1 hζ, hmeet hκ1 (hO.isTransitive _ hδ' hζ')]
      exact hk κ hκ
  · obtain ⟨h1, h2, h3⟩ := (hce.2.resolve_right fun h ↦ h.1).1
    refine .inl ⟨c, hc, e, he, h1, h2, ?_⟩
    rw [hdW] at h3 ⊢
    intro ζ hζ η hη hle n hn hηn z hz hηz
    obtain ⟨O, hO, hOz, hall⟩ := h3 ζ hζ η hη ((hm hζ hη).mp hle) n hn hηn z hz hηz
    refine ⟨O, hO, hOz, fun ξ hξ hξn z' hz' hξz' hOz' ↦ ?_⟩
    exact (hmeet hζ hξ).mpr (hall ξ hξ hξn z' hz' hξz' hOz')

end Frame.IsLabelled

namespace CompactnessFails

open _root_.TopologyByExample.Forcing.Frame

/-- **The final model.** Let `T` be a ccc poset on a tree in a ground with an escaping sequence.
There is a ccc extension with `𝔠 = 2^ℵ₁ = ℵ₂`, with `𝔟 = 𝔰 = ℵ₁ < cov(ℳ), non(ℳ)` and with an
uncountable `Q`-set, in which the admissible posets of size at most `ℵ₁` have filters which meet any
`ℵ₁` given dense sets. -/
theorem LabelGround.exists_model {K M₀ M : CTM.{u}} {d : EscapeData.{u}}
    (hd : LabelGround K M₀ M d) (T : ForcingPoset M.carrier) (hT : HasCCC M.carrier T)
    (h0T : ∅ ∈ T.P)
    (hTc : ∀ s ∈ T.P, ∀ s' ∈ T.P, (∃ r ∈ T.P, s ⊆ r ∧ s' ⊆ r) → T.Compat s s') :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      HasCCC M.carrier P ∧ HasCCC M.carrier (b3ProdPoset P T) ∧
      ContinuumEqAleph2In (M.extend P hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend P hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend P hG).carrier ∧
      BoundingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend P hG).carrier ∧
      ¬ MeagreUniformityEqAleph1In (M.extend P hG).carrier ∧
      ExistsQSetIn (M.extend P hG).carrier ∧
      ∀ Q : ForcingPoset (M.extend P hG).carrier,
        HasInjectionIn (M.extend P hG).carrier Q.P (aleph1In (M.extend P hG).carrier) →
        (∀ π ∈ (M.extend P hG).carrier, ∀ l : ZFSet.{u},
          ZFSet.IsFunc (aleph1In (M.extend P hG).carrier) Q.P π → apply π ∅ = Q.one →
          (∀ p ∈ Q.P, ∃ ξ ∈ aleph1In (M.extend P hG).carrier, apply π ξ = p) →
          (∀ ξ ∈ aleph1In (M.extend P hG).carrier, ∀ η ∈ aleph1In (M.extend P hG).carrier,
            ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) →
          Admissible (M.extend P hG).carrier T.P (aleph1In (M.extend P hG).carrier) l) →
        ∀ 𝒟 ∈ (M.extend P hG).carrier,
          HasInjectionIn (M.extend P hG).carrier 𝒟 (aleph1In (M.extend P hG).carrier) →
          (∀ D ∈ 𝒟, Q.IsDense D) → ∃ H ∈ (M.extend P hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
            (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
            (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
            ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  let I := wide M.carrier
  have hLi := ZFSet.mem_insert I.L I.L
  obtain ⟨hc, hp⟩ := hd.cardinals
  have hpow := hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem omega_mem)
    aleph2In_mem hp hc.2
  have h0 : ZFSet.prod (ZFSet.prod I.W I.W) {∅} ∈ smallNames M.carrier :=
    ZFSet.mem_sep.mpr ⟨I.empty_nice, fun z hz _ ↦
      ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩⟩
  obtain ⟨raw, hr, hrf, hhit⟩ := exists_cofinal_listing smallNames_mem h0
    (hasInjectionIn_smallNames hpow)
  have hrf' : ZFSet.IsFunc I.L I.names raw :=
    ⟨fun z hz ↦ by
      obtain ⟨a, ha, F, hF, rfl⟩ := ZFSet.mem_prod.mp (hrf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_sep.mp hF).1⟩, hrf.2⟩
  obtain ⟨J, hJ, hJi⟩ := isCountableIn_rndBinSeqs (M := M.carrier)
  have hL : Narrow.levels J ∈ M.carrier := by
    refine pairSep_mem (((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and ((PureDelta0.ball 2
      (PureDelta0.mem_dom 0 1)).and (PureDelta0.ball_dom 0 (PureDelta0.mem 0 3))))).toDefinable2
        (M := M.carrier) [rndBinSeqs, J] ?_).of_iff fun _ _ ↦ Iff.rfl) omega_mem omega_mem
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨rndBinSeqs_mem, hJ⟩
  obtain ⟨book, hb, hbf, h⟩ :=
    exists_labelled_book hpow hr hrf' hd.data hd.index hL (T := T) rfl hTc
  have hcc := h.ccc hd.index hL rfl hTc hT
  have hccc := hcc _ hLi
  obtain ⟨G, hG, -⟩ := exists_generic M (I.poset book hb hbf I.L hLi) (ForcingPoset.one_mem_P _)
  obtain ⟨hcG, hpG⟩ := continuum_of_ccc M _ hccc (hasInjectionIn_conds_wide hLi) hc hp hG
  obtain ⟨hnon, hcov⟩ := h.not_meagreUniformity_and_not_meagreCovering hd.index hJ hJi hL rfl
    (fun γ hγ ↦ hhit _ h0 γ hγ) rfl hTc hT hG
  have hωK : ZFSet.omega.{u} ∈ K.carrier := omega_mem
  have hF (O : ZFSet.{u}) : O ∈ d.F ↔ O ⊆ ZFSet.omega ∧ {x | x ∈ O}.Finite := by
    rw [hd.finite, mem_finSubsetsIn_iff hωK]
  have hFc : IsCountableIn M.carrier d.F := by
    rw [hd.finite]
    exact (b3_hasInjectionIn_finSubsetsIn hωK hωK (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega).in_larger_model hd.subset
  have hZ0 : ∅ ∈ d.Z := by
    rw [hd.labels]
    exact (mem_powersetIn hωK).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩
  have hZ1 : HasInjectionIn M.carrier d.Z (aleph1In M.carrier) := by
    rw [hd.labels, hd.aleph1]
    exact HasInjectionIn.in_larger_model hd.ch hd.subset
  obtain ⟨j, hj, hJn⟩ := hd.join
  obtain ⟨hbo, hsp⟩ := bounding_and_splitting_of_escapes hd.data hd.index
    (hd.points ▸ fun _ h ↦ h) hZ0 hF hFc hj hJn hd.escapes
    (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
    (h.isTempered hd.index hL hrf' T.P_mem h0T) hcc hLi hG
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hG
  have hXK := cantorRealsIn_mem (M := K.carrier)
  refine ⟨_, G, hG, hccc, h.prod_ccc hd.index hL rfl hTc hT _ hLi, hcG, hpG, hsp, hbo, hcov, hnon,
    ⟨cantorRealsIn K.carrier, hsub (hd.subset hXK), fun hX ↦ ?_, ?_⟩, fun Q hQ hadm 𝒟 h𝒟 h𝒟i h𝒟d ↦
      h.exists_filter hd.index hL rfl hTc hT hhit hG hQ hd.data.Z hZ1
        (fun π hπ l _ _ hπf hπ0 hπs hl ↦ ?_) h𝒟 h𝒟i h𝒟d⟩
  · have hinj := (hasInjectionIn_aleph1_of_not_isCountableIn hXK
      not_isCountableIn_cantorRealsIn).in_larger_model (hd.subset.trans hsub)
    rw [← hd.aleph1, ← h1N] at hinj
    exact not_isCountableIn_aleph1In
      (hasInjectionIn_trans aleph1In_mem (hsub (hd.subset hXK)) omega_mem hinj hX)
  · refine h.isQSetIn hd.index hL rfl hTc hT hhit hG hd.data hZ1 hd.subset hd.labels hd.finite hXK
      (fun _ h ↦ h) ?_
    rw [hd.aleph1]
    exact (hasInjectionIn_trans hXK (powersetIn_mem hωK) aleph1In_mem
      hasInjectionIn_cantorRealsIn_powerset_omega hd.ch).in_larger_model hd.subset
  · have := hadm π hπ l (h1N.symm ▸ hπf) hπ0 (h1N.symm ▸ hπs) (h1N.symm ▸ hl)
    rw [h1N] at this
    exact .inl this

end CompactnessFails

end TopologyByExample.Forcing
