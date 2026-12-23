/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CichonInternal
public import TopologyByExample.Forcing.CompactnessFails.LabelBook
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.LongMixedTower.WideQSet
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.RandomTreeIteration.Reals

/-!
# Large invariants of category in the iteration with labels

Consider the iteration of `TopologyByExample.Forcing.CompactnessFails.LabelBook`, where the empty
relation occurs cofinally often. At these stages a sequence is added which avoids narrow sets. In
the final model the uniformity and the covering number of the meagre ideal are therefore larger
than `ℵ₁`.

The proof is adapted from `TopologyByExample.Forcing.RandomTreeIteration.Reals`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Narrow

namespace Frame.IsLabelled

variable {M : CTM.{u}} {book : ZFSet.{u}} {hb : book ∈ M.carrier}
  {hbf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names book}
  {raw t L : ZFSet.{u}} {d : EscapeData.{u}} (h : IsLabelled hb hbf raw t d L)
  (hdW : d.W = aleph1In M.carrier)
include h hdW

/-- A stage at which `raw` names the empty relation adds a sequence which avoids narrow sets. -/
theorem exists_isCopy {β : ZFSet.{u}} (hβ : β ∈ (wide M.carrier).L)
    (h0 : apply raw β = ZFSet.prod (ZFSet.prod (wide M.carrier).W (wide M.carrier).W) {∅})
    (K : Set ZFSet.{u}) (hK : IsGeneric ((wide M.carrier).before hb hbf hβ) K) :
    ∃ e ∈ (M.extend _ hK).carrier, IsCopy (M.extend _ hK).carrier ZFSet.omega Hechler.FS L
      ((wide M.carrier).eval (apply book β) (genericSet ((wide M.carrier).before hb hbf hβ) K))
      (wide M.carrier).W e := by
  have hS : (wide M.carrier).eval (apply raw β)
      (genericSet ((wide M.carrier).before hb hbf hβ) K) = ∅ := by
    refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
    obtain ⟨hz, x, hx, -⟩ := ZFSet.mem_sep.mp hz
    have hf := ((mem_funsIn (prod_mem (wide M.carrier).W_mem (wide M.carrier).W_mem)
      (cntSubsetsIn_mem ((wide M.carrier).conds_mem (wide M.carrier).L_mem))).mp
        (wide M.carrier).empty_nice).2
    rw [h0, apply_eq_of_mem (isFunction_of_isFunc hf)
      (ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩)] at hx
    exact ZFSet.notMem_empty _ hx
  rcases (h β hβ).2 K hK with ⟨hA, -⟩ | ⟨-, hc⟩
  · have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
    have := (hA.preorder hdW h0).1 ∅ h0
    rw [hS] at this
    exact (ZFSet.notMem_empty _ this).elim
  · exact hc

