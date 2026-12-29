/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Selections.Last
import TopologyByExample.Forcing.Tracked.Points
import TopologyByExample.Forcing.NoNewReals.GCH
import TopologyByExample.Forcing.NoNewReals.Successor

/-!
# The thinning principle while preserving a compactification

At every stage, the fixed compactification still has countable
witnesses of closure at its remainder. It need not have tracks.
The open subspace supplies the family of sets capturing infinitely
many labels of any sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Selections

open TransitiveModel ProperIteration NoNewReals StageReflect
open CompactPoints.Cells (exists_pairBook)

variable {M : CTM.{u}} {T : Space.{u}}

theorem captures {V : Set ZFSet.{u}} [TransitiveModel V] (hT : T.Good V)
    (hX : T.X = aleph1In V) (hopen : ∀ x ∈ T.X, ∃ b ∈ T.B, x ∈ b ∧ b ⊆ T.X) :
    Captures V T.B := by
  intro f hf h
  obtain ⟨x, hx, hc⟩ := hT.cluster f hf (hX.symm ▸ h)
  obtain ⟨b, hb, hxb, hs⟩ := hopen x hx
  exact ⟨b, hb, hX ▸ hs, hc b hb hxb⟩

/-- Force the thinning principle without adding countable subsets of old sets. -/
theorem exists_last (h : GCHIn M.carrier) (hT : T.Good M.carrier)
    (hX : T.X = aleph1In M.carrier) (hopen : ∀ x ∈ T.X, ∃ b ∈ T.B, x ∈ b ∧ b ⊆ T.X)
    (hc : T.Close M.carrier) (hl : Space.Stable M.carrier T.Good) :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ Principle N.carrier ∧ M.carrier ⊆ N.carrier ∧
      aleph1In N.carrier = aleph1In M.carrier ∧
      (∀ A ∈ M.carrier, ∀ x ∈ N.carrier, x ⊆ A → IsCountableIn N.carrier x → x ∈ M.carrier) ∧
      T.Good N.carrier ∧ T.Close N.carrier := by
  obtain ⟨b, hb, hbook⟩ := exists_pairBook h
  have ht := hT.toInternal
  let P := rule ht.b_mem hb
  have hp := (Schedule.pic ht hb P).proper
  have hclose := close_iteration hT hc hl hp (Schedule.noNew ht hb P) (Schedule.supplies ht hb P)
    (close_of_points T)
  obtain ⟨G, hG, -⟩ := exists_generic M
    (StageReflect.full (iteration ht hb)) (ForcingPoset.one_mem_P _)
  have hch := gchIn_implies_chIn h
  have hno := Schedule.noNew ht hb P (ZFSet.mem_insert _ _)
  have hg := hno.gchIn_of_small hG h ((Schedule.pic ht hb P).aleph2CC hch)
    (Schedule.small ht hb P hch _ _)
  have ho := aleph1_stage hp _ hG
  have hT' := hl.stage hp hno hG
  have hs := last ht hb hch hbook hX hl hG (fun _ hβ ↦ hclose _ _ _ (generic_upTo hG hβ))
    (captures hT' (hX.trans ho.symm) hopen)
  exact ⟨finalModel hG, hg, hs, subset_genericExtension _ hG.one_mem, ho, hno _ hG,
    hT', hclose _ _ _ hG⟩

end TopologyByExample.Forcing.Tracked.Selections
