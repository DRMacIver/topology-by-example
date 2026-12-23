/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.BorelIn
public import TopologyByExample.Forcing.Examples.CichonInternal
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
public import TopologyByExample.Forcing.Examples.DominatingNumberBase
public import TopologyByExample.Forcing.LargeMASplitting.Splitting
public import TopologyByExample.Forcing.Universe.Properties
public import TopologyByExample.Forcing.RestrictedMartin.Covers
import all TopologyByExample.Forcing.SouslinExtension.Cardinals

/-!
# Cardinal characteristics in a larger model with the same countable sequences

Let `N` cover `M`: both have the same `ω₁` and the same countable sequences of elements of members
of `M`, and sets of `N` of size `ℵ₁` are covered by such sets of `M`. Then CH and the statements
that `𝔰`, `𝔟`, `𝔡`, `cov(ℳ)` or `non(ℳ)` is `ℵ₁` have the same truth values in `M` and `N`: a
witness in `N` is contained in a set of `M` of size `ℵ₁`, which is again a witness. Towers of length
`ω₁`, uncountable strong measure zero sets and partitions into `ℵ₁` closed sets of `M` keep their
properties, and `𝔰 ≤ ℵ₂` passes from `M` to `N`. The value of `2^ℵ₁` may change.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OmegaCovers

open TransitiveModel

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] {Z : ZFSet.{u}}

theorem hasInjectionIn_up (h : OmegaCovers M N) {a b : ZFSet.{u}} (hi : HasInjectionIn M a b) :
    HasInjectionIn N a b := by
  obtain ⟨e, he, hei⟩ := hi
  exact ⟨e, h.subset he, hei⟩

/-- Both models have the same members of size at most `ℵ₁` of the smaller model. -/
theorem hasInjectionIn_aleph1In_iff (h : OmegaCovers M N) (hZ : Z ∈ M) :
    HasInjectionIn N Z (aleph1In N) ↔ HasInjectionIn M Z (aleph1In M) := by
  refine ⟨fun hi ↦ ?_, fun hi ↦ h.aleph1 ▸ h.hasInjectionIn_up hi⟩
  obtain ⟨C, hC, hZC, -, hC1⟩ := h.exists_cover Z hZ Z (h.subset hZ) (fun _ h ↦ h) hi
  exact hasInjectionIn_trans hZ hC aleph1In_mem (hasInjectionIn_of_subset hZ hZC) hC1

/-- Both models have the same countable members of the smaller model. -/
theorem isCountableIn_iff (h : OmegaCovers M N) (hZ : Z ∈ M) :
    IsCountableIn N Z ↔ IsCountableIn M Z :=
  ⟨fun hc ↦ (h.countable_mem hZ (h.subset hZ) (fun _ h ↦ h) hc).2, h.hasInjectionIn_up⟩

/-- Both models have the same `ω₂`. -/
theorem aleph2 (h : OmegaCovers M N) : aleph2In N = aleph2In M := by
  rcases (isOrdinal_aleph2In (M := N)).mem_trichotomous (isOrdinal_aleph2In (M := M))
    with h1 | h1 | h1
  · have h2 : HasInjectionIn N (aleph2In N) (aleph1In M) :=
      h.hasInjectionIn_up (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem h1)
    have h3 : HasInjectionIn N (aleph2In N) (aleph1In N) := by rwa [h.aleph1]
    exact (not_hasInjectionIn_cardSuccIn (M := N) aleph1In_mem h3).elim
  · exact h1
  · exact (not_hasInjectionIn_cardSuccIn (M := M) aleph1In_mem
      ((h.hasInjectionIn_aleph1In_iff aleph2In_mem).mp
        (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem h1))).elim

theorem powersetIn_omega_eq (h : OmegaCovers M N) :
    powersetIn N ZFSet.omega = powersetIn M ZFSet.omega :=
  h.powersetIn_eq omega_mem isCountableIn_omega

theorem omegaFunsIn_eq (h : OmegaCovers M N) : omegaFunsIn N = omegaFunsIn M := by
  ext x
  rw [mem_omegaFunsIn, mem_omegaFunsIn]
  exact ⟨fun ⟨hx, hf⟩ ↦ ⟨h.sequence_mem _ omega_mem x hx hf, hf⟩,
    fun ⟨hx, hf⟩ ↦ ⟨h.subset hx, hf⟩⟩

