/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Start.Fixed
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Commute
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Joint
public import TopologyByExample.Forcing.Boolean.Reading.NameReading

/-!
# Agreement on countable sets after forcing with a common ccc order

An old ordinal suffices as the ambient set. In the larger ground
model a countable set of ordinals is covered by a countable set, and
a nice name on that set uses only countably many pairs. Both sets
hence come from the smaller ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStart.FixedCounts

open TransitiveModel CapturePatterns Boolean.Reading
open TreePoset (mem_ctbl)

variable {M N : CTM.{u}} {P Q : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {p : ZFSet.{u}}

/-- Agreement on countable subsets persists after a common forcing which
has the countable chain condition in the larger model. -/
theorem after_ccc (h : FixedCounts M.carrier N.carrier)
    (hc : HasCCC N.carrier (P.lift h.sub)) (hg : IsGeneric (P.lift h.sub) G) :
    FixedCounts (M.extend P (IsGeneric.of_lift hg)).carrier (N.extend _ hg).carrier := by
  have hs : (M.extend P (IsGeneric.of_lift hg)).carrier ⊆ (N.extend _ hg).carrier := by
    rintro _ ⟨τ, ht, hn, rfl⟩
    exact ⟨τ, h.sub ht, hn, rfl⟩
  refine ⟨hs, fun _ hA _ hX hsub hcnt ↦ old_of_old_ordinals hs hA hX hsub hcnt ?_⟩
  intro α hα ho X hx hXα hcX
  have ha := (isOrdinal_mem_genericExtension_iff (IsGeneric.of_lift hg) ho).mp hα
  obtain ⟨B, hb, hxb⟩ := read_countable_subset hc hg (h.sub ha) hx hXα hcX
  obtain ⟨hb, hs, hbc⟩ := (mem_ctbl (h.sub ha)).mp hb
  have hb' := h.old _ ha _ hb hs hbc
  obtain ⟨a, he⟩ := exists_nice_subset hg hb hx hxb
  have hr := h.old _ (prod_mem P.P_mem hb') _ a.relation_mem a.relation_subset
    (a.countable_relation hc hbc)
  exact ⟨_, P.relationName_mem hb' hr, P.isName_relationName _ _, he⟩

end TopologyByExample.Forcing.CaptureStart.FixedCounts
