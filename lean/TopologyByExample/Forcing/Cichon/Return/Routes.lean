/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Replay
public import TopologyByExample.Forcing.Cichon.Return.Steps

/-!
# Boolean routes to either CH profile

Start with the current model if it already has the requested profile.
Otherwise take a single switch, or force diamond first if needed. From
the endpoint one can alternate the two profiles for any finite number
of strict Boolean steps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Cichon.CHVisit

open UniverseProfile

variable {M N : CTM.{u}} {sh : Bool}

private theorem tree (M : CTM.{u}) :
    ∃ n ≤ 1, (n = 0 ↔ (continuumHypothesis false).Holds M.carrier) ∧
      Nonempty (CTM.Recipe (CHVisit M false) n M) := by
  by_cases h : (continuumHypothesis false).Holds M.carrier
  · exact ⟨0, by decide, iff_of_true rfl h, ⟨.done (here h)⟩⟩
  obtain ⟨P, hp⟩ := addTree (M := M)
    ⟨Set.Subset.rfl, fun _ hf ↦ (mem_omegaFunsIn.mp hf).1⟩ h
  exact ⟨1, le_rfl, iff_of_false (by decide) h, ⟨.single P hp⟩⟩

/-- Every generic works, with zero steps precisely at the requested profile. -/
theorem recipe (M : CTM.{u}) (sh : Bool) :
    ∃ n ≤ 2, (n = 0 ↔ (continuumHypothesis sh).Holds M.carrier) ∧
      ∃ r : CTM.Recipe (CHVisit M sh) n M, r.IsBoolean := by
  obtain ⟨n, hn, he, ⟨r⟩⟩ := tree M
  cases sh
  · exact ⟨n, hn.trans (by decide), he, _, r.boolean_isBoolean⟩
  by_cases h : (continuumHypothesis true).Holds M.carrier
  · exact ⟨0, by decide, iff_of_true rfl h, .done (here h), trivial⟩
  let k (N : CTM.{u}) (hv : CHVisit M false N) : CTM.Recipe (CHVisit M true) 1 N :=
    .single hv.killTrees.choose hv.killTrees.choose_spec
  exact ⟨n + 1, Nat.succ_le_succ hn, iff_of_false (Nat.succ_ne_zero _) h,
    _, (r.bind k).boolean_isBoolean⟩

/-- Every successive model has the original reals and the opposite tree assertion. -/
def Alternates (M : CTM.{u}) : {N K : CTM.{u}} → Bool → N.History K → Prop
  | N, _, sh, .nil _ => CHVisit M sh N
  | N, _, sh, .cons _ t => CHVisit M sh N ∧ Alternates M (!sh) t

theorem alternate (h : CHVisit M sh N) (n : ℕ) :
    ∃ K, ∃ t : N.History K, t.length = n ∧ t.StrictBoolean ∧ Alternates M sh t := by
  induction n generalizing N sh with
  | zero => exact ⟨_, .nil _, rfl, trivial, h⟩
  | succ n ih =>
    obtain ⟨P, hp⟩ := h.switch
    obtain ⟨G, hg, -⟩ := exists_generic N P.booleanPoset P.booleanPoset.one_mem_P
    obtain ⟨hs, hv⟩ := (N.forcesStrict_boolean_iff P _).mpr hp G hg
    obtain ⟨K, t, ht, hb, ha⟩ := ih hv
    exact ⟨K, .cons (.ofGeneric N _ hg) t, congrArg Nat.succ ht,
      ⟨hs, ⟨P, rfl⟩, hb⟩, h, ha⟩

end TopologyByExample.Forcing.Cichon.CHVisit
