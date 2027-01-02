/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Spectrum.Homogeneity
public import TopologyByExample.Forcing.Boolean.Joint.Separate
public import TopologyByExample.Forcing.UniverseSpectrum.Search.Basic
public import TopologyByExample.Forcing.Cohen.Homogeneity

/-!
# Filtering profiles in the presence of signed requests on names

When testing a particular order over a fixed ground, keep all named requests
on the same generic as the profile. For a homogeneous order a single possible
profile suffices to filter all candidates. The named requests still have to
be tested together, even for Cohen forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Search

open ZFSet TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {v w : UniverseProfile}

/-- Joint feasibility on a particular order, allowing also the ground as an endpoint. -/
def Possible (v : UniverseProfile) (rs : List (Joint.Request P)) : Prop :=
  v.value P ⊓ Joint.value rs ≠ ⊥

/-- A single generic supplies all thirteen entries and every signed named test. -/
theorem possible_iff (rs : List (Joint.Request P)) :
    Possible v rs ↔ ∃ G, ∃ hg : IsGeneric P G,
      v.Holds (M.extend P hg).carrier ∧ Joint.Holds rs G := by
  rw [Possible, value, ← Joint.value_append, Joint.value_ne_bot_iff_exists_generic]
  constructor
  · rintro ⟨G, hg, h⟩
    obtain ⟨hv, hr⟩ := (Joint.holds_append _ _).mp h
    exact ⟨G, hg, (v.holds_requests P hg).mp hv, hr⟩
  · rintro ⟨G, hg, hv, hr⟩
    exact ⟨G, hg, (Joint.holds_append _ _).mpr ⟨(v.holds_requests P hg).mpr hv, hr⟩⟩

/-- For a splitting order this is precisely the test for a strict recipe
retaining the original generic and all of its answers. -/
theorem possible_iff_next (hs : P.Splits) (rs : List (Joint.Request P)) :
    Possible v rs ↔ M.Next (Joint.Endpoint (v.requests P ++ rs)) := by
  rw [Possible, value, Joint.next_iff, Joint.strict_value_of_splits _ hs, Joint.value_append]

/-- Homogeneity prunes profiles before the remaining meet is tested. -/
theorem possible_iff_of_homogeneous (h : P.IsDenselyHomogeneous) (hw : w.value P ≠ ⊥)
    (rs : List (Joint.Request P)) :
    Possible v rs ↔ v = w ∧ Joint.value rs ≠ ⊥ := by
  constructor
  · intro hm
    have hv : v.value P ≠ ⊥ := fun he ↦ hm (by rw [he, bot_inf_eq])
    exact ⟨unique_of_homogeneous h hv hw, fun he ↦ hm (by rw [he, inf_bot_eq])⟩
  · rintro ⟨rfl, hr⟩
    rwa [Possible, h.top_of_invariant hw v.invariant_value, top_inf_eq]

/-- Once one profile is known, restrict a candidate list to that profile. -/
@[expose] def prune (w : UniverseProfile) (vs : List UniverseProfile) : List UniverseProfile :=
  vs.filter (· == w)

/-- Pruning before the remaining meet loses no possible candidate for a homogeneous order. -/
theorem prune_iff (h : P.IsDenselyHomogeneous) (hw : w.value P ≠ ⊥)
    (vs : List UniverseProfile) (rs : List (Joint.Request P)) :
    v ∈ prune w vs ∧ Joint.value rs ≠ ⊥ ↔ v ∈ vs ∧ Possible v rs := by
  rw [prune, List.mem_filter, beq_iff_eq, and_assoc, possible_iff_of_homogeneous h hw]

