/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Equality
public import TopologyByExample.Forcing.Capture.Frame.Events.Boolean
public import TopologyByExample.Forcing.Capture.Frame.Events.GermTables
public import TopologyByExample.Forcing.Capture.Frame.Events.Global

/-!
# Reading partial graphs by element names

For a single-valued open relation use the maximum principle to fill in
the missing values from a given alphabet. This works simultaneously
over all generic points and does not require a chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset.ElementName

open TransitiveModel CaptureEvents

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {S A B : ZFSet.{u}}

/-- Fill in a partial graph in all extensions. -/
theorem totalize (hs : S ∈ M.carrier) (ha : Code P S A)
    (hn : ∀ x : P.Generics, ∃ t ∈ S, ∀ r, Happens A x.val r → r = t) :
    ∃ a : P.ElementName S, ∀ x t, Happens A x.val t → a.eval x = t := by
  have pick := witness% P [s := P.checkName hs, g := ha.name hs] in _V for t =>
    t ∈ s ∧ ∀ r ∈ g, r = t
  simp only [forcing_simps] at pick
  obtain ⟨τ, hτ⟩ := pick fun G hg ↦ by
    obtain ⟨t, ht, he⟩ := hn ⟨G, hg⟩
    exact ⟨_, subset_genericExtension P hg.one_mem (trans hs ht), ht,
      fun r hr ↦ he r (ha.eval_iff.mp hr)⟩
  refine ⟨⟨τ, fun x ↦ (hτ _ x.property).1⟩, fun x t ht ↦ ?_⟩
  exact ((hτ _ x.property).2 _ (ha.eval_iff.mpr ht)).symm

/-- A total single-valued open graph represents a name. -/
theorem of_unique (hs : S ∈ M.carrier) (ha : Code P S A)
    (hu : ∀ x : P.Generics, ∃! t, Happens A x.val t) :
    ∃ a : P.ElementName S, a.Realizes A := by
  obtain ⟨a, h⟩ := totalize hs ha fun x ↦ by
    obtain ⟨t, ⟨_, _, ht⟩, hu⟩ := hu x
    exact ⟨_, (ha.parts ht).2, hu⟩
  refine ⟨a, ha, fun x t ↦ ⟨h x t, fun he ↦ ?_⟩⟩
  obtain ⟨r, hr, -⟩ := hu x
  exact (show r = t from (h x r hr).symm.trans he) ▸ hr

/-- A definable test of equality of represented names. -/
theorem Realizes.same_iff {a b : P.ElementName S}
    (ha : a.Realizes A) (hb : b.Realizes B) (hs : S ∈ M.carrier) :
    Same P S A B P.one ↔ ∀ x, a.eval x = b.eval x := by
  rw [CaptureEvents.same_iff hs ha.code hb.code]
  constructor
  · intro h x
    apply (ha.iff x _).mp
    rw [← ha.code.eval_iff, h _ x.property, hb.code.eval_iff, hb.iff]
  intro h G hg
  ext t
  rw [ha.code.eval_iff, hb.code.eval_iff, ha.iff ⟨G, hg⟩, hb.iff ⟨G, hg⟩, h]

end TopologyByExample.Forcing.ForcingPoset.ElementName
