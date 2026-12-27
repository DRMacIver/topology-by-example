/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.CountablePower.Sentence
public import TopologyByExample.Forcing.HighSplitting.Model
public import TopologyByExample.Forcing.HighSplitting.Rows
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.PowerFunction.ContinuumSentence
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Cardinals.Continuum
import TopologyByExample.Forcing.Cardinals.TowerLength
import TopologyByExample.Forcing.Cohen.BoundingNumber
import TopologyByExample.Forcing.Cohen.Precaliber
import TopologyByExample.Forcing.Cohen.Profiles
import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
import TopologyByExample.Forcing.MartinAxiom.LadderChain
import TopologyByExample.Forcing.MartinAxiom.LadderPoset
import TopologyByExample.Forcing.Preservation.PowerBounds

/-!
# Large countable powers of `ℵ_ω` with a high splitting family

A lower bound for the number of countable sequences in `ℵ_ω` survives extensions which preserve the
cardinals in question. From a model of the continuum hypothesis with many countable sequences in
`ℵ_ω` one obtains such a model with a high splitting family and a larger continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open TopologyByExample.Cardinals
open scoped Cardinal Ordinal

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]

/-- The old functions remain functions on the same sets in a larger model. -/
theorem funsIn_subset (h : M ⊆ N) {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    TransitiveModel.funsIn M a b ⊆ TransitiveModel.funsIn N a b := by
  intro f hf
  obtain ⟨hm, hfun⟩ := (TransitiveModel.mem_funsIn ha hb).mp hf
  exact (TransitiveModel.mem_funsIn (h ha) (h hb)).mpr ⟨h hm, hfun⟩

private theorem succ_chain (M : Set ZFSet.{u}) [TransitiveModel M] (n : ℕ) :
    IsCardinalIn M ((cardSuccIn M)^[n] (alephOmegaIn M)) ∧
      aleph1In M ⊆ (cardSuccIn M)^[n] (alephOmegaIn M) := by
  induction n with
  | zero => exact ⟨isCardinalIn_alephOmegaIn, alephNatIn_subset_alephOmegaIn 1⟩
  | succ n ih =>
    have h := iter_cardSuccIn_mem (M := M) alephOmegaIn_mem n
    rw [Function.iterate_succ_apply']
    exact ⟨isCardinalIn_cardSuccIn h, fun _ hx ↦ (isOrdinal_cardSuccIn h).isTransitive _
      (mem_cardSuccIn_of_isOrdinal h ih.1.1) (ih.2 hx)⟩

/-- A lower bound for the number of countable sequences survives any
extension that preserves ℵ_ω and the relevant successor operation. -/
theorem CountablePowerIn.preserve {n : ℕ} (hp : CountablePowerIn M n)
    (h : M ⊆ N) (ha : alephOmegaIn N = alephOmegaIn M)
    (hs : ∀ {κ}, κ ∈ M → IsCardinalIn M κ → aleph1In M ⊆ κ →
      cardSuccIn N κ = cardSuccIn M κ) :
    CountablePowerIn N n := by
  have hA : alephOmegaIn M ∈ M := alephOmegaIn_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have he (k : ℕ) : (cardSuccIn N)^[k] (alephOmegaIn M) =
      (cardSuccIn M)^[k] (alephOmegaIn M) := by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih]
      exact hs (iter_cardSuccIn_mem hA k) (succ_chain M k).1 (succ_chain M k).2
  unfold CountablePowerIn at hp ⊢
  rw [ha, he]
  have hF := h (TransitiveModel.funsIn_mem hW hA)
  exact hasInjectionIn_trans (h (iter_cardSuccIn_mem hA n)) hF
    (TransitiveModel.funsIn_mem (h hW) (h hA)) (hp.in_larger_model h)
    (hasInjectionIn_of_subset hF (funsIn_subset h hW hA))

/-- Starting with CH and a specified supply of countable sequences, add
a splitting family and raise the continuum to ℵ_(k+1). -/
theorem exists_ctm_singular_gap (k n : ℕ) (M : CTM.{u}) (hch : CHIn M.carrier)
    (hp : CountablePowerIn M.carrier n) :
    ∃ L : CTM.{u}, Satisfies L.carrier familySentence ∧
      Satisfies L.carrier (continuumAtSentence (k + 1)) ∧
      Satisfies L.carrier (countablePowerSentence n) := by
  have hA : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
  let P := addOmega1Poset M.carrier (alephOmegaIn M.carrier) hA
  have hcc : HasAleph2CC M.carrier P := addOmega1Poset_aleph2_cc_of_ch hch hA
  have hcl : IsCountablyClosedIn M.carrier P := addOmega1Poset_isCountablyClosed hA
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hpN : CountablePowerIn N.carrier n := hp.preserve
    (subset_genericExtension P hG.one_mem)
    (aleph2CC_and_countablyClosed_preserves_alephOmega M P hcl hcc hG)
    (aleph2CC_and_countablyClosed_preserves_cardSuccIn M P hcl hcc hG)
  have hchN : CHIn N.carrier := countablyClosed_preserves_chIn M P hcl hG hch
  have hα := alephNatIn_mem (M := N.carrier) (k + 1)
  let Q := cohenPoset N.carrier (alephNatIn N.carrier (k + 1)) hα
  have hccc : HasCCC N.carrier Q := cohenPoset_hasCCC hα
  obtain ⟨J, hJ, _⟩ := exists_generic N Q Q.one_mem_P
  let L := N.extend Q hJ
  have hpL : CountablePowerIn L.carrier n := hpN.preserve
    (subset_genericExtension Q hJ.one_mem) (ccc_alephOmegaIn_eq N Q hccc hJ)
    (fun hm hc _ ↦ ccc_cardSuccIn_eq N Q hccc hJ hm hc)
  exact ⟨L, afterCohen_of_generic (k + 1) M hch _ hA (fun _ h ↦ h) G hG J hJ,
    (satisfies_continuumAtSentence_iff _).mpr
      (cohenPoset_alephNat_continuumEqAlephNat_of_ch N hchN k hJ),
    (satisfies_countablePowerSentence_iff n).mpr hpL⟩

/-- Conditional on an initial model with CH and ℵ_(ω+n+1) many countable
sequences in ℵ_ω, retain that lower bound together with the branch family
and continuum ℵ₇. -/
def singularFamilyGapConsistentWithZFC (n : ℕ)
    (h : ∃ M : CTM.{0}, CHIn M.carrier ∧ CountablePowerIn M.carrier (n + 1)) :
    ConsistentWithZFC (Nonempty (SingularTests.Family (Cardinal.aleph.{0} ω)) ∧
      (𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Order.succ^[n] (Cardinal.aleph.{0} ω) < (Cardinal.aleph.{0} ω) ^ ℵ₀) where
  sentence := familySentence.and ((continuumAtSentence 7).and (countablePowerSentence (n + 1)))
  isSentence := by
    change max 0 (max 0 (countablePowerSentence (n + 1)).freeBound) = 0
    rw [show (countablePowerSentence (n + 1)).freeBound = 0 from
      isSentence_countablePowerSentence (n + 1)]
    rfl
  faithful := and_congr (satisfies_familySentence_iff.trans existsFamilyIn_univ_iff)
    (and_congr (satisfies_continuumAtSentence_univ_iff 7)
      (satisfies_countablePowerSentence_univ_iff n))
  model := by
    obtain ⟨M, hch, hp⟩ := h
    exact exists_ctm_singular_gap 6 (n + 1) M hch hp

assert_standard_axioms singularFamilyGapConsistentWithZFC

end TopologyByExample.Forcing.Singular