theorem cantorRealsIn_eq (h : OmegaCovers M N) : cantorRealsIn N = cantorRealsIn M :=
  h.funsIn_eq (trans omega_mem (zfNat_mem_omega 2))

theorem chIn_iff (h : OmegaCovers M N) : CHIn N ↔ CHIn M := by
  unfold CHIn
  rw [h.powersetIn_omega_eq]
  exact h.hasInjectionIn_aleph1In_iff (powersetIn_mem omega_mem)

theorem splittingNumberEqAleph1In_iff (h : OmegaCovers M N) :
    SplittingNumberEqAleph1In N ↔ SplittingNumberEqAleph1In M := by
  unfold SplittingNumberEqAleph1In
  rw [h.powersetIn_omega_eq]
  constructor
  · rintro ⟨F, hF, hi, h1, hs⟩
    obtain ⟨C, hC, hFC, hCZ, hC1⟩ := h.exists_cover _ (infiniteSubs_mem (M := M)) F hF
      (fun x hx ↦ ZFSet.mem_sep.mpr ⟨h.powersetIn_omega_eq ▸
        (mem_powersetIn omega_mem).mpr ⟨trans hF hx, (hi x hx).1⟩, hi x hx⟩) h1
    refine ⟨C, hC, fun x hx ↦ (ZFSet.mem_sep.mp (hCZ hx)).2, hC1, fun A hA hAi ↦ ?_⟩
    obtain ⟨x, hx, h⟩ := hs A hA hAi
    exact ⟨x, hFC hx, h⟩
  · rintro ⟨F, hF, hi, h1, hs⟩
    exact ⟨F, h.subset hF, hi, (h.hasInjectionIn_aleph1In_iff hF).mpr h1, hs⟩

theorem boundingNumberEqAleph1In_iff (h : OmegaCovers M N) :
    BoundingNumberEqAleph1In N ↔ BoundingNumberEqAleph1In M := by
  unfold BoundingNumberEqAleph1In IsUnboundedIn
  rw [h.omegaFunsIn_eq]
  constructor
  · rintro ⟨F, hF, h1, hs, hu⟩
    obtain ⟨C, hC, hFC, hCZ, hC1⟩ := h.exists_cover _ omegaFunsIn_mem F hF hs h1
    refine ⟨C, hC, hC1, hCZ, fun g hg ↦ ?_⟩
    obtain ⟨f, hf, h⟩ := hu g hg
    exact ⟨f, hFC hf, h⟩
  · rintro ⟨F, hF, h1, h'⟩
    exact ⟨F, h.subset hF, (h.hasInjectionIn_aleph1In_iff hF).mpr h1, h'⟩

theorem dominatingNumberEqAleph1In_iff (h : OmegaCovers M N) :
    DominatingNumberEqAleph1In N ↔ DominatingNumberEqAleph1In M := by
  unfold DominatingNumberEqAleph1In IsDominatingIn
  rw [h.omegaFunsIn_eq]
  constructor
  · rintro ⟨F, hF, h1, hs, hu⟩
    obtain ⟨C, hC, hFC, hCZ, hC1⟩ := h.exists_cover _ omegaFunsIn_mem F hF hs h1
    refine ⟨C, hC, hC1, hCZ, fun g hg ↦ ?_⟩
    obtain ⟨f, hf, h⟩ := hu g hg
    exact ⟨f, hFC hf, h⟩
  · rintro ⟨F, hF, h1, h'⟩
    exact ⟨F, h.subset hF, (h.hasInjectionIn_aleph1In_iff hF).mpr h1, h'⟩

private theorem trees_ground (h : OmegaCovers M N) {ℱ : ZFSet.{u}} (hℱ : ℱ ∈ N)
    (hn : ∀ T ∈ ℱ, IsNowhereDenseTree T) :
    ℱ ⊆ ZFSet.sep IsNowhereDenseTree (powersetIn M rndBinSeqs.{u}) := fun T hT ↦
  ZFSet.mem_sep.mpr ⟨h.powersetIn_eq rndBinSeqs_mem isCountableIn_rndBinSeqs ▸
    (mem_powersetIn rndBinSeqs_mem).mpr ⟨trans hℱ hT, (hn T hT).1⟩, hn T hT⟩

