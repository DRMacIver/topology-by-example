/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.SmallStages
public import TopologyByExample.Forcing.Internal.Frechet
public import TopologyByExample.Forcing.Internal.SeparableTests
public import TopologyByExample.Forcing.Cardinals.CountableSubsets

/-!
# Size bounds for selections and closures

In a model of Choice, countable subsets of a small set, selections
indexed by a small set, and closures of small sets in first countable
Hausdorff spaces all have size at most the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {I X A : ZFSet.{u}} {S : Space M}

theorem Small.countable_parts (h : Small M A) (ha : A ∈ M) : Small M (cntSubsetsIn M A) := by
  have hr := powersetIn_mem (omega_mem (M := M))
  have hs : Small M (powersetIn M ZFSet.omega) := hasInjectionIn_refl hr
  exact hasInjectionIn_cntSubsetsIn hr (fun _ hn ↦ (mem_powersetIn omega_mem).mpr
    ⟨trans omega_mem hn, isOrdinal_omega.subset_of_mem hn⟩) (hs.sequences hr) ha h

theorem Small.finite_parts (h : Small M A) (ha : A ∈ M) : Small M (finSubsetsIn M A) := by
  refine (h.countable_parts ha).of_subset (finSubsetsIn_mem ha) (cntSubsetsIn_mem ha) ?_
  intro F hf
  obtain ⟨hm, hs, hc⟩ := (mem_finSubsetsIn ha).mp hf
  exact (mem_cntSubsetsIn ha).mpr ⟨hm, hs, isCountableIn_of_isFiniteIn hm hc⟩

theorem Map.small_ran (f : Map M I X) (hi : I ∈ M) (hs : Small M I) :
    Small M (ran f.graph) :=
  hs.of_injection f.ran_mem hi (hasInjectionIn_ran_of_func hi f.mem f.func)

/-- Pick witnesses whenever there are any, without requiring a default point. -/
theorem Small.witnesses (hs : Small M I) (hi : I ∈ M) (hx : X ∈ M)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 M P := by in_model) :
    ∃ D ∈ powersetIn M X, Small M D ∧ ∀ i ∈ I, (∃ x ∈ X, P i x) → ∃ x ∈ D, P i x := by
  let J := ZFSet.sep (fun i ↦ ∃ x ∈ X, P i x) I
  have hj : J ∈ M := sep_mem_of_definable (by zfdef [hd]) hi
  obtain ⟨f, hf⟩ := Map.select hj hx (P := P) (fun _ h ↦ (ZFSet.mem_sep.mp h).2) hd
  refine ⟨_, (mem_powersetIn hx).mpr ⟨f.ran_mem, f.ran_subset⟩,
    f.small_ran hj (hs.of_subset hj hi ZFSet.sep_subset), fun i h he ↦ ?_⟩
  have hij : i ∈ J := ZFSet.mem_sep.mpr ⟨h, he⟩
  exact ⟨_, f.mem_ran.mpr ⟨i, hij, rfl⟩, hf i hij⟩

theorem Small.closure {D : S.Part} (h : Small M D.val) (hh : Hausdorff S.carrier S.opens)
    (hf : FirstCountable M S.carrier S.opens) : Small M D.closure.val := by
  have hr := hf.frechet (S := S) TransitiveModel.countableChoice
  have hm : limits M S.carrier S.opens D.val ∈ M := by in_model
  refine (h.seqLimits S.carrier_mem S.opens_mem D.mem hh).of_subset D.closure.mem hm ?_
  intro x hx
  obtain ⟨hx, had⟩ := D.mem_closure_val.mp hx
  exact mem_limits.mpr ⟨hx, hr _ D.mem_power x hx had⟩

end TopologyByExample.Forcing.Internal
