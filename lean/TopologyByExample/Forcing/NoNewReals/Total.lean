/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.Forcing.NoNewReals.Criterion
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# Total properness supplies master conditions

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RowHitting

open TransitiveModel PPointLimit NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- Totally proper posets have master conditions. -/
theorem TotallyProper.hasMasters (ht : TotallyProper M.carrier P) : HasMasters P := by
  have := M.model
  intro q hq l hl
  obtain ⟨B, hb, hf, he⟩ := exists_isFiniteIn_of_finite (M := M.carrier)
    (K := {x | x ∈ l}) (List.finite_toSet l) hl
  obtain ⟨θ, hθ, hr, h1, hp, K, hk, hpk, hlk, hbk, hqk⟩ := RowHitting.exists_submodel P hb hq
  have H : Model M.carrier θ K := ⟨hθ, hr, h1, hk⟩
  obtain ⟨r, hle, hd⟩ := ht θ hθ hr h1 hp K hk hpk hlk q hq hqk
  refine ⟨θ, K, H, fun x hx ↦ H.countable_subset hbk (isCountableIn_of_isFiniteIn hb hf)
    ((he x).mpr hx), r, hle, fun D hm hs hden ↦ ?_⟩
  obtain ⟨p, hpd, -, h⟩ := hd D hm hs hden
  exact ⟨p, hpd, h⟩

end TopologyByExample.Forcing.RowHitting
