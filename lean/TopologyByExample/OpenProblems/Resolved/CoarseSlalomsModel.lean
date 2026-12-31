/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Certificates
import TopologyByExample.Forcing.LindelofCones.Models

/-!
# The slalom property with continuum ℵ₂

The slalom model with an uncountable Q-set realizes both assumptions of the
small cellular coarse structure construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CoarseSlaloms

noncomputable section

open Forcing ConeSpaces

/-- Joint consistency of the slalom property and continuum ℵ₂. -/
public def slalomAlephTwo : ConsistentWithZFC (SlalomProperty ∧ 𝔠 = (ℵ_ 2 : Cardinal.{0})) :=
  Classical.choice <| by
    obtain ⟨φ, h, hφ, hu⟩ := exists_slalomProperty_sentence
    obtain ⟨N, hs, -, -, -, hc, -⟩ := BoundedQSet.exists_ctm_slalom_qSet_noSouslin.{0}
    have hN := (hφ N.carrier).2 hs
    exact ⟨ConsistentWithZFC.and ⟨φ, h, hu, N, hN⟩
      continuumEqAleph2IndependentOfZFC.toConsistentWithZFC
      ⟨N, hN, satisfies_continuumEqAleph2Sentence_iff.mpr hc⟩⟩

end

end TopologyByExample.OpenProblems.Resolved.CoarseSlaloms
