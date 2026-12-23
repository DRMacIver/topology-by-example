/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.CompactnessFails.Ground
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.CompactnessFails.Bookkeeping
import TopologyByExample.Forcing.CompactnessFails.QSet
import TopologyByExample.Forcing.CompactnessFails.Rows
import all TopologyByExample.Forcing.ConvergenceModels.TowerFamilyModels
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Large tower families with Souslin's hypothesis and `non(ℳ) = ℵ₁ < cov(ℳ)`

Add `ℵ₁` Cohen reals to a model of `𝔱 = 𝔠 = 2^ℵ₁ = ℵ₂`, and iterate countable posets and Souslin
trees with finite supports in `ω₂` steps. The Cohen reals remain nonmeagre, `cov(ℳ)` is larger than
`ℵ₁`, and no Souslin tree is left. The iteration chooses one of two incompatible conditions at
unboundedly many stages. Hence each sequence of `ℵ₁` reals catches its own rows outside some
unbounded set, and there is no uncountable `Q`-set. The tower families of the first model remain, so
that there is a separable sequentially compact compact Hausdorff space with more than `𝔠` points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactnessFails

open TransitiveModel UniverseProfile TowerFamily

/-- A relation which settles all questions in a set settles those in each subset. -/
private theorem settles_of_subset {N : Set ZFSet.{u}} {W I J R : ZFSet.{u}} (h : Settles N W I R)
    (hJ : J ⊆ I) : Settles N W J R := by
  intro E hE hEs hm ζ hζ
  have hEJ {ξ i : ZFSet.{u}} (h : ZFSet.pair ξ i ∈ E) : i ∈ J := (ZFSet.pair_mem_prod.mp (hEs h)).2
  obtain ⟨ζ', hζ', hle, h⟩ := h E hE (fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hEs hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hJ hb⟩)
    (fun ζ hζ η hη hle i _ hi ↦ hm ζ hζ η hη hle i (hEJ hi) hi) ζ hζ
  exact ⟨ζ', hζ', hle, fun i hi ↦ h i (hJ hi)⟩

