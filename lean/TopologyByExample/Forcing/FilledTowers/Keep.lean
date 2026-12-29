/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Order
public import TopologyByExample.Forcing.Iteration.FiniteSupport.ChainCondition
import TopologyByExample.Forcing.FilledTowers.Fills
import TopologyByExample.Forcing.Iteration.FiniteSupport.BoundedPreorder
import TopologyByExample.Forcing.Iteration.FiniteSupport.SouslinTree
import TopologyByExample.Forcing.QSetIteration.Preserve

/-!
# Souslin trees and mixed iterations

Suppose that the product of a ccc poset `T` with each stage up to `η` of the iteration is ccc, and
that the stage `η` uses a tower forcing. Then the product of `T` with the stage `η + 1` is ccc.
For an uncountable family of conditions of length `η + 1` we find a stage `β ≤ η` and an uncountable
family of conditions of length `β`, such that two of the given conditions are compatible if the
corresponding conditions of length `β` are.

So if the free stages of the iteration use `σ`-centred posets, then the iteration keeps every
Souslin tree of the ground model.

This file was written by Claude (Anthropic's AI model) and extended by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel Tower Filling

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {η : ZFSet.{u}}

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
      HasCCC N.carrier (prodPoset (B.poset hβ) T)) (hα : B.Index (insert η η)) :
    HasCCC N.carrier (prodPoset (B.poset hα) T) := by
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
  obtain ⟨ξ, hξ, ξ', hξ', hne, _, -, _, -, ⟨q, hq, s, hs, rfl, hqV, p, hp, hpe⟩,
    ⟨q', hq', s', hs', rfl, hqV', p', hp', hpe'⟩, hc⟩ := (ih β hβ hβη).exists_compat
    (R := fun ξ z ↦ ∃ q ∈ fsDomain N.carrier β, ∃ s ∈ T.P, z = ZFSet.pair q s ∧
      ZFSet.pair ξ q ∈ V ∧ ∃ p ∈ fsDomain N.carrier (insert η η),
        ZFSet.pair ξ (ZFSet.pair p s) ∈ e) (by zfdef) fun γ hγ ↦ by
      obtain ⟨ξ, hξ, q, hq, hγξ, hV⟩ := hVu γ hγ
      obtain ⟨p, hp, s, hs, h⟩ := hval hξ
      exact ⟨ξ, hξ, hγξ, _, ZFSet.pair_mem_prod.mpr ⟨hq, hs⟩, q, hq, s, hs, rfl, hV, p, hp, h⟩
  obtain ⟨hqq, hss⟩ := (prodPoset_compat_iff hq hs hq' hs').mp hc
  obtain ⟨p₁, p₂, hW₁, hW₂, hpp⟩ := h ξ ξ' q q' hne hqV hqV' hqq
  obtain ⟨-, -, s₁, -, h₁⟩ := pair_mem_pairSep.mp hW₁
  obtain ⟨-, -, s₂, -, h₂⟩ := pair_mem_pairSep.mp hW₂
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hfe.2 _ _ _ hpe h₁)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hfe.2 _ _ _ hpe' h₂)
  have hz := (ZFSet.pair_mem_prod.mp (hef.1 hpe)).2
  refine hAn.2 _ hz _ (ZFSet.pair_mem_prod.mp (hef.1 hpe')).2 (fun h ↦ hne ?_)
    ((prodPoset_compat_iff hp hs hp' hs').mpr ⟨hpp, hss⟩)
  exact hei _ hξ _ hξ' _ hz hpe (h ▸ hpe')

/-- At a free stage one can use the chain condition of the earlier product. -/
theorem prod_hasCCC_of_free (T : ForcingPoset N.carrier) (hT : HasCCC N.carrier T)
    (ok : D.Ok N.carrier) (ht : IsTower D B)
    (hs : ∀ β, ∀ hβ : β ∈ aleph2In N.carrier, β ∉ D.T →
      HasCCC N.carrier (prodPoset (B.poset (B.index_lt hβ)) T) →
      (fsFrame N.carrier).StageCCC B.mem B.func T hβ) {α : ZFSet.{u}} (hα : B.Index α) :
    HasCCC N.carrier (prodPoset (B.poset hα) T) := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
    rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
    · exact (fsFrame N.carrier).prod_ccc B.mem B.func T hT _ hα
        fun β _ h ↦ (ZFSet.notMem_empty β h).elim
    · have hβi := B.index_lt hβ
      by_cases hβT : β ∈ D.T
      · refine prod_hasCCC_tower T ok ht hβT (fun γ hγ hγβ ↦ ih γ ?_ hγ) hα
        rcases (B.index_ordinal hγ).mem_trichotomous (B.index_ordinal hβi) with h | rfl | h
        · exact ZFSet.mem_insert_of_mem _ h
        · exact ZFSet.mem_insert _ _
        · exact (ZFSet.mem_irrefl _ (hγβ h)).elim
      · have hc := ih β (ZFSet.mem_insert _ _) hβi
        exact (fsFrame N.carrier).prod_ccc_succ B.mem B.func T hβ hα (hs β hβ hβT hc) hc
    · exact fsIter_prod_hasCCC_limit T B.mem B.func hα h0 hlim
        fun β hβ ↦ ih β hβ (B.index_of_mem hα hβ)

/-- σ-centred orders at free stages give a ccc product with every ccc poset. -/
theorem prod_hasCCC (T : ForcingPoset N.carrier) (hT : HasCCC N.carrier T) (ok : D.Ok N.carrier)
    (ht : IsTower D B)
    (hs : ∀ β, ∀ hβ : β ∈ aleph2In N.carrier, β ∉ D.T →
      ∀ hg : FSStageGood N.carrier β (fsIterLe N.carrier B.f β) (apply B.f β),
      ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
        IsSigmaCentredIn (N.extend _ hK).carrier (fsStagePoset N B.mem B.func (B.index_lt hβ)
          (apply_mem_codomain B.func hβ) hg.1 hK)) {α : ZFSet.{u}} (hα : B.Index α) :
    HasCCC N.carrier (prodPoset (B.poset hα) T) :=
  prod_hasCCC_of_free T hT ok ht
    (fun β hβ hβT _ ↦ (fsFrame N.carrier).stageCCC_of_sigmaCentred B.mem B.func T hβ
      (hs β hβ hβT)) hα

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
  prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree N _ hS hSS
    (prod_hasCCC _ (souslinTreePoset_hasCCC S hS hSS) ok ht hs hα) hG

end TopologyByExample.Forcing.MixedTower
