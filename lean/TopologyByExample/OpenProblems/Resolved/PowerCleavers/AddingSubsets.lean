/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PowerCleavers.Comparisons
public import TopologyByExample.Forcing.PowerFunction.PeakFirst
import TopologyByExample.Forcing.Cardinals.RegularPowers
import TopologyByExample.Forcing.Preservation.Antichains
import TopologyByExample.Forcing.Preservation.PowerSetNames
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A flat power function above the power of the continuum

Add ℵ₄ subsets of ℵ₂ over a model of GCH. No short sequences are added, so
CH and the power of ℵ₁ are preserved. Antichains have size at most ℵ₂,
hence at most ℵ₄ nice names suffice for all subsets of ℵ₃.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.PowerCleavers

open Forcing
open scoped Cardinal

section Counting

variable {M : Set ZFSet.{0}} [TransitiveModel M]

/-- The possible graphs are small subsets of a set of size ℵ₄. -/
private theorem graph_bound (hg : GCHIn M) :
    HasInjectionIn M (addOmega2Poset M (alephNatIn M 4) (alephNatIn_mem 4)).P
      (alephNatIn M 4) := by
  have ht := TransitiveModel.zfNat_mem (M := M) 2
  have h₂ : aleph2In M ∈ M := aleph2In_mem
  have hk := alephNatIn_mem (M := M) 4
  obtain ⟨hr, hw⟩ := isRegularCardinalIn_alephNatIn (M := M) 3
  have hsub := omega_subset_alephNatIn (M := M) 4
  have h₁ : aleph1In M ∈ alephNatIn M 4 :=
    alephNatIn_mem_of_lt (m := 1) (by decide)
  have h₂k : aleph2In M ∈ alephNatIn M 4 :=
    alephNatIn_mem_of_lt (m := 2) (by decide)
  have hf := hasInjectionIn_funsIn_of_gch_regular hg hk hr hw h₁ hk (hasInjectionIn_refl hk)
  have hd := TransitiveModel.prod_mem hk h₂
  have hc := TransitiveModel.prod_mem hd ht
  have htω := isOrdinal_omega.isTransitive _ (zfNat_mem_omega.{0} 2)
  have hdk := hasInjectionIn_prod_of_bounds hk hr.1 hsub hk h₂ (hasInjectionIn_refl hk)
    (hasInjectionIn_of_subset h₂ (hr.1.1.isTransitive _ h₂k))
  have hck := hasInjectionIn_prod_of_bounds hk hr.1 hsub hd ht hdk
    (hasInjectionIn_of_subset ht (htω.trans hsub))
  have hp := (addOmega2Poset M _ hk).P_mem
  refine hasInjectionIn_trans hp (smallSubsetsIn_mem hc) hk
    (hasInjectionIn_of_subset hp fun p h ↦ ?_)
    (hasInjectionIn_smallSubsetsIn hk hr.1 hsub hf hc hck)
  obtain ⟨hpm, hs, _, hsmall⟩ := (mem_addOmega2Poset_P hk).mp h
  have hb := smallIn_of_isCountableIn ht (hasInjectionIn_of_subset ht htω)
  refine (mem_smallSubsetsIn hc).mpr ⟨hpm, hs, smallIn_of_subset hpm
    (TransitiveModel.prod_mem (dom_mem hpm) ht) ?_ (smallIn_prod (dom_mem hpm) ht hsmall hb)⟩
  intro z hz
  obtain ⟨x, _, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨y, hz⟩, hy⟩

/-- Count the possible antichains by enumerating each with at most ℵ₂ terms. -/
private theorem antichain_bound (hg : GCHIn M) :
    HasInjectionIn M (antichainsIn M (addOmega2Poset M (alephNatIn M 4) (alephNatIn_mem 4)))
      (alephNatIn M 4) := by
  have hk := alephNatIn_mem (M := M) 4
  have h₂ : aleph2In M ∈ M := aleph2In_mem
  have h₂k : aleph2In M ∈ alephNatIn M 4 :=
    alephNatIn_mem_of_lt (m := 2) (by decide)
  obtain ⟨hr, hw⟩ := isRegularCardinalIn_alephNatIn (M := M) 3
  let P := addOmega2Poset M _ hk
  have hcc := addOmega2Poset_hasKappaCC_of_power (powerOneLeTwoIn_of_gch hg) hk
  refine hasInjectionIn_trans (antichainsIn_mem P) (TransitiveModel.funsIn_mem h₂ hk) hk
    (hasInjectionIn_antichainsIn_funsIn hk (omega_subset_alephNatIn 4) h₂ P
      (graph_bound hg) ?_)
    (hasInjectionIn_funsIn_of_gch_regular hg hk hr hw h₂k hk (hasInjectionIn_refl hk))
  intro A hA ha
  obtain ⟨μ, hμ, hi⟩ := hcc A hA ha
  exact hasInjectionIn_trans hA (TransitiveModel.trans (cardSuccIn_mem h₂) hμ) h₂ hi
    (hasInjectionIn_of_mem_cardSuccIn h₂ hμ)

