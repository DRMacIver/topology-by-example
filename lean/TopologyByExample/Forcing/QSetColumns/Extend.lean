/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetColumns.Shadow
public import TopologyByExample.Forcing.QSetIteration.Preserve
import TopologyByExample.Forcing.QSetColumns.Limit
import TopologyByExample.Forcing.QSetColumns.Step
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.QSetIteration.Limit
import TopologyByExample.Forcing.QSetIteration.NoNew

/-!
# Shadows in the whole iteration

If the relation used at every stage is linked or settles all questions in a countable infinite set,
then the extension by any stage of the iteration has shadows in the extension by any earlier stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- If a model adds no subsets of `I`, then it adds no subsets of a set which injects into `I`. -/
private theorem mem_of_injection {M N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
    (hMN : M ⊆ N) (hMN' : M ⊆ N') {I J A : ZFSet.{u}} (hI : I ∈ M) (hJ : J ∈ M)
    (hJI : HasInjectionIn M J I) (h : ∀ C ∈ N', C ⊆ I → C ∈ N) (hA : A ∈ N') (hAJ : A ⊆ J) :
    A ∈ N := by
  obtain ⟨i, hi, hif, hii⟩ := hJI
  have hD : Definable1 N' (fun x ↦ ∃ m ∈ A, ZFSet.pair m x ∈ i) := by
    have := hMN' hi
    zfdef
  have hC := h _ (sep_mem_of_definable hD (hMN' hI)) ZFSet.sep_subset
  have hE : Definable1 N (fun m ↦ ∃ x ∈ ZFSet.sep (fun x ↦ ∃ m ∈ A, ZFSet.pair m x ∈ i) I,
      ZFSet.pair m x ∈ i) := by
    have := hMN hi
    zfdef
  convert sep_mem_of_definable hE (hMN hJ) using 1
  ext m
  rw [ZFSet.mem_sep]
  constructor
  · intro hm
    obtain ⟨x, hx, -⟩ := hif.2 m (hAJ hm)
    exact ⟨hAJ hm, x, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hif.1 hx)).2, m, hm, hx⟩, hx⟩
  · rintro ⟨hm, x, hx, hmx⟩
    obtain ⟨hxI, m', hm', hx'⟩ := ZFSet.mem_sep.mp hx
    exact hii m hm m' (hAJ hm') x hxI hmx hx' ▸ hm'