/-- If the empty relation is used at arbitrarily late stages, then `non(ℳ)` and `cov(ℳ)` are larger
than `ℵ₁` in the final model. -/
theorem not_meagreUniformity_and_not_meagreCovering {J : ZFSet.{u}} (hJM : J ∈ M.carrier)
    (hJ : IsInjection rndBinSeqs ZFSet.omega J) (hL : levels J ∈ M.carrier) (hLJ : L = levels J)
    (hlate : ∀ γ ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, γ ∈ β ∧ apply raw β =
      ZFSet.prod (ZFSet.prod (wide M.carrier).W (wide M.carrier).W) {∅})
    {T : ForcingPoset M.carrier} (hTP : T.P = t)
    (hTc : ∀ s ∈ t, ∀ s' ∈ t, (∃ r ∈ t, s ⊆ r ∧ s' ⊆ r) → T.Compat s s')
    (hT : HasCCC M.carrier T) {G : Set ZFSet.{u}}
    (hG : IsGeneric ((wide M.carrier).poset book hb hbf (wide M.carrier).L
      (ZFSet.mem_insert _ _)) G) :
    ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  let I := wide M.carrier
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hwi {A : ZFSet.{u}} (hA : A ∈ M.carrier) (hc : IsCountableIn M.carrier A) :
      HasInjectionIn M.carrier A (aleph1In M.carrier) :=
    hasInjectionIn_trans hA hw aleph1In_mem hc (hasInjectionIn_of_subset hw omega_subset_aleph1In)
  -- A family of `ℵ₁` subsets of a countable set belongs to a model with generic stems over it.
  have key {A 𝒜 : ZFSet.{u}} (hA : A ∈ M.carrier) (hc : IsCountableIn M.carrier A)
      (h𝒜 : 𝒜 ∈ (M.extend _ hG).carrier)
      (hs : 𝒜 ⊆ powersetIn (M.extend _ hG).carrier A)
      (hi : HasInjectionIn (M.extend _ hG).carrier 𝒜 (aleph1In (M.extend _ hG).carrier)) :
      ∃ N : Set ZFSet.{u}, ∃ _ : TransitiveModel N, M.carrier ⊆ N ∧
        N ⊆ (M.extend _ hG).carrier ∧ (∀ X ∈ 𝒜, X ∈ N) ∧
          ∃ S ∈ (M.extend _ hG).carrier, IsStems N (levels J) S := by
    subst hLJ
    obtain ⟨γ, hγ, hγX⟩ := I.exists_stage hb hbf rfl (h.ccc hdW hL hTP hTc hT _ _) hG hA (hwi hA hc)
      h𝒜 (fun X hX ↦ ((mem_powersetIn (hsub hA)).mp (hs hX)).2) hi
    obtain ⟨β, hβ, hγβ, h0⟩ := hlate γ hγ
    have hK := I.isGeneric_stage hb hbf hβ hG
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hKG : (M.extend _ hK).carrier ⊆ (M.extend _ hG).carrier :=
      I.stage_subset_final hb hbf hβ hG
    have hle := (I.L_ord.mem hβ).isTransitive _ hγβ
    have hγK : (M.extend _ (I.isGeneric_stage hb hbf hγ hG)).carrier ⊆ (M.extend _ hK).carrier :=
      I.extend_subset hb hbf (ZFSet.mem_insert_of_mem _ hβ) (ZFSet.mem_insert_of_mem _ hγ) hle
        (I.isGeneric_stage hb hbf hγ hG) hK (by
          ext p
          exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, I.conds_mono (trans I.L_mem hγ)
            (trans I.L_mem hβ) hle h.2⟩, h.2⟩⟩)
    obtain ⟨H, hH, hHO, hdir, hgen⟩ := I.exists_stage_filter hb hbf isLimitOrdinal_aleph2In.2.2 hβ
      (h.good hdW hβ) hG rfl
    obtain ⟨e, he, hc⟩ := h.exists_isCopy hdW hβ h0 _ hK
    obtain ⟨S, hS, h⟩ := exists_stems hc (hMK hL) (hMK I.W_mem) he hKG hH hHO hdir hgen
    exact ⟨_, (M.extend _ hK).model, hMK, hKG, fun X hX ↦ hγK (hγX X hX), S, hS, h⟩
  constructor
  · rintro ⟨X, hX, hXi, hXs, hXn⟩
    have h2 : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans hw (zfNat_mem_omega 2)
    have hw2 := prod_mem hw h2
    have hwc : IsCountableIn M.carrier (ZFSet.prod ZFSet.omega (zfNat.{u} 2)) :=
      hasInjectionIn_trans hw2 (prod_mem hw hw) hw (hasInjectionIn_of_subset hw2 fun z hz ↦ by
        obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr
          ⟨hi, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩)
        (hasInjectionIn_card_prod_self hw (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
    obtain ⟨N, _, hMN, hNG, hN, S, hS, h⟩ := key hw2 hwc hX (fun x hx ↦
      (mem_powersetIn (hsub hw2)).mpr ⟨(mem_cantorRealsIn.mp (hXs hx)).1,
        (mem_cantorRealsIn.mp (hXs hx)).2.1⟩) hXi
    obtain ⟨ℱ, hℱ, hℱc, hℱn, hcov⟩ := h.exists_trees hJ (hMN hJM) hNG hS
    obtain ⟨x, hx, hxT⟩ := hXn ℱ hℱ hℱc hℱn
    obtain ⟨T, hT, h⟩ := hcov x (mem_cantorRealsIn.mpr ⟨hN x hx, (mem_cantorRealsIn.mp
      (hXs hx)).2⟩)
    exact hxT T hT h
  · rintro ⟨ℱ, hℱ, hℱi, hℱn, hℱc⟩
    obtain ⟨N, _, hMN, hNG, hN, S, hS, h⟩ := key rndBinSeqs_mem isCountableIn_rndBinSeqs hℱ
      (fun T hT ↦ (mem_powersetIn rndBinSeqs_mem).mpr ⟨TransitiveModel.trans hℱ hT,
        (hℱn T hT).1⟩) hℱi
    obtain ⟨E, hEN, hE, hE'⟩ := exists_digit hJ (hMN hJM)
    obtain ⟨c, hc, hcT⟩ := h.exists_cohen hEN hE hE' hNG hS
    obtain ⟨T, hT, h⟩ := hℱc c hc
    exact hcT T (hN T hT) (hℱn T hT) h

end Frame.IsLabelled

end TopologyByExample.Forcing
