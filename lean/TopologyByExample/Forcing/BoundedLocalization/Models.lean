/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.ProperPreservation.Model
public import TopologyByExample.Forcing.BoundedLocalization.Internal
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.ProperIteration.CH
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperPreservation.OneStep
import TopologyByExample.Forcing.TreeIteration.Laver
import TopologyByExample.Forcing.TreeIteration.Miller

/-!
# Bounded localisation in extensions with the Laver property

Consider a countable support iteration of length `ω₂` over a model of the continuum hypothesis, all
of whose iterands have the Laver property. A given bound belongs to the model of an intermediate
stage. This model satisfies the continuum hypothesis, so it has only `ℵ₁` slaloms, and by the Laver
property of the rest of the iteration they capture all functions of the last model below the bound.
So bounded localisation by `ℵ₁` slaloms holds in the last model. This applies to the iterations of
Laver, Mathias, Miller and Sacks forcing, and to those which alternate them with the poset of
countable trees which destroys Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel PPointLimit PartitionForcing ProperIteration

section Ground

variable {L V W : Set ZFSet.{u}} [TransitiveModel L] [TransitiveModel V] [TransitiveModel W]

/-- Under the Laver property over a model of the continuum hypothesis, the functions below a bound
of the smaller model are captured by `ℵ₁` slaloms. -/
theorem Localizes.exists_family (hVW : V ⊆ W) (h : Localizes L V W) (hLV : L ⊆ V)
    (hCH : CHIn V) (h1 : aleph1In W = aleph1In V) {γ r : ZFSet.{u}}
    (hγ : Width L (fun n ↦ n + 1) γ) (hr : r ∈ omegaFunsIn V) :
    ∃ F ∈ W, HasInjectionIn W F (aleph1In W) ∧
      (∀ T ∈ F, ∀ n ∈ ZFSet.omega, ∀ a ∈ W, a ⊆ ZFSet.omega → (∀ k ∈ a, ZFSet.pair n k ∈ T) →
        HasInjectionIn W a (apply γ n)) ∧
      ∀ g ∈ omegaFunsIn W, (∀ n ∈ ZFSet.omega, apply g n ⊆ apply r n) →
        ∃ T ∈ F, ∀ n ∈ ZFSet.omega, ZFSet.pair n (apply g n) ∈ T := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hww := prod_mem hω hω
  have hP := powersetIn_mem hww
  have hγV : Width V (fun n ↦ n + 1) γ := ⟨hLV hγ.mem, hγ.func, hγ.val⟩
  have hS := definable_slim hγV hω
  have hF := sep_mem_of_definable hS hP
  obtain ⟨i, hi, hinj⟩ := hasInjectionIn_trans hF hP aleph1In_mem
    (hasInjectionIn_of_subset hF ZFSet.sep_subset) (hasInjectionIn_trans hP (powersetIn_mem hω)
      aleph1In_mem (hasInjectionIn_powersetIn_of_hasInjectionIn hww hω
        hasInjectionIn_omega_prod_omega) hCH)
  refine ⟨_, hVW hF, ⟨i, hVW hi, h1 ▸ hinj⟩, fun T hT n hn a ha _ hak ↦ ?_, fun g hg hgr ↦ ?_⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [apply_eq_of_mem (isFunction_of_isFunc hγ.func) (hγ.val n)]
    refine (hasInjectionIn_iff_size ha (TransitiveModel.trans omega_mem (zfNat_mem_omega _))
      (size_zfNat _ ▸ ENat.natCast_ne_top _)).mpr ?_
    rw [size_zfNat]
    exact (Set.encard_le_encard fun k hk ↦ hak k hk).trans ((ZFSet.mem_sep.mp hT).2.bound n)
  · obtain ⟨hrV, hrf⟩ := mem_omegaFunsIn.mp hr
    obtain ⟨hgW, hgf⟩ := mem_omegaFunsIn.mp hg
    have hri := isFunction_of_isFunc hrf
    have hgi := isFunction_of_isFunc hgf
    let B := ZFSet.pairSep (fun n k ↦ ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair n m ∈ r ∧ k ⊆ m)
      ZFSet.omega ZFSet.omega
    have hB : B ∈ V := pairSep_mem (by zfdef) hω hω
    have hBs : B ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := fun z hz ↦ by
      obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
    have hrn {n} (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair n (apply r n) ∈ r :=
      pair_apply_mem hri ((dom_eq_of_isFunc hrf).symm ▸ hn)
    have hgn {n} (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair n (apply g n) ∈ g :=
      pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hn)
    obtain ⟨S, hS', hgS⟩ := h _ γ hγ (fun k ↦ ⟨k, fun n hn ↦ by omega⟩) (fun n ↦ by omega) _
      omega_mem B hB hBs (fun n ↦ by
        obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain hrf (zfNat_mem_omega n))
        refine ((Set.finite_le_nat m).image zfNat).subset fun k hk ↦ ?_
        obtain ⟨_, -, _, hk, heq, l, -, hl, hkl⟩ := ZFSet.mem_pairSep.mp hk
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
        rw [← apply_eq_of_mem hri hl, hm] at hkl
        exact ⟨k, zfNat_subset_iff.mp hkl, rfl⟩) g hgW hgf fun z hz ↦ by
        obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
        exact ZFSet.mem_pairSep.mpr ⟨n, hn, y, hy, rfl, _, apply_mem_codomain hrf hn, hrn hn,
          apply_eq_of_mem hgi hz ▸ hgr n hn⟩
    exact ⟨S, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hww).mpr ⟨hS'.mem, hS'.sub⟩, hS'⟩,
      fun n hn ↦ hgS (hgn hn)⟩

