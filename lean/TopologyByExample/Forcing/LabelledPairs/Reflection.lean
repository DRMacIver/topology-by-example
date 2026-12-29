/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelledPairs.Selection
import TopologyByExample.Forcing.MixedIteration.Rule
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Reflecting the supply of fresh labels

Each proper initial segment of the iteration satisfies CH. Thus there are uncountably
many labels avoiding its separators, even on a bounded initial segment of the given
enumeration. A ground function bounds the required indices. At a stage closed under
this function we can avoid both the earlier separators and any given countable set
of labels using a member of the guessed family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelledPairs

open TransitiveModel OCAZFC MillerReflect PartitionForcing

variable {N : Set ZFSet.{u}} [TransitiveModel N] {X Y U g γ β : ZFSet.{u}}

private def Abundant (N : Set ZFSet.{u}) (Y U g γ β : ZFSet.{u}) : Prop :=
  ∃ A ∈ N, (∀ x ∈ A, ∃ i ∈ β, ZFSet.pair i x ∈ Y) ∧ ¬ IsCountableIn N A ∧
    (∀ x ∈ A, ∀ z ∈ A, x ≠ z → Different x z) ∧
    ∀ x ∈ A, ∀ w ∈ N, Early ZFSet.omega U g γ w → ¬ Separates w x

private theorem definable_abundant (hY : Y ∈ N) (hU : U ∈ N) (hg : g ∈ N) :
    Definable2 N (Abundant N Y U g) := by
  have hR : Definable2 N (Early ZFSet.omega U g) := by unfold Early; zfdef
  have hd : Definable2 N Different := by unfold Different Bit; zfdef
  have hs : Definable2 N Separates := by unfold Separates Left Right; zfdef
  unfold Abundant
  zfdef [hd, hR, hs, definable1_isCountableIn (M := N)]

private theorem Abundant.exists_fresh (h : Abundant N Y U g γ β)
    {A : ZFSet.{u}} (hA : A ∈ N) (hc : IsCountableIn N A) :
    ∃ x, (∃ i ∈ β, ZFSet.pair i x ∈ Y) ∧ (∀ y ∈ A, Different x y) ∧
      ∀ w ∈ N, Early ZFSet.omega U g γ w → ¬ Separates w x := by
  obtain ⟨T, hT, ht, hu, hd, hs⟩ := h
  by_contra hno
  refine hu (SouslinPair.countable_of_relation hT hA hc (R := fun x y ↦ ¬ Different x y)
    (by unfold Different Bit; zfdef) (fun x hx ↦ ?_) fun x hx z hz y _ hxy hzy ↦ ?_)
  · by_contra! hb
    exact hno ⟨x, ht x hx, hb, hs x hx⟩
  · by_contra hne
    obtain ⟨n, hn, hne'⟩ := hd x hx z hz hne
    have hx' : Bit x n ↔ Bit y n := of_not_not fun h ↦ hxy ⟨n, hn, h⟩
    have hz' : Bit z n ↔ Bit y n := of_not_not fun h ↦ hzy ⟨n, hn, h⟩
    exact hne' (hx'.trans hz'.symm)

private theorem Rich.exists_abundant (h : Rich N X) (hY : Y ∈ N)
    (hes : ∀ x ∈ X, ∃ i ∈ aleph2In N, ZFSet.pair i x ∈ Y) {W : ZFSet.{u}}
    (hW : W ∈ N) (hWs : W ⊆ powersetIn N ZFSet.omega) (hWi : HasInjectionIn N W (aleph1In N))
    (he : ∀ w ∈ N, Early ZFSet.omega U g γ w → w ∈ W) :
    ∃ β ∈ aleph2In N, Abundant N Y U g γ β := by
  obtain ⟨T, hT, ht, hu, hd, ha⟩ := h W hW hWs hWi
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hT hu
  have hs := ran_subset_of_isFunc hfi.1
  have hr := ran_mem hf
  obtain ⟨β, hβ, hb⟩ := regular_bound aleph2In_mem aleph2_regular aleph1In_mem_aleph2In
    hr (hasInjectionIn_ran_of_func aleph1In_mem hf hfi.1)
    (P := fun x i ↦ ZFSet.pair i x ∈ Y) (by zfdef) fun x hx ↦ hes x (ht (hs hx))
  refine ⟨β, hβ, _, hr, hb, fun hc ↦ ?_, fun x hx y hy ↦ hd x (hs hx) y (hs hy),
    fun x hx w hw hw' ↦ ha x (hs hx) w (he w hw hw')⟩
  have hff := (isFunction_of_isFunc hfi.1).isFunc_dom_ran
  rw [dom_eq_of_isFunc hfi.1] at hff
  exact not_isCountableIn_aleph1In (hasInjectionIn_trans aleph1In_mem hr omega_mem
    ⟨f, hf, hff, fun x hx y hy z hz ↦ hfi.2 x hx y hy z (hs hz)⟩ hc)

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}

