/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Iteration
public import TopologyByExample.Forcing.Iteration.FiniteSupport
public import TopologyByExample.Forcing.HechlerIteration.Ground
public import TopologyByExample.Forcing.HechlerSouslin.Admissible
public import TopologyByExample.Forcing.HechlerSouslin.Trees
public import TopologyByExample.Forcing.Orthogonal.Defs
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.CompactnessFails.ShortHechler
import TopologyByExample.Forcing.HechlerQSet.Slim
import TopologyByExample.Forcing.Iteration.Listing
import TopologyByExample.Forcing.LongMixedTower.WideQSet
import TopologyByExample.Forcing.QSetIteration.Model

/-!
# The mixed iteration over a model with a large continuum

Let `𝔠 = 2^ℵ₁ = ℵ₂` in a model with an eventually splitting sequence, and let `T` be a ccc poset,
either a Souslin tree or the poset with one element. A ccc extension keeps `𝔠 = 2^ℵ₁ = ℵ₂` and has
`𝔰 = ℵ₁ < 𝔟, cov(ℳ)` and an uncountable `Q`-set. It weakly separates orthogonal families and
satisfies Martin's axiom at `ℵ₁` for the posets with countable traces and a ccc product with `T`.
If `T` has one element then there are no Souslin trees in the extension.

The last proof is adapted from `TopologyByExample.Forcing.HechlerQSet.Slim`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LongMixedTower

open TransitiveModel Hechler HechlerSouslin CoherentTree CompactnessFails
open _root_.TopologyByExample.Forcing.FSFrame

