/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Nonmeagre.Iteration
public import TopologyByExample.Forcing.Nonmeagre.Points
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An early family of simultaneous splitters

Suppose an early stage satisfies the continuum hypothesis. Let `K` be a
family of reals from that stage catching all its tables of good tests.
The family itself can be new. For any table in the last model, bound
the tests for all its good rows by one countable initial segment of an
early enumeration. The early catching property supplies a single member
of `K` passing that segment. Thus `K` still catches all tables, and in
particular it splits any countable sequence of infinite sets at once.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Nonmeagre

open TransitiveModel IndependentSplitting SummableLaver PartitionTight

variable {U V : Set ZFSet.{u}} [TransitiveModel U] [TransitiveModel V]
  {K F : ZFSet.{u}}

/-- Transfer a family of early reals using the tests from an early enumeration. -/
theorem Catches.transfer (h : Catches U K) (hF : F ∈ U)
    (h1 : aleph1In V = aleph1In U) (hs : K ⊆ powersetIn U ZFSet.omega)
    (ht : Tested V (hitFamily U) F) : Catches V K := by
  intro D hD _
  obtain ⟨η, hη, hb⟩ := ht.uniform hD
  rw [h1] at hη
  obtain ⟨a, ha, hp⟩ := h.countable (trans aleph1In_mem hη) (isCountableIn_of_mem_aleph1In hη)
    (W := apply F) (by zfdef)
  have haU : natSet a ∈ U := ((mem_powersetIn omega_mem).mp (hs ha)).1
  exact ⟨a, ha, fun n hn hg ↦ hb n hn hg _ (mem_hitFamily.mpr ⟨a, haU, rfl⟩) hp⟩

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}} {α : ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- Catching the tables at an early CH stage suffices for all tables in the last stage. -/
theorem catches_of_early (ht : StepTests hG) (hα : B.Index α) (hCH : CHIn (St hG hα))
    (hs : K ⊆ powersetIn (St hG hα) ZFSet.omega) (hk : Catches (St hG hα) K) :
    Catches (St hG B.index_top) K := by
  obtain ⟨F, hF, hf⟩ := chIn_iff_hasSurjectionIn.mp hCH
  have h := tested_of_surjection hitFamily_mem hF hf
  exact hk.transfer hF ((aleph1_st hG B.index_top).trans (aleph1_st hG hα).symm) hs
    (tested_stages hG ht hα h B.index_top (B.index_subset hα))

/-- An early family catching the tables there remains `ω`-splitting. -/
theorem omegaSplittingIn_of_early (ht : StepTests hG) (hα : B.Index α) (hCH : CHIn (St hG hα))
    (hs : K ⊆ powersetIn (St hG hα) ZFSet.omega) (hk : Catches (St hG hα) K) :
    OmegaSplittingIn (St hG B.index_top) K :=
  (catches_of_early hG ht hα hCH hs hk).omegaSplittingIn

/-- An early family catching the tables there remains hitting. -/
theorem hittingIn_of_early (ht : StepTests hG) (hα : B.Index α) (hCH : CHIn (St hG hα))
    (hs : K ⊆ powersetIn (St hG hα) ZFSet.omega) (hk : Catches (St hG hα) K) :
    HittingIn (St hG B.index_top) K :=
  (omegaSplittingIn_of_early hG ht hα hCH hs hk).hittingIn

assert_standard_axioms omegaSplittingIn_of_early
assert_standard_axioms hittingIn_of_early

end TopologyByExample.Forcing.Nonmeagre
