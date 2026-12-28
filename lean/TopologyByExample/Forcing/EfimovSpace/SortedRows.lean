/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.EfimovSpace.SortedStages
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.Sorted.Axiom
import TopologyByExample.Forcing.HechlerQSet.Separate
import TopologyByExample.Forcing.IndependentSplitting.Reals
import TopologyByExample.Forcing.IndependentSplitting.Rows
import TopologyByExample.Forcing.JointProfiles.FiniteSupport

/-!
# Refined splitting with small splitting number and large bounding number

In both extensions the ground-model splitting family survives, and the
avoiding orders give an uncountable `Q`-set and cofinally many dominating
and Cohen reals. When the extra orders are used, the resulting forcing
axiom rules out Souslin trees. Otherwise every iterand is centred in
countably many pieces and a ground-model tree survives.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EfimovSpace

open TransitiveModel UniverseProfile IndependentSplitting

variable {M : CTM.{u}} {S : Setup M} {B : Book M} {G : Set ZFSet.{u}} {s : Bool}

/-- The optional stages decide whether the Souslin hypothesis holds. -/
theorem IsSortedBook.souslin (hB : IsSortedBook S s B) (hdia : DiamondIn M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G) :
    s ↔ ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier := by
  refine ⟨fun hs ↦ Sorted.not_existsBinarySouslinTreeIn (hB.uses hs) hG, fun hn ↦ ?_⟩
  by_contra hs
  obtain ⟨T, hT, hTS⟩ := diamondIn_implies_existsBinarySouslinTreeIn hdia
  refine hn ⟨T, subset_genericExtension _ hG.one_mem hT,
    fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
      (fun β hβ _ K hK ↦ ?_) B.index_top hG hT hTS⟩
  obtain ⟨_, _, hc⟩ := (hB.sort_or_centring hβ hK).resolve_left fun h ↦ hs h.1
  exact hc.isSigmaCentredIn rfl rfl

/-- **Systems of nodes with refinements where `𝔰 = ℵ₁ < 𝔟` and an uncountable `Q`-set
exists**, with either truth value of the Souslin hypothesis. -/
theorem exists_ctm_refinedSplitting_sorted (sh : Bool) :
    ∃ N : CTM.{u}, (withQSet true true true true true false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ RefinedSplittingIn N.carrier := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} false
  obtain ⟨raw, hr, hrf, -⟩ := exists_fsBookkeeping_of_gch (hM.gch rfl)
  obtain ⟨S, -⟩ := exists_setup M hr hrf
  obtain ⟨B, hB, hcopies⟩ := exists_isSortedBook hM.ch
    (hM.gch rfl _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) S sh
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (ForcingPoset.one_mem_P _)
  have hs := hB.splittingNumberEqAleph1In hG hM.ch
  obtain ⟨hb, hC⟩ := not_bounding_and_not_meagreCovering M B.mem B.func hM.ch S.codes.B_mem
    (hcopies _ bad_mem) hG
  have hc := continuumEqAleph2In_of_ccc hM.ch (fsIter_hasCCC M B.mem B.func _ B.index_top)
    hasInjectionIn_fsDomain_aleph2 hG fun h ↦ hb (chIn_implies_boundingNumberEqAleph1In h)
  have hQ : ExistsQSetIn (M.extend _ hG).carrier :=
    Avoid.existsQSetIn M B.mem B.func S.codes (Ψ := fun _ _ ↦ False) (p := ∅)
      (fun _ _ h ↦ h.elim) (fun F hF α₀ hα _ ↦ hcopies F hF α₀ hα) hG
  exact ⟨_, (InvariantValues.of_large_bounding (iff_of_true rfl hs) hb hC).holds_withQSet hc hQ
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs) (hB.souslin hM.diamond hG),
      hc, hB.refinedSplittingIn hG hM.ch⟩

end TopologyByExample.Forcing.EfimovSpace
