/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.BorelVariables
public import TopologyByExample.Forcing.Capture.Frame.Events.ComposeTables

/-!
# Internal families under projection

A table for a map of germs acts on a parameterized family of element
names. The chosen representative of a name need not occur literally in
the table. Instead select an entry agreeing on all generic points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel ForcingPoset CaptureVertices

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier}
  {T U W X S E : ZFSet.{u}} {f : BoundedLatticeHom Q.completion P.completion}
  {g : BoundedLatticeHom R.completion Q.completion} {L : GermMap f T U} {K : GermMap g W T}

/-- Internal families remain internal under a represented map. -/
theorem VariableFamily.project {v : ZFSet.{u} → Q.ElementName T}
    (hv : VariableFamily S v) (hs : S ∈ M.carrier) (ht : T ∈ M.carrier)
    (he : E ∈ M.carrier) (hl : L.Represents E) :
    VariableFamily S (fun t ↦ L.label (v t)) := by
  obtain ⟨A, ha, hv⟩ := hv
  let D t B := ∃ C ∈ dom E, ZFSet.pair C B ∈ E ∧ Same Q T (apply A t) C Q.one
  have hd : Definable2 M.carrier D := by
    have hm := dom_mem he
    have ho := Q.one_mem
    unfold D
    zfdef [def_same Q ht, def_app, app_mem]
  obtain ⟨F, hf, -, hF⟩ := exists_selector_of_definable hs (ran_mem he) hd fun t ht' ↦ by
    obtain ⟨C, B, h, hc, -⟩ := hl.complete (v t)
    exact ⟨_, mem_ran.mpr ⟨_, h⟩, _, mem_dom.mpr ⟨_, h⟩, h,
      ((hv t ht').same_iff hc ht).mpr fun _ ↦ rfl⟩
  refine ⟨_, hf, fun t ht' ↦ ?_⟩
  obtain ⟨C, -, hc, heq⟩ := hF t ht'
  obtain ⟨a, ha, hb⟩ := hl.sound _ _ hc
  exact hb.congr (L.label_congr fun y ↦ (((hv t ht').same_iff ha ht).mp heq y).symm)

/-- Borel projection is stable under composition of represented maps. -/
theorem BorelVariables.comp (hl : BorelVariables X S L) (hk : BorelVariables X S K)
    (hs : S ∈ M.carrier) (hw : W ∈ M.carrier) (he : E ∈ M.carrier)
    (hK : K.Represents E) : BorelVariables X S (L.comp K) :=
  fun v hv hb ↦ hl _ (hv.project hs hw he hK) (hk v hv hb)

/-- Projecting along the identity preserves the same graph. -/
theorem BorelVariables.id (P : ForcingPoset M.carrier) (X S T : ZFSet.{u}) :
    BorelVariables X S (GermMap.id P T) := fun _ _ h ↦ h

end TopologyByExample.Forcing.CaptureEvents