end Ground

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- **Localisation in iterations.** Over a model of the continuum hypothesis, let the iterands of a
countable support iteration of length `ω₂` satisfy the isomorphism condition and have the Laver
property. Then bounded localisation by `ℵ₁` slaloms holds in the last model. -/
theorem AllLaver.boundedLocalizationIn (hS : AllLaver S) (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    BoundedLocalizationIn (M.extend _ hG).carrier := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hww := prod_mem hω hω
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨γ, hγ⟩ : ∃ γ, Width M.carrier (fun n ↦ n + 1) γ :=
    exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
      ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩
  refine ⟨γ, mem_omegaFunsIn.mpr ⟨hsub hγ.mem, hγ.func⟩, fun r hr ↦ ?_⟩
  obtain ⟨hrG, hrf⟩ := mem_omegaFunsIn.mp hr
  obtain ⟨β, hβ, hrβ⟩ := exists_stage_of_subset (hAll.aleph2CC hCH) hG hww
    (hasInjectionIn_trans hww hω aleph1In_mem hasInjectionIn_omega_prod_omega
      (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1))) hrG hrf.1
  replace hrβ := hrβ β hβ fun _ h ↦ h
  have hK := generic_upTo hG hβ
  have : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
  have hloc : Localizes M.carrier (M.extend _ hK).carrier (M.extend _ hG).carrier :=
    laver_iteration hAll.proper hS _ (ZFSet.mem_insert _ _) β (ZFSet.mem_insert_of_mem _ hβ)
      (isOrdinal_aleph2In.isTransitive _ hβ) G hG
  exact hloc.exists_family (upTo_subset hG hβ) (subset_genericExtension _ hK.one_mem)
    (ProperIteration.csIter_ch S hCH hAll hβ hK)
    ((iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG).trans
      (iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK).symm) hγ
    (mem_omegaFunsIn.mpr ⟨hrβ, hrf⟩)

/-- Sacks forcing has the Laver property. -/
theorem hasLaverProperty_sacks {V : Set ZFSet.{u}} [TransitiveModel V] :
    HasLaverProperty (sacksPoset V) :=
  let _ := sacksTreeIteration.{u}
  hasLaverProperty_poset

