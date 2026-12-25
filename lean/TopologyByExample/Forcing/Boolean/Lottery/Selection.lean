/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lottery.Runs
public import TopologyByExample.Forcing.Boolean.Lottery.Coin
public import TopologyByExample.Forcing.Boolean.Joint.Recipe

/-!
# From a realised run to one forcing that guarantees the goal

The original run may have chosen later stages externally. Flatten
that run and restrict to the joint value of its final assertion
and strictness. The restriction keeps the original final model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace CTM

variable {M N K : CTM.{u}} {φ : CTM.{u} → Prop}

/-- Recognise a goal by a single finite list of signed requests on each forcing. -/
def ByRequests (M : CTM.{u}) (φ : CTM.{u} → Prop) : Prop :=
  ∀ P : ForcingPoset M.carrier, ∃ rs : List (Joint.Request P),
    ∀ G (hg : IsGeneric P G), Joint.Holds rs G ↔ φ (M.extend P hg)

/-- Turn one successful run into a forcing whose every generic works.
The particular endpoint that justified the construction can still be obtained. -/
theorem History.select (t : History M N) (hs : M.carrier ⊂ N.carrier)
    (h : M.ByRequests φ) (hn : φ N) :
    ∃ P : ForcingPoset M.carrier, M.ForcesStrict P φ ∧ N ∈ P.outcomes := by
  obtain ⟨P, G, hg, rfl⟩ := t.flatten
  obtain ⟨rs, hr⟩ := h P
  have ht := (hr G hg).mpr hn
  have hv := (Joint.strict_value_iff rs).mpr ⟨G, hg, hs, ht⟩
  refine ⟨Joint.restrict _ hv, ?_, ?_⟩
  · intro H hh
    obtain ⟨h1, K, hk, he, k⟩ := Joint.forcesStrict rs hv H hh
    exact ⟨h1, he ▸ (hr K hk).mp k⟩
  · have hh := (Joint.holds_cons _ _).mpr ⟨(Joint.strict_holds_iff hg).mpr hs, ht⟩
    exact ⟨_, _, Joint.extend_select _ hv hg hh⟩

/-- For a goal with a truth test, any successful strict finite construction
is equivalent to the existence of a single guaranteed forcing step. -/
theorem ByRequests.next_iff (h : M.ByRequests φ) :
    M.Next φ ↔ ∃ N, M.carrier ⊂ N.carrier ∧ φ N ∧ Nonempty (History M N) := by
  constructor
  · rintro ⟨P, hp⟩
    exact (Recipe.single P hp).strict_run
  · rintro ⟨N, hs, hn, ⟨t⟩⟩
    obtain ⟨P, hp, -⟩ := t.select hs h hn
    exact ⟨P, hp⟩

theorem Recipe.next_of_requests {n : ℕ} (r : Recipe φ (n + 1) M) (h : M.ByRequests φ) :
    M.Next φ := h.next_iff.mpr r.strict_run

/-- Turn any uniform finite history realizing a request-recognized goal into a
single uniform strict Boolean construction. -/
theorem Builds.of_history {α : CTM.{u} → Prop}
    (hreq : ∀ M, α M → M.ByRequests φ)
    (hrun : ∀ M, α M → ∃ N, M.carrier ⊂ N.carrier ∧ φ N ∧ Nonempty (History M N)) :
    Builds α φ :=
  Builds.single fun M hM => (hreq M hM).next_iff.mpr (hrun M hM)

end CTM

end TopologyByExample.Forcing