/-- For the actual Cohen preparation the retained profile is CH with a tree.
The remaining meet tests precisely the strict recipes retaining an original generic. -/
theorem prune_preparation (h : CommonGround M) (vs : List UniverseProfile)
    (rs : List (Joint.Request (addOne M))) :
    v ∈ prune (continuumHypothesis false) vs ∧ Joint.value rs ≠ ⊥ ↔
      v ∈ vs ∧ M.Next (Joint.Endpoint (v.requests (addOne M) ++ rs)) := by
  have hh : (addOne M).IsDenselyHomogeneous := .of_homogeneous (Cohen.homogeneous aleph1In_mem)
  have hs : (addOne M).Splits := cohenPoset_splits aleph1In_mem
    (omega_subset_aleph1In ZFSet.omega_zero)
  obtain ⟨G, hg, _⟩ := exists_generic M (addOne M) (addOne M).one_mem_P
  have hw : (continuumHypothesis false).value (addOne M) ≠ ⊥ := by
    apply (value_ne_bot_iff _ _).mpr
    exact ⟨M.extend _ hg, ⟨G, hg, rfl⟩, Stage.holds_profile (s := .prepared)
      ⟨M, _, Pattern.prepared_cohen h.1 h.2 hg⟩⟩
  rw [prune_iff hh hw, possible_iff_next hs]

/-- Every order has at least one profile over a countable transitive ground. -/
theorem exists_profile (P : ForcingPoset M.carrier) : ∃ v : UniverseProfile, v.value P ≠ ⊥ := by
  classical
  obtain ⟨G, hg, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hg
  refine ⟨⟨decide (CHIn N.carrier), decide (¬ PowerAleph1EqContinuumIn N.carrier),
    decide (SplittingNumberEqAleph1In N.carrier), decide (¬ TowerNumberEqAleph1In N.carrier),
    decide (¬ BoundingNumberEqAleph1In N.carrier), decide (¬ DominatingNumberEqAleph1In N.carrier),
    decide (¬ MeagreCoveringEqAleph1In N.carrier), decide (¬ MeagreUniformityEqAleph1In N.carrier),
    decide (¬ ExistsQSetIn N.carrier), decide (BorelIn N.carrier),
    decide (MartinAxiomAleph1In N.carrier), decide (¬ ExistsBinarySouslinTreeIn N.carrier),
    decide (ClosedPartitionIn N.carrier)⟩, (value_ne_bot_iff _ _).mpr ⟨N, ⟨G, hg, rfl⟩, ?_⟩⟩
  constructor <;> exact decide_eq_true_iff

/-- A homogeneous order with one profile and two separately feasible positive
tests. No generic can satisfy both tests alongside this same profile. -/
theorem cohen_named_collision (M : CTM.{u}) :
    let P := cohenPoset M.carrier omega omega_mem
    ∃ (v : UniverseProfile) (r s : Joint.Request P), r.sign = true ∧ s.sign = true ∧
      Possible v [r] ∧ Possible v [s] ∧ ¬ Possible v [r, s] := by
  let P := cohenPoset M.carrier omega omega_mem
  have hh : P.IsDenselyHomogeneous := .of_homogeneous (Cohen.homogeneous omega_mem)
  have hs : P.Splits := cohenPoset_splits omega_mem (zfNat_mem_omega 0)
  obtain ⟨v, hv⟩ := exists_profile P
  obtain ⟨r, s, hr, ht, h₁, h₂, h₃, -⟩ := Joint.cohen_separate_not_joint M
  refine ⟨v, r, s, hr, ht, ?_, ?_, ?_⟩
  · exact (possible_iff_of_homogeneous hh hv _).mpr ⟨rfl,
      (Joint.value_ne_bot_iff_exists_generic _).mpr ((Joint.next_iff_of_splits _ hs).mp h₁)⟩
  · exact (possible_iff_of_homogeneous hh hv _).mpr ⟨rfl,
      (Joint.value_ne_bot_iff_exists_generic _).mpr ((Joint.next_iff_of_splits _ hs).mp h₂)⟩
  · exact fun h ↦ ((possible_iff_of_homogeneous hh hv _).mp h).2 h₃

end TopologyByExample.Forcing.UniverseProfile.Search