/-- The Sacks iterand has the Laver property. -/
theorem supplies_sacks_hasLaverProperty :
    Supplies (sacksIterSpec M) fun _ Q ↦ HasLaverProperty Q :=
  supplies_sacks.mono fun _ _ h ↦ h ▸ hasLaverProperty_sacks

/-- Bounded localisation holds in the extension by the iteration of a tree forcing. -/
private theorem boundedLocalizationIn_tree (I : TreeIteration.{u})
    (hI : ∀ (N : Set ZFSet.{u}) [TransitiveModel N], IsPicIn N (I.poset N)) (hCH : CHIn M.carrier)
    (hG : IsGeneric (csIterPoset M (I.spec M) (ZFSet.mem_insert _ _)) G) :
    BoundedLocalizationIn (M.extend _ hG).carrier := by
  refine AllLaver.boundedLocalizationIn (fun γ hγ K hK ↦ ?_) (fun γ hγ K hK ↦ ?_) hCH hG
  · have : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
    have he := I.eval M hγ hK
    exact he ▸ hasLaverProperty_poset
  · have : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
    have he := I.eval M hγ hK
    exact he ▸ hI _

/-- Bounded localisation by `ℵ₁` slaloms holds in the Laver model. -/
theorem boundedLocalizationIn_laver (hCH : CHIn M.carrier)
    (hG : IsGeneric (laverIterPoset M) G) : BoundedLocalizationIn (M.extend _ hG).carrier :=
  boundedLocalizationIn_tree laverTreeIteration (fun _ _ ↦ isPicIn_laver) hCH hG

/-- Bounded localisation by `ℵ₁` slaloms holds in the Mathias model. -/
theorem boundedLocalizationIn_mathias (hCH : CHIn M.carrier)
    (hG : IsGeneric (mathiasIterPoset M) G) : BoundedLocalizationIn (M.extend _ hG).carrier :=
  boundedLocalizationIn_tree mathiasTreeIteration (fun _ _ ↦ isPicIn_mathias) hCH hG

/-- Bounded localisation by `ℵ₁` slaloms holds in the Miller model. -/
theorem boundedLocalizationIn_miller (hCH : CHIn M.carrier)
    (hG : IsGeneric (millerIterPoset M) G) : BoundedLocalizationIn (M.extend _ hG).carrier :=
  boundedLocalizationIn_tree millerTreeIteration (fun _ _ ↦ isPicIn_miller) hCH hG

/-- Bounded localisation by `ℵ₁` slaloms holds in the Sacks model. -/
theorem boundedLocalizationIn_sacks (hCH : CHIn M.carrier)
    (hG : IsGeneric (sacksIterPoset M) G) : BoundedLocalizationIn (M.extend _ hG).carrier :=
  boundedLocalizationIn_tree sacksTreeIteration (fun _ _ ↦ isPicIn_sacks) hCH hG

/-- Alternating a poset with the Laver property, such as Laver, Mathias, Miller or Sacks forcing,
with the tree poset gives bounded localisation by `ℵ₁` slaloms. -/
theorem boundedLocalizationIn_alternate_treePoset {A : CSIterSpec M (aleph2In M.carrier)}
    (hκ : aleph2In M.carrier ∈ M.carrier) (ho : ZFSet.IsOrdinal (aleph2In M.carrier))
    (hCH : CHIn M.carrier) (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hAL : Supplies A fun _ Q ↦ HasLaverProperty Q)
    (hG : IsGeneric (csIterPoset M (alternate A (TreePoset.iterSpec M hκ ho))
      (ZFSet.mem_insert _ _)) G) :
    BoundedLocalizationIn (M.extend _ hG).carrier :=
  (allLaver_alternate hAL (supplies_treePoset_hasLaverProperty hκ ho)).boundedLocalizationIn
    (allPic_alternate hA (supplies_treePoset_isPicIn hκ ho)) hCH hG

end TopologyByExample.Forcing.ProperPreservation
