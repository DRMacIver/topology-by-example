/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Nice
public import TopologyByExample.Forcing.ProperModels.LimitStages
public import TopologyByExample.Forcing.ProperIteration.CH
public import TopologyByExample.Forcing.ProperIteration.Stages
public import TopologyByExample.Forcing.FilterMiller.Spec
public import TopologyByExample.Forcing.Mathias.Spec
public import TopologyByExample.Forcing.Miller.Spec
public import TopologyByExample.Forcing.Sacks.Spec
public import TopologyByExample.Forcing.ProperModels.Cohen
public import TopologyByExample.Forcing.ProperModels.HechlerPoset
public import TopologyByExample.Forcing.ProperModels.NarrowPoset
import TopologyByExample.Forcing.PartitionForcing.Hereditary
import all TopologyByExample.Forcing.FilterMiller.Spec
import all TopologyByExample.Forcing.Mathias.Spec
import all TopologyByExample.Forcing.Miller.Spec
import all TopologyByExample.Forcing.Sacks.Spec
import all TopologyByExample.Forcing.ProperModels.Cohen
import all TopologyByExample.Forcing.ProperModels.HechlerPoset
import all TopologyByExample.Forcing.ProperModels.NarrowPoset

/-!
# Iterands with small names for their conditions

An iterand has small names if the names of its conditions are small whenever it is used over a poset
with the `ℵ₂`-chain condition and small conditions which preserves `ω₁` and forces CH. In an
iteration of proper posets with the isomorphism condition over a model of CH, all stages below `ω₂`
are such posets. So the conditions of the iteration are small.
Laver, Mathias, Miller, Sacks and filter Miller forcing have this property. Cohen forcing, Hechler
forcing and the forcing with narrow sets have it if we use nice names for the conditions. The
iterands stay the same, so they supply the same properties.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel PartitionForcing.Different
open PartitionForcing (small_niceName)
open TreePoset (checkN_mem)

variable {M : CTM.{u}}