theorem meagreCoveringEqAleph1In_iff (h : OmegaCovers M N) :
    MeagreCoveringEqAleph1In N ↔ MeagreCoveringEqAleph1In M := by
  unfold MeagreCoveringEqAleph1In
  rw [h.cantorRealsIn_eq]
  constructor
  · rintro ⟨F, hF, h1, hs, hu⟩
    obtain ⟨C, hC, hFC, hCZ, hC1⟩ := h.exists_cover _ nowhereDenseTrees_mem F hF
      (h.trees_ground hF hs) h1
    refine ⟨C, hC, hC1, fun T hT ↦ (ZFSet.mem_sep.mp (hCZ hT)).2, fun x hx ↦ ?_⟩
    obtain ⟨f, hf, h⟩ := hu x hx
    exact ⟨f, hFC hf, h⟩
  · rintro ⟨F, hF, h1, h'⟩
    exact ⟨F, h.subset hF, (h.hasInjectionIn_aleph1In_iff hF).mpr h1, h'⟩

theorem meagreUniformityEqAleph1In_iff (h : OmegaCovers M N) :
    MeagreUniformityEqAleph1In N ↔ MeagreUniformityEqAleph1In M := by
  unfold MeagreUniformityEqAleph1In
  rw [h.cantorRealsIn_eq]
  constructor
  · rintro ⟨X, hX, h1, hs, hu⟩
    obtain ⟨C, hC, hXC, hCZ, hC1⟩ := h.exists_cover _ cantorRealsIn_mem X hX hs h1
    refine ⟨C, hC, hC1, hCZ, fun ℱ hℱ hc hn ↦ ?_⟩
    obtain ⟨x, hx, h⟩ := hu ℱ (h.subset hℱ) (h.hasInjectionIn_up hc) hn
    exact ⟨x, hXC hx, h⟩
  · rintro ⟨X, hX, h1, hs, hu⟩
    refine ⟨X, h.subset hX, (h.hasInjectionIn_aleph1In_iff hX).mpr h1, hs, fun ℱ hℱ hc hn ↦ ?_⟩
    obtain ⟨hℱM, hcM⟩ := h.countable_mem nowhereDenseTrees_mem hℱ (h.trees_ground hℱ hn) hc
    exact hu ℱ hℱM hcM hn

/-- Towers of length `ω₁` of the smaller model are towers of the larger one. -/
theorem towerNumberEqAleph1In (h : OmegaCovers M N) (ht : TowerNumberEqAleph1In M) :
    TowerNumberEqAleph1In N := by
  obtain ⟨t, ht, h'⟩ := ht
  refine ⟨t, h.subset ht, ?_⟩
  unfold IsTowerIn at h' ⊢
  rwa [h.aleph1, h.powersetIn_omega_eq]

/-- Partitions into `ℵ₁` closed sets of the smaller model are partitions in the larger one. -/
theorem closedPartitionIn (h : OmegaCovers M N) (hp : ClosedPartitionIn M) :
    ClosedPartitionIn N := by
  unfold ClosedPartitionIn at hp ⊢
  rw [h.cantorRealsIn_eq]
  obtain ⟨𝒦, h𝒦, h1, hu, h'⟩ := hp
  exact ⟨𝒦, h.subset h𝒦, (h.hasInjectionIn_aleph1In_iff h𝒦).mpr h1,
    fun hc ↦ hu ((h.isCountableIn_iff h𝒦).mp hc), h'⟩

/-- If Borel's conjecture fails in the smaller model, it fails in the larger one. -/
theorem borelIn (h : OmegaCovers M N) (hB : BorelIn N) : BorelIn M := by
  unfold BorelIn at hB ⊢
  rw [h.omegaFunsIn_eq] at hB
  exact fun X hX h1 h2 h3 h4 h5 ↦ (h.isCountableIn_iff hX).mp
    (hB X (h.subset hX) h1 ((h.hasInjectionIn_aleph1In_iff hX).mpr h2) h3 h4 h5)

theorem splittingNumberLeAleph2In (h : OmegaCovers M N) (hs : SplittingNumberLeAleph2In M) :
    SplittingNumberLeAleph2In N := by
  obtain ⟨F, hF, h1, h2, h3⟩ := hs
  refine ⟨F, h.subset hF, h1, h.aleph2 ▸ h.hasInjectionIn_up h2, ?_⟩
  rwa [h.powersetIn_omega_eq]

end TopologyByExample.Forcing.OmegaCovers
