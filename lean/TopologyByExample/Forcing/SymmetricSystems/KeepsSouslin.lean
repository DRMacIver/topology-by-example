/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Hereditary
public import TopologyByExample.Forcing.SymmetricSystems.Isomorphism
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# The forcing with symmetric systems keeps the Souslin tree

* `exists_top_model`: every condition has an extension which contains the model of a submodel with
  given elements.
* `symPoset_keeps_souslin`: if the ccc poset of the data is a Souslin tree, then the forcing with
  symmetric systems keeps the Souslin tree.

Let `A` be a name for an antichain of the tree. By the main lemma, a condition which contains the
model of a submodel `K` with `A ∈ K` forces that `A` is a subset of `K`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.SymmetricSystems

open Forcing TransitiveModel PPointLimit ProperIteration Sys

/-- Every condition has an extension which contains the model of a submodel with given elements. -/
theorem exists_top_model {V : Set ZFSet.{u}} [TransitiveModel V] {E : Sys V}
    {p : Finset (Elt E)} (hp : IsCondition E.system p) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ V) :
    ∃ θ K, Good E θ K ∧ (∀ x ∈ l, x ∈ K) ∧ E.param ∈ K ∧ ∃ N : Elt E,
    N.carrier = K ∩ PartitionForcing.Small V ∧
      ∃ q, N ∈ q ∧ IsCondition E.system q ∧ Below E.system q p := by
  have hpV : codes p ∈ V := trans E.conds_mem (codes_mem_conds.mpr hp)
  obtain ⟨θ, K, hK, hlK⟩ := TreePoset.exists_model_list (codes p :: E.param :: l) fun x hx ↦ by
    obtain rfl | rfl | hx := by simpa using hx
    exacts [hpV, E.param_mem, hl x hx]
  have hT : E.param ∈ K := hlK _ (by simp)
  have hG := good_of_param hK hT
  obtain ⟨i, hi, hok⟩ := E.ok_ex _ hG.isModel.height_mem
  let N : Elt E := ⟨_, i, hG.isModel, hi⟩
  obtain ⟨q, hq⟩ := hp.exists_top (N := N) hok fun X hX ↦ hG.mem_of_codes (hlK _ (by simp)) hX
  exact ⟨θ, K, hG, fun x hx ↦ hlK x (by simp [hx]), hT, N, rfl, q, hq⟩

variable {M : CTM.{u}} {E : Sys M.carrier} {T : ZFSet.{u}} (hTM : T ∈ M.carrier)
  (hT : IsBinarySouslinTreeIn M.carrier T)

/-- The forcing with symmetric systems keeps `ℵ₁`. -/
theorem symPoset_aleph1In_eq {G : Set ZFSet.{u}} (hG : IsGeneric (symPoset E) G) :
    aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
  proper_preserves_aleph1 M _ (isPicIn_symPoset E).proper hG

