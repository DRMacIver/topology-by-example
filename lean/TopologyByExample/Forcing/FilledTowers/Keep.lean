/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
public import TopologyByExample.Forcing.FilledTowers.Order
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.OstaszewskiTrees.Reflect
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.QSetIteration.Preserve
import TopologyByExample.Forcing.FilledTowers.Fills

/-!
# Souslin trees and mixed iterations

Suppose that the product of a ccc poset `T` with each stage up to `η` of the iteration is ccc, and
that the stage `η` uses a tower forcing. Then the product of `T` with the stage `η + 1` is ccc.
For an uncountable family of conditions of length `η + 1` we find a stage `β ≤ η` and an uncountable
family of conditions of length `β`, such that two of the given conditions are compatible if the
corresponding conditions of length `β` are.

So if the free stages of the iteration use `σ`-centred posets, then the iteration keeps every
Souslin tree of the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel CccPrecaliber Tower Filling

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {η : ZFSet.{u}}

/-- Among uncountably many indexed conditions of a ccc poset, two with different indices are
compatible. -/
theorem exists_compat_of_hasCCC {Q : ForcingPoset N.carrier} (hQ : HasCCC N.carrier Q)
    {I : ZFSet.{u}} (hI : I ∈ N.carrier) (hIu : ¬ IsCountableIn N.carrier I)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N.carrier R)
    (h : ∀ ξ ∈ I, ∃ z ∈ Q.P, R ξ z) :
    ∃ ξ ∈ I, ∃ ξ' ∈ I, ξ ≠ ξ' ∧ ∃ z z', R ξ z ∧ R ξ' z' ∧ Q.Compat z z' := by
  by_contra! hno
  obtain ⟨g, hg, hgf, hgR⟩ := exists_selector_of_definable hI Q.P_mem hR h
  have hgi := isFunction_of_isFunc hgf
  have key {ξ ξ' : ZFSet.{u}} (hξ : ξ ∈ I) (hξ' : ξ' ∈ I)
      (hc : Q.Compat (apply g ξ) (apply g ξ')) : ξ = ξ' := by
    by_contra hne
    exact hno ξ hξ ξ' hξ' hne _ _ (hgR ξ hξ) (hgR ξ' hξ') hc
  have hran {z : ZFSet.{u}} (hz : z ∈ ran g) : ∃ ξ ∈ I, apply g ξ = z := by
    obtain ⟨ξ, h⟩ := mem_ran.mp hz
    exact ⟨ξ, (ZFSet.pair_mem_prod.mp (hgf.1 h)).1, apply_eq_of_mem hgi h⟩
  have hrc := hQ _ (ran_mem hg) ⟨fun z hz ↦ by
      obtain ⟨ξ, hξ, rfl⟩ := hran hz
      exact apply_mem_codomain hgf hξ, fun z hz z' hz' hne hc ↦ by
      obtain ⟨ξ, hξ, rfl⟩ := hran hz
      obtain ⟨ξ', hξ', rfl⟩ := hran hz'
      exact hne (key hξ hξ' hc ▸ rfl)⟩
  refine hIu (isCountableIn_of_injective (R := fun z ξ ↦ ZFSet.pair ξ z ∈ g) hI (ran_mem hg) hrc
    (by zfdef) (fun ξ hξ ↦ ?_) fun z hz ξ hξ ξ' hξ' h h' ↦ key hξ hξ' ?_)
  · have h := pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hξ)
    exact ⟨_, mem_ran.mpr ⟨ξ, h⟩, h⟩
  · rw [apply_eq_of_mem hgi h, apply_eq_of_mem hgi h']
    have hzP := (ZFSet.pair_mem_prod.mp (hgf.1 h)).2
    exact ⟨z, hzP, Q.le_refl z hzP, Q.le_refl z hzP⟩

/-- The case of two conditions in `exists_amalgam_family`. -/
theorem exists_amalgam_pairs (ok : D.Ok N.carrier) (ht : IsTower D B) (hηT : η ∈ D.T)
    (hα : B.Index (insert η η)) {W : ZFSet.{u}} (hW : W ∈ N.carrier)
    (hu : ∀ γ ∈ aleph1In N.carrier, ∃ ξ ∈ aleph1In N.carrier,
      ∃ p ∈ fsDomain N.carrier (insert η η), γ ∈ ξ ∧ ZFSet.pair ξ p ∈ W) :
    ∃ β, ∃ hβ : B.Index β, β ⊆ η ∧ ∃ V ∈ N.carrier,
      (∀ γ ∈ aleph1In N.carrier, ∃ ξ ∈ aleph1In N.carrier, ∃ q ∈ fsDomain N.carrier β,
        γ ∈ ξ ∧ ZFSet.pair ξ q ∈ V) ∧
      ∀ ξ ξ' q q', ξ ≠ ξ' → ZFSet.pair ξ q ∈ V → ZFSet.pair ξ' q' ∈ V →
        (B.poset hβ).Compat q q' →
        ∃ p p', ZFSet.pair ξ p ∈ W ∧ ZFSet.pair ξ' p' ∈ W ∧ (B.poset hα).Compat p p' := by
  obtain ⟨β, hβ, hβη, V, hV, -, hVu, h⟩ := exists_amalgam_family (B := B) ok ht hηT hW hu
  refine ⟨β, hβ, hβη, V, hV, hVu, fun ξ ξ' q q' hne hq hq' ⟨r, hr, h1, h2⟩ ↦ ?_⟩
  have h01 {v : ℕ} (hv : v < 2) : v = 0 ∨ v = 1 := by omega
  obtain ⟨t, ht, h⟩ := h 2 two_pos (fun v ↦ if v = 0 then ξ else ξ')
    (fun v ↦ if v = 0 then q else q') (fun v hv v' hv' hvv ↦ by
      rcases h01 hv with rfl | rfl <;> rcases h01 hv' with rfl | rfl
      exacts [(hvv rfl).elim, hne, hne.symm, (hvv rfl).elim]) (fun v hv ↦ by
      rcases h01 hv with rfl | rfl
      exacts [hq, hq']) r hr (fun v hv ↦ by
      rcases h01 hv with rfl | rfl
      exacts [h1, h2])
  obtain ⟨p, -, hW, ht₁⟩ := h 0 two_pos
  obtain ⟨p', -, hW', ht₂⟩ := h 1 one_lt_two
  exact ⟨p, p', hW, hW', t, ht, ht₁, ht₂⟩

/-- A stage in `D.T` keeps the product of the iteration with a ccc poset ccc. -/
theorem prod_hasCCC_tower (T : ForcingPoset N.carrier) (ok : D.Ok N.carrier) (ht : IsTower D B)
    (hηT : η ∈ D.T) (ih : ∀ β, ∀ hβ : B.Index β, β ⊆ η →
      HasCCC N.carrier (b3ProdPoset (B.poset hβ) T)) (hα : B.Index (insert η η)) :
    HasCCC N.carrier (b3ProdPoset (B.poset hα) T) := by
  intro A hA hAn
  by_contra hAu
  obtain ⟨e, he, hef, hei⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hAu
  have hO : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hP : fsDomain N.carrier (insert η η) ∈ N.carrier := fsDomain_mem (B.index_mem hα)
  have hT := T.P_mem
  have hfe := isFunction_of_isFunc hef
  have hval {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N.carrier) :
      ∃ p ∈ fsDomain N.carrier (insert η η), ∃ s ∈ T.P, ZFSet.pair ξ (ZFSet.pair p s) ∈ e := by
    have h := pair_apply_mem hfe ((dom_eq_of_isFunc hef).symm ▸ hξ)
    obtain ⟨p, hp, s, hs, hz⟩ := ZFSet.mem_prod.mp (hAn.1 (apply_mem_codomain hef hξ))
    exact ⟨p, hp, s, hs, hz ▸ h⟩
  have hW : Definable2 N.carrier fun ξ p ↦ ∃ s ∈ T.P, ZFSet.pair ξ (ZFSet.pair p s) ∈ e := by
    zfdef
  obtain ⟨β, hβ, hβη, V, hV, hVu, h⟩ := exists_amalgam_pairs ok ht hηT hα
    (pairSep_mem hW hO hP) fun γ hγ ↦ by
      have hξ : insert γ γ ∈ aleph1In N.carrier := isLimitOrdinal_aleph1In.2.2 γ hγ
      obtain ⟨p, hp, h⟩ := hval hξ
      exact ⟨_, hξ, p, hp, ZFSet.mem_insert _ _, pair_mem_pairSep.mpr ⟨hξ, hp, h⟩⟩
  have hPβ : fsDomain N.carrier β ∈ N.carrier := fsDomain_mem (B.index_mem hβ)
  -- the corresponding members of the product with the stage `β`
  have hId : Definable1 N.carrier fun ξ ↦ ∃ q ∈ fsDomain N.carrier β, ZFSet.pair ξ q ∈ V := by
    zfdef
  have hI := sep_mem_of_definable hId hO
  obtain ⟨ξ, hξ, ξ', hξ', hne, z, z', ⟨q, hq, s, hs, rfl, hqV, p, hp, hpe⟩,
    ⟨q', hq', s', hs', rfl, hqV', p', hp', hpe'⟩, hc⟩ := exists_compat_of_hasCCC (ih β hβ hβη) hI
    (SubOstaszewski.not_isCountableIn_of_unbounded hI ZFSet.sep_subset fun γ hγ ↦
      let ⟨ξ, hξ, q, hq, hγξ, h⟩ := hVu γ hγ
      ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, q, hq, h⟩, hγξ⟩)
    (R := fun ξ z ↦ ∃ q ∈ fsDomain N.carrier β, ∃ s ∈ T.P, z = ZFSet.pair q s ∧
      ZFSet.pair ξ q ∈ V ∧ ∃ p ∈ fsDomain N.carrier (insert η η),
        ZFSet.pair ξ (ZFSet.pair p s) ∈ e) (by zfdef) fun ξ hξ ↦ by
      obtain ⟨hξ, q, hq, hV⟩ := ZFSet.mem_sep.mp hξ
      obtain ⟨p, hp, s, hs, h⟩ := hval hξ
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hq, hs⟩, q, hq, s, hs, rfl, hV, p, hp, h⟩
  obtain ⟨hqq, hss⟩ := (b3ProdPoset_compat_iff hq hs hq' hs').mp hc
  obtain ⟨p₁, p₂, hW₁, hW₂, hpp⟩ := h ξ ξ' q q' hne hqV hqV' hqq
  obtain ⟨-, -, s₁, -, h₁⟩ := pair_mem_pairSep.mp hW₁
  obtain ⟨-, -, s₂, -, h₂⟩ := pair_mem_pairSep.mp hW₂
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hfe.2 _ _ _ hpe h₁)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hfe.2 _ _ _ hpe' h₂)
  have hz := (ZFSet.pair_mem_prod.mp (hef.1 hpe)).2
  refine hAn.2 _ hz _ (ZFSet.pair_mem_prod.mp (hef.1 hpe')).2 (fun h ↦ hne ?_)
    ((b3ProdPoset_compat_iff hp hs hp' hs').mpr ⟨hpp, hss⟩)
  exact hei _ (ZFSet.mem_sep.mp hξ).1 _ (ZFSet.mem_sep.mp hξ').1 _ hz hpe (h ▸ hpe')

/-- If the free stages of the iteration use `σ`-centred posets, then the product of each stage with
a ccc poset is ccc. -/
theorem prod_hasCCC (T : ForcingPoset N.carrier) (hT : HasCCC N.carrier T) (ok : D.Ok N.carrier)
    (ht : IsTower D B)
    (hs : ∀ β, ∀ hβ : β ∈ aleph2In N.carrier, β ∉ D.T →
      ∀ hg : FSStageGood N.carrier β (fsIterLe N.carrier B.f β) (apply B.f β),
      ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
        IsSigmaCentredIn (N.extend _ hK).carrier (fsStagePoset N B.mem B.func (B.index_lt hβ)
          (apply_mem_codomain B.func hβ) hg.1 hK)) {α : ZFSet.{u}} (hα : B.Index α) :
    HasCCC N.carrier (b3ProdPoset (B.poset hα) T) := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
    rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
    · let P := B.poset hα
      have hP : IsSigmaCentredIn N.carrier P := by
        refine ⟨{P.P}, singleton_mem P.P_mem, isCountableIn_of_isFiniteIn (singleton_mem P.P_mem)
          (isFiniteIn_insert P.P_mem (empty_mem N.carrier) isFiniteIn_empty), fun C hC ↦ ?_,
          fun p hp ↦ ⟨P.P, ZFSet.mem_singleton.mpr rfl, hp⟩⟩
        rw [ZFSet.mem_singleton.mp hC]
        refine ⟨fun _ h ↦ h, fun F _ hF _ ↦ ⟨∅, P.one_mem_P, fun p hp ↦ ?_⟩⟩
        obtain rfl : p = ∅ := (ZFSet.eq_empty _).mpr fun z hz ↦ by
          obtain ⟨γ, hγ, -⟩ := ZFSet.mem_prod.mp
            (((mem_fsDomain (empty_mem N.carrier)).mp (hF hp)).2.1 hz)
          exact ZFSet.notMem_empty _ hγ
        exact P.le_refl _ P.one_mem_P
      exact b3_prod_hasCCC_of_sigmaCentred P T hP hT
    · have hβi := B.index_lt hβ
      by_cases hβT : β ∈ D.T
      · refine prod_hasCCC_tower T ok ht hβT (fun γ hγ hγβ ↦ ih γ ?_ hγ) hα
        rcases (B.index_ordinal hγ).mem_trichotomous (B.index_ordinal hβi) with h | rfl | h
        · exact ZFSet.mem_insert_of_mem _ h
        · exact ZFSet.mem_insert _ _
        · exact (ZFSet.mem_irrefl _ (hγβ h)).elim
      · exact b3_fsIter_prod_hasCCC_succ N T B.mem B.func hβ hα (ih β (ZFSet.mem_insert _ _) hβi)
          (hs β hβ hβT)
    · exact b3_fsIter_prod_hasCCC_limit T B.mem B.func hα h0 hlim fun β hβ ↦ ih β hβ _

/-- If the free stages of the iteration use `σ`-centred posets, then every Souslin tree of the
ground model is a Souslin tree in the extension by each stage. -/
theorem keeps_souslin (ok : D.Ok N.carrier) (ht : IsTower D B)
    (hs : ∀ β, ∀ hβ : β ∈ aleph2In N.carrier, β ∉ D.T →
      ∀ hg : FSStageGood N.carrier β (fsIterLe N.carrier B.f β) (apply B.f β),
      ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
        IsSigmaCentredIn (N.extend _ hK).carrier (fsStagePoset N B.mem B.func (B.index_lt hβ)
          (apply_mem_codomain B.func hβ) hg.1 hK)) {α S : ZFSet.{u}} (hα : B.Index α)
    (hS : S ∈ N.carrier) (hSS : IsBinarySouslinTreeIn N.carrier S) {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset hα) G) : IsBinarySouslinTreeIn (N.extend _ hG).carrier S :=
  b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree N _ hS hSS
    (prod_hasCCC _ (b3SouslinTreePoset_hasCCC S hS hSS) ok ht hs hα) hG

end TopologyByExample.Forcing.MixedTower
