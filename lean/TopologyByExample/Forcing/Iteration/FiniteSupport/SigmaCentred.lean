/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.Bookkeeping
public import TopologyByExample.Forcing.Iteration.FiniteSupport.FinalModel
public import TopologyByExample.Forcing.Iteration.FiniteSupport.PowerBounds
public import TopologyByExample.Forcing.Iteration.FiniteSupport.SouslinTree
public import TopologyByExample.Forcing.MartinAxiom.CentredColours
import TopologyByExample.Forcing.Iteration.FiniteSupport.ForcingAxiom
import TopologyByExample.Forcing.Iteration.FiniteSupport.FormulaBook
import TopologyByExample.Forcing.Iteration.FiniteSupport.Transfer

/-!
# Finite support iterations of `σ`-centred posets

Let `M` be a countable transitive model of `2^ℵ₁ ≤ ℵ₂`. There is a book of length `ω₂` such that
all iterands are `σ`-centred posets on `ω₁`, and which uses every name for such a poset at
arbitrarily late stages. The iteration forces Martin's axiom for `σ`-centred posets of size `ℵ₁` and
preserves Souslin trees (`exists_forces_martinAxiomAleph1SigmaCentredIn`).

The other results describe the transfer of a poset of size at most `ℵ₁` to `ω₁`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- The nice name for the empty relation on `ω₁`, which is not a preorder. -/
abbrev emptyRelationName (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  (fsFrame M).emptyName

theorem emptyRelationName_mem {M : Set ZFSet.{u}} [TransitiveModel M] :
    emptyRelationName M ∈ fsNicePreorders M :=
  (fsFrame M).emptyName_mem

theorem not_fsIsPreorder_emptyRelationName {M : Set ZFSet.{u}} [TransitiveModel M]
    {α leα : ZFSet.{u}} (h0P : (∅ : ZFSet.{u}) ∈ fsDomain M α)
    (h0Le : ZFSet.pair ∅ ∅ ∈ leα) : ¬ FSIsPreorder M α leα (emptyRelationName M) := by
  intro h
  obtain ⟨r, -, -, t, ht, -⟩ := h.1 ∅ (omega_subset_aleph1In ZFSet.omega_zero) ∅ h0P h0Le
  have h0 : ZFSet.pair ∅ ∅ ∈ ZFSet.prod (aleph1In M) (aleph1In M) :=
    ZFSet.pair_mem_prod.mpr ⟨omega_subset_aleph1In ZFSet.omega_zero,
      omega_subset_aleph1In ZFSet.omega_zero⟩
  have hf := ((mem_funsIn (prod_mem aleph1In_mem aleph1In_mem) (cntSubsetsIn_mem
    (fsDomain_mem aleph2In_mem))).mp (emptyRelationName_mem (M := M))).2
  rw [apply_eq_of_mem (isFunction_of_isFunc hf)
    (ZFSet.pair_mem_prod.mpr ⟨h0, ZFSet.mem_singleton.mpr rfl⟩)] at ht
  exact ZFSet.notMem_empty t ht

section Transfer

variable {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)

/-- A poset of size at most `ℵ₁` is the image of `ω₁` under a map which sends `∅` to the largest
condition. -/
theorem transfer_sc_surj (hQInj : HasInjectionIn M poset.P (aleph1In M)) :
    ∃ πs ∈ M, ZFSet.IsFunc (aleph1In M) poset.P πs ∧
      apply πs ∅ = poset.one ∧ ∀ p ∈ poset.P, ∃ ξ ∈ aleph1In M, apply πs ξ = p :=
  exists_surjection_map_empty poset aleph1In_mem (omega_subset_aleph1In ZFSet.omega_zero) hQInj

/-- A map from `ω₁` to a poset induces a preorder on `ω₁` in the model. -/
theorem transfer_sc_pullback_le {πs : ZFSet.{u}} (hπsM : πs ∈ M)
    (_ : ZFSet.IsFunc (aleph1In M) poset.P πs) :
    ∃ le ∈ M, le ⊆ ZFSet.prod (aleph1In M) (aleph1In M) ∧
      ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
        ZFSet.pair ξ η ∈ le ↔ poset.Le (apply πs ξ) (apply πs η) := by
  refine ⟨_, pullback_le_mem poset aleph1In_mem hπsM, fun z hz ↦ ?_, fun ξ hξ η hη ↦
    pair_mem_pairSep.trans (by simp [hξ, hη])⟩
  obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩

/-- A directed set for the preorder induced by `π` gives a filter on the poset. If it meets the
sections of a relation `E` which refine the members of `𝒟`, then the filter meets the members of
`𝒟`. -/
theorem fsIter_ma_sc_push_filter {ω₁ le π E 𝒟 : ZFSet.{u}} (hπMG : π ∈ M)
    (hπFunc : ZFSet.IsFunc ω₁ poset.P π) (_ : apply π ∅ = poset.one)
    (hleIff : ∀ ξ ∈ ω₁, ∀ η ∈ ω₁, ZFSet.pair ξ η ∈ le ↔ poset.Le (apply π ξ) (apply π η))
    (hECov : ∀ D ∈ 𝒟, ∃ γ ∈ ω₁, ∀ ξ ∈ ω₁, ZFSet.pair γ ξ ∈ E → apply π ξ ∈ D)
    {H' : ZFSet.{u}} (hH'MG : H' ∈ M) (hH'Sub : H' ⊆ ω₁) (h0H' : (∅ : ZFSet.{u}) ∈ H')
    (hH'Dir : ∀ ξ ∈ H', ∀ η ∈ H', ∃ ζ ∈ H', ZFSet.pair ζ ξ ∈ le ∧ ZFSet.pair ζ η ∈ le)
    (hH'HitE : ∀ γ ∈ ω₁, ∃ η ∈ H', ZFSet.pair γ η ∈ E) :
    ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
      ∀ D ∈ 𝒟, ∃ q ∈ H, q ∈ D := by
  obtain ⟨H, hH, h1, h2, h3, h4, h5⟩ := exists_filter_of_pullback poset hπMG hπFunc
    (fun ξ hξ η hη ↦ (hleIff ξ hξ η hη).mp) hH'MG hH'Sub ⟨∅, h0H'⟩ hH'Dir
  refine ⟨H, hH, h1, h2, h3, h4, fun D hD ↦ ?_⟩
  obtain ⟨γ, hγ, h⟩ := hECov D hD
  obtain ⟨η, hη, hE⟩ := hH'HitE γ hγ
  exact ⟨_, h5 η hη, h η (hH'Sub hη) hE⟩

end Transfer

/-- The relation `ρ 1` is a preorder on `ω₁` with bounded antichains, and `ρ 0` is a colouring of
`ω₁` for which finite sets of one colour have lower bounds. The parameters are `ω₁`, `ω`, the finite
subsets of `ω₁` and `∅`. -/
private def Coloured (N : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  (ρ 5 = ∅ → BoundedPreorder N (ρ 2) (ρ 1)) ∧ (∀ ξ ∈ ρ 2, ∃ n ∈ ρ 3, ZFSet.pair ξ n ∈ ρ 0) ∧
    ∀ n ∈ ρ 3, ∀ A ∈ ρ 4, (∀ ξ ∈ A, ZFSet.pair ξ n ∈ ρ 0) →
      ∃ ζ ∈ ρ 2, ∀ ξ ∈ A, ZFSet.pair ζ ξ ∈ ρ 1

private theorem pureFormula_coloured : PureFormula.{u} Coloured :=
  (pureFormula_boundedPreorder 1 2 5).and ((PureDelta0.ball 2 (PureDelta0.bex 4
    (PureDelta0.pair_mem 1 0 2))).toPureFormula.and (PureDelta0.ball 3 (PureDelta0.ball 5
      ((PureDelta0.ball 0 (PureDelta0.pair_mem 0 2 3)).imp (PureDelta0.bex 4 (PureDelta0.ball 1
        (PureDelta0.pair_mem 1 0 5)))))).toPureFormula)

/-- If `2^ℵ₁ ≤ ℵ₂`, then some ccc poset of size at most `ℵ₂` preserves all Souslin trees and forces
Martin's axiom at `ℵ₁` for `σ`-centred posets. -/
theorem exists_forces_martinAxiomAleph1SigmaCentredIn (M : CTM.{u})
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier)) :
    ∃ P : ForcingPoset M.carrier, HasCCC M.carrier P ∧
      HasInjectionIn M.carrier P.P (aleph2In M.carrier) ∧ ∀ G (hG : IsGeneric P G),
        MartinAxiomAleph1SigmaCentredIn (M.extend P hG).carrier ∧ ∀ T ∈ M.carrier,
          IsBinarySouslinTreeIn M.carrier T → IsBinarySouslinTreeIn (M.extend P hG).carrier T := by
  let I := fsFrame M.carrier
  have h1 := aleph1In_mem (M := M.carrier)
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h0 : ∅ ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  let σ : ℕ → ZFSet.{u} := envCons (aleph1In M.carrier) (envCons ZFSet.omega
    (envCons (finSubsetsIn M.carrier (aleph1In M.carrier)) fun _ ↦ ∅))
  have hσ : ∀ i, σ i ∈ M.carrier
    | 0 => h1
    | 1 => hω
    | 2 => finSubsetsIn_mem h1
    | _ + 3 => empty_mem _
  obtain ⟨raw, hr, hrf, hraw⟩ := FSFrame.cccPreorders_exists_book aleph2In_mem
    (isOrdinal_aleph2In (M := M.carrier)) isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)
        (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hp)
  obtain ⟨b, hb, hbf, hbA, hbh⟩ := I.exists_property_book (Φ := fun N ρ ↦ ∃ Z ∈ N,
    Coloured N (envCons Z ρ)) pureFormula_coloured.ex hσ hr hrf hraw
  have hc := fsIter_hasCCC M hb hbf _ (ZFSet.mem_insert _ _)
  refine ⟨fsIterPoset M.carrier b hb hbf (aleph2In M.carrier) (ZFSet.mem_insert _ _), hc,
    hasInjectionIn_fsDomain_aleph2, fun G hG ↦ ⟨?_, fun T hT hTs ↦
      fsIter_sigmaCentred_preserves_binarySouslinTree M hb hbf (fun β hβ hg K hK ↦ ?_)
        (ZFSet.mem_insert _ _) hG hT hTs⟩⟩
  · intro Q hQ hQi 𝒟 h𝒟 h𝒟i h𝒟d
    have he : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier := ccc_aleph1In_eq M _ hc hG
    have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
    rw [he] at hQi h𝒟i
    refine FSFrame.cccPreorders_exists_filter hb aleph2In_mem isOrdinal_aleph2In hbf long_fsFrame
      pureFormula_coloured hσ (prod_mem h1 hω) (hasInjectionIn_trans (prod_mem h1 hω)
        (prod_mem h1 h1) h1 (hasInjectionIn_of_subset (prod_mem h1 hω) fun z hz ↦ by
          obtain ⟨a, ha, n, hn, rfl⟩ := ZFSet.mem_prod.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨ha, omega_subset_aleph1In hn⟩)
        (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In))
      (fun N R Z _ h ↦ h.1 rfl) (fun N N' hN R _ Z _ h ↦ ⟨fun _ ↦ ?_, h.2⟩)
      (fun α hα K hK ↦ ⟨ZFSet.prod (aleph1In M.carrier) ZFSet.omega,
        subset_genericExtension _ hK.one_mem (prod_mem h1 hω), fun _ ↦ boundedPreorder_prod h0,
        fun ξ hξ ↦ ⟨∅, ZFSet.omega_zero, ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.omega_zero⟩⟩,
        fun n _ A hA _ ↦ ⟨∅, h0, fun ξ hξ ↦ ZFSet.pair_mem_prod.mpr
          ⟨h0, ((mem_finSubsetsIn h1).mp hA).2.1 hξ⟩⟩⟩)
      hbh hG Q hQi (fun π hπ hπf hπ0 hπs ↦ ?_) h𝒟 h𝒟i h𝒟d
    · have h' := h.1 rfl
      exact ⟨h'.refl, h'.top, h'.trans, fun A hA ↦ h'.bounded A (hN hA)⟩
    · obtain ⟨c, hcN, hcs, hct, hcc⟩ := hQ.exists_colours (hs h1)
        (Fn := finSubsetsIn M.carrier (aleph1In M.carrier)) (fun A hA ↦ by
          obtain ⟨h, h', n, f, hf, hfb⟩ := (mem_finSubsetsIn h1).mp hA
          exact ⟨hs h, h', n, f, hs hf, hfb⟩) hπ hπf hπs
      have hbd := boundedPreorder_pullback Q (isSigmaCentredIn_implies_hasCCC Q hQ) hπ
        (he.symm ▸ hπf) hπ0 (he.symm ▸ hπs)
      rw [he] at hbd
      exact ⟨c, hcN, hcs, fun _ ↦ hbd, hct, hcc⟩
  · obtain ⟨Z, hZ, -, hZt, hZc⟩ := hbA β hβ hg K hK
    exact isSigmaCentredIn_of_covering_colours (M := M.carrier) _ h1 hZ hZt hZc

end TopologyByExample.Forcing
