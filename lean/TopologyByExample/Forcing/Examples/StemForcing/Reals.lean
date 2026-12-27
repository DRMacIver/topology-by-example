/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Splitting
public import TopologyByExample.Forcing.Examples.StemForcing.Book
import TopologyByExample.Forcing.Iteration.CaptureFamilies
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The reals added by the iteration of the stem forcings

A generic filter of the product of Mathias forcing with an ultrafilter and Hechler forcing gives an
infinite set of natural numbers which is split by no set of the ground model and a function which
dominates the functions of the ground model (`exists_stem_reals`). Hence the splitting number and
the bounding number are larger than `ℵ₁` after the iteration of length `ω₂`.

* `IsStemIteration.not_splittingNumberEqAleph1In`: `𝔰 > ℵ₁`.
* `IsStemIteration.not_boundingNumberEqAleph1In`: `𝔟 > ℵ₁`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- **The generic reals.** The stems of the conditions in a generic filter `H` give an infinite set
`x` of natural numbers and a function `d` from `ω` to `ω`. Every set of natural numbers of the model
`N` contains or misses almost all of `x`, and `d` dominates the functions of `N`. -/
theorem exists_stem_reals {M N V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    [TransitiveModel V] (hMN : M ⊆ N) (hMV : M ⊆ V) {e R H : ZFSet.{u}} (he : e ∈ M)
    (hef : ZFSet.IsFunc (aleph1In M) (ZFSet.prod (ZFSet.prod (finSubsetsIn M ZFSet.omega)
      (finSeqs ZFSet.omega)) (aleph1In M)) e) (hR : R ∈ N)
    (h : IsStemPreorder N (aleph1In M) (finSubsetsIn M ZFSet.omega) e R) (hH : H ∈ V)
    (hHW : H ⊆ aleph1In M)
    (hdir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R)
    (hdense : ∀ D ∈ N, (∀ ξ ∈ aleph1In M, ∃ η ∈ D, η ∈ aleph1In M ∧ ZFSet.pair η ξ ∈ R) →
      ∃ ξ ∈ H, ξ ∈ D) :
    ∃ x ∈ V, ∃ d ∈ V, IsInfiniteSubOmega x ∧
      (∀ A ∈ N, A ⊆ ZFSet.omega → ∃ k ∈ ZFSet.omega, (∀ m ∈ x, m ∉ k → m ∈ A) ∨
        ∀ m ∈ x, m ∉ k → m ∉ A) ∧
      ZFSet.IsFunc ZFSet.omega ZFSet.omega d ∧
      ∀ g ∈ N, ZFSet.IsFunc ZFSet.omega ZFSet.omega g → ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
        n ∉ k → ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
          ZFSet.pair n y₁ ∈ g → ZFSet.pair n y₂ ∈ d → y₁ ⊆ y₂ := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hF : finSubsetsIn M ZFSet.omega ∈ M := finSubsetsIn_mem hW
  have hT : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hWN := hMN hW; have h1N := hMN h1; have hFN := hMN hF; have hTN := hMN hT
  have heN := hMN he
  have hWV := hMV hW; have h1V := hMV h1; have hFV := hMV hF; have hTV := hMV hT
  have heV := hMV he
  have hmeet {P : ZFSet.{u} → Prop} (hP : Definable1 N P)
      (hd : ∀ ξ ∈ aleph1In M, ∃ ξ' ∈ aleph1In M, ZFSet.pair ξ' ξ ∈ R ∧ P ξ') : ∃ ξ ∈ H, P ξ := by
    obtain ⟨ξ, hξ, hD⟩ := hdense _ (sep_mem_of_definable hP h1N) fun ξ hξ ↦
      let ⟨ξ', h, hr, hp⟩ := hd ξ hξ
      ⟨ξ', ZFSet.mem_sep.mpr ⟨h, hp⟩, h, hr⟩
    exact ⟨ξ, hξ, (ZFSet.mem_sep.mp hD).2⟩
  -- the stem of a condition of `H` below two others contains their stems
  have hco {ξ ξ' : ZFSet.{u}} (hξ : ξ ∈ H) (hξ' : ξ' ∈ H) : ∃ ζ ∈ aleph1In M,
      ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ ξ' ∈ R ∧ ∃ s ∈ finSubsetsIn M ZFSet.omega,
        ∃ t ∈ finSeqs ZFSet.omega, ∃ η ∈ aleph1In M,
          ZFSet.pair ζ (ZFSet.pair (ZFSet.pair s t) η) ∈ e := by
    obtain ⟨ζ, hζ, hr, hr'⟩ := hdir ξ hξ ξ' hξ'
    obtain ⟨y, hy, -⟩ := hef.2 ζ (hHW hζ)
    obtain ⟨st, hst, η, hη, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 hy)).2
    obtain ⟨s, hs, t, ht, rfl⟩ := ZFSet.mem_prod.mp hst
    exact ⟨ζ, hHW hζ, hr, hr', s, hs, t, ht, η, hη, hy⟩
  let x := ZFSet.sep (fun m ↦ ∃ ξ ∈ H, ∃ s ∈ finSubsetsIn M ZFSet.omega,
    ∃ t ∈ finSeqs ZFSet.omega, ∃ η ∈ aleph1In M,
      ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ e ∧ m ∈ s) ZFSet.omega
  let d := ZFSet.sep (fun z ↦ ∃ ξ ∈ H, ∃ s ∈ finSubsetsIn M ZFSet.omega,
    ∃ t ∈ finSeqs ZFSet.omega, ∃ η ∈ aleph1In M,
      ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ e ∧ z ∈ t)
        (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hxs {ξ ζ m s t η : ZFSet.{u}} (hζ : ζ ∈ aleph1In M) (hr : ZFSet.pair ζ ξ ∈ R)
      (hξ : ξ ∈ H) (hs : s ∈ finSubsetsIn M ZFSet.omega) (ht : t ∈ finSeqs ZFSet.omega)
      (hη : η ∈ aleph1In M) (hst : ZFSet.pair ζ (ZFSet.pair (ZFSet.pair s t) η) ∈ e) :
      ((∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ t ∈ finSeqs ZFSet.omega, ∃ η ∈ aleph1In M,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ e ∧ m ∈ s) → m ∈ s) ∧
      ((∃ s ∈ finSubsetsIn M ZFSet.omega, ∃ t ∈ finSeqs ZFSet.omega, ∃ η ∈ aleph1In M,
        ZFSet.pair ξ (ZFSet.pair (ZFSet.pair s t) η) ∈ e ∧ m ∈ t) → m ∈ t) :=
    ⟨fun ⟨s', hs', t', ht', η', hη', he', hm⟩ ↦ (h.2.2.2.2.2.1 ζ hζ ξ (hHW hξ) hr s' hs' t' ht'
      η' hη' he' s hs t ht η hη hst).1 hm, fun ⟨s', hs', t', ht', η', hη', he', hm⟩ ↦
        (h.2.2.2.2.2.1 ζ hζ ξ (hHW hξ) hr s' hs' t' ht' η' hη' he' s hs t ht η hη hst).2 hm⟩
  refine ⟨x, sep_mem_of_definable (by zfdef) hWV, d, sep_mem_of_definable (by zfdef)
    (prod_mem hWV hWV), ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩, fun A hA hAW ↦ ?_,
      ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩, fun g hg hgf ↦ ?_⟩
  · have hnN := trans hWN hn
    obtain ⟨ξ, hξ, s, hs, t, ht, η, hη, hst, m, hm, hnm⟩ := hmeet (by zfdef)
      (h.2.2.2.2.2.2.1 n hn)
    exact ⟨m, ZFSet.mem_sep.mpr ⟨((mem_finSubsetsIn hW).mp hs).2.1 hm, ξ, hξ, s, hs, t, ht, η,
      hη, hst, hm⟩, hnm⟩
  · obtain ⟨ξ, hξ, k, hk, h'⟩ := hmeet (by zfdef) (h.2.2.2.2.2.2.2.1 A hA hAW)
    refine ⟨k, hk, h'.imp (fun h' m hm hmk ↦ ?_) fun h' m hm hmk ↦ ?_⟩ <;>
    · obtain ⟨-, ξ', hξ', hm⟩ := ZFSet.mem_sep.mp hm
      obtain ⟨ζ, hζ, hr, hr', s, hs, t, ht, η, hη, hst⟩ := hco hξ hξ'
      exact h' ζ hζ hr s hs t ht η hη hst m ((hxs hζ hr' hξ' hs ht hη hst).1 hm) hmk
  · have hnN := trans hWN hn
    obtain ⟨ξ, hξ, s, hs, t, ht, η, hη, hst, hnt⟩ := hmeet (by zfdef)
      (h.2.2.2.2.2.2.2.2.1 n hn)
    obtain ⟨y, hy⟩ := mem_dom.mp hnt
    have hz := (mem_finSeqs.mp ht).choose_spec.2.1 hy
    refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, (ZFSet.pair_mem_prod.mp hz).2⟩,
      ξ, hξ, s, hs, t, ht, η, hη, hst, hy⟩, fun y' hy' ↦ ?_⟩
    obtain ⟨-, ξ', hξ', hm⟩ := ZFSet.mem_sep.mp hy'
    obtain ⟨ζ, hζ, hr, hr', s', hs', t', ht', η', hη', hst'⟩ := hco hξ hξ'
    exact (isFunction_of_isFunc (mem_finSeqs.mp ht').choose_spec.2).2 n y' y
      ((hxs hζ hr' hξ' hs' ht' hη' hst').2 hm)
      ((hxs hζ hr hξ hs' ht' hη' hst').2 ⟨s, hs, t, ht, η, hη, hst, hy⟩)
  · obtain ⟨ξ, hξ, k, hk, h'⟩ := hmeet (by zfdef) (h.2.2.2.2.2.2.2.2.2 g hg hgf)
    refine ⟨k, hk, fun n hn hnk y₁ hy₁ y₂ hy₂ hg' hd ↦ ?_⟩
    obtain ⟨-, ξ', hξ', hm⟩ := ZFSet.mem_sep.mp hd
    obtain ⟨ζ, hζ, hr, hr', s, hs, t, ht, η, hη, hst⟩ := hco hξ hξ'
    exact h' ζ hζ hr s hs t ht η hη hst n hn hnk y₁ hy₁ y₂ hy₂ hg'
      ((hxs hζ hr' hξ' hs ht hη hst).2 hm)

namespace IsStemIteration

variable {M : CTM.{u}} {book e : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book}
  (h : IsStemIteration M hb hbf e) (he : e ∈ M.carrier) (hes : IsSurjection (aleph1In M.carrier)
    (ZFSet.prod (ZFSet.prod (finSubsetsIn M.carrier ZFSet.omega) (finSeqs ZFSet.omega))
      (aleph1In M.carrier)) e)
  {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
    (ZFSet.mem_insert _ _)) G)

include h he hes

/-- For each family of at most `ℵ₁` subsets of a countable set `B` of the ground model there are
reals of the final model which are generic over a model containing the family. -/
private theorem exists_reals {B F : ZFSet.{u}} (hB : B ∈ M.carrier)
    (hB1 : HasInjectionIn M.carrier B ZFSet.omega) (hF : F ∈ (M.extend _ hG).carrier)
    (hFB : F ⊆ powersetIn (M.extend _ hG).carrier B)
    (hF1 : HasInjectionIn (M.extend _ hG).carrier F (aleph1In (M.extend _ hG).carrier)) :
    ∃ x ∈ (M.extend _ hG).carrier, ∃ d ∈ (M.extend _ hG).carrier, IsInfiniteSubOmega x ∧
      (∀ A ∈ F, A ⊆ ZFSet.omega → ∃ k ∈ ZFSet.omega, (∀ m ∈ x, m ∉ k → m ∈ A) ∨
        ∀ m ∈ x, m ∉ k → m ∉ A) ∧
      ZFSet.IsFunc ZFSet.omega ZFSet.omega d ∧
      ∀ g ∈ F, ZFSet.IsFunc ZFSet.omega ZFSet.omega g → ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
        n ∉ k → ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
          ZFSet.pair n y₁ ∈ g → ZFSet.pair n y₂ ∈ d → y₁ ⊆ y₂ := by
  obtain ⟨α, hα, hFα⟩ := StageCapture.finiteSupport_family hb hbf hG hB
    (hasInjectionIn_trans hB omega_mem aleph1In_mem hB1
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) hF hFB hF1
  have hK := fsIter_generic_restrict hb hbf (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hα)
    (isOrdinal_aleph2In.isTransitive _ hα) hG
  have hs := subset_genericExtension _ hK.one_mem
  obtain ⟨hH, hHW, -, -, hdir, hdense⟩ := (fsFrame M.carrier).stage_filter (hb := hb) (hbf := hbf)
    hα (ZFSet.mem_insert _ _) hα (h.stageGood he hes hα).choose hG hK
  obtain ⟨x, hx, d, hd, h1, h2, h3, h4⟩ := exists_stem_reals (N := (M.extend _ hK).carrier)
    (V := (M.extend _ hG).carrier) hs (subset_genericExtension _ hG.one_mem) he hes.1
    (fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) hs (apply_mem_codomain hbf hα)
      (genericSet_mem_genericExtension _ hK.toIsFilter)) (h α hα _ hK) hH hHW hdir hdense
  exact ⟨x, hx, d, hd, h1, fun A hA ↦ h2 A (trans hFα hA), h3, fun g hg ↦ h4 g (trans hFα hg)⟩

/-- The splitting number is larger than `ℵ₁` after the iteration. -/
theorem not_splittingNumberEqAleph1In : ¬ SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨F, hF, hFi, hF1, hs⟩
  have hWV : ZFSet.omega.{u} ∈ (M.extend _ hG).carrier := omega_mem
  obtain ⟨x, hx, -, -, hxi, h, -⟩ := h.exists_reals he hes hG omega_mem
    (hasInjectionIn_refl omega_mem) hF (fun A hA ↦ (mem_powersetIn hWV).mpr
      ⟨trans hF hA, (hFi A hA).1⟩) hF1
  obtain ⟨A, hA, h1, h2⟩ := hs x ((mem_powersetIn hWV).mpr ⟨hx, hxi.1⟩) hxi
  obtain ⟨k, hk, h | h⟩ := h A hA (hFi A hA).1
  · obtain ⟨m, hm, hkm⟩ := h2.2 k hk
    obtain ⟨hmx, hmA⟩ := ZFSet.mem_sdiff.mp hm
    exact hmA (h m hmx fun hmk ↦ ZFSet.mem_asymm hkm hmk)
  · obtain ⟨m, hm, hkm⟩ := h1.2 k hk
    obtain ⟨hmx, hmA⟩ := ZFSet.mem_inter.mp hm
    exact h m hmx (fun hmk ↦ ZFSet.mem_asymm hkm hmk) hmA

/-- The bounding number is larger than `ℵ₁` after the iteration. -/
theorem not_boundingNumberEqAleph1In : ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨F, hF, hF1, hFs, hu⟩
  have hWV : ZFSet.omega.{u} ∈ (M.extend _ hG).carrier := omega_mem
  have hWW := prod_mem (M := M.carrier) omega_mem omega_mem
  have hFf {g : ZFSet.{u}} (hg : g ∈ F) := (mem_funsIn hWV hWV).mp (hFs hg)
  obtain ⟨-, -, d, hd, -, -, hdf, h⟩ := h.exists_reals he hes hG hWW
    hasInjectionIn_omega_prod_omega hF (fun g hg ↦ (mem_powersetIn (prod_mem hWV hWV)).mpr
      ⟨trans hF hg, (hFf hg).2.1⟩) hF1
  obtain ⟨g, hg, hgd⟩ := hu d ((mem_funsIn hWV hWV).mpr ⟨hd, hdf⟩)
  obtain ⟨k, hk, h⟩ := h g hg (hFf hg).2
  have hp {f n : ZFSet.{u}} (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f)
      (hn : n ∈ ZFSet.omega) : ZFSet.pair n (apply f n) ∈ f :=
    pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hn)
  exact hgd ⟨k, hk, fun n hn hkn ↦ h n hn (fun hnk ↦ ZFSet.mem_irrefl _ (hkn hnk)) _
    (apply_mem_codomain (hFf hg).2 hn) _ (apply_mem_codomain hdf hn) (hp (hFf hg).2 hn)
      (hp hdf hn)⟩

end IsStemIteration

end TopologyByExample.Forcing
