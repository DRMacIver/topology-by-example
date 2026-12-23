/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinExtension.Sequences
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
import TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b

/-!
# Cardinal characteristics after forcing with a Souslin tree

Forcing with a Souslin tree does not change whether each of `𝔠`, `𝔰`, `𝔟`, `𝔡`, `cov(ℳ)` and
`non(ℳ)` is `ℵ₁`, nor whether `2^ℵ₁ = 𝔠`. The reals are the same before and after, and so are the
countable families of reals; and a family of `ℵ₁` reals in the extension is contained in a family
of size `ℵ₁` in the ground model. Towers of length `ω₁` and partitions of Cantor space into `ℵ₁`
closed sets survive.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

section Ground

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem infiniteSubs_mem :
    ZFSet.sep IsInfiniteSubOmega (powersetIn M ZFSet.omega) ∈ M := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ⊆ ρ 1 ∧ ∀ N ∈ ρ 1, ∃ n ∈ ρ 0, N ∈ n) :=
    (PureDelta0.subset 0 1).and (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.mem 1 0)))
  exact sep_mem_of_definable ((h.toDefinable1 (M := M) [ZFSet.omega]
    (by simp [omega_mem (M := M)])).of_iff fun _ _ ↦ Iff.rfl) (powersetIn_mem omega_mem)

private theorem nowhereDenseTrees_mem :
    ZFSet.sep IsNowhereDenseTree (powersetIn M rndBinSeqs.{u}) ∈ M := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ⊆ ρ 1 ∧
      ∀ s ∈ ρ 1, ∃ t ∈ ρ 1, s ⊆ t ∧ t ∉ ρ 0) :=
    (PureDelta0.subset 0 1).and (PureDelta0.ball 1 (PureDelta0.bex 2
      ((PureDelta0.subset 1 0).and (PureDelta0.mem 0 2).not)))
  exact sep_mem_of_definable ((h.toDefinable1 (M := M) [rndBinSeqs]
    (by simp [rndBinSeqs_mem (M := M)])).of_iff fun _ _ ↦ Iff.rfl) (powersetIn_mem rndBinSeqs_mem)

/-- There are at most `𝔠` antichains in a ccc poset of size at most `ℵ₁`. -/
private theorem antichains_le_continuum (P : ForcingPoset M) (hc : HasCCC M P)
    (hP : HasInjectionIn M P.P (aleph1In M)) :
    HasInjectionIn M (antichainsIn M P) (powersetIn M ZFSet.omega) := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hA := antichainsIn_mem P
  have hPW := powersetIn_mem hW
  have hWW := prod_mem hW hW
  obtain ⟨e, he, hei⟩ := hP
  obtain ⟨D, hD, hDs, hsurj⟩ := b3_ch_ccc_surj_antichains P hc h1 he hei
  have hF := funsIn_mem hW (insert_mem h1 h1)
  exact hasInjectionIn_trans hA hD hPW (hasInjectionIn_of_hasSurjectionIn hA hD hsurj)
    (hasInjectionIn_trans hD hF hPW (hasInjectionIn_of_subset hD hDs)
      (hasInjectionIn_trans hF (funsIn_mem hW h1) hPW
        (b3_ch_ccc_funs_k1_inj h1 (b3_card_insert_self_inj h1 omega_subset_aleph1In))
        (hasInjectionIn_trans (funsIn_mem hW h1) (funsIn_mem hW hPW) hPW
          (hasInjectionIn_funsIn_of_codomain hW h1 hPW (hasInjectionIn_cardSuccIn_powersetIn hW))
          (hasInjectionIn_trans (funsIn_mem hW hPW) (powersetIn_mem hWW) hPW
            (hasInjectionIn_funsIn_powersetIn hW hW)
            (hasInjectionIn_powersetIn_of_hasInjectionIn hWW hW
              hasInjectionIn_omega_prod_omega)))))

end Ground

