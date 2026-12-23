/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
public import TopologyByExample.Forcing.CompactnessFails.Ground
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.QSetIteration.Model
import all TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.CompactnessFails.Bookkeeping
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Large tower families with an uncountable `Q`-set and `non(ℳ) = ℵ₁`

The iteration of `TopologyByExample.Forcing.exists_qset_iteration` makes the reals of a model of the
continuum hypothesis into a `Q`-set and keeps `ℵ₁` Cohen reals nonmeagre. All its iterands have
size `ℵ₁`, so that it can start from a model of `𝔱 = 𝔠 = 2^ℵ₁ = ℵ₂` which contains a model of the
continuum hypothesis with the same `ω₁`. The tower families of the first model remain. Hence there
is a separable sequentially compact compact Hausdorff space with more than `𝔠` points, together
with the profile of the iteration, with or without a Souslin tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel UniverseProfile TowerFamily

/-- The cardinal arithmetic of the last model when the first one satisfies `2^ℵ₁ = ℵ₂`. -/
theorem Book.Ready.cardinals_of_pow {M : CTM.{u}} {B : Book M} {d : EscapeData.{u}} {I : ZFSet.{u}}
    {s : Prop} {G : Set ZFSet.{u}} (hr : B.Ready d I s) (hpow : HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier))
    (hG : IsGeneric (B.poset B.index_top) G) :
    ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier := by
  obtain ⟨h0, h1⟩ := ccc_aleph2_poset_pow1To2_of_pow1To2 M _
    (fsIter_hasCCC M B.mem B.func _ B.index_top) hasInjectionIn_fsDomain_aleph2 hpow hG
  have hP := powersetIn_mem (omega_mem (M := (M.extend _ hG).carrier))
  have h2 : HasInjectionIn (M.extend _ hG).carrier (aleph2In (M.extend _ hG).carrier)
      (powersetIn (M.extend _ hG).carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hP aleph1In_mem fun h ↦
      hr.not_meagreCoveringEqAleph1In hG (chIn_implies_meagreCoveringEqAleph1In h)
  exact ⟨⟨h2, h0⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem hP h1 h2⟩

namespace CompactnessFails

/-- The last model of an iteration over a suitable model has a large tower family. -/
theorem Base.largeTowerFamilyIn {K M N : CTM.{u}} {d d' : EscapeData.{u}} (h : Base K M N d)
    {B : Book N} {I : ZFSet.{u}} {s : Prop} (hr : B.Ready d' I s) {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) : LargeTowerFamilyIn (N.extend _ hG).carrier :=
  (h.keeps.trans (keepsCardinals_of_ccc N _
    (fsIter_hasCCC N B.mem B.func _ B.index_top) hG)).largeTowerFamilyIn h.tower h.not_ch
      (hr.cardinals_of_pow h.pow hG).1.2

/-- There is a model with `𝔠 = 2^ℵ₁ = ℵ₂`, an uncountable `Q`-set, `non(ℳ) = ℵ₁ < cov(ℳ)` and a
large tower family. It has no Souslin tree if `s` is true, and it has one if `s` is false. -/
theorem exists_ctm_qSet_towerFamily (s : Prop) :
    ∃ N : CTM.{u}, ContinuumEqAleph2In N.carrier ∧ PowerAleph1EqContinuumIn N.carrier ∧
      ExistsQSetIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      MeagreUniformityEqAleph1In N.carrier ∧ (s ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) ∧
      LargeTowerFamilyIn N.carrier := by
  obtain ⟨K, M₀, M, d, h⟩ := exists_base.{u}
  have hd := h.data
  have hωK : ZFSet.omega.{u} ∈ K.carrier := omega_mem
  have hF₀ := b3FinSubsetsIn_mem hωK
  have hFc : IsCountableIn M.carrier (ZFSet.prod rndBinSeqs d.F) := by
    rw [h.finite]
    exact (isCountableIn_prod rndBinSeqs_mem hF₀ isCountableIn_rndBinSeqs
      (b3_hasInjectionIn_finSubsetsIn hωK hωK (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
        isCountableIn_omega)).in_larger_model h.subset
  have hI := prod_mem (rndBinSeqs_mem (M := M.carrier)) hd.F
  have h1 := aleph1In_mem (M := M.carrier)
  obtain ⟨B, hNice, hRet⟩ := Book.exists_nice_of_pow (d := d)
    (Fn := b3FinSubsetsIn M.carrier (aleph1In M.carrier)) (I := ZFSet.prod rndBinSeqs d.F) M h.pow s
      (by
        simp only [niceParams, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp,
          forall_eq]
        exact ⟨hd.W, hd.Z, hd.F, b3FinSubsetsIn_mem h1, hI, omega_mem, empty_mem M.carrier,
          prod_mem hd.W hI⟩)
  have hr : B.Ready d (ZFSet.prod rndBinSeqs d.F) s := by
    refine ⟨hd, h.index, ?_, ?_, ?_, hI, Book.Returns.values hRet⟩
    · rw [h.labels, h.aleph1]
      exact HasInjectionIn.in_larger_model h.ch h.subset
    · rw [h.labels]
      exact (mem_powersetIn hωK).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩
    · rw [h.finite]
      exact empty_mem_finSubsetsIn hωK
  have hTame : B.Tame d (ZFSet.prod rndBinSeqs d.F) := by
    intro β hβ hg H hH
    obtain ⟨c, hc, e, he, -, h'⟩ := hNice β hβ hg H hH
    exact h'.imp (fun h ↦ ⟨c, hc, e, he, h.1⟩) fun h' ↦ h.index ▸ h'.2
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  obtain ⟨hc, hp⟩ := hr.cardinals_of_pow h.pow hG
  have hX₀ := cantorRealsIn_mem (M := K.carrier)
  refine ⟨_, hc, hp, ⟨cantorRealsIn K.carrier, hMN (h.subset hX₀), fun hX ↦ ?_, ?_⟩,
    hr.not_meagreCoveringEqAleph1In hG, ?_,
    ⟨fun hs ↦ hr.not_existsBinarySouslinTreeIn hs hFc hG, fun hT ↦ ?_⟩,
    h.largeTowerFamilyIn hr hG⟩
  · have hinj := (hasInjectionIn_aleph1_of_not_isCountableIn hX₀
      not_isCountableIn_cantorRealsIn).in_larger_model (h.subset.trans hMN)
    rw [← h.aleph1, ← h1N] at hinj
    exact not_isCountableIn_aleph1In
      (hasInjectionIn_trans aleph1In_mem (hMN (h.subset hX₀)) omega_mem hinj hX)
  · refine hr.isQSetIn hG h.subset h.labels h.finite hX₀ (fun _ h ↦ h) ?_
    rw [h.aleph1]
    exact (hasInjectionIn_trans hX₀ (powersetIn_mem hωK) aleph1In_mem
      hasInjectionIn_cantorRealsIn_powerset_omega h.ch).in_larger_model h.subset
  · obtain ⟨j, hj, hJ⟩ := h.join
    have he := Book.escapes_extend hd h.index hj hJ hFc hTame h.escapes _ B.index_top G hG
    refine he.meagreUniformityEqAleph1In (hd.mono hMN) (h.index.trans h1N.symm) ?_ hr.zero_label
      hr.zero_finite
    rw [h.points]
    exact fun x hx ↦ have h := mem_cantorRealsIn.mp hx; mem_cantorRealsIn.mpr ⟨hMN h.1, h.2⟩
  · by_contra hs
    obtain ⟨T, hT', hST⟩ := h.tree
    refine hT ⟨T, hMN hT', fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
      (fun β hβ hg H hH ↦ ?_) B.index_top hG hT' hST⟩
    obtain ⟨c, hc, e, he, -, h'⟩ := hNice β hβ hg H hH
    obtain ⟨hL, hC⟩ := h'.resolve_right fun h ↦ hs h.1
    have hcf := hL.colour
    rw [h.index] at hcf hC
    exact isSigmaCentredIn_of_colours (M := M.carrier) _ h1 hc hcf hC

/-- `𝔰 = 𝔟 = non(ℳ) = ℵ₁ < cov(ℳ)`, with `2^ℵ₁ = 𝔠 = ℵ₂`, an uncountable `Q`-set and a large tower
family. There is no Souslin tree if `sh` is true, and there is one if `sh` is false. -/
theorem realised_qSet_towerFamily (sh : Bool) :
    ∃ N : CTM.{u}, (withQSet true false true true false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ LargeTowerFamilyIn N.carrier := by
  obtain ⟨N, hC, hp, hQ, hc, hn, hT, hF⟩ := exists_ctm_qSet_towerFamily.{u} (sh = true)
  have hs := meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn
  have h0 := continuumEqAleph2In_implies_not_chIn hC
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hc
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  exact ⟨N, holds_of_cell (by constructor <;> simp [withQSet, withTree, *]) hT
    (by simp [withQSet, hQ]) (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs) rfl rfl,
    hC, hF⟩

end CompactnessFails

end TopologyByExample.Forcing
