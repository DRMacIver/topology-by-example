/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedLocalization.Internal
public import TopologyByExample.Forcing.LindelofCones.SlalomIn
public import TopologyByExample.Forcing.PartitionForcing.Different.Bounding
public import TopologyByExample.Forcing.PowerCollapse.Sequences
public import TopologyByExample.Forcing.ProperPreservation.Localize
public import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.BoundedLocalization.Models
import TopologyByExample.Forcing.PartitionForcing.NowhereDense

/-!
# Localisation in extensions with the same reals

Let `N` be a transitive model containing the transitive model `M`, with the same functions from `ω`
to `ω` and the same first uncountable ordinal. If bounded localisation by `ℵ₁` slaloms, or the
slalom property, holds in `M`, then it holds in `N`. This applies to forcing with a Souslin tree and
to extensions with no new `ω₁`-sequences, such as the collapse of the power set of `ω₁` to `ω₂`.

An extension with the slalom property of a model of CH has bounded localisation. An extension which
is bounding and has the Laver property has the slalom property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing

/-- The model `N` contains `M`, with the same functions from `ω` to `ω` and the same `ω₁`. -/
structure SameReals (M N : Set ZFSet.{u}) [TransitiveModel M] [TransitiveModel N] : Prop where
  subset : M ⊆ N
  funs : omegaFunsIn N = omegaFunsIn M
  aleph1 : aleph1In N = aleph1In M

section

variable {M N K : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel K]

theorem SameReals.trans (h : SameReals M N) (k : SameReals N K) : SameReals M K :=
  ⟨h.subset.trans k.subset, k.funs.trans h.funs, k.aleph1.trans h.aleph1⟩

/-- Extensions with no new `ω₁`-sequences have the same reals. -/
theorem NoNewAleph1Sequences.sameReals (h : NoNewAleph1Sequences M N) : SameReals M N :=
  ⟨h.subset, h.omegaFunsIn_eq, h.aleph1In_eq⟩

private theorem SameReals.up (h : SameReals M N) {a b : ZFSet.{u}} (hi : HasInjectionIn M a b) :
    HasInjectionIn N a b :=
  let ⟨i, hi, hi'⟩ := hi
  ⟨i, h.subset hi, hi'⟩

/-- An extension with the same reals and the same `ω₁` keeps bounded localisation. -/
theorem SameReals.boundedLocalizationIn (h : SameReals M N) (hM : BoundedLocalizationIn M) :
    BoundedLocalizationIn N := by
  obtain ⟨w, hw, hM⟩ := hM
  refine ⟨w, h.funs ▸ hw, fun r hr ↦ ?_⟩
  obtain ⟨F, hF, hF1, hFT, hFg⟩ := hM r (h.funs ▸ hr)
  refine ⟨F, h.subset hF, h.aleph1 ▸ h.up hF1, fun T hT n hn a ha haω hak ↦ ?_,
    fun g hg ↦ hFg g (h.funs ▸ hg)⟩
  have hTM : T ∈ M := TransitiveModel.trans hF hT
  have hnM : n ∈ M := TransitiveModel.trans omega_mem hn
  have hs : ZFSet.sep (fun k ↦ ZFSet.pair n k ∈ T) ZFSet.omega ∈ M :=
    sep_mem_of_definable (by zfdef) omega_mem
  exact hasInjectionIn_trans ha (h.subset hs)
    (h.subset (TransitiveModel.trans omega_mem
      (apply_mem_codomain (mem_omegaFunsIn.mp hw).2 hn)))
    (hasInjectionIn_of_subset ha fun k hk ↦ ZFSet.mem_sep.mpr ⟨haω hk, hak k hk⟩)
    (h.up (hFT T hT n hn _ hs (fun k hk ↦ (ZFSet.mem_sep.mp hk).1)
      fun k hk ↦ (ZFSet.mem_sep.mp hk).2))

/-- An extension with the same reals and the same `ω₁` keeps the slalom property. -/
theorem SameReals.slalomPropertyIn (h : SameReals M N) (hM : SlalomPropertyIn M) :
    SlalomPropertyIn N := by
  obtain ⟨D, hD, hD1, hDS, hDf⟩ := hM
  exact ⟨D, h.subset hD, h.aleph1 ▸ h.up hD1,
    fun S hS ↦ ⟨(hDS S hS).1, fun n hn ↦ h.up ((hDS S hS).2 n hn)⟩,
    fun f hf ↦ hDf f (h.funs ▸ hf)⟩

/-- Forcing with a Souslin tree adds no reals and preserves `ω₁`. -/
theorem sameReals_souslinTree (M : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (b3SouslinTreePoset S hS hT) G) :
    SameReals M.carrier (M.extend _ hG).carrier :=
  ⟨subset_genericExtension _ hG.one_mem, souslinTree_omegaFunsIn_eq M hS hT hG,
    souslinTree_aleph1In_eq M hS hT hG⟩

omit [TransitiveModel M] [TransitiveModel N] in
/-- The slalom property of an extension gives the Laver property. -/
theorem PartitionForcing.Slalom.localizes (h : Slalom M N) :
    ProperPreservation.Localizes M M N :=
  fun c γ hγ hg h1 X hX _ _ _ _ f hf hfun _ ↦ h c γ hγ hg h1 X hX f hf hfun

omit [TransitiveModel M] [TransitiveModel N] in
/-- A bounding extension with the Laver property has the slalom property. -/
theorem PartitionForcing.Different.Bounding.slalom (h : Different.Bounding M N)
    (hL : ProperPreservation.Localizes M M N) : Slalom M N := by
  intro c γ hγ hg h1 X hX f hf hfun
  obtain ⟨F, hF, hfF⟩ := h X hX f hf hfun
  exact hL c γ hγ hg h1 X hX F hF.mem hF.sub hF.fin f hf hfun hfF

/-- If all functions in an extension of a model of CH are captured by slaloms in the model, and the
extension has the same first uncountable ordinal, then bounded localisation by `ℵ₁` slaloms holds
in the extension. -/
theorem PartitionForcing.Slalom.boundedLocalizationIn (h : Slalom M N) (hs : M ⊆ N)
    (hCH : CHIn M) (h1 : aleph1In N = aleph1In M) : BoundedLocalizationIn N := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨γ, hγ⟩ : ∃ γ, Width M (fun n ↦ n + 1) γ :=
    exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
      ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩
  refine ⟨γ, mem_omegaFunsIn.mpr ⟨hs hγ.mem, hγ.func⟩, fun r hr ↦ ?_⟩
  obtain ⟨r', hr', hrr⟩ := h.dominated hr
  obtain ⟨F, hF, hF1, hFT, hFg⟩ := h.localizes.exists_family hs (fun _ h ↦ h) hCH h1 hγ hr'
  exact ⟨F, hF, hF1, hFT, fun g hg hgr ↦ hFg g hg fun n hn ↦ (hgr n hn).trans
    ((isOrdinal_omega.mem (apply_mem_codomain (mem_omegaFunsIn.mp hr').2 hn)).isTransitive _
      (hrr n hn))⟩

end

end TopologyByExample.Forcing
