/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Alephs.Gaps
public import TopologyByExample.Forcing.Cichon.Alephs.Lookup
public import TopologyByExample.Forcing.Cichon.Return.Routes
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Table

/-!
# From any vertex of the cube to either CH profile

For a nonconstant pattern this leaves the ccc diagram. The new forcing
keeps the reals and the first uncountable ordinal. All ten entries now
equal that ordinal. The two possible full profiles differ on Souslin's
hypothesis and either can be followed by the other as often as desired.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Cichon

open Reflection
open UniverseProfile (profiles continuumHypothesis)

variable {M N : CTM.{u}} {e : Thinning.Pattern 4} {sh : Bool}

theorem ch_profiles :
    profiles.filter UniverseProfile.ch = [continuumHypothesis false, continuumHypothesis true] := by
  decide +kernel

theorem CHVisit.ties (h : CHVisit M sh N) (hp : PatternIn M.carrier e) :
    PatternIn N.carrier ⊥ ∧ ExactIn N.carrier (fun _ ↦ aleph1In M.carrier) := by
  have hc := h.profile.ch.mp rfl
  refine ⟨h.same.all_ties hc hp, ?_⟩
  rw [← h.same.aleph1]
  exact h.same.all_equal hc hp

theorem CHVisit.not_ccc (h : CHVisit M sh N) (hp : PatternIn M.carrier e)
    (he : e ≠ ⊥) (s : M.Step N) : ¬ HasCCC M.carrier s.poset :=
  fun hc ↦ he (hp.downward (h.ties hp).1 s hc rfl)

/-- Return to a specified full profile. Record the switch history separately
so that the endpoint of the first part remains available. -/
def Returns (M : CTM.{u}) (v : UniverseProfile) : Prop :=
  ∃ N : CTM.{u}, SameReals M.carrier N.carrier ∧ PatternIn N.carrier ⊥ ∧
    ExactIn N.carrier (fun _ ↦ aleph1In M.carrier) ∧
    v.Holds N.carrier ∧ Projected N.carrier v ∧ projectProfile ⊥ v = v ∧
    (∃ t : M.History N, t.StrictBoolean ∧ t.length ≤ 2 ∧ (t.length = 0 ↔ v.Holds M.carrier)) ∧
    ∀ n : ℕ, ∃ K, ∃ t : N.History K, t.length = n ∧ t.StrictBoolean ∧
      CHVisit.Alternates M v.souslinHypothesis t

theorem PatternIn.returnCH (h : PatternIn M.carrier e) (sh : Bool) :
    Returns M (continuumHypothesis sh) := by
  obtain ⟨_, hn, he, _, hr⟩ := CHVisit.recipe M sh
  obtain ⟨N, hv, t, ht, hb⟩ := hr.run
  obtain ⟨hp, hx⟩ := hv.ties h
  have hh := hv.profile
  exact ⟨N, hv.same, hp, hx, hh, ⟨hh.ch, hh.largeBounding, hh.largeDominating,
    hh.largeCovering, hh.largeUniformity⟩, rfl, ⟨t, hb, ht ▸ hn, ht ▸ he⟩, hv.alternate⟩

/-- Record the five projected fields at the starting vertex and reach any
requested CH profile in the list, retaining the complete histories. -/
theorem Cube.returnCH {D : ForcingDiagram M (Thinning.Pattern 4)} (h : Cube D)
    (hr : D.Reachable e N) {v : UniverseProfile} (hv : v ∈ profiles) (hc : v.ch) :
    Projected N.carrier (projectProfile e v) ∧ Returns N v := by
  refine ⟨(h.projected_iff hr _).mpr ((Five.fixed_iff e _).mp (projectProfile_idem e v)), ?_⟩
  have hm : v ∈ profiles.filter UniverseProfile.ch := List.mem_filter.mpr ⟨hv, hc⟩
  rw [ch_profiles, List.mem_cons, List.mem_singleton] at hm
  rcases hm with rfl | rfl
  · exact (h.pattern hr).returnCH false
  · exact (h.pattern hr).returnCH true

end TopologyByExample.Forcing.Cichon