private theorem carrier_congr {M : CTM.{u}} {P : ForcingPoset M.carrier} {K K' : Set ZFSet.{u}}
    (h : K = K') (hK : IsGeneric P K) (hK' : IsGeneric P K') :
    (M.extend P hK).carrier = (M.extend P hK').carrier := by
  subst h
  rfl

namespace Book

variable {M : CTM.{u}} {B : Book M}

/-- The extension by a stage has shadows in the extension by each earlier stage. -/
theorem hasShadows_extend {d : EscapeData.{u}} (hd : d.In M.carrier)
    (hW : d.W = aleph1In M.carrier) (h0Z : ∅ ∈ d.Z) (h0F : ∅ ∈ d.F)
    (hFc : IsCountableIn M.carrier d.F) {j I : ZFSet.{u}} (hj : j ∈ M.carrier) (hJ : IsJoin d j)
    (hI : I ∈ M.carrier) (hωI : HasInjectionIn M.carrier ZFSet.omega I) (hB : B.Tame d I)
    {γ : ZFSet.{u}} (hγ : B.Index γ) (α : ZFSet.{u}) :
    ∀ hα : B.Index α, γ ⊆ α → ∀ G, ∀ hG : IsGeneric (B.poset hα) G,
      ∀ hGγ : IsGeneric (B.poset hγ) (B.res G γ),
        HasShadows d M.carrier (M.extend _ hGγ).carrier (M.extend _ hG).carrier := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hα hγα G hG hGγ
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hMW : M.carrier ⊆ (M.extend _ hGγ).carrier := subset_genericExtension _ hGγ.one_mem
  have hself := hasShadows_self (M := M.carrier) hMW (hMW hd.F) h0Z h0F
  have hαo := B.index_ordinal hα
  have hγo := B.index_ordinal hγ
  have hcases : γ = α ∨ γ ∈ α := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hγo hαo with h | h | h
    exacts [.inr h, .inl h, (ZFSet.mem_irrefl _ (hγα h)).elim]
  rcases hcases with rfl | hγα'
  · rw [carrier_congr (res_self hα hG) hGγ hG] at hself ⊢
    exact hself
  -- Shadows in the earlier stages, for the restrictions of the filter.
  have ih' (β : ZFSet.{u}) (hβ : β ∈ α) (hγβ : γ ⊆ β)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β)) :
      HasShadows d M.carrier (M.extend _ hGγ).carrier (M.extend _ hK).carrier := by
    have he : B.res (B.res G β) γ = B.res G γ := res_res (B.index_of_mem hα hβ) hγ hγβ
    have hK' : IsGeneric (B.poset hγ) (B.res (B.res G β) γ) := he ▸ hGγ
    have h := ih β hβ (B.index_of_mem hα hβ) hγβ _ hK hK'
    rwa [carrier_congr he hK' hGγ] at h
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact (ZFSet.notMem_empty _ hγα').elim
  · have hβα : β ∈ insert β β := ZFSet.mem_insert _ _
    have hil := B.index_lt hβ
    have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
    have hγβ : γ ⊆ β := by
      rcases ZFSet.mem_insert_iff.mp hγα' with rfl | h
      exacts [fun _ h ↦ h, (B.index_ordinal hil).isTransitive _ h]
    have hK := res_generic hα hil hs hG
    have hβW := ih' β hβα hγβ hK
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    by_cases hgood : B.Good β
    · rcases hB β hβ hgood _ hK with ⟨c, hc, e, he, hL⟩ | hS
      · exact hβW.trans hMW (stage_mono hil hγ hγβ hK hGγ) hd hFc hj hJ
          (hasShadows_succ hd hW hβ hG hK hgood hc he hL)
      · exact hβW.of_no_new fun J hJM hJc A hA hAJ ↦ mem_of_injection hMK hMN hI hJM
          (hasInjectionIn_trans hJM hω hI hJc hωI)
          (fun C hC hCI ↦ no_new_settles hβ hgood hG hK hI hS hC hCI) hA hAJ
    · exact hβW.of_no_new fun J hJM _ A hA hAJ ↦ no_new_bad hβ hgood hG hK hJM hA hAJ
  · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · intro J hJM hJc A hA hAJ
      obtain ⟨β, hβ, hK, hAK⟩ := no_new_limit hα h0 hlim omega_mem (fun _ h ↦ h) hno hG hJM hJc
        hA hAJ
      have hβo := hαo.mem hβ
      obtain ⟨δ, hδ, hβδ, hγδ⟩ : ∃ δ ∈ α, β ⊆ δ ∧ γ ⊆ δ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous hβo hγo with h | rfl | h
        exacts [⟨γ, hγα', hγo.isTransitive _ h, fun _ h ↦ h⟩,
          ⟨β, hβ, fun _ h ↦ h, fun _ h ↦ h⟩, ⟨β, hβ, fun _ h ↦ h, hβo.isTransitive _ h⟩]
      have hδi := B.index_of_mem hα hδ
      have hKδ := res_generic hα hδi (B.subset_of_mem hα hδ) hG
      exact ih' δ hδ hγδ hKδ J hJM hJc A
        (stage_mono hδi (B.index_of_mem hα hβ) hβδ hKδ hK hAK) hAJ
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact hasShadows_limit hd hα h0 hlim hK hKc hKα hcof hG hγα' hGγ ih'

end Book

end TopologyByExample.Forcing
