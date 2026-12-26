/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Trees
public import TopologyByExample.Forcing.LongMixedTower.WideStages
import TopologyByExample.Forcing.HechlerQSet.Separate
import TopologyByExample.Forcing.HechlerQSet.Slim
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer024
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinPreserve
import TopologyByExample.Forcing.CompactnessFails.ShortHechler
import TopologyByExample.Forcing.LongMixedTower.WideQSet
import TopologyByExample.Forcing.LongMixedTower.WideSplitting
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.QSetIteration.Model
import all TopologyByExample.Forcing.TreeIteration.SouslinPreserve

/-!
# The mixed iteration over a model with a large continuum

Let `𝔠 = 2^ℵ₁ = ℵ₂` in a model with an eventually splitting sequence, and let `T` be a ccc poset,
either a Souslin tree or the poset with one element. A ccc extension keeps `𝔠 = 2^ℵ₁ = ℵ₂` and has
`𝔰 = ℵ₁ < 𝔟, cov(ℳ)` and an uncountable `Q`-set. It satisfies Martin's axiom at `ℵ₁` for the posets
with countable traces and a ccc product with `T`. If `T` has one element then there are no Souslin
trees in the extension.

The last proof is adapted from `TopologyByExample.Forcing.HechlerQSet.Slim`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LongMixedTower

open TransitiveModel Hechler HechlerSouslin CoherentTree CompactnessFails
open _root_.TopologyByExample.Forcing.Frame

