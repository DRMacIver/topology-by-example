/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.SortedStages
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.Sorted.Axiom
import TopologyByExample.Forcing.EfimovSpace.PairedBook
import TopologyByExample.Forcing.EfimovSpace.Tower
import TopologyByExample.Forcing.HechlerQSet.Separate
import TopologyByExample.Forcing.IndependentSplitting.Reals
import TopologyByExample.Forcing.IndependentSplitting.Rows
import TopologyByExample.Forcing.IndependentSplitting.Splitting
import TopologyByExample.Forcing.JointProfiles.FiniteSupport

/-!
# Refined splitting with large bounding number and an uncountable Q-set

Avoiding orders give an uncountable `Q`-set and cofinally many dominating
and Cohen reals. Two independent choices remain. Adding Laver-Prikry
stages increases the splitting number while covers of separation matrices
give a small tower. Without these stages an old splitting family survives.
The optional sorting stages give the Souslin hypothesis. Without them
every iterand is centred in countably many pieces and an old tree survives.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel UniverseProfile IndependentSplitting Sorted

variable {M : CTM.{u}} {S : Setup M} {B : Book M} {G : Set ZFSet.{u}} {s : Bool}

/-- The optional stages decide whether the Souslin hypothesis holds. -/
theorem souslin_of_sorts (huse : s → B.SchedulesNames (SomeSet WithSort) ZFSet.omega)
    (hsort : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, ∀ K,
      ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K, (s ∧ Sorts B hβ) ∨ ∃ I W,
        IsCentring (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) I W)
    (hdia : DiamondIn M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G) :
    s ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  refine ⟨fun hs ↦ Sorted.not_existsBinarySouslinTreeIn (huse hs) hG, fun hn ↦ ?_⟩
  by_contra hs
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hdia
  refine hn ⟨T, subset_genericExtension _ hG.one_mem hT,
    fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
      (fun β hβ _ K hK ↦ ?_) B.index_top hG hT hTS⟩
  obtain ⟨_, _, hc⟩ := (hsort β hβ K hK).resolve_left fun h ↦ hs h.1
  exact hc.isSigmaCentredIn rfl rfl

/-- **Systems of nodes with refinements where `𝔱 = ℵ₁ < 𝔟` and an uncountable `Q`-set
exists**, with either value of the splitting number and either truth value of the
Souslin hypothesis. -/
theorem exists_ctm_refinedSplitting_avoiding (small sh : Bool) :
    ∃ N : CTM.{u}, (withQSet small true true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ RefinedSplittingIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨raw, hr, hrf, -⟩ := exists_fsBookkeeping_of_gch (hM.gch rfl)
  obtain ⟨S, -⟩ := exists_setup M hr hrf
  have hpow := hM.gch rfl _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
  obtain ⟨B, huse, hcopies, hB⟩ :
      ∃ B : Book M, (sh → B.SchedulesNames (SomeSet WithSort) ZFSet.omega) ∧
        B.Visits (avoiding S) ∧ ((small ∧ IsSortedBook S sh B) ∨
          (¬small ∧ PairedSteps S sh B (SomeSet WithSort) ZFSet.omega)) := by
    cases small
    · obtain ⟨B, hB, huse, hcopies⟩ := exists_pairedSteps hM.ch hpow S sh
        (Φ := SomeSet WithSort) pureFormula_withSort.ex omega_mem
      exact ⟨B, huse, hcopies, .inr ⟨Bool.false_ne_true, hB⟩⟩
    obtain ⟨B, hB, hcopies⟩ := exists_isSortedBook hM.ch hpow S sh
    exact ⟨B, hB.uses, hcopies, .inl ⟨rfl, hB⟩⟩
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (ForcingPoset.one_mem_P _)
  have htree := souslin_of_sorts huse (fun _ hβ _ hK ↦ hB.elim
    (fun h ↦ h.2.sort_or_centring hβ hK) (fun h ↦ h.2.sort_or_centring hβ hK)) hM.diamond hG
  obtain ⟨hb, hC⟩ := not_bounding_and_not_meagreCovering M B.mem B.func hM.ch S.codes.B_mem
    (hcopies _ bad_mem) hG
  have hc := continuumEqAleph2In_of_ccc hM.ch (fsIter_hasCCC M B.mem B.func _ B.index_top)
    hasInjectionIn_fsDomain_aleph2 hG fun h ↦ hb (chIn_implies_boundingNumberEqAleph1In h)
  have hQ : ExistsQSetIn (M.extend _ hG).carrier :=
    Avoid.existsQSetIn M B.mem B.func S.codes (Ψ := fun _ _ ↦ False) (p := ∅)
      (fun _ _ h ↦ h.elim) (fun F hF α₀ hα _ ↦ hcopies F hF α₀ hα) hG
  suffices (small ↔ SplittingNumberEqAleph1In (M.extend _ hG).carrier) ∧
      TowerNumberEqAleph1In (M.extend _ hG).carrier ∧ RefinedSplittingIn (M.extend _ hG).carrier
      from ⟨_, (InvariantValues.of_large_bounding this.1 hb hC).holds_withQSet hc hQ
        this.2.1 htree, hc, this.2.2⟩
  rcases hB with ⟨hsmall, h⟩ | ⟨hn, h⟩
  · have hs := h.splittingNumberEqAleph1In hG hM.ch
    exact ⟨iff_of_true hsmall hs, splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs,
      h.refinedSplittingIn hG hM.ch⟩
  obtain ⟨I, hN, hIe, hcov⟩ := exists_branchCovers hG hM.ch S (fun _ ↦ h.good)
    (fun _ ↦ h.sortedAt hG) (fun _ ↦ h.cohenAt) (fun _ ↦ h.preservesGenerated hG hM.ch hM.diamond)
  exact ⟨iff_of_false hn (h.limitPairs.not_splittingNumberEqAleph1In hM.ch hM.diamond hG),
    hcov.towerNumberEqAleph1In hG hN hIe,
    refinedSplittingIn_of_separates hG hN (separates_of_columnCover hG hcov)⟩

/-- The variant retaining a small splitting family. -/
theorem exists_ctm_refinedSplitting_sorted (sh : Bool) :
    ∃ N : CTM.{u}, (withQSet true true true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ RefinedSplittingIn N.carrier :=
  exists_ctm_refinedSplitting_avoiding true sh

end TopologyByExample.Forcing.EfimovSpace