variable (M : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
  (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
  (hG : IsGeneric (b3SouslinTreePoset S hS hT) G)

/-- Forcing with a Souslin tree does not change `ω₁`. -/
theorem souslinTree_aleph1In_eq :
    aleph1In (M.extend (b3SouslinTreePoset S hS hT) hG).carrier = aleph1In M.carrier :=
  ccc_aleph1In_eq M _ (b3SouslinTreePoset_hasCCC S hS hT) hG

/-- Forcing with a Souslin tree adds no subset of `ω`. -/
theorem souslinTree_powersetIn_omega_eq :
    powersetIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier ZFSet.omega =
      powersetIn M.carrier ZFSet.omega := by
  ext x
  rw [mem_powersetIn omega_mem, mem_powersetIn omega_mem]
  exact ⟨fun ⟨hx, hs⟩ ↦ ⟨souslinTree_subset_mem M hS hT hG hx omega_mem isCountableIn_omega hs, hs⟩,
    fun ⟨hx, hs⟩ ↦ ⟨subset_genericExtension _ hG.one_mem hx, hs⟩⟩

/-- Forcing with a Souslin tree adds no function from `ω` to `ω`. -/
theorem souslinTree_omegaFunsIn_eq :
    omegaFunsIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier = omegaFunsIn M.carrier := by
  ext x
  rw [mem_omegaFunsIn, mem_omegaFunsIn]
  exact ⟨fun ⟨hx, hf⟩ ↦ ⟨souslinTree_sequence_mem M hS hT hG omega_mem hx hf, hf⟩,
    fun ⟨hx, hf⟩ ↦ ⟨subset_genericExtension _ hG.one_mem hx, hf⟩⟩

/-- Ground-model sets keep their relations of size. -/
theorem souslinTree_hasInjectionIn_iff {a b : ZFSet.{u}} (ha : a ∈ M.carrier)
    (hb : b ∈ M.carrier) :
    HasInjectionIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier a b ↔
      HasInjectionIn M.carrier a b :=
  ccc_hasInjectionIn_iff M _ (b3SouslinTreePoset_hasCCC S hS hT) hG ha hb

private theorem cover {F Z : ZFSet.{u}}
    (hF : F ∈ (M.extend (b3SouslinTreePoset S hS hT) hG).carrier) (hZ : Z ∈ M.carrier)
    (hFZ : F ⊆ Z) (h1 : HasInjectionIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier F
      (aleph1In (M.extend (b3SouslinTreePoset S hS hT) hG).carrier)) :
    ∃ C ∈ M.carrier, HasInjectionIn M.carrier C (aleph1In M.carrier) ∧ C ⊆ Z ∧ F ⊆ C :=
  ccc_exists_ground_cover M _ (b3SouslinTreePoset_hasCCC S hS hT) hG hF hZ hFZ h1

private theorem small_up {F : ZFSet.{u}} (hF : F ∈ M.carrier)
    (h : HasInjectionIn M.carrier F (aleph1In M.carrier)) :
    HasInjectionIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier F
      (aleph1In (M.extend (b3SouslinTreePoset S hS hT) hG).carrier) := by
  rw [souslinTree_aleph1In_eq M hS hT hG]
  exact (souslinTree_hasInjectionIn_iff M hS hT hG hF aleph1In_mem).mpr h

private theorem ground_mem {x : ZFSet.{u}} (hx : x ∈ M.carrier) :
    x ∈ (M.extend (b3SouslinTreePoset S hS hT) hG).carrier :=
  subset_genericExtension _ hG.one_mem hx

/-- Forcing with a Souslin tree does not change CH. -/
theorem souslinTree_chIn_iff :
    CHIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier ↔ CHIn M.carrier := by
  unfold CHIn
  rw [souslinTree_powersetIn_omega_eq M hS hT hG, souslinTree_aleph1In_eq M hS hT hG]
  exact souslinTree_hasInjectionIn_iff M hS hT hG (powersetIn_mem omega_mem) aleph1In_mem

/-- Forcing with a Souslin tree does not change whether `2^ℵ₁ = 𝔠`. -/
theorem souslinTree_powerAleph1EqContinuumIn_iff :
    PowerAleph1EqContinuumIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier ↔
      PowerAleph1EqContinuumIn M.carrier := by
  let P := b3SouslinTreePoset S hS hT
  let N := (M.extend P hG).carrier
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hPW := powersetIn_mem hW
  have hP1 := powersetIn_mem h1
  have h1W := prod_mem h1 hW
  have hup {x : ZFSet.{u}} (hx : x ∈ M.carrier) : x ∈ N := ground_mem M hS hT hG hx
  unfold PowerAleph1EqContinuumIn
  rw [souslinTree_powersetIn_omega_eq M hS hT hG, souslinTree_aleph1In_eq M hS hT hG]
  constructor
  · intro h
    refine (souslinTree_hasInjectionIn_iff M hS hT hG hP1 hPW).mp
      (hasInjectionIn_trans (hup hP1) (powersetIn_mem (hup h1)) (hup hPW)
        (hasInjectionIn_of_subset (hup hP1) fun X hX ↦ ?_) h)
    have hX := (mem_powersetIn h1).mp hX
    exact (mem_powersetIn (hup h1)).mpr ⟨hup hX.1, hX.2⟩
  · intro h
    have hA := antichainsIn_mem P
    have hF := funsIn_mem h1 hA
    have hFP := funsIn_mem h1 hPW
    have hle : HasInjectionIn M.carrier (funsIn M.carrier (aleph1In M.carrier)
        (antichainsIn M.carrier P)) (powersetIn M.carrier ZFSet.omega) :=
      hasInjectionIn_trans hF hFP hPW
        (hasInjectionIn_funsIn_of_codomain h1 hA hPW (antichains_le_continuum P
          (b3SouslinTreePoset_hasCCC S hS hT) (souslinTree_empty_and_inj hS hT).2))
        (hasInjectionIn_trans hFP (powersetIn_mem h1W) hPW
          (hasInjectionIn_funsIn_powersetIn h1 hW)
          (hasInjectionIn_trans (powersetIn_mem h1W) hP1 hPW
            (hasInjectionIn_powersetIn_of_hasInjectionIn h1W h1
              (hasInjectionIn_infinite_ord_prod_omega h1 isOrdinal_aleph1In
                omega_subset_aleph1In)) h))
    exact hasInjectionIn_trans (powersetIn_mem (hup h1)) (hup hF) (hup hPW)
      (ccc_powersetIn_injects_funsIn_antichains M P hG h1)
      ((souslinTree_hasInjectionIn_iff M hS hT hG hF hPW).mpr hle)

/-- Forcing with a Souslin tree does not change whether `𝔰 = ℵ₁`. -/
theorem souslinTree_splittingNumberEqAleph1In_iff :
    SplittingNumberEqAleph1In (M.extend (b3SouslinTreePoset S hS hT) hG).carrier ↔
      SplittingNumberEqAleph1In M.carrier := by
  unfold SplittingNumberEqAleph1In
  rw [souslinTree_powersetIn_omega_eq M hS hT hG]
  constructor
  · rintro ⟨F, hF, hi, h1, hs⟩
    obtain ⟨C, hC, hC1, hCZ, hFC⟩ := cover M hS hT hG hF (infiniteSubs_mem (M := M.carrier))
      (fun x hx ↦ ZFSet.mem_sep.mpr ⟨souslinTree_powersetIn_omega_eq M hS hT hG ▸
        (mem_powersetIn omega_mem).mpr ⟨trans hF hx, (hi x hx).1⟩, hi x hx⟩) h1
    refine ⟨C, hC, fun x hx ↦ (ZFSet.mem_sep.mp (hCZ hx)).2, hC1, fun A hA hAi ↦ ?_⟩
    obtain ⟨x, hx, h⟩ := hs A hA hAi
    exact ⟨x, hFC hx, h⟩
  · rintro ⟨F, hF, hi, h1, hs⟩
    exact ⟨F, ground_mem M hS hT hG hF, hi, small_up M hS hT hG hF h1, hs⟩

/-- Forcing with a Souslin tree does not change whether `𝔟 = ℵ₁`. -/
theorem souslinTree_boundingNumberEqAleph1In_iff :
    BoundingNumberEqAleph1In (M.extend (b3SouslinTreePoset S hS hT) hG).carrier ↔
      BoundingNumberEqAleph1In M.carrier := by
  unfold BoundingNumberEqAleph1In IsUnboundedIn
  rw [souslinTree_omegaFunsIn_eq M hS hT hG]
  constructor
  · rintro ⟨F, hF, h1, hs, hu⟩
    obtain ⟨C, hC, hC1, hCZ, hFC⟩ := cover M hS hT hG hF omegaFunsIn_mem hs h1
    refine ⟨C, hC, hC1, hCZ, fun g hg ↦ ?_⟩
    obtain ⟨f, hf, h⟩ := hu g hg
    exact ⟨f, hFC hf, h⟩
  · rintro ⟨F, hF, h1, h⟩
    exact ⟨F, ground_mem M hS hT hG hF, small_up M hS hT hG hF h1, h⟩

/-- Forcing with a Souslin tree does not change whether `𝔡 = ℵ₁`. -/
theorem souslinTree_dominatingNumberEqAleph1In_iff :
    DominatingNumberEqAleph1In (M.extend (b3SouslinTreePoset S hS hT) hG).carrier ↔
      DominatingNumberEqAleph1In M.carrier := by
  unfold DominatingNumberEqAleph1In IsDominatingIn
  rw [souslinTree_omegaFunsIn_eq M hS hT hG]
  constructor
  · rintro ⟨F, hF, h1, hs, hu⟩
    obtain ⟨C, hC, hC1, hCZ, hFC⟩ := cover M hS hT hG hF omegaFunsIn_mem hs h1
    refine ⟨C, hC, hC1, hCZ, fun g hg ↦ ?_⟩
    obtain ⟨f, hf, h⟩ := hu g hg
    exact ⟨f, hFC hf, h⟩
  · rintro ⟨F, hF, h1, h⟩
    exact ⟨F, ground_mem M hS hT hG hF, small_up M hS hT hG hF h1, h⟩

private theorem trees_ground {ℱ : ZFSet.{u}}
    (hℱ : ℱ ∈ (M.extend (b3SouslinTreePoset S hS hT) hG).carrier)
    (hn : ∀ T ∈ ℱ, IsNowhereDenseTree T) :
    ℱ ⊆ ZFSet.sep IsNowhereDenseTree (powersetIn M.carrier rndBinSeqs.{u}) := fun T hT' ↦
  ZFSet.mem_sep.mpr ⟨(mem_powersetIn rndBinSeqs_mem).mpr
    ⟨souslinTree_subset_mem M hS hT hG (trans hℱ hT') rndBinSeqs_mem isCountableIn_rndBinSeqs
      (hn T hT').1, (hn T hT').1⟩, hn T hT'⟩

/-- Forcing with a Souslin tree does not change whether `cov(ℳ) = ℵ₁`. -/
theorem souslinTree_meagreCoveringEqAleph1In_iff :
    MeagreCoveringEqAleph1In (M.extend (b3SouslinTreePoset S hS hT) hG).carrier ↔
      MeagreCoveringEqAleph1In M.carrier := by
  unfold MeagreCoveringEqAleph1In
  rw [souslinTree_cantorRealsIn_eq M hS hT hG]
  constructor
  · rintro ⟨F, hF, h1, hs, hu⟩
    obtain ⟨C, hC, hC1, hCZ, hFC⟩ := cover M hS hT hG hF nowhereDenseTrees_mem
      (trees_ground M hS hT hG hF hs) h1
    refine ⟨C, hC, hC1, fun T hT' ↦ (ZFSet.mem_sep.mp (hCZ hT')).2, fun x hx ↦ ?_⟩
    obtain ⟨f, hf, h⟩ := hu x hx
    exact ⟨f, hFC hf, h⟩
  · rintro ⟨F, hF, h1, h⟩
    exact ⟨F, ground_mem M hS hT hG hF, small_up M hS hT hG hF h1, h⟩

/-- Forcing with a Souslin tree does not change whether `non(ℳ) = ℵ₁`. -/
theorem souslinTree_meagreUniformityEqAleph1In_iff :
    MeagreUniformityEqAleph1In (M.extend (b3SouslinTreePoset S hS hT) hG).carrier ↔
      MeagreUniformityEqAleph1In M.carrier := by
  unfold MeagreUniformityEqAleph1In
  rw [souslinTree_cantorRealsIn_eq M hS hT hG]
  constructor
  · rintro ⟨X, hX, h1, hs, hu⟩
    obtain ⟨C, hC, hC1, hCZ, hXC⟩ := cover M hS hT hG hX cantorRealsIn_mem hs h1
    refine ⟨C, hC, hC1, hCZ, fun ℱ hℱ hc hn ↦ ?_⟩
    obtain ⟨x, hx, h⟩ := hu ℱ (ground_mem M hS hT hG hℱ)
      ((souslinTree_hasInjectionIn_iff M hS hT hG hℱ omega_mem).mpr hc) hn
    exact ⟨x, hXC hx, h⟩
  · rintro ⟨X, hX, h1, hs, hu⟩
    refine ⟨X, ground_mem M hS hT hG hX, small_up M hS hT hG hX h1, hs, fun ℱ hℱ hc hn ↦ ?_⟩
    obtain ⟨hℱM, hcM⟩ := souslinTree_countable_mem M hS hT hG nowhereDenseTrees_mem hℱ hc
      (trees_ground M hS hT hG hℱ hn)
    exact hu ℱ hℱM hcM hn

/-- A tower of length `ω₁` is still one after forcing with a Souslin tree. -/
theorem souslinTree_towerNumberEqAleph1In (h : TowerNumberEqAleph1In M.carrier) :
    TowerNumberEqAleph1In (M.extend (b3SouslinTreePoset S hS hT) hG).carrier := by
  obtain ⟨t, ht, h⟩ := h
  refine ⟨t, ground_mem M hS hT hG ht, ?_⟩
  unfold IsTowerIn at h ⊢
  rwa [souslinTree_aleph1In_eq M hS hT hG, souslinTree_powersetIn_omega_eq M hS hT hG]

/-- A partition of Cantor space into `ℵ₁` closed sets survives forcing with a Souslin tree. -/
theorem souslinTree_closedPartitionIn (h : ClosedPartitionIn M.carrier) :
    ClosedPartitionIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier := by
  unfold ClosedPartitionIn at h ⊢
  rw [souslinTree_cantorRealsIn_eq M hS hT hG]
  obtain ⟨𝒦, h𝒦, h1, hu, h⟩ := h
  exact ⟨𝒦, ground_mem M hS hT hG h𝒦, small_up M hS hT hG h𝒦 h1,
    fun hc ↦ hu ((souslinTree_hasInjectionIn_iff M hS hT hG h𝒦 omega_mem).mp hc), h⟩

end TopologyByExample.Forcing
