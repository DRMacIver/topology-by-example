/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Coding
public import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.Boolean.Strict
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.ModelProfiles
import all TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.Universe.QSet

/-!
# Remembering the Cohen preparation

The coding iterations require a sequence in one model, together with the
description of its labels in the preceding model. `Prepared` makes that
information available to each construction. After either choice of tree
bookkeeping the Q-set is the set of reals of the original ground.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.QSetIteration.Model`, `Forcing.RandomTreeIteration.QSet` and
`Forcing.CanjarQSet.Model`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel

/-- The two models and the sequence retained from the Cohen stage. -/
structure Prepared (M₀ M : CTM.{u}) (d : EscapeData.{u}) : Prop where
  /-- Inclusion of the original ground. -/
  sub : M₀.carrier ⊆ M.carrier
  /-- The first uncountable cardinal did not change. -/
  one : aleph1In M.carrier = aleph1In M₀.carrier
  /-- CH before the preparation. -/
  ch : CHIn M₀.carrier
  /-- GCH in the prepared model. -/
  gch : GCHIn M.carrier
  /-- A tree in the prepared model. -/
  tree : ExistsBinarySouslinTreeIn M.carrier
  /-- All parameters of the sequence belong to the prepared model. -/
  data : d.In M.carrier
  /-- The Cohen sequence escapes small sets. -/
  escapes : d.Escapes M.carrier
  /-- The operation joining two labels belongs to the prepared model. -/
  join : ∃ j ∈ M.carrier, IsJoin d j
  /-- The length is the first uncountable ordinal. -/
  index : d.W = aleph1In M.carrier
  /-- The points lie in Cantor space. -/
  points : d.L = cantorRealsIn M.carrier
  /-- The labels are the original subsets of the naturals. -/
  labels : d.Z = powersetIn M₀.carrier ZFSet.omega
  /-- The tests use finite subsets of the naturals. -/
  finite : d.F = b3FinSubsetsIn M₀.carrier ZFSet.omega

/-- Coding after preparation, uniform in all the prepared data. -/
@[expose] def AfterCohen (x : Pattern) (sh : Bool) : Prop :=
  ∀ {M₀ M : CTM.{u}} {d : EscapeData.{u}}, Prepared M₀ M d → x.CodeStep sh M

variable {M₀ M : CTM.{u}} {d : EscapeData.{u}} {x : Pattern} {sh : Bool}

/-- Cohen forcing over GCH with a tree supplies the data for each of the three recipes. -/
theorem prepared_cohen (hg : GCHIn M₀.carrier) (ht : ExistsBinarySouslinTreeIn M₀.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOne M₀) G) :
    Prepared M₀ (M₀.extend _ hG) (cohenData hG) := by
  have hsub : M₀.carrier ⊆ (M₀.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hccc : HasCCC M₀.carrier (addOne M₀) := cohenPoset_hasCCC aleph1In_mem
  have h1 := ccc_aleph1In_eq M₀ _ hccc hG
  have hGCH := ccc_small_preserves_gchIn M₀ (addOne M₀) hccc
    (hasInjectionIn_cohenPoset_card aleph1In_mem isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)) hg hG
  obtain ⟨T, hT, hST⟩ := ht
  obtain ⟨j, hj, hJ⟩ := cohenData_exists_join hG
  exact ⟨hsub, h1, gchIn_implies_chIn hg, hGCH,
    ⟨T, hsub hT, cohenPoset_preserves_binarySouslinTree M₀ aleph1In_mem hG hT hST⟩,
    cohenData_in hG, cohenData_escapes hG, ⟨j, hsub hj, hJ⟩,
    (cohenData_W hG).trans h1.symm, cohenData_L hG, cohenData_Z hG, cohenData_F hG⟩

/-- Some model is prepared over another one. -/
theorem exists_prepared : ∃ (M₀ M : CTM.{u}) (d : EscapeData.{u}), Prepared M₀ M d := by
  obtain ⟨M₀, hg, ht⟩ := exists_commonGround.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M₀ (addOne M₀) (addOne M₀).one_mem_P
  exact ⟨M₀, _, _, prepared_cohen hg ht hG⟩

/-- The first stage as a reusable construction rule, retaining the original
ground and the parameters of the Cohen family. -/
theorem prepare_cohen :
    CTM.Builds CommonGround (fun N : CTM.{u} => ∃ M₀ d, Prepared M₀ N d) := by
  apply CTM.Builds.single
  rintro W ⟨hg, ht⟩
  refine ⟨addOne W, fun G hG => ⟨?_, W, _, prepared_cohen hg ht hG⟩⟩
  exact (cohenPoset_splits aleph1In_mem
    (omega_subset_aleph1In ZFSet.omega_zero)).strict hG

/-- Use the two successive steps, retaining the final forcing. -/
theorem AfterCohen.uniform (h : x.AfterCohen.{u} sh) :
    UniformlyPresented.{u} (x.coding sh) := by
  apply prepare_cohen.step
  rintro N ⟨W, data, hp⟩
  exact (h hp).uniform (gchIn_implies_chIn hp.gch)

namespace Prepared

variable (h : Prepared M₀ M d) {B : Book M} {I : ZFSet.{u}}

include h

/-- The set of tests is countable. -/
theorem countable_tests : IsCountableIn M.carrier d.F := by
  have hω := omega_mem (M := M₀.carrier)
  rw [h.finite]
  exact (b3_hasInjectionIn_finSubsetsIn hω hω (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
    isCountableIn_omega).in_larger_model h.sub

/-- The empty set is a test. -/
theorem empty_mem_tests : ∅ ∈ d.F := by
  rw [h.finite]
  exact empty_mem_finSubsetsIn omega_mem

/-- The prepared questions are countable when their first coordinate is countable. -/
theorem countable {J : ZFSet.{u}} (hJ : J ∈ M₀.carrier) (hc : IsCountableIn M₀.carrier J) :
    IsCountableIn M.carrier (ZFSet.prod J d.F) := by
  have hω := omega_mem (M := M₀.carrier)
  rw [h.finite]
  exact (isCountableIn_prod hJ (b3FinSubsetsIn_mem hω) hc
    (b3_hasInjectionIn_finSubsetsIn hω hω (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega)).in_larger_model h.sub

/-- The bookkeeping conditions other than recurrence follow from preparation. -/
theorem ready (hI : I ∈ M.carrier)
    (hr : B.Returns d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I sh) :
    B.Ready d I sh := by
  have hω := omega_mem (M := M₀.carrier)
  refine ⟨h.data, h.index, ?_, ?_, ?_, hI, Book.Returns.values hr⟩
  · rw [h.labels, h.one]
    exact HasInjectionIn.in_larger_model h.ch h.sub
  · rw [h.labels]
    exact (mem_powersetIn hω).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩
  · exact h.empty_mem_tests

/-- All three iterations turn the Cantor space of the original ground into an
uncountable Q-set, with large covering. The remaining inputs specify bounding,
splitting, uniformity and preservation of the tree when requested. -/
theorem codeAt {s n : Bool} (hr : B.Ready d I sh) (hi : IsCountableIn M.carrier I)
    (hfit : ∀ G (hG : IsGeneric (B.poset B.index_top) G),
      (s ↔ SplittingNumberEqAleph1In (M.extend _ hG).carrier) ∧
      BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      (n ↔ ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier) ∧
      (¬ sh → ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
        IsBinarySouslinTreeIn (M.extend _ hG).carrier T)) :
    (splitBD s true n).CodeAt (M := M) sh (B.poset B.index_top) := by
  refine CodeAt.of_small (by cases s <;> rfl) (B.poset B.index_top) fun G hG ↦ ?_
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  obtain ⟨hs, hb, hn, ht⟩ := hfit G hG
  have hX := cantorRealsIn_mem (M := M₀.carrier)
  refine ⟨⟨fun hsh ↦ hr.not_existsBinarySouslinTreeIn hsh hi hG, fun hS ↦ ?_⟩,
    ⟨cantorRealsIn M₀.carrier, hMN (h.sub hX), fun hc ↦ ?_, ?_⟩,
    fits_smallB_largeC hs hb (hr.not_meagreCoveringEqAleph1In hG) hn⟩
  · by_contra hsh
    obtain ⟨T, hT, hTS⟩ := h.tree
    exact hS ⟨T, hMN hT, ht hsh T hT hTS⟩
  · have hinj := (hasInjectionIn_aleph1_of_not_isCountableIn hX
      not_isCountableIn_cantorRealsIn).in_larger_model (h.sub.trans hMN)
    rw [← h.one, ← h1] at hinj
    exact not_isCountableIn_aleph1In
      (hasInjectionIn_trans aleph1In_mem (hMN (h.sub hX)) omega_mem hinj hc)
  · refine hr.isQSetIn hG h.sub h.labels h.finite hX (fun _ h ↦ h) ?_
    rw [h.one]
    exact (hasInjectionIn_trans hX (powersetIn_mem omega_mem) aleph1In_mem
      hasInjectionIn_cantorRealsIn_powerset_omega h.ch).in_larger_model h.sub

end Prepared

end TopologyByExample.Forcing.UniverseProfile.Pattern