/-- The names of the conditions of the iterand are small if it is used over a poset with the
`ℵ₂`-chain condition and small conditions which preserves `ω₁` and forces CH. -/
@[expose] def SmallNames (S : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ γ, ∀ P : ForcingPoset M.carrier, P.one = ∅ → HasAleph2CC M.carrier P →
    P.P ⊆ PartitionForcing.Small M.carrier →
      (∀ K (hK : IsGeneric P K), aleph1In (M.extend P hK).carrier = aleph1In M.carrier) →
        (∀ K (hK : IsGeneric P K), CHIn (M.extend P hK).carrier) →
          S.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier

/-- An iterand has small names if its names are small over all posets with the `ℵ₂`-chain condition
and small conditions. -/
theorem SmallNames.of_forall {S : CSIterSpec M (aleph2In M.carrier)}
    (h : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
      P.P ⊆ PartitionForcing.Small M.carrier →
        S.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier) : SmallNames S :=
  fun γ P _ hcc hs _ _ ↦ h γ P hcc hs

/-- Two iterands with small names have small names when they are mixed. -/
theorem SmallNames.mix {A B : CSIterSpec M (aleph2In M.carrier)} (hA : SmallNames A)
    (hB : SmallNames B) {s : ZFSet.{u}} (hs : s ∈ M.carrier) : SmallNames (mix A B hs) := by
  intro γ P ho hcc hP h1 hCH
  by_cases h : γ ∈ s
  · simp only [ProperIteration.mix, ite_eq_left h]
    exact hA γ P ho hcc hP h1 hCH
  · simp only [ProperIteration.mix, ite_eq_right h]
    exact hB γ P ho hcc hP h1 hCH

/-- **Small conditions.** Consider an iteration of iterands with the isomorphism condition over a
model of CH. If the iterands have small names, then the conditions of the iteration are small. -/
theorem SmallNames.conditions {S : CSIterSpec M (aleph2In M.carrier)} (hS : SmallNames S)
    (hAll : AllPic S) (hCH : CHIn M.carrier) :
    ∀ α (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
      (csIterPoset M S hα).P ⊆ PartitionForcing.Small M.carrier := by
  intro α
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro hα p hp
    obtain ⟨hpM, hpf, hd, hc, hv⟩ := (mem_csIterP S hα).mp hp
    have h2 := aleph2In_mem (M := M.carrier)
    have h1 := aleph1In_mem (M := M.carrier)
    refine PartitionForcing.small_of_subset hpM (fun z hz ↦ ?_)
      (hasInjectionIn_trans hpM (dom_mem hpM) h1 ?_
        (hasInjectionIn_trans (dom_mem hpM) omega_mem h1 hc
          (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1))))
    · obtain ⟨β, y, rfl⟩ := hpf.1 z hz
      have hβd := mem_dom.mpr ⟨y, hz⟩
      have hβα := hd hβd
      have hβ := csIter_subset_kappa S hα hβα
      have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
      have h := (hv β hβα hβd).1
      rw [apply_eq_of_mem hpf hz, csIterStageQ_B] at h
      exact PartitionForcing.small_pair (ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In hβ)
        (hS β (csIterPoset M S hβ') rfl (csIter_stage_hasAleph2CC S (hAll.aleph2CC hCH) _)
          (ih β hβα _) (fun _ hK ↦ iter_aleph1 hAll.proper hβ' hK)
            (fun _ hK ↦ csIter_ch S hCH hAll hβ hK) h)
    · obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable
        (P := fun z β ↦ ∃ y ∈ M.carrier, z = ZFSet.pair β y) hpM (dom_mem hpM) (by zfdef)
        (fun z hz ↦ by
          obtain ⟨β, y, rfl⟩ := hpf.1 z hz
          exact ⟨β, mem_dom.mpr ⟨y, hz⟩, y, TransitiveModel.trans (ran_mem hpM)
            (mem_ran.mpr ⟨β, hz⟩), rfl⟩)
      refine ⟨F, hF, hFf, fun z hz z' hz' c hc h h' ↦ ?_⟩
      have hn := isFunction_of_isFunc hFf
      obtain ⟨y, -, hy⟩ := hFs z hz
      obtain ⟨y', -, hy'⟩ := hFs z' hz'
      rw [apply_eq_of_mem hn h] at hy
      rw [apply_eq_of_mem hn h'] at hy'
      subst hy hy'
      rw [hpf.2 _ _ _ hz hz']

/-! ### Forcing with trees -/

/-- Laver forcing has small names. -/
theorem smallNames_laver : SmallNames (laverIterSpec M) := .of_forall fun _ _ hcc hs _ hτ ↦
  small_niceName hcc hs hτ

/-- Mathias forcing has small names. -/
theorem smallNames_mathias : SmallNames (mathiasIterSpec M) := .of_forall fun _ _ hcc hs _ hτ ↦
  small_niceName hcc hs hτ

/-- Miller forcing has small names. -/
theorem smallNames_miller : SmallNames (millerIterSpec M) := .of_forall fun _ _ hcc hs _ hτ ↦
  small_niceName hcc hs hτ

/-- Sacks forcing has small names. -/
theorem smallNames_sacks : SmallNames (sacksIterSpec M) := .of_forall fun _ _ hcc hs _ hτ ↦
  small_niceName hcc hs hτ

/-- Filter Miller forcing has small names. -/
theorem smallNames_filterMiller : SmallNames (FilterMiller.iterSpec M) :=
  .of_forall fun _ _ hcc hs _ hτ ↦ small_niceName hcc hs hτ

/-! ### Forcing with subsets of a countable set -/

/-- The nice names for the conditions of a definable poset are small. -/
theorem smallNames_niceSpec (D : BoundedPoset M) :
    SmallNames (niceSpec D aleph2In_mem isOrdinal_aleph2In) := .of_forall fun _ _ hcc hs ↦
  niceN_small hcc hs (checkN_mem base_mem) checkN_base_small.1 checkN_base_small.2

variable (M) in
/-- The iterand with Cohen forcing and nice names. -/
@[expose] noncomputable def niceCohen : CSIterSpec M (aleph2In M.carrier) :=
  niceSpec (cohenBounded M) aleph2In_mem isOrdinal_aleph2In

variable (M) in
/-- The iterand with Hechler forcing and nice names. -/
noncomputable def niceHechler : CSIterSpec M (aleph2In M.carrier) :=
  niceSpec (hechlerBounded M (pairCode_mem M) (isInjection_pairCode M)) aleph2In_mem
    isOrdinal_aleph2In

variable (M) in
/-- The iterand with the forcing with narrow sets and nice names. -/
noncomputable def niceNarrow : CSIterSpec M (aleph2In M.carrier) :=
  niceSpec (narrowBounded M (levels_binCode_mem M)) aleph2In_mem isOrdinal_aleph2In

/-- Cohen forcing with nice names has small names. -/
theorem smallNames_cohen : SmallNames (niceCohen M) := smallNames_niceSpec _

/-- Hechler forcing with nice names has small names. -/
theorem smallNames_hechler : SmallNames (niceHechler M) := smallNames_niceSpec _

/-- The forcing with narrow sets and nice names has small names. -/
theorem smallNames_narrow : SmallNames (niceNarrow M) := smallNames_niceSpec _

variable {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- What Cohen forcing supplies is supplied with nice names as well. -/
theorem Supplies.niceCohen (h : Supplies (cohenSpec M aleph2In_mem isOrdinal_aleph2In) Φ) :
    Supplies (niceCohen M) Φ :=
  fun β hβ P hP Q h₁ h₂ h₃ ↦ h β hβ P hP Q h₁ h₂ h₃

/-- What Hechler forcing supplies is supplied with nice names as well. -/
theorem Supplies.niceHechler (h : Supplies (hechlerSpec M aleph2In_mem isOrdinal_aleph2In) Φ) :
    Supplies (niceHechler M) Φ :=
  fun β hβ P hP Q h₁ h₂ h₃ ↦ h β hβ P hP Q h₁ h₂ h₃

/-- What the forcing with narrow sets supplies is supplied with nice names as well. -/
theorem Supplies.niceNarrow (h : Supplies (narrowSpec M aleph2In_mem isOrdinal_aleph2In) Φ) :
    Supplies (niceNarrow M) Φ :=
  fun β hβ P hP Q h₁ h₂ h₃ ↦ h β hβ P hP Q h₁ h₂ h₃

end TopologyByExample.Forcing.ProperIteration