/-- The final model of the mixed iteration for a poset on `t`. -/
private theorem exists_long_mixed (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
    (hp : PowerAleph1EqContinuumIn M.carrier) {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hs : EventuallySplits M.carrier A (aleph1In M.carrier)) (T : ForcingPoset M.carrier)
    (hT : HasCCC M.carrier T)
    (hTc : ∀ s ∈ T.P, ∀ s' ∈ T.P, (∃ r ∈ T.P, s ⊆ r ∧ s' ⊆ r) → T.Compat s s') :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      HasCCC M.carrier P ∧ HasCCC M.carrier (prodPoset P T) ∧
      ContinuumEqAleph2In (M.extend P hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend P hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend P hG).carrier ∧
      ExistsQSetIn (M.extend P hG).carrier ∧
      WeakSeparationIn (M.extend P hG).carrier ∧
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
  obtain ⟨hbo, hco⟩ := FSFrame.not_bounding_and_not_meagreCovering rfl hccc (fun α hα ↦ by
    obtain ⟨β, hβ, hαβ, he⟩ := hhit _ h0 α hα
    exact ⟨β, hβ, hαβ, h.isHechlerStage hβ he⟩) hG
  have hS := h.eventuallySplits hrf' hB.B_mem rfl hTc hT hA hs _ hLi G hG
  rw [← ccc_aleph1In_eq M _ hccc hG] at hS
  exact ⟨_, G, hG, hccc, h.prod_ccc hrf' hB.B_mem rfl hTc hT _ hLi, hcG, hpG,
    hS.splittingNumberEqAleph1In (subset_genericExtension _ hG.one_mem hA), hbo, hco,
    h.existsQSetIn hrf' rfl hTc hT hhit hG hB, h.weakSeparationIn hrf' hB.B_mem rfl hTc hT hhit hG,
    fun Q hQ hadm 𝒟 h𝒟 h𝒟i h𝒟d ↦
      h.exists_filter hrf' hB.B_mem rfl hTc hT hhit hG hQ hadm h𝒟 h𝒟i h𝒟d⟩

/-- **The mixed iteration with a Souslin tree.** Over a model of `𝔠 = 2^ℵ₁ = ℵ₂` with an eventually
splitting sequence and a Souslin tree `S` there is a ccc extension with `𝔠 = 2^ℵ₁ = ℵ₂` and
`𝔰 = ℵ₁ < 𝔟, cov(ℳ)`, with an uncountable `Q`-set, in which `S` is still a Souslin tree and Martin's
axiom at `ℵ₁` holds for the posets with countable traces and a ccc product with `S`. The extension
weakly separates orthogonal families. -/
theorem exists_long_mixed_souslin_separation (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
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
      WeakSeparationIn (M.extend P hG).carrier ∧
      ∃ (hSN : S ∈ (M.extend P hG).carrier)
        (hT : IsBinarySouslinTreeIn (M.extend P hG).carrier S),
        MartinAxiomTraces (M.extend P hG).carrier (souslinTreePoset S hSN hT) := by
  have hle := @souslinTreePoset_le_iff M.carrier _ S hS hST
  obtain ⟨P, G, hG, hP, hPT, hc', hp', hs', hb, hC, hQ, hWO, hMA⟩ :=
    exists_long_mixed M hc hp hA hs
    (souslinTreePoset S hS hST) (souslinTreePoset_hasCCC S hS hST) fun s hs s' hs' ↦
      fun ⟨r, hr, h, h'⟩ ↦ ⟨r, hr, hle.mpr ⟨hr, hs, h⟩, hle.mpr ⟨hr, hs', h'⟩⟩
  exact ⟨P, G, hG, hP, hc', hp', hs', hb, hC, hQ, hWO, subset_genericExtension P hG.one_mem hS,
    prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hS hST hPT hG,
    fun Q hQc hQt hQi 𝒟 h𝒟 h𝒟i h𝒟d ↦ hMA Q hQi (fun π hπ l hπf hπ0 hπs hl ↦
      admissible_of_poset hQc hQt hπ hπf hπ0 hπs hl) 𝒟 h𝒟 h𝒟i h𝒟d⟩

/-- The mixed extension preserving a given Souslin tree, with Martin's axiom for posets with
countable traces and a ccc product with that tree. -/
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
        MartinAxiomTraces (M.extend P hG).carrier (souslinTreePoset S hSN hT) := by
  obtain ⟨P, G, hG, hP, hc', hp', hs', hb, hC, hQ, -, hT⟩ :=
    exists_long_mixed_souslin_separation M hc hp hA hs hS hST
  exact ⟨P, G, hG, hP, hc', hp', hs', hb, hC, hQ, hT⟩

section Point

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The copies of a ccc poset with countable traces are admissible for the tree with one element. -/
theorem admissible_point {Q : ForcingPoset N} (hQ : HasCCC N Q)
    (hQt : HasCountableTraces N Q) {π l : ZFSet.{u}} (hπ : π ∈ N)
    (hπf : ZFSet.IsFunc (aleph1In N) Q.P π)
    (hπ0 : apply π ∅ = Q.one) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    Admissible N {∅} (aleph1In N) l :=
  ⟨boundedPreorder_of_map hQ hπ hπf hπ0 hπs hl,
    linked_of_prod (prod_hasCCC_comm (pointPoset_prod_hasCCC hQ)) rfl
      (fun s hs s' hs' _ ↦ ⟨s, hs, subset_rfl, by
        rw [ZFSet.mem_singleton.mp hs, ZFSet.mem_singleton.mp hs']⟩) hπ hπf hπs hl,
    hQt.pullback hπ hπf hπs hl⟩

/-- Martin's axiom at `ℵ₁` for the ccc posets with countable traces implies that there are no
Souslin trees. -/
theorem not_existsBinarySouslinTreeIn_of_martin
    (hMA : MartinAxiomTraces N (pointPoset N)) : ¬ ExistsBinarySouslinTreeIn N :=
  Avoid.not_existsBinarySouslinTreeIn_of_filters fun T hT hST 𝒟 h𝒟 h𝒟i h𝒟d ↦ by
    obtain ⟨H, hH, hHT, -, -, hHd, hHm⟩ := hMA (souslinTreePoset T hT hST)
      (prod_hasCCC_comm (pointPoset_prod_hasCCC (souslinTreePoset_hasCCC T hT hST)))
      (Avoid.hasCountableTraces_souslinTree hT hST) (souslinTree_empty_and_inj hT hST).2 𝒟 h𝒟 h𝒟i
      h𝒟d
    exact ⟨H, hH, hHT, hHd, hHm⟩

end Point

/-- **The mixed iteration without trees.** Over a model of `𝔠 = 2^ℵ₁ = ℵ₂` with an eventually
splitting sequence there is a ccc extension with `𝔠 = 2^ℵ₁ = ℵ₂` and `𝔰 = ℵ₁ < 𝔟, cov(ℳ)`, with an
uncountable `Q`-set and weak separation of orthogonal families, without Souslin trees. -/
theorem exists_long_mixed_noSouslin_separation (M : CTM.{u}) (hc : ContinuumEqAleph2In M.carrier)
    (hp : PowerAleph1EqContinuumIn M.carrier) {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hs : EventuallySplits M.carrier A (aleph1In M.carrier)) :
    ∃ (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      HasCCC M.carrier P ∧
      ContinuumEqAleph2In (M.extend P hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ BoundingNumberEqAleph1In (M.extend P hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend P hG).carrier ∧
      ExistsQSetIn (M.extend P hG).carrier ∧
      WeakSeparationIn (M.extend P hG).carrier ∧
      ¬ ExistsBinarySouslinTreeIn (M.extend P hG).carrier := by
  obtain ⟨P, G, hG, hP, -, hc', -, hs', hb, hC, hQ, hWO, hMA⟩ :=
    exists_long_mixed M hc hp hA hs
    (pointPoset M.carrier) pointPoset_hasCCC fun s hs s' hs' _ ↦ by
      rw [ZFSet.mem_singleton.mp hs, ZFSet.mem_singleton.mp hs']
      have h := (pointPoset M.carrier).one_mem_P
      exact ⟨_, h, ForcingPoset.le_refl _ _ h, ForcingPoset.le_refl _ _ h⟩
  exact ⟨P, G, hG, hP, hc', hs', hb, hC, hQ, hWO, not_existsBinarySouslinTreeIn_of_martin
    fun Q hQc hQt hQi 𝒟 h𝒟 h𝒟i h𝒟d ↦ hMA Q hQi (fun π hπ l hπf hπ0 hπs hl ↦
      admissible_point (hasCCC_of_prod hQc) hQt hπ hπf hπ0 hπs hl) 𝒟 h𝒟 h𝒟i h𝒟d⟩

/-- The mixed extension with an uncountable `Q`-set and no Souslin tree. -/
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
  obtain ⟨P, G, hG, hP, hc', hs', hb, hC, hQ, -, hT⟩ :=
    exists_long_mixed_noSouslin_separation M hc hp hA hs
  exact ⟨P, G, hG, hP, hc', hs', hb, hC, hQ, hT⟩

end TopologyByExample.Forcing.LongMixedTower
