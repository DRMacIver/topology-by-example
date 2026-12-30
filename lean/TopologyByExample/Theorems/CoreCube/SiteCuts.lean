/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.SiteRetraction
public import TopologyByExample.Theorems.CoreCube.RowPattern
import TopologyByExample.Theorems.CoreBase.GridBaire
import TopologyByExample.Theorems.CoreBase.TimeCategory
import TopologyByExample.Theorems.CoreBase.TimeCuts

/-!
# The final interval controls both cuts and category

An unmarked point of the final interval gives a cut, and when the
interval is absent every puncture is connected. The same interval
is the only possible source of second category.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CoreCube

open CoreBase

variable {X F Z : Type} [TopologicalSpace X] [TopologicalSpace F] [TopologicalSpace Z]
  {v : F × Grid} {P C Q u : Bool} {M : GridMarks v P C Q}

namespace GridMarks

variable (L : SiteExtension (M.design u) X)

include L

theorem site_not_baire : ¬BaireSpace X :=
  fun h ↦ CoreBase.Space.not_baire (v := v) (P := P) (C := C) (Q := Q) (L.baire_iff.mp h)

theorem site_category : ¬IsMeagre (univ : Set X) ↔ Q = true := by
  rw [L.meagre_iff]
  exact CoreBase.Space.second_category_iff (v := v) (P := P) (C := C) (Q := Q)

theorem site_cut [ConnectedSpace (CoreBase.Space v P C Q)] [PreconnectedSpace X] :
    HasCutPoint X ↔ Q = true := by
  constructor
  · intro h
    by_contra hn
    exact L.no_cut (CoreBase.Space.puncture (Bool.eq_false_iff.mpr hn)) h
  · intro hQ
    obtain ⟨b, hb, hc⟩ := CoreBase.Space.cut (v := v) (P := P) (C := C) hQ
    exact L.has_cut ⟨b, fun hd ↦ hb (M.rational hd), hc⟩

end GridMarks

namespace TimeMarks

variable {E : TimeExtension Z} {N : TimeMarks E M} (L : SiteExtension (N.design u) X)

include L

theorem site_not_baire : ¬BaireSpace X :=
  fun h ↦ E.not_baire (v := v) (P := P) (C := C) (Q := Q) (L.baire_iff.mp h)

theorem site_category : ¬IsMeagre (univ : Set X) ↔ Q = true := by
  rw [L.meagre_iff]
  exact E.second_category_iff (v := v) (P := P) (C := C) (Q := Q)

theorem site_cut [ConnectedSpace (E.Space v P C Q)] [PreconnectedSpace X] :
    HasCutPoint X ↔ Q = true := by
  constructor
  · intro h
    by_contra hn
    exact L.no_cut (E.puncture (Bool.eq_false_iff.mpr hn)) h
  · intro h
    obtain ⟨b, ht, hb, hc⟩ := E.cut (v := v) (P := P) (C := C) h
    exact L.has_cut ⟨b, fun hd ↦ hb (N.late b hd ht), hc⟩

end TimeMarks

end TopologyByExample.CoreCube