/-- There is a model of Souslin's hypothesis with `𝔠 = 2^ℵ₁ = ℵ₂`, no uncountable `Q`-set,
`non(ℳ) = ℵ₁ < cov(ℳ)` and a large tower family. -/
theorem exists_ctm_noSouslin_noQSet_towerFamily :
    ∃ N : CTM.{u}, ¬ ExistsBinarySouslinTreeIn N.carrier ∧ ¬ ExistsQSetIn N.carrier ∧
      MeagreUniformityEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      LargeTowerFamilyIn N.carrier := by
  obtain ⟨K, M₀, M, d₀, hb⟩ := exists_base.{u}
  have h0 := empty_mem M.carrier
  have h0s : ({∅} : ZFSet.{u}) ∈ M.carrier := singleton_mem h0
  have h00 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have hωK : ZFSet.omega.{u} ∈ K.carrier := omega_mem
  -- The same sequence with trivial parameters.
  obtain ⟨d, hd, hdW, hdL, hdT, hesc⟩ : ∃ d : EscapeData.{u}, d.In M.carrier ∧
      d.W = aleph1In M.carrier ∧ d.L = cantorRealsIn M.carrier ∧ Trivial d ∧
      d.Escapes M.carrier := by
    refine ⟨{ d₀ with Z := {∅}, F := {∅} }, ⟨hb.data.W, hb.data.l, hb.data.L, h0s, h0s,
      hb.data.func⟩, hb.index, hb.points, ⟨rfl, rfl⟩, hb.escapes.restrict ?_ ?_ h0s⟩
    · intro x hx
      rw [ZFSet.mem_singleton.mp hx, hb.labels]
      exact (mem_powersetIn hωK).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩
    · intro x hx
      rw [ZFSet.mem_singleton.mp hx, hb.finite]
      exact empty_mem_finSubsetsIn hωK
  have h0Z : ∅ ∈ d.Z := hdT.labels ▸ h00
  have h0F : ∅ ∈ d.F := hdT.finite ▸ h00
  have hW := aleph1In_mem (M := M.carrier)
  have hS := rndBinSeqs_mem (M := M.carrier)
  have hω1 := omega_subset_aleph1In (M := M.carrier)
  have hFc : IsCountableIn M.carrier d.F := hdT.finite ▸ isCountableIn_singleton h0
  have hSF := prod_mem hS hd.F
  have hSFc : IsCountableIn M.carrier (ZFSet.prod rndBinSeqs d.F) :=
    isCountableIn_prod hS hd.F isCountableIn_rndBinSeqs hFc
  -- The questions which the Souslin trees settle.
  obtain ⟨I, hI, hIc, hSFI, hSI⟩ : ∃ I ∈ M.carrier, IsCountableIn M.carrier I ∧
      ZFSet.prod rndBinSeqs d.F ⊆ I ∧ rndBinSeqs ⊆ I :=
    ⟨_, union_mem hSF hS, isCountableIn_union hSF hS hSFc isCountableIn_rndBinSeqs,
      fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩
  have hj : IsJoin d (ZFSet.prod (ZFSet.prod d.Z d.Z) {∅}) := by
    refine ⟨⟨fun z hz ↦ ?_, fun x hx ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hx, h00⟩, fun y hy ↦
      ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩, fun y z w _ O hO U hU _ _ ↦
        ⟨∅, h0F, fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ _ _ _ _ ↦ ?_⟩⟩
    · rw [hdT.labels] at hz ⊢
      exact hz
    · rw [hdT.finite, ZFSet.mem_singleton] at hO hU
      subst hO hU
      exact ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  -- The bookkeeping uses countable posets, Souslin trees and the relation `bitRel`.
  obtain ⟨B, hNice, hRet⟩ := Book.exists_nice_of_pow (d := d)
    (Fn := b3FinSubsetsIn M.carrier (aleph1In M.carrier)) (I := I) M hb.pow True (by
      simp only [niceParams, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hd.W, hd.Z, hd.F, b3FinSubsetsIn_mem hW, hI, omega_mem, h0, prod_mem hd.W hI⟩)
  have hr : B.Ready d I True :=
    { data := hd
      index := hdW
      small := hasInjectionIn_of_subset hd.Z (hdT.labels ▸ fun x hx ↦
        ZFSet.mem_singleton.mp hx ▸ hω1 (zfNat_mem_omega 0))
      zero_label := h0Z
      zero_finite := h0F
      questions := hI
      returns := Book.Returns.values hRet }
  have hTame : B.Tame d (ZFSet.prod rndBinSeqs d.F) := by
    intro β hβ hg H hH
    obtain ⟨c, hc, e, he, -, h⟩ := hNice β hβ hg H hH
    exact h.imp (fun h ↦ ⟨c, hc, e, he, h.1⟩) fun h ↦ settles_of_subset (hdW ▸ h.2) hSFI
  have hMild : B.Mild rndBinSeqs := by
    intro β hβ hg H hH
    obtain ⟨c, hc, e, he, -, h⟩ := hNice β hβ hg H hH
    exact h.imp (fun h ↦ ⟨c, hc, hdW ▸ hdT.coloured h.1⟩) fun h ↦
      settles_of_subset (hdW ▸ h.2) hSI
  obtain ⟨F₀, hF₀, hF₀R⟩ := exists_constant_name (M := M.carrier) (R := bitRel (aleph1In M.carrier))
    (pairSep_mem ((((PureDelta0.eq 1 2).or (PureDelta0.eq 1 3)).imp
      (PureDelta0.eq 0 1)).toDefinable2 (M := M.carrier) [zfNat 1, zfNat 2] (by
        simp [trans omega_mem (zfNat_mem_omega 1), trans omega_mem (zfNat_mem_omega 2)]) |>.of_iff
          fun _ _ ↦ Iff.rfl) hW hW)
    fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  have hF₀K {α : ZFSet.{u}} (hα : B.Index α) {K : Set ZFSet.{u}} (hK : IsGeneric (B.poset hα) K) :
      fsEvalRel M.carrier F₀ (genericSet (B.poset hα) K) = bitRel (aleph1In M.carrier) :=
    hF₀R _ ((mem_genericSet hK.subset).mpr hK.one_mem)
  have hF₀N {α : ZFSet.{u}} (hα : B.Index α) (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset hα) K) :
      Nice d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I True (M.extend _ hK).carrier
        (fsEvalRel M.carrier F₀ (genericSet (B.poset hα) K)) := by
    rw [hF₀K hα hK, ← hdW]
    exact hdT.nice_bitRel (N := (M.extend _ hK).carrier)
      (hd.mono (subset_genericExtension _ hK.one_mem)) (hdW ▸ hω1)
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  obtain ⟨hc, hp⟩ := hr.cardinals_of_pow hb.pow hG
  refine ⟨_, hr.not_existsBinarySouslinTreeIn trivial hIc hG, ?_, ?_,
    hr.not_meagreCoveringEqAleph1In hG, hc, hp, hb.largeTowerFamilyIn hr hG⟩
  · -- There is no uncountable `Q`-set.
    rintro ⟨X, hX, hXu, hXQ⟩
    obtain ⟨x, hx, hxi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hX hXu
    have hs := segments_mem (N := (M.extend _ hG).carrier) aleph1In_mem hx
    rw [h1N] at hs
    obtain ⟨γ, hγ, h⟩ := Book.exists_stage_forall hG [segments (aleph1In M.carrier) x] fun Y hY ↦ by
      obtain rfl := List.mem_singleton.mp hY
      exact ⟨hs, _, prod_mem hW hS, hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In
        omega_subset_aleph1In hW hS (hasInjectionIn_refl hW)
        (hasInjectionIn_trans hS omega_mem hW isCountableIn_rndBinSeqs
          (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)), segments_subset⟩
    have h2 := aleph2In_mem (M := M.carrier)
    -- The late stages which use the relation `bitRel`.
    let S : ZFSet.{u} := ZFSet.sep (fun α ↦ γ ∈ α ∧ ZFSet.pair α F₀ ∈ B.f) (aleph2In M.carrier)
    have hSm {α : ZFSet.{u}} (hα : α ∈ S) : α ∈ aleph2In M.carrier ∧ γ ∈ α ∧ apply B.f α = F₀ :=
      have h := ZFSet.mem_sep.mp hα
      ⟨h.1, h.2.1, apply_eq_of_mem (isFunction_of_isFunc B.func) h.2.2⟩
    have hSM : S ∈ M.carrier := sep_mem_of_definable
      ((((PureDelta0.mem 1 0).and (PureDelta0.pair_mem 0 2 3)).toDefinable1 (M := M.carrier)
        [γ, F₀, B.f] (by simp [trans h2 hγ, trans fsNicePreorders_mem hF₀, B.mem])).of_iff
          fun _ _ ↦ Iff.rfl) h2
    obtain ⟨δ, e, hl⟩ := exists_lateSequence hSM ZFSet.sep_subset fun β hβ ↦ by
      obtain ⟨β', hβ', hββ', hγβ'⟩ := Book.exists_max hβ hγ
      obtain ⟨α, hα, hβα, hαF⟩ := hRet F₀ hF₀ β' hβ' fun α hα _ K hK ↦
        hF₀N (B.index_lt hα) K hK
      have hαo := isOrdinal_aleph2In.mem hα
      have hin {ζ : ZFSet.{u}} (hζ : ζ ∈ aleph2In M.carrier) (hs : ζ ⊆ β') : ζ ∈ α := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hζ) hαo with h | rfl | h
        · exact h
        · exact (ZFSet.mem_irrefl _ (hs hβα)).elim
        · exact (ZFSet.mem_asymm hβα (hs h)).elim
      refine ⟨α, ZFSet.mem_sep.mpr ⟨hα, hin hγ hγβ', ?_⟩, hin hβ hββ'⟩
      exact hαF ▸ pair_apply_mem (isFunction_of_isFunc B.func) (dom_eq_of_isFunc B.func ▸ hα)
    have hδ := hl.stage
    have hδs := isOrdinal_aleph2In.isTransitive _ hδ
    have hδo := isOrdinal_aleph2In.mem hδ
    have hγδ : γ ∈ δ := by
      obtain ⟨α, hα, hαS, -⟩ := hl.exists_value (hω1 (zfNat_mem_omega 0))
      exact hδo.isTransitive _ hα (hSm hαS).2.1
    have hGδ := Book.res_generic B.index_top (B.index_lt hδ) hδs hG
    have hK := Book.res_generic (B.index_lt hδ) (B.index_lt hγ) (hδo.isTransitive _ hγδ) hGδ
    have hrK : segments (aleph1In M.carrier) x ∈ (M.extend _ hK).carrier := by
      have he := Book.res_res (G := G) (B.index_lt hδ) (B.index_lt hγ) (hδo.isTransitive _ hγδ)
      have h' := h (Book.res_generic B.index_top (B.index_lt hγ)
        (isOrdinal_aleph2In.isTransitive _ hγ) hG) _ (List.mem_singleton.mpr rfl)
      change _ ∈ genericExtension _ _ _ at h' ⊢
      rwa [he]
    obtain ⟨A, hA, hAW, hAu, hcat⟩ := exists_catches_rowsOff_of_late hl hGδ (fun α hα ↦ by
        obtain ⟨hα2, -, hαF⟩ := hSm hα
        rw [Book.Good, hαF]
        exact Book.good_of_nice hdW (B.index_lt hα2) hF₀ (hF₀N (B.index_lt hα2)))
      (fun α hα hα2 K hK ↦ by
        rw [Book.rel, (hSm hα).2.2]
        exact hF₀K _ hK) hγδ hK hS isCountableIn_rndBinSeqs hrK
    have hrδ := Book.extend_mono (B.index_lt hδ) (B.index_lt hγ) (hδo.isTransitive _ hγδ) hGδ hK hrK
    have hcat := Book.catches_extend hS isCountableIn_rndBinSeqs hMild
      (fun _ ↦ subset_of_mem_rowsOff) (B.index_lt hδ) hGδ hrδ hcat _ hδs B.index_top G hG rfl
    have hKN := Book.extend_mono B.index_top (B.index_lt hδ) hδs hG hGδ
    exact Catches.not_isQSetIn hx hxi (hKN hA) (h1N.symm ▸ hAW) (h1N.symm ▸ hAu)
      (h1N.symm ▸ hcat) hXQ
  · -- The Cohen reals of the ground model are not meagre.
    have he := Book.escapes_extend hd hdW (prod_mem (prod_mem hd.Z hd.Z) h0s) hj hSFc hTame hesc _
      B.index_top G hG
    refine he.meagreUniformityEqAleph1In (hd.mono hMN) (hdW.trans h1N.symm) ?_ h0Z h0F
    rw [hdL]
    exact fun x hx ↦ have h := mem_cantorRealsIn.mp hx; mem_cantorRealsIn.mpr ⟨hMN h.1, h.2⟩

/-- `𝔰 = 𝔟 = non(ℳ) = ℵ₁ < 𝔡, cov(ℳ)`, with `2^ℵ₁ = 𝔠 = ℵ₂`, Souslin's hypothesis, no uncountable
`Q`-set and a large tower family. -/
theorem realised_noSouslin_cohen_towerFamily :
    ∃ N : CTM.{u}, (withoutTree false true false true true false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨N, hST, hQ, hn, hcov, hc, hp, hF⟩ := exists_ctm_noSouslin_noQSet_towerFamily.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hs := meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  exact ⟨N, holds_withoutTree (by constructor <;> simp [withoutTree, withTree, *]) hST hQ, hc, hF⟩

end TopologyByExample.Forcing.CompactnessFails