/-- Obtain a ground function whose closure at the guess gives fresh labels at that stage. -/
theorem Rich.exists_bound (hCH : CHIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G)
    (h : Rich (M.extend _ hG).carrier X) (hY : Y ∈ (M.extend _ hG).carrier)
    (hes : ∀ x ∈ X, ∃ i ∈ aleph2In M.carrier, ZFSet.pair i x ∈ Y) :
    ∃ b ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) (aleph2In M.carrier) b ∧
      ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
        (∀ ρ ∈ α, ∃ γ ∈ α, ρ ∈ γ ∧ apply b γ ∈ α) →
        ∀ K : IsGeneric (B.poset (B.index_lt hα)) (B.res G α), ∀ A : ZFSet.{u},
          (∀ i ∈ α, ∀ x, ZFSet.pair i x ∈ Y → x ∈ A) → Fresh K A := by
  let N := (M.extend _ hG).carrier
  have hN : TransitiveModel N := (M.extend _ hG).model
  let U := ocaNames M.carrier ZFSet.omega
  let g := genericSet (B.poset B.index_top) G
  have hU : U ∈ N := subset_genericExtension _ hG.one_mem (ocaNames_mem omega_mem)
  have hg : g ∈ N := genericSet_mem_genericExtension _ hG.toIsFilter
  have hc : HasCCC M.carrier (B.poset B.index_top) :=
    fsIter_hasCCC M B.mem B.func _ B.index_top
  have h1 : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M _ hc hG
  have h2 : aleph2In N = aleph2In M.carrier := ccc_aleph2In_eq M _ hc hG
  have hcc : HasAleph2CC M.carrier (B.poset B.index_top) := fun A hA ha ↦
    hasInjectionIn_trans hA omega_mem aleph1In_mem (hc A hA ha)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  have hex (γ : ZFSet.{u}) (hγ : γ ∈ aleph2In M.carrier) :
      ∃ β ∈ aleph2In M.carrier, Abundant N Y U g γ β := by
    have hK := Book.res_generic B.index_top (B.index_lt hγ)
      (B.subset_of_mem B.index_top hγ) hG
    have hs := earlier_sub hG hγ
    have hk := FSBook.stage_ch M B.mem B.func hCH hγ hK
    have h1K : aleph1In (earlier hG hγ).carrier = aleph1In M.carrier := hk.1
    have hWi : HasInjectionIn N (powersetIn (earlier hG hγ).carrier ZFSet.omega)
        (aleph1In N) := by
      rw [h1, ← h1K]
      exact HasInjectionIn.in_larger_model hk.2 hs
    rw [← h2] at hes ⊢
    refine h.exists_abundant hY hes (hs (powersetIn_mem omega_mem)) ?_ hWi ?_
    · intro w hw
      obtain ⟨hm, hw'⟩ := (mem_powersetIn omega_mem).mp hw
      exact (mem_powersetIn omega_mem).mpr ⟨hs hm, hw'⟩
    · exact fun w _ hw ↦ (mem_powersetIn omega_mem).mpr ((early_iff hG hγ omega_mem).mp hw)
  obtain ⟨b, hb, hbf, hbd⟩ := exists_ground_bound _ hcc hG (definable_abundant hY hU hg) hex
  refine ⟨b, hb, hbf, fun α hα hcl K A hA ρ hρ D hD hd ↦ ?_⟩
  obtain ⟨γ, hγ, hργ, hbγ⟩ := hcl ρ hρ
  have hαo := isOrdinal_aleph2In.mem hα
  have hγκ := isOrdinal_aleph2In.isTransitive _ hα hγ
  obtain ⟨β, hβ, ha⟩ := hbd γ hγκ
  have hs := earlier_sub hG hα
  obtain ⟨x, ⟨i, hi, hix⟩, hx, hw⟩ :=
    ha.exists_fresh (hs hD) (HasInjectionIn.in_larger_model hd hs)
  refine ⟨γ, hγ, hργ, x, hA i (hαo.isTransitive _ (hαo.isTransitive _ hbγ hβ) hi) _ hix,
    hx, fun w hw' ↦ ?_⟩
  obtain ⟨hm, hws⟩ := (mem_powersetIn omega_mem).mp hw'
  refine hw w (hs (earlier_sub K hγ hm)) ((early_iff hG hγκ omega_mem).mpr ⟨?_, hws⟩)
  change w ∈ genericExtension M.carrier (B.poset (B.index_lt hγκ)).P
    (B.res (B.res G α) γ) at hm
  rw [Book.res_res (B.index_lt hα) (B.index_lt hγκ) (hαo.isTransitive _ hγ)] at hm
  exact hm

end TopologyByExample.Forcing.LabelledPairs
