/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MpTr
public import TopologyByExample.Forcing.Constructible.DiamondStat.Model
import TopologyByExample.Forcing.Internal.Reals.MpModels
import TopologyByExample.Forcing.AutomorphismModels.Reaching.SilverCohen
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.FilledTowers.CentredRows
import TopologyByExample.Forcing.JointProfiles.IterationPower
import TopologyByExample.Forcing.ProperIteration.Alternate
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperModels.Cohen
import TopologyByExample.Forcing.RandomExtension.Borel
import TopologyByExample.Forcing.SilverModels.Spec
import TopologyByExample.Crosswalk.AssertDecl

/-!
# All three possible pairs of values by forcing over a single ground

Start in a countable transitive model with GCH and diamond for stationary systems.
The Miller iteration gives productivity. A mixture of Silver and Cohen forcing
gives triviality. A tower iteration forcing the σ-centred fragment of Martin's
axiom gives neither. Each conclusion holds for every generic filter over the
given ground, and each extension has continuum ℵ₂.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel ProperIteration

variable {M : CTM.{u}}

/-- A forcing poset in the specified ground decides both statements and makes
the continuum equal to ℵ₂. -/
@[expose] def CanForcePair (M : CTM.{u}) (productive trivial : Bool) : Prop :=
  ∃ P : ForcingPoset M.carrier, ∀ G, ∀ hG : IsGeneric P G,
    ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      (Mp (M.extend _ hG).carrier ↔ productive) ∧ (Tr (M.extend _ hG).carrier ↔ trivial)

/-- The Miller iteration forces productivity and nontriviality. -/
theorem Mp.can_force (hc : CHIn M.carrier) : CanForcePair M true false := by
  refine ⟨millerIterPoset M, fun G hG ↦ ?_⟩
  have h2 := continuumEqAleph2In_miller hc hG
  have hp := (miller_extension hc hG).2
  exact ⟨h2, by simp [hp], by simp [not_tr hp h2]⟩

/-- The Silver and Cohen iteration forces triviality and failure of productivity. -/
theorem Tr.can_force (hc : CHIn M.carrier) (hd : DiamondStatIn M.carrier) :
    CanForcePair M false true := by
  obtain ⟨T, hT, ht⟩ := TrivialGluing.exists_silver_cohen_automorphismsInducedIn hc hd
  let S := mix (cohenSpec M aleph2In_mem isOrdinal_aleph2In) (Silver.silverSpec M) hT
  have hAll : AllPic S :=
    allPic_mix hT (supplies_cohen_isPicIn M _ _) Silver.supplies_silver_isPicIn
  refine ⟨TrivialInPowerRows.last S, fun G hG ↦ ?_⟩
  have h := iff_automorphismsInducedIn.mpr (ht G hG)
  have h2 : ContinuumEqAleph2In (M.extend _ hG).carrier :=
    ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem
      (fun hc ↦ not_of_chIn hc h), hAll.continuum_le hc hG⟩
  have hn : ¬ Mp (M.extend _ hG).carrier := fun hp ↦ Mp.not_tr hp h2 h
  exact ⟨h2, by simp [hn], iff_of_true h rfl⟩

/-- The mixed tower iteration forces a nontrivial automorphism and a large
meagre covering number, ruling out productivity. -/
theorem CanForcePair.neither (hg : GCHIn M.carrier) : CanForcePair M false false := by
  obtain ⟨B, hB⟩ := MixedTower.exists_centred_book M hg
  refine ⟨B.poset B.index_top, fun G hG ↦ ?_⟩
  obtain ⟨hma, hc, ha, -⟩ := hB G hG
  have hcov := martinAxiomSigmaCentredIn_implies_not_meagreCoveringEqAleph1In hma
    (continuumEqAleph2In_implies_not_chIn hc)
  have hn : ¬ Mp (M.extend _ hG).carrier := fun hp ↦ hcov (Mp.invariants hp hc).2.1
  exact ⟨hc, by simp [hn], by simp [Tr.not_iff.mpr ha]⟩

/-- Over any such ground the three compatible pairs are exactly the forceable ones. -/
theorem canForcePair_iff (hg : GCHIn M.carrier) (hd : DiamondStatIn M.carrier)
    (productive trivial : Bool) :
    CanForcePair M productive trivial ↔ ¬ (productive ∧ trivial) := by
  constructor
  · rintro ⟨P, hP⟩ ⟨hp, ht⟩
    obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
    obtain ⟨hc, h, h'⟩ := hP G hG
    exact Mp.not_tr (h.mpr hp) hc (h'.mpr ht)
  · intro hn
    have hc := gchIn_implies_chIn hg
    cases productive <;> cases trivial
    · exact .neither hg
    · exact Tr.can_force hc hd
    · exact Mp.can_force hc
    · exact (hn ⟨rfl, rfl⟩).elim

/-- A single ground model, initially satisfying neither statement, suffices. -/
theorem exists_ground_for_pairs : ∃ M : CTM.{u}, ¬ Mp M.carrier ∧ ¬ Tr M.carrier ∧
    ∀ productive trivial, CanForcePair M productive trivial ↔ ¬ (productive ∧ trivial) := by
  obtain ⟨M, hL, hg, -⟩ := exists_ctm_constructible.{u}
  have hc := gchIn_implies_chIn hg
  exact ⟨M, Mp.not_of_chIn hc, Tr.not_of_chIn hc,
    canForcePair_iff hg (diamondStatIn_of_satisfies_axL hL)⟩

assert_standard_axioms exists_ground_for_pairs

end TopologyByExample.Forcing.Internal
