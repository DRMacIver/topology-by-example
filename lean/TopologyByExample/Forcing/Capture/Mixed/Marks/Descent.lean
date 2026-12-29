/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Spread
public import TopologyByExample.Forcing.Boolean.Over
import TopologyByExample.Forcing.Boolean.Semantics
import TopologyByExample.Forcing.FormulaMeta.Forcing

/-!
# Descending the absence of a branch

If some generic extension of the smaller model had a branch, a condition
would force one. A generic for the larger model through that condition
also works for the smaller model. Their extensions have the same first
uncountable ordinal, so the branch in the smaller extension is cofinal
in the larger one as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel CoherentTree

/-- For a fixed ccc order in two models with the same first uncountable
ordinal, forced branchlessness descends to the smaller model. -/
theorem StaysBranchless.of_over {M N : CTM.{u}} {P : ForcingPoset M.carrier}
    {T : ZFSet.{u}} (hMN : M.carrier ⊆ N.carrier)
    (h₁ : aleph1In N.carrier = aleph1In M.carrier) (ht : T ∈ M.carrier)
    (hm : HasCCC M.carrier P) (hn : HasCCC N.carrier (P.over hMN))
    (h : StaysBranchless (P.over hMN) T) : StaysBranchless P T := by
  intro G hg b hb hbr
  have he := (cone% P [t := P.checkName ht, k := P.checkName aleph1In_mem] in V =>
    ∃ a ∈ V, a ⊆ t ∧ (∀ s ∈ a, ∀ x ∈ a, s ⊆ x ∨ x ⊆ s) ∧
      (∀ s ∈ a, ∀ x ∈ t, x ⊆ s → x ∈ a) ∧ ∀ α ∈ k, ∃ s ∈ a, α ⊆ dom s) hg
  simp only [forcing_simps] at he
  have hco := hbr.cofinal
  rw [ccc_aleph1In_eq M _ hm hg] at hco
  obtain ⟨p, hp, hf⟩ := he ⟨b, hb, fun _ hx ↦ hbr.subset _ hx, hbr.chain, hbr.down, hco⟩
  obtain ⟨H, hh, hph⟩ := exists_generic N (P.over hMN) (hg.subset hp)
  obtain ⟨a, ha, hsub, hc, hd, hca⟩ := hf H hh.ground hph
  refine h H hh a (genericExtension_subset_over hMN P H ha) ⟨fun _ hx ↦ hsub hx, hc, hd, ?_⟩
  rw [ccc_aleph1In_eq N _ hn hh, h₁]
  exact hca

end TopologyByExample.Forcing.CaptureMarks
