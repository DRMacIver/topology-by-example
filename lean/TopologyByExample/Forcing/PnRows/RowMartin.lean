/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PnRows.CentredOrder
public import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.MixedIteration.Base
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.MixedIteration.Book

/-!
# Martin's axiom for σ-centred posets in the last model

Consider a finite support iteration of length `ω₂` over a model of the generalised continuum
hypothesis in which each name for a relation is listed at arbitrarily late stages, and in which each
listed relation is used if it is a σ-centred order. Then the last model satisfies Martin's axiom for
σ-centred posets, and `2 ^ ω = 2 ^ ω₁ = ω₂` holds there.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel

variable {M : CTM.{u}}

/-- A σ-centred poset which is described by a map from `ω₁` onto it gives a relation on `ω₁` with a
colouring. -/
private theorem exists_colours {N : Set ZFSet.{u}} [TransitiveModel N] {Q : ForcingPoset N}
    (hQ : IsSigmaCentredIn N Q) {π l : ZFSet.{u}} (hπ : π ∈ N)
    (hπf : ZFSet.IsFunc (aleph1In N) Q.P π) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hlπ : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    ∃ E ∈ N, Colours (aleph1In N) l E := by
  classical
  obtain ⟨𝒞, h𝒞, ⟨e, he, hef, hei⟩, hc, hcov⟩ := hQ
  have hO := aleph1In_mem (M := N)
  have hP := Q.P_mem
  have hπi := isFunction_of_isFunc hπf
  let R (z : ZFSet.{u}) : Prop := ∃ ξ ∈ aleph1In N, ∃ n ∈ ZFSet.omega.{u}, z = ZFSet.pair ξ n ∧
    ∃ C ∈ 𝒞, ZFSet.pair C n ∈ e ∧ ∃ p ∈ Q.P, ZFSet.pair ξ p ∈ π ∧ p ∈ C
  have hω := omega_mem (M := N)
  have hR : Definable1 N R := by unfold R; zfdef
  have hE {ξ n : ZFSet.{u}} (h : ZFSet.pair ξ n ∈ ZFSet.sep R (ZFSet.prod (aleph1In N)
      (aleph1In N))) : ∃ C ∈ 𝒞, ZFSet.pair C n ∈ e ∧ apply π ξ ∈ C := by
    obtain ⟨-, ξ', -, n', -, h, C, hC, hCn, p, -, hp, hpC⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨C, hC, hCn, (apply_eq_of_mem hπi hp).symm ▸ hpC⟩
  refine ⟨_, sep_mem_of_definable hR (prod_mem hO hO), ZFSet.sep_subset, fun ξ hξ ↦ ?_,
    fun n hn F hF ↦ ?_⟩
  · have hp := apply_mem_codomain hπf hξ
    obtain ⟨C, hC, hpC⟩ := hcov _ hp
    have hn := apply_mem_codomain hef hC
    exact ⟨_, hn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, omega_subset_aleph1In hn⟩, ξ, hξ,
      _, hn, rfl, C, hC, pair_apply_mem (isFunction_of_isFunc hef)
        ((dom_eq_of_isFunc hef).symm ▸ hC), _, hp, pair_apply_mem hπi
          ((dom_eq_of_isFunc hπf).symm ▸ hξ), hpC⟩⟩
  · rcases F.eq_empty_or_nonempty with rfl | ⟨ξ₀, hξ₀⟩
    · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, by simp⟩
    obtain ⟨C, hC, hCn, -⟩ := hE (hF ξ₀ hξ₀).2
    obtain ⟨a, ha, haF⟩ := CccPrecaliber.exists_finite_mem hP (F.image (apply π)) fun p hp ↦ by
      obtain ⟨ξ, hξ, rfl⟩ := Finset.mem_image.mp hp
      exact apply_mem_codomain hπf (hF ξ hξ).1
    obtain ⟨haN, -, haf⟩ := (mem_b3FinSubsetsIn hP).mp ha
    obtain ⟨q, hq, h⟩ := (hc C hC).2 a haN (fun p hp ↦ by
      obtain ⟨ξ, hξ, rfl⟩ := Finset.mem_image.mp ((haF p).mp hp)
      obtain ⟨C', hC', hCn', h⟩ := hE (hF ξ hξ).2
      exact hei C' hC' C hC n hn hCn' hCn ▸ h) haf
    obtain ⟨ζ, hζ, rfl⟩ := hπs q hq
    exact ⟨ζ, hζ, fun ξ hξ ↦ (hlπ ζ hζ ξ (hF ξ hξ).1).mpr
      (h _ ((haF _).mpr (Finset.mem_image_of_mem _ hξ)))⟩

/-- **Martin's axiom for σ-centred posets.** If an iteration uses each listed relation which is a
σ-centred order, and if each name is listed at arbitrarily late stages, then the last model
satisfies Martin's axiom for σ-centred posets, and `2 ^ ω = 2 ^ ω₁ = ω₂`. -/
theorem martinAxiom_of_centred_book (hGCH : GCHIn M.carrier) (B : Book M)
    (hgood : ∀ α ∈ aleph2In M.carrier, B.Good α)
    (hlate : ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
      ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
        IsCentredOrder (M.extend _ hK).carrier (aleph1In M.carrier)
          (B.listed (B.index_lt hα) F K) → B.rel hα K = B.listed (B.index_lt hα) F K)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    MartinAxiomSigmaCentredIn (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
        PowerAleph1EqContinuumIn (M.extend _ hG).carrier := by
  have h1 := aleph1In_mem (M := M.carrier)
  have h2o := isOrdinal_aleph2In (M := M.carrier)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  let P := B.poset B.index_top
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  let N := (M.extend _ hG).carrier
  have hNT : TransitiveModel N := (M.extend _ hG).model
  have h1N : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M _ hccc hG
  have hsc : b3MAaleph1SigmaCentred N := fun Q hQs hQ 𝒟 h𝒟 h𝒟i h𝒟d ↦ by
    -- add the whole poset to the family
    obtain ⟨π, hπ, l, hl, E, hE, hπf, hπ0, hπs, hls, hlπ, hEs, hEd, hED⟩ :=
      FilteredBook.exists_transfer (N := N) Q hQ (𝒟 := 𝒟 ∪ {Q.P})
        (union_mem h𝒟 (singleton_mem Q.P_mem)) (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr
          rfl))) (hasInjectionIn_union_aleph1 h𝒟 (singleton_mem Q.P_mem) h𝒟i
          (hasInjectionIn_trans (singleton_mem Q.P_mem) omega_mem aleph1In_mem
            (isCountableIn_singleton Q.P_mem)
            (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))) fun D hD ↦ by
          rcases ZFSet.mem_union.mp hD with hD | hD
          · exact h𝒟d D hD
          · rw [ZFSet.mem_singleton.mp hD]
            exact fun p hp ↦ ⟨p, hp, Q.le_refl p hp⟩
    obtain ⟨C, hC, hCc⟩ := exists_colours hQs hπ hπf hπs hlπ
    rw [h1N] at hπf hπs hls hlπ hEs hEd hED hCc
    -- names for the order, the dense sets and the colouring
    obtain ⟨σ, hσ, hσn, rfl⟩ := hl
    obtain ⟨τ, hτ, hτn, rfl⟩ := hE
    obtain ⟨υ, hυ, hυn, rfl⟩ := hC
    obtain ⟨F, hF, hFσ⟩ := FilteredBook.exists_nice B.mem B.func hσ hσn
    obtain ⟨FE, hFE, hFEτ⟩ := FilteredBook.exists_nice B.mem B.func hτ hτn
    obtain ⟨FC, hFC, hFCυ⟩ := FilteredBook.exists_nice B.mem B.func hυ hυn
    obtain ⟨α₀, hα₀, hFs⟩ := fsNicePreorder_support_bound hF
    obtain ⟨αE, hαE, hFEs⟩ := fsNicePreorder_support_bound hFE
    obtain ⟨αC, hαC, hFCs⟩ := fsNicePreorder_support_bound hFC
    obtain ⟨α₁, hα₁, h01, hE1⟩ := FilteredBook.exists_max hα₀ hαE
    obtain ⟨α₂, hα₂, h12, hC2⟩ := FilteredBook.exists_max hα₁ hαC
    obtain ⟨α, hα, hα₂α, hαr⟩ := hlate F hF α₂ hα₂
    have hsub := (h2o.mem hα).isTransitive _ hα₂α
    have hK := FilteredBook.isGeneric_stage M B.mem B.func hα hG
    have hKT : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
    have hsK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hval : fsEvalRel M.carrier F (genericSet (B.poset (B.index_lt hα))
        {p | p ∈ G ∧ p ∈ fsDomain M.carrier α}) = val G σ :=
      (FilteredBook.evalRel_eq B.mem B.func hα hα₀ (fun _ h ↦ hsub (h12 (h01 h))) hFs hG hK
        rfl).trans (hFσ G hG hls)
    have hvalE : fsEvalRel M.carrier FE (genericSet (B.poset (B.index_lt hα))
        {p | p ∈ G ∧ p ∈ fsDomain M.carrier α}) = val G τ :=
      (FilteredBook.evalRel_eq B.mem B.func hα hαE (fun _ h ↦ hsub (h12 (hE1 h))) hFEs hG hK
        rfl).trans (hFEτ G hG hEs)
    have hvalC : fsEvalRel M.carrier FC (genericSet (B.poset (B.index_lt hα))
        {p | p ∈ G ∧ p ∈ fsDomain M.carrier α}) = val G υ :=
      (FilteredBook.evalRel_eq B.mem B.func hα hαC (fun _ h ↦ hsub (hC2 h)) hFCs hG hK rfl).trans
        (hFCυ G hG hCc.subset)
    have hgs := genericSet_mem_genericExtension _ hK.toIsFilter
    have hEK : val G τ ∈ (M.extend _ hK).carrier :=
      hvalE ▸ fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsK hFE hgs
    have hCK : val G υ ∈ (M.extend _ hK).carrier :=
      hvalC ▸ fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hsK hFC hgs
    -- the relation is used at the stage `α`
    have hrel : B.rel hα {p | p ∈ G ∧ p ∈ fsDomain M.carrier α} = val G σ := by
      refine (hαr _ hK ?_).trans hval
      unfold Book.listed
      rw [hval]
      refine ⟨hls, fun ξ hξ ↦ (hlπ ξ hξ ξ hξ).mpr (Q.le_refl _ (apply_mem_codomain hπf hξ)),
        fun ξ hξ ↦ (hlπ ξ hξ ∅ h0).mpr (hπ0.symm ▸ Q.le_one _ (apply_mem_codomain hπf hξ)),
        fun ξ η ζ h h' ↦ ?_, _, hCK, hCc⟩
      obtain ⟨hξ, hη⟩ := ZFSet.pair_mem_prod.mp (hls h)
      have hζ := (ZFSet.pair_mem_prod.mp (hls h')).2
      exact (hlπ ξ hξ ζ hζ).mpr
        (Q.le_trans ((hlπ ξ hξ η hη).mp h) ((hlπ η hη ζ hζ).mp h'))
    obtain ⟨H, hH, hHs, hH0, hHu, hHd, hHm⟩ :=
      b3_fsIter_stage_generic_filter M B.mem B.func hα (hgood α hα) hG
    rw [show fsEvalRel M.carrier (apply B.f α) _ = val G σ from hrel] at hHu hHd hHm
    obtain ⟨H', hH', h3, h4, h5, h6, h7⟩ := b3_fsIter_ma_sc_push_filter Q hπ hπf hπ0 hlπ hED hH hHs
      hH0 hHd fun γ hγ ↦ by
        have hγK := hsK (trans h1 hγ)
        have h1M := hsK h1
        have hEγ : ZFSet.sep (fun ξ ↦ ZFSet.pair γ ξ ∈ val G τ) (aleph1In M.carrier) ∈
            (M.extend _ hK).carrier := sep_mem_of_definable (by zfdef) h1M
        obtain ⟨η, hη, hηE⟩ := hHm _ hEγ fun ξ hξ ↦ by
          obtain ⟨η, hη, h1, h2⟩ := hEd γ hγ ξ hξ
          exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, h1⟩, hη, h2⟩
        exact ⟨η, hη, (ZFSet.mem_sep.mp hηE).2⟩
    exact ⟨H', hH', h3, h4, h5, h6, fun D hD ↦ h7 D (ZFSet.mem_union.mpr (.inl hD))⟩
  have hCH : ¬ CHIn N := fun h ↦
    b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hsc
      (chIn_implies_boundingNumberEqAleph1In h)
  have h2 : HasInjectionIn N (aleph2In N) (powersetIn N ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hCH
  obtain ⟨h3, h4, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  have hc : ContinuumEqAleph2In N := ⟨h2, h3⟩
  exact ⟨b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hsc hc, hc,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      h4 h2⟩

assert_standard_axioms martinAxiom_of_centred_book

end TopologyByExample.Forcing.PnRows
