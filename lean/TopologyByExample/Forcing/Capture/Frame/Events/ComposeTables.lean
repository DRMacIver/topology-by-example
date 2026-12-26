/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.GraphCodes

/-!
# Composition of internal tables for germs

The output code of one segment and the input code of the next may
present the same name differently. Use forced equality to join the
tables at matching entries.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel CaptureEvents

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier}
  {S T U A B E F : ZFSet.{u}} {f : BoundedLatticeHom Q.completion P.completion}
  {g : BoundedLatticeHom R.completion Q.completion}

/-- The graph is unchanged by replacing a name by a pointwise equal one. -/
theorem ElementName.Realizes.congr {a b : P.ElementName S} (h : a.Realizes A)
    (e : ∀ x, a.eval x = b.eval x) : b.Realizes A :=
  ⟨h.code, fun x t ↦ by rw [h.iff, e x]⟩

namespace GermMap

/-- A table for the identity map on a fixed alphabet. -/
def diagonal (P : ForcingPoset M.carrier) (S : ZFSet.{u}) :=
  ZFSet.pairSep (· = ·) (ElementName.graphs P S) (ElementName.graphs P S)

theorem diagonal_mem (P : ForcingPoset M.carrier) (hs : S ∈ M.carrier) :
    diagonal P S ∈ M.carrier :=
  pairSep_mem (by zfdef) (ElementName.graphs_mem P hs) (ElementName.graphs_mem P hs)

theorem represents_id (P : ForcingPoset M.carrier) (hs : S ∈ M.carrier) :
    (id P S).Represents (diagonal P S) := by
  constructor
  · intro a
    obtain ⟨A, ha⟩ := a.exists_realizes hs
    have hm := (ElementName.mem_graphs hs).mpr ⟨a, ha⟩
    exact ⟨_, _, Filling.pair_mem_pairSep.mpr ⟨hm, hm, rfl⟩, ha, ha⟩
  intro A B h
  obtain ⟨ha, -, e⟩ := Filling.pair_mem_pairSep.mp h
  subst B
  obtain ⟨a, ha⟩ := (ElementName.mem_graphs hs).mp ha
  exact ⟨a, ha, ha⟩

/-- Join the input and output tables by equality at the intermediate order. -/
def composeTable (Q : ForcingPoset M.carrier) (T E F : ZFSet.{u}) :=
  ZFSet.pairSep (fun A B ↦ ∃ C ∈ ran F, ∃ D ∈ dom E,
    ZFSet.pair A C ∈ F ∧ ZFSet.pair D B ∈ E ∧ Same Q T C D Q.one) (dom F) (ran E)

theorem composeTable_mem (Q : ForcingPoset M.carrier) (ht : T ∈ M.carrier) (he : E ∈ M.carrier)
    (hf : F ∈ M.carrier) : composeTable Q T E F ∈ M.carrier := by
  have hr := ran_mem hf
  have hd := dom_mem he
  have ho := Q.one_mem
  exact pairSep_mem (by zfdef [def_same Q ht]) (dom_mem hf) (ran_mem he)

/-- Internal tables are closed under the composition of maps of germs. -/
theorem Represents.comp {K : GermMap f T U} {L : GermMap g S T}
    (he : K.Represents E) (hf : L.Represents F) (ht : T ∈ M.carrier) :
    (K.comp L).Represents (composeTable Q T E F) := by
  constructor
  · intro a
    obtain ⟨A, C, hf, ha, hc⟩ := hf.complete a
    obtain ⟨D, B, he, hd, hb⟩ := he.complete (L.label a)
    refine ⟨A, B, Filling.pair_mem_pairSep.mpr ⟨mem_dom.mpr ⟨_, hf⟩, mem_ran.mpr ⟨_, he⟩, C,
      mem_ran.mpr ⟨_, hf⟩, D, mem_dom.mpr ⟨_, he⟩, hf, he, ?_⟩, ha, hb⟩
    exact (hc.same_iff hd ht).mpr fun _ ↦ rfl
  intro A B hab
  obtain ⟨-, -, C, -, D, -, hac, hdb, hcd⟩ := Filling.pair_mem_pairSep.mp hab
  obtain ⟨a, ha, hc⟩ := hf.sound _ _ hac
  obtain ⟨d, hd, hb⟩ := he.sound _ _ hdb
  exact ⟨a, ha, hb.congr (K.label_congr fun y ↦ ((hc.same_iff hd ht).mp hcd y).symm)⟩

end GermMap

end TopologyByExample.Forcing.ForcingPoset