end Counting

/-- With CH and the power of ℵ₁ unchanged, the powers at ℵ₂ and ℵ₃ can agree. -/
def densityModel : ConsistentWithZFC
    ((2 : Cardinal.{0}) ^ ℵ₀ ≤ ℵ₁ ∧ (2 : Cardinal.{0}) ^ ℵ₁ ≤ Cardinal.aleph 2 ∧
      (2 : Cardinal.{0}) ^ Cardinal.aleph 3 ≤ 2 ^ Cardinal.aleph 2) where
  sentence := (comparison 0 1 false).and ((comparison 1 2 false).and (comparison 3 2 true))
  isSentence := rfl
  faithful := by
    have h := and_congr (upper 0 1) (and_congr (upper 1 2) (flat 3 2))
    simp only [Nat.cast_zero, Nat.cast_one, Nat.cast_ofNat, Cardinal.aleph_zero] at h
    exact h
  model := by
    obtain ⟨M, _, hg, _⟩ := exists_ctm_constructible.{0}
    have hk := alephNatIn_mem (M := M.carrier) 4
    have h3 := alephNatIn_mem (M := M.carrier) 3
    have h1 := alephNatIn_mem (M := M.carrier) 1
    let P := addOmega2Poset M.carrier _ hk
    obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
    let N := M.extend P hG
    have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
    have hp := powerOneLeTwoIn_of_gch hg
    have ha (n : ℕ) : alephNatIn N.carrier n = alephNatIn M.carrier n :=
      addOmega2Poset_preserves_alephNat_of_power M hp hk hG n
    refine ⟨N, (comparison_iff 0 1 false).mpr ?_, (comparison_iff 1 2 false).mpr ?_,
      (comparison_iff 3 2 true).mpr ?_⟩
    · exact countablyClosed_preserves_chIn M P (addOmega2Poset_countablyClosed hk) hG
        (gchIn_implies_chIn hg)
    · have hs := addOmega2Poset_shortSequences M hk hG
      change HasInjectionIn N.carrier
        (TransitiveModel.powersetIn N.carrier (alephNatIn N.carrier 1)) (alephNatIn N.carrier 2)
      rw [ha 1, ha 2, hs.powersetIn_eq aleph1In_mem_aleph2In h1 (hasInjectionIn_refl h1)]
      exact hp.in_larger_model hMN
    · have hl := addOmega2Poset_adds_kappa_subsets M hk hG (ha 2)
      change HasInjectionIn N.carrier
        (TransitiveModel.powersetIn N.carrier (alephNatIn N.carrier 3))
        (TransitiveModel.powersetIn N.carrier (alephNatIn N.carrier 2))
      rw [ha 3]
      obtain ⟨hr, hw⟩ := isRegularCardinalIn_alephNatIn (M := M.carrier) 3
      have hnames := TransitiveModel.funsIn_mem h3 (antichainsIn_mem P)
      have hb := hasInjectionIn_funsIn_of_gch_regular hg hk hr hw (alephNatIn_mem_succ 3)
        (antichainsIn_mem P) (antichain_bound hg)
      exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hMN h3)) (hMN hk)
        (TransitiveModel.powersetIn_mem (alephNatIn_mem 2))
        (hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hMN h3)) (hMN hnames) (hMN hk)
          (ccc_powersetIn_injects_funsIn_antichains M P hG h3) (hb.in_larger_model hMN)) hl

assert_standard_axioms densityModel

end TopologyByExample.OpenProblems.Resolved.PowerCleavers