/-- **The forcing with symmetric systems keeps the Souslin tree.** -/
theorem symPoset_keeps_souslin (hS : E.S = souslinTreePoset T hTM hT) {G : Set ZFSet.{u}}
    (hG : IsGeneric (symPoset E) G) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier T := by
  have h1 := symPoset_aleph1In_eq hG
  refine ⟨h1 ▸ hT.1, hT.2.1, hT.2.2.1, hT.2.2.2.1, h1 ▸ hT.2.2.2.2.1, fun A hA hAT hanti ↦ ?_⟩
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hSP : E.S.P = T := by rw [hS]; rfl
  obtain ⟨F, hF, hmono, htruth⟩ := exists_decisions M (symPoset E) hG hA hTM
  have hPM := (symPoset E).P_mem
  have hLM := (symPoset E).le_mem
  -- a condition below which no condition decides two comparable nodes
  let D₀ := ZFSet.sep (fun p ↦ (∃ a ∈ T, ∃ b ∈ T, a ≠ b ∧ a ⊆ b ∧ ZFSet.pair p a ∈ F ∧
    ZFSet.pair p b ∈ F) ∨ ∀ q ∈ (symPoset E).P, ZFSet.pair q p ∈ (symPoset E).le →
      ¬∃ a ∈ T, ∃ b ∈ T, a ≠ b ∧ a ⊆ b ∧ ZFSet.pair q a ∈ F ∧ ZFSet.pair q b ∈ F) (symPoset E).P
  have hD₀ : D₀ ∈ M.carrier := sep_mem_of_definable (by zfdef) hPM
  obtain ⟨p₀, hp₀G, hp₀⟩ := hG.meets_dense D₀ hD₀ fun p hp ↦ by
    by_cases h : ∃ q ∈ (symPoset E).P, ZFSet.pair q p ∈ (symPoset E).le ∧
      ∃ a ∈ T, ∃ b ∈ T, a ≠ b ∧ a ⊆ b ∧ ZFSet.pair q a ∈ F ∧ ZFSet.pair q b ∈ F
    · obtain ⟨q, hq, hqp, h⟩ := h
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl h⟩, hqp⟩
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun q hq hqp h' ↦ h ⟨q, hq, hqp, h'⟩⟩,
        (symPoset E).le_refl p hp⟩
  have hno (v a b) (hv : (symPoset E).Le v p₀) (ha : a ∈ T) (hb : b ∈ T) (hab : a ⊆ b)
      (hva : ZFSet.pair v a ∈ F) (hvb : ZFSet.pair v b ∈ F) : a = b := by
    by_contra hne
    obtain ⟨-, ⟨a', ha', b', hb', hne', hab', h₁, h₂⟩ | h⟩ := ZFSet.mem_sep.mp hp₀
    · exact hanti a' ((htruth _ ha').mpr ⟨_, hp₀G, h₁⟩) b' ((htruth _ hb').mpr ⟨_, hp₀G, h₂⟩)
        hne' hab'
    · exact h v hv.mem_left hv ⟨a, ha, b, hb, hne, hab, hva, hvb⟩
  -- the conditions which decide a countable bound for the antichain
  let D := ZFSet.sep (fun p ↦ ∃ c ∈ powersetIn M.carrier T, IsCountableIn M.carrier c ∧
    ∀ r ∈ (symPoset E).P, ZFSet.pair r p ∈ (symPoset E).le → ∀ a ∈ T, ZFSet.pair r a ∈ F → a ∈ c)
      (symPoset E).P
  have hpow := powersetIn_mem hTM
  have hcd := definable1_isCountableIn (M := M.carrier)
  have hD : D ∈ M.carrier := sep_mem_of_definable (by zfdef [hcd]) hPM
  suffices hdense : ∀ p ∈ (symPoset E).P, (symPoset E).Le p p₀ →
      ∃ q ∈ (symPoset E).P, (symPoset E).Le q p ∧ q ∈ D by
    obtain ⟨p, hpG, hpD, -⟩ := hG.meets_definable_denseBelow hp₀G (Q := (· ∈ D)) (by zfdef) hdense
    obtain ⟨-, c, hc, hcc, h⟩ := ZFSet.mem_sep.mp hpD
    refine isCountableIn_of_subset hA (hsub (TransitiveModel.trans hpow hc)) (fun a ha ↦ ?_)
      (let ⟨f, hf, h⟩ := hcc; ⟨f, hsub hf, h⟩)
    obtain ⟨r, hr, hra⟩ := (htruth a (hAT ha)).mp ha
    obtain ⟨v, hv, hvr, hvp⟩ := hG.directed hr hpG
    exact h v (hG.subset hv) hvp a (hAT ha) (hmono _ _ _ hvr hra)
  intro p hpP hpp₀
  obtain ⟨p, hp, rfl⟩ := mem_symPoset.mp hpP
  let F' := ZFSet.sep (fun z ↦ ∃ q ∈ E.conds, ∃ a ∈ T, z = ZFSet.pair q a ∧
    ZFSet.pair (ZFSet.pair q E.param) a ∈ F) (ZFSet.prod E.conds T)
  have hcM := E.conds_mem
  have hparM := E.param_mem
  have hF' : F' ∈ M.carrier := sep_mem_of_definable (by zfdef) (prod_mem hcM hTM)
  have hF'i {q : Finset (Elt E)} {a : ZFSet.{u}} (hq : IsCondition E.system q) (ha : a ∈ T) :
      ZFSet.pair (codes q) a ∈ F' ↔ ZFSet.pair (ZFSet.pair (codes q) E.param) a ∈ F := by
    refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨codes_mem_conds.mpr hq, ha⟩, _, codes_mem_conds.mpr hq, a, ha, rfl, h⟩⟩
    obtain ⟨-, _, -, _, -, he, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  obtain ⟨θ, K, hK, hlK, -, N, hNK, q, hNq, hq, hqp⟩ :=
    exists_top_model hp [F'] (by simpa using hF')
  have hF'K : F' ∈ K := hlK _ (by simp)
  have hqP : ZFSet.pair (codes q) E.param ∈ (symPoset E).P := mem_symPoset.mpr ⟨q, hq, rfl⟩
  have hKM : K ∈ M.carrier := hK.elem.1
  have hKc : IsCountableIn M.carrier K := hK.elem.2.1
  refine ⟨ZFSet.pair (codes q) E.param, hqP, symPoset_le.mpr ⟨hq, hp, hqp⟩, ZFSet.mem_sep.mpr
    ⟨hqP, K ∩ T, (mem_powersetIn hTM).mpr ⟨inter_mem hKM hTM, fun x hx ↦ (ZFSet.mem_inter.mp hx).2⟩,
      isCountableIn_of_subset (inter_mem hKM hTM) hKM (fun x hx ↦ (ZFSet.mem_inter.mp hx).1) hKc,
      fun r hrP hrq a ha hra ↦ ZFSet.mem_inter.mpr ⟨?_, ha⟩⟩⟩
  obtain ⟨r, hr, rfl⟩ := mem_symPoset.mp hrP
  have hrq' := (symPoset_le.mp hrq).2.2
  have haS : a ∈ E.S.P := hSP ▸ ha
  obtain ⟨q', hq', -, s, hsK, hsS, hsF, hcomp, v, hv, hvr, hvq'⟩ :=
    main_lemma hK hF'K hr (hrq'.subset hNq) hNK haS ((hF'i hr ha).mpr hra)
  have hsT : s ∈ T := hSP ▸ hsS
  have hvrl := symPoset_le.mpr ⟨hv, hr, hvr⟩
  have hv₀ := (hvrl.trans hrq).trans ((symPoset_le.mpr ⟨hq, hp, hqp⟩).trans hpp₀)
  have hva := hmono _ _ _ hvrl hra
  have hvs := hmono _ _ _ (symPoset_le.mpr ⟨hv, hq', hvq'⟩) ((hF'i hq' hsT).mp hsF)
  rw [hS] at hcomp
  obtain h | h := souslin_compat_comparable hTM hT hcomp
  · exact hno _ s a hv₀ hsT ha h hvs hva ▸ hsK
  · exact hno _ a s hv₀ ha hsT h hva hvs ▸ hsK

end TopologyByExample.SymmetricSystems
