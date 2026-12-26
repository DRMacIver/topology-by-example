/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.ChainFar
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperTreeAxiom.Names
import TopologyByExample.Forcing.ProperTreeAxiom.Souslin
import TopologyByExample.Forcing.SymmetricSystems.FarLevels
import TopologyByExample.Forcing.SymmetricSystems.FreeSequence
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# The forcing with finite chains adds a free sequence

Let `R` be a splitting relation of being far in a model in which no tower has length `ω₁`, let `T`
be a Souslin tree, and let `U` be a generic filter for the poset of infinite sets modulo finite
sets. If the extension by `U` has no free sequence for `R`, then in this extension there is a
proper poset which keeps the Souslin tree and adds a free sequence for `R`.

* `hasFreeSequenceOver_chainPoset`: the free sequence is read off from the levels of the chain.
* `exists_poset_of_far`: the theorem, also when the first extension has a free sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.FiniteChains

open Forcing TransitiveModel IndependentSplitting SymmetricSystems

/-- **The forcing with finite chains adds a free sequence.** -/
theorem hasFreeSequenceOver_chainPoset {M : CTM.{u}} (Q : FarFamily M.carrier) {N : CTM.{u}}
    (hMN : M.carrier ⊆ N.carrier) (h1 : aleph1In N.carrier = aleph1In M.carrier)
    {E : ChainSys N.carrier} {X : ZFSet.{u}} (hPt : E.Pt = Q.Pt)
    (hX : ZFSet.IsFunc Q.Pt (powersetIn M.carrier ZFSet.omega) X)
    (hB : ZFSet.IsFunc Q.Pt (infs M.carrier) E.nb)
    (hR : ∀ j ∈ Q.Pt, ZFSet.pair (ZFSet.omega \ apply X j) (apply E.nb j) ∈ Q.R)
    (hinn : ∀ i j, ZFSet.pair i j ∈ E.inn → Q.Off (apply X j) i)
    (hok : ∀ b i, ZFSet.pair b i ∈ E.ok → b ∈ Q.val i)
    {G : Set ZFSet.{u}} (hG : IsGeneric (chainPoset E) G) :
    HasFreeSequenceOver M.carrier (N.extend _ hG).carrier Q.R := by
  have hG1 := chainPoset_aleph1In_eq hG
  obtain ⟨L, hL, hLi⟩ := exists_levels hG
  refine Q.hasFreeSequenceOver (hMN.trans (subset_genericExtension _ hG.one_mem))
    (hG1.trans h1) hL hX hB hR (fun α i h ↦ ?_) (fun β hβ ↦ ?_)
    fun δ j h ↦ ?_
  · have h := (hLi _ _).mp h
    exact ⟨hG1 ▸ h.level_mem, hPt ▸ h.point_mem⟩
  · obtain ⟨α, i, h, hβα⟩ := exists_level hG (hG1 ▸ hβ)
    exact ⟨α, i, (hLi _ _).mpr h, hβα⟩
  · obtain ⟨s, hs, hne, hs1, h⟩ := ((hLi _ _).mp h).exists_finite hG
    refine ⟨s, hs, hne, hPt ▸ hs1, fun α i hl ↦ ?_⟩
    have hl := (hLi _ _).mp hl
    exact ⟨fun hα ↦ let ⟨x, hx, hix⟩ := (h α i hl).1 hα; ⟨x, hx, hinn _ _ hix⟩,
      fun hα x hx ↦ hok _ _ ((h α i hl).2 hα x hx)⟩

/-- **The forcing for a relation of being far.** Let `R` be a splitting relation of being far in a
model without towers of length `ω₁`, and let `T` be a Souslin tree. In each extension by the poset
of infinite sets modulo finite sets there is a proper poset which keeps the Souslin tree and forces
a free sequence for `R`. -/
theorem exists_poset_of_far {M : CTM.{u}} (ht : ¬ TowerNumberEqAleph1In M.carrier)
    {R T : ZFSet.{u}} (hRM : R ∈ M.carrier)
    (hf : IsFarOn ZFSet.omega (powersetIn M.carrier ZFSet.omega) R)
    (hs : IsSplittingFarOn ZFSet.omega (powersetIn M.carrier ZFSet.omega) R)
    (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
    (hT1 : HasInjectionIn M.carrier T (aleph1In M.carrier))
    {U : Set ZFSet.{u}} (hU : IsGeneric (infPoset M.carrier) U) :
    ∃ P : ForcingPoset (M.extend _ hU).carrier, IsProperIn (M.extend _ hU).carrier P ∧
      ∀ G (hG : IsGeneric P G),
        IsBinarySouslinTreeIn ((M.extend _ hU).extend _ hG).carrier T ∧
          HasFreeSequenceOver M.carrier ((M.extend _ hU).extend _ hG).carrier R := by
  have hsub : M.carrier ⊆ (M.extend _ hU).carrier := subset_genericExtension _ hU.one_mem
  have hT' := countablyClosed_preserves_souslin_tree M _ infPoset_isCountablyClosed hU hTM hT
  obtain ⟨Q, rfl⟩ := exists_farFamily hRM hf hs
  have h1 := countablyClosed_aleph1In_eq M _ infPoset_isCountablyClosed hU
  by_cases hno : HasFreeSequenceOver M.carrier (M.extend _ hU).carrier Q.R
  · obtain ⟨P, hP, -, -, hPp⟩ := exists_trivial_poset (M.extend _ hU)
    refine ⟨P, hPp, fun G hG ↦ ⟨?_, hno.mono hsub (subset_genericExtension _ hG.one_mem)
      fun _ h ↦ h⟩⟩
    have hs : (M.extend _ hU).carrier ⊆ ((M.extend _ hU).extend P hG).carrier :=
      subset_genericExtension _ hG.one_mem
    exact (holds_souslinF_iff (N := ((M.extend _ hU).extend P hG).carrier) (hs (hsub hTM))).mp
      (keeps_of_trivial _ P hP ((holds_souslinF_iff (hsub hTM)).mpr hT') G hG)
  obtain ⟨D, hS, hPt, X, -, hX, hB, hR, hinn, hok⟩ :=
    exists_chainData Q hU ht hno hTM hT1 (hsub hTM) hT'
  obtain ⟨E, rfl⟩ := D.exists_sys
  exact ⟨chainPoset E, chainPoset_isProperIn E, fun G hG ↦
    ⟨chainPoset_keeps_souslin (hsub hTM) hT' hS hG,
      hasFreeSequenceOver_chainPoset Q hsub h1 hPt hX hB hR hinn hok hG⟩⟩

end TopologyByExample.FiniteChains
