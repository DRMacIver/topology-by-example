/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.BorelVariables
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Expressions

/-!
# A single event coding a family of variables

Use the two projections of a configuration to address the argument
and the answer. This gives a single code for all the names in an
internal family. The same convention works at malformed inputs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel ForcingPoset CaptureFrame Capture.Trace CaptureVertices

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {T S E t z : ZFSet.{u}} {v : ZFSet.{u} → P.ElementName T}

/-- All the names in a family as one open relation. -/
structure VariableCode (S : ZFSet.{u}) (v : ZFSet.{u} → P.ElementName T)
    (E : ZFSet.{u}) : Prop extends Code P S E where
  /-- At a configuration, compare the selected variable to its second projection. -/
  iff : ∀ x : P.Generics, ∀ u ∈ S, Happens E x.val u ↔
    (v (unpack u).1).eval x = (unpack u).2

/-- Assemble the open relation on all configurations. -/
theorem VariableFamily.events (hv : VariableFamily S v) (hs : S ∈ M.carrier)
    (hd : Domain S) : ∃ E, VariableCode S v E := by
  obtain ⟨A, ha, hA⟩ := hv
  let R p u := At (apply A (unpack u).1) p (unpack u).2
  have hr : Definable2 M.carrier R := by
    have hl := internal_left (V := M.carrier)
    have hg := internal_right (V := M.carrier)
    unfold R
    zfdef [def_at, def_app, app_mem, hl.defn, hl.mem, hg.defn, hg.mem]
  have hc := Code.of_pred (P := P) hs hr fun _ _ _ _ h _ hu ↦
    (hA _ (hd.projections hu).1).code.down h
  refine ⟨_, hc, fun x u hu ↦ Iff.trans ?_ ((hA _ (hd.projections hu).1).iff x _)⟩
  exact exists_congr fun p ↦ and_congr_right fun hp ↦ Filling.pair_mem_pairSep.trans
    ((and_iff_right (x.property.subset hp)).trans (and_iff_right hu))

/-- At an ordered pair the code reads the graph. -/
theorem VariableCode.pair (he : VariableCode S v E) (hd : Domain S) (x : P.Generics)
    (ht : t ∈ S) (hz : z ∈ S) :
    Happens E x.val (ZFSet.pair t z) ↔ (v t).eval x = z := by
  rw [he.iff x _ (hd.pair ht hz), unpack_pair]

/-- The actual graph of the family is internal at every generic point. -/
theorem VariableFamily.graph (hv : VariableFamily S v) (hs : S ∈ M.carrier)
    (hd : Domain S) (x : P.Generics) :
    ∃ g ∈ (M.extend _ x.property).carrier, ∀ t ∈ S, ∀ z ∈ S,
      row g t z ↔ (v t).eval x = z := by
  obtain ⟨E, he⟩ := hv.events hs hd
  exact ⟨_, eval_mem x.property hs he.mem,
    fun _ ht _ hz ↦ he.eval_iff.trans (he.pair hd x ht hz)⟩

end TopologyByExample.Forcing.CaptureEvents