/-- The final model of the mixed iteration for a poset on `t`. -/
private theorem exists_long_mixed (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
    (hp : PowerAleph1EqContinuumIn M.carrier) {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hs : EventuallySplits M.carrier A (aleph1In M.carrier)) (T : ForcingPoset M.carrier)
    (hT : HasCCC M.carrier T)
    (hTc : ∀ s ∈ T.P, ∀ s' ∈ T.P, (∃ r ∈ T.P, s ⊆ r ∧ s' ⊆ r) → T.Compat s s') :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      HasCCC M.carrier P ∧ HasCCC M.carrier (b3ProdPoset P T) ∧
      ContinuumEqAleph2In (M.extend P hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend P hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend P hG).carrier ∧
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
  have hpow := hasInjectionIn_trans (powersetIn_mem aleph1In_mem) (powersetIn_mem omega_mem)
    aleph2In_mem hp hc.2
  have h0 : ZFSet.prod (ZFSet.prod I.W I.W) {∅} ∈ smallNames M.carrier :=
    ZFSet.mem_sep.mpr ⟨I.empty_nice, fun z hz _ ↦
      ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩⟩
  obtain ⟨raw, hr, hrf, hhit⟩ := exists_cofinal_listing smallNames_mem h0
    (hasInjectionIn_smallNames hpow)
  obtain ⟨x, i, B, hB⟩ := Avoid.exists_codes (N := M.carrier)
  have hrf' : ZFSet.IsFunc I.L I.names raw :=
    ⟨fun z hz ↦ by
      obtain ⟨a, ha, F, hF, rfl⟩ := ZFSet.mem_prod.mp (hrf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.mem_sep.mp hF).1⟩, hrf.2⟩
  obtain ⟨book, hb, hbf, h⟩ := exists_mixed_book hpow hr hrf' hB.B_mem (T := T) rfl hTc
  have hccc := h.ccc hrf' hB.B_mem rfl hTc hT _ hLi
  obtain ⟨G, hG, -⟩ := exists_generic M (I.poset book hb hbf I.L hLi) (ForcingPoset.one_mem_P _)
  obtain ⟨hcG, hpG⟩ := continuum_of_ccc M _ hccc (hasInjectionIn_conds_wide hLi) hc hp hG
  obtain ⟨hbo, hco⟩ := Frame.not_bounding_and_not_meagreCovering rfl hccc (fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, he⟩ := hhit _ h0 α hα
    exact ⟨β, hβ, hαβ, h.isHechlerStage hβ he⟩) hG
  have hS := h.eventuallySplits hrf' hB.B_mem rfl hTc hT hA hs _ hLi G hG
  rw [← ccc_aleph1In_eq M _ hccc hG] at hS
  exact ⟨_, G, hG, hccc, h.prod_ccc hrf' hB.B_mem rfl hTc hT _ hLi, hcG, hpG,
    hS.splittingNumberEqAleph1In (subset_genericExtension _ hG.one_mem hA), hbo, hco,
    h.existsQSetIn hrf' rfl hTc hT hhit hG hB, fun Q hQ hadm 𝒟 h𝒟 h𝒟i h𝒟d ↦
      h.exists_filter hrf' hB.B_mem rfl hTc hT hhit hG hQ hadm h𝒟 h𝒟i h𝒟d⟩

/-- **The mixed iteration with a Souslin tree.** Over a model of `𝔠 = 2^ℵ₁ = ℵ₂` with an eventually
splitting sequence and a Souslin tree `S` there is a ccc extension with `𝔠 = 2^ℵ₁ = ℵ₂` and
`𝔰 = ℵ₁ < 𝔟, cov(ℳ)`, with an uncountable `Q`-set, in which `S` is still a Souslin tree and Martin's
axiom at `ℵ₁` holds for the posets with countable traces and a ccc product with `S`. -/
theorem exists_long_mixed_souslin (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
    (hp : PowerAleph1EqContinuumIn M.carrier) {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hs : EventuallySplits M.carrier A (aleph1In M.carrier)) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    (hST : IsBinarySouslinTreeIn M.carrier S) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      HasCCC M.carrier P ∧
      ContinuumEqAleph2In (M.extend P hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend P hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend P hG).carrier ∧
      ExistsQSetIn (M.extend P hG).carrier ∧
      ∃ (hSN : S ∈ (M.extend P hG).carrier)
        (hT : IsBinarySouslinTreeIn (M.extend P hG).carrier S),
        MartinAxiomTraces (M.extend P hG).carrier (b3SouslinTreePoset S hSN hT) := by
  have hle := @b3SouslinTreePoset_le_iff M.carrier _ S hS hST
  obtain ⟨P, G, hG, hP, hPT, hc', hp', hs', hb, hC, hQ, hMA⟩ := exists_long_mixed M hc hp hA hs
    (b3SouslinTreePoset S hS hST) (b3SouslinTreePoset_hasCCC S hS hST) fun s hs s' hs' ↦
      fun ⟨r, hr, h, h'⟩ ↦ ⟨r, hr, hle.mpr ⟨hr, hs, h⟩, hle.mpr ⟨hr, hs', h'⟩⟩
  exact ⟨P, G, hG, hP, hc', hp', hs', hb, hC, hQ, subset_genericExtension P hG.one_mem hS,
    b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hS hST hPT hG,
    fun Q hQc hQt hQi 𝒟 h𝒟 h𝒟i h𝒟d ↦ hMA Q hQi (fun π hπ l hπf hπ0 hπs hl ↦
      admissible_of_poset hQc hQt hπ hπf hπ0 hπs hl) 𝒟 h𝒟 h𝒟i h𝒟d⟩

section Point

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The product of a ccc poset with the poset with one element is ccc. -/
private theorem prod_pointPoset_hasCCC {Q : ForcingPoset N} (hQ : HasCCC N Q) :
    HasCCC N (b3ProdPoset Q (pointPoset N)) := by
  refine prod_hasCCC_comm (b3_prod_hasCCC_of_sigmaCentred _ _ ⟨{{∅}}, singleton_mem (singleton_mem
    (empty_mem _)), isCountableIn_singleton (singleton_mem (empty_mem _)), fun C hC ↦ ?_,
      fun p hp ↦ ⟨{∅}, ZFSet.mem_singleton.mpr rfl, hp⟩⟩ hQ)
  rw [ZFSet.mem_singleton.mp hC]
  refine ⟨subset_rfl, fun F _ hF _ ↦ ⟨∅, ZFSet.mem_singleton.mpr rfl, fun p hp ↦ ?_⟩⟩
  rw [ZFSet.mem_singleton.mp (hF hp)]
  exact ForcingPoset.le_refl _ _ (ZFSet.mem_singleton.mpr rfl)

private theorem first_mem {W o : ZFSet.{u}} (hW : W ∈ N) (ho : o ∈ N) :
    ZFSet.pairSep (fun ξ η ↦ ZFSet.pair ξ (ZFSet.pair η ∅) ∈ W) o o ∈ N := by
  have h0 := empty_mem N
  exact pairSep_mem (by zfdef) ho ho

/-- The copies of a ccc poset with countable traces are admissible for the tree with one element. -/
private theorem admissible_point {Q : ForcingPoset N} (hQ : HasCCC N Q)
    (hQt : HasCountableTraces N Q) {π l : ZFSet.{u}} (hπ : π ∈ N)
    (hπf : ZFSet.IsFunc (aleph1In N) Q.P π)
    (hπ0 : apply π ∅ = Q.one) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    Admissible N {∅} (aleph1In N) l := by
  have h := Avoid.slim_of_poset hQ hQt hπ hπf hπ0 hπs hl
  refine ⟨h.nonempty, h.refl, h.top, h.trans, fun W hW hu ↦ ?_, h.traces⟩
  have hm {ξ η : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) (hη : η ∈ aleph1In N) :
      ZFSet.pair ξ η ∈ ZFSet.pairSep (fun ξ η ↦ ZFSet.pair ξ (ZFSet.pair η ∅) ∈ W) (aleph1In N)
        (aleph1In N) ↔ ZFSet.pair ξ (ZFSet.pair η ∅) ∈ W :=
    Filling.pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hξ, hη, h⟩⟩
  have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  obtain ⟨ξ, hξ, ξ', hξ', hne, η, hη, η', hη', h1, h2, h3⟩ := h.linked _
    (first_mem hW aleph1In_mem) fun γ hγ ↦ by
      obtain ⟨ξ, hξ, hγξ, η, hη, s, hs, h⟩ := hu γ hγ
      rw [ZFSet.mem_singleton.mp hs] at h
      exact ⟨ξ, hξ, hγξ, η, hη, (hm hξ hη).mpr h⟩
  exact ⟨ξ, hξ, ξ', hξ', hne, η, hη, η', hη', ∅, h0, ∅, h0, (hm hξ hη).mp h1, (hm hξ' hη').mp h2,
    h3, ∅, h0, subset_rfl, subset_rfl⟩

/-- Martin's axiom at `ℵ₁` for the ccc posets with countable traces implies that there are no
Souslin trees. -/
private theorem not_existsBinarySouslinTreeIn_of_martin
    (hMA : MartinAxiomTraces N (pointPoset N)) : ¬ ExistsBinarySouslinTreeIn N := by
  rintro ⟨T, hT, hST⟩
  have h1 := aleph1In_mem (M := N)
  have hle {s t : ZFSet.{u}} : (b3SouslinTreePoset T hT hST).Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s :=
    b3SouslinTreePoset_le_iff hT hST
  -- the family of the sets of nodes above a level
  have hR : Definable2 N (fun α A ↦ ∀ t ∈ T, t ∈ A ↔ α ∈ dom t) :=
    ((PureDelta0.ball 2 ((PureDelta0.mem 0 2).iff (PureDelta0.mem_dom 1 0))).toDefinable2
      (M := N) [T] (by simpa using hT)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable h1 (powersetIn_mem hT) hR fun α hα ↦
    ⟨ZFSet.sep (fun t ↦ α ∈ dom t) T, (mem_powersetIn hT).mpr ⟨sep_mem_of_definable
      (((PureDelta0.mem_dom 1 0).toDefinable1 (M := N) [α] (by simpa using trans h1 hα)).of_iff
        fun _ _ ↦ Iff.rfl) hT, ZFSet.sep_subset⟩, fun t ht ↦ by simp [ZFSet.mem_sep, ht]⟩
  have hgi := isFunction_of_isFunc hgf
  have hinj : HasInjectionIn N T (aleph1In N) := (souslinTree_empty_and_inj hT hST).2
  obtain ⟨H, hH, hHT, -, -, hHd, hHm⟩ := hMA (b3SouslinTreePoset T hT hST)
    (prod_pointPoset_hasCCC (b3SouslinTreePoset_hasCCC T hT hST))
    (Avoid.hasCountableTraces_souslinTree hT hST) hinj (ran g) (ran_mem hg)
    (hasInjectionIn_ran_of_func h1 hg hgf) fun D hD t ht ↦ by
      obtain ⟨α, hα⟩ := mem_ran.mp hD
      obtain ⟨hα1, -⟩ := ZFSet.pair_mem_prod.mp (hgf.1 hα)
      have hDα := hgs α hα1
      rw [apply_eq_of_mem hgi hα] at hDα
      replace ht : t ∈ T := ht
      have hs1 := isLimitOrdinal_aleph1In.2.2 α hα1
      have ho := isOrdinal_aleph1In (M := N)
      have hd := hST.isOrdinal_dom ht
      obtain ⟨r, hr, hrd, htr⟩ := hST.2.2.2.2.1 t ht (insert α α ∪ dom t)
        (union_mem_of_isOrdinal ho hs1 hd) fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
      exact ⟨r, (hDα r hr).mpr (hrd ▸ ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))),
        hle.mpr ⟨hr, ht, htr⟩⟩
  refine souslinTree_no_filter hT hST hH hHT (fun r hr t ht ↦ ?_) fun α hα ↦ ?_
  · obtain ⟨w, hw, h, h'⟩ := hHd r hr t ht
    exact ⟨w, hw, (hle.mp h).2.2, (hle.mp h').2.2⟩
  · have hα' := pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hα)
    obtain ⟨t, ht, hD⟩ := hHm _ (mem_ran.mpr ⟨α, hα'⟩)
    exact ⟨t, ht, (hgs α hα t (hHT ht)).mp hD⟩

end Point

/-- **The mixed iteration without trees.** Over a model of `𝔠 = 2^ℵ₁ = ℵ₂` with an eventually
splitting sequence there is a ccc extension with `𝔠 = 2^ℵ₁ = ℵ₂` and `𝔰 = ℵ₁ < 𝔟, cov(ℳ)`, with an
uncountable `Q`-set and without Souslin trees. -/
theorem exists_long_mixed_noSouslin (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
    (hp : PowerAleph1EqContinuumIn M.carrier) {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hs : EventuallySplits M.carrier A (aleph1In M.carrier)) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      HasCCC M.carrier P ∧
      ContinuumEqAleph2In (M.extend P hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend P hG).carrier ∧
      ExistsQSetIn (M.extend P hG).carrier ∧
      ¬ ExistsBinarySouslinTreeIn (M.extend P hG).carrier := by
  obtain ⟨P, G, hG, hP, -, hc', -, hs', hb, hC, hQ, hMA⟩ := exists_long_mixed M hc hp hA hs
    (pointPoset M.carrier) (pointPoset_ccc M.carrier) fun s hs s' hs' _ ↦ by
      rw [ZFSet.mem_singleton.mp hs, ZFSet.mem_singleton.mp hs']
      have h := (pointPoset M.carrier).one_mem_P
      exact ⟨_, h, ForcingPoset.le_refl _ _ h, ForcingPoset.le_refl _ _ h⟩
  exact ⟨P, G, hG, hP, hc', hs', hb, hC, hQ, not_existsBinarySouslinTreeIn_of_martin
    fun Q hQc hQt hQi 𝒟 h𝒟 h𝒟i h𝒟d ↦ hMA Q hQi (fun π hπ l hπf hπ0 hπs hl ↦
      admissible_point (hasCCC_of_prod hQc) hQt hπ hπf hπ0 hπs hl) 𝒟 h𝒟 h𝒟i h𝒟d⟩

end TopologyByExample.Forcing.LongMixedTower
