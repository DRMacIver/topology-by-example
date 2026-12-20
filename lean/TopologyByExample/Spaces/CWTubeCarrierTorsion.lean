/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeCarrier
public import TopologyByExample.Spaces.CWTubeDualSaturated

/-!
# Saturation under barycentric subdivision

A carried chain map takes cycles and boundaries to cycles and boundaries.
Since it also detects boundaries on cycles, it transfers the saturation of
the boundary subgroup from the target to the source.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CWTube.Dual

variable {V : Type}

namespace Carrier

variable {I J : Type} {K : Complex V}
    [LinearOrder I] [LinearOrder J] (M : Model K I) (N : Model K J)

/-- Saturation of the target gives saturation of the source. -/
theorem saturated_of_model [Finite I] [Finite J] (h : Saturated N.valid) :
    Saturated M.valid := by
  obtain ⟨F, hF, he, hf⟩ := chain_map M N
  intro x hx hd n hn y hy dy
  apply fill_of_map M N F hF he hf hx hd
  refine h (F x) (hF.maps hx) (by rw [hf _ hx, hd, map_zero]) n hn (F y) (hF.maps hy) ?_
  rw [hf _ hy, dy, map_nsmul]

theorem saturated_iff [Finite I] [Finite J] : Saturated M.valid ↔ Saturated N.valid :=
  ⟨saturated_of_model N M, saturated_of_model M N⟩

end Carrier

/-- The boundary subgroup is saturated in the cycles of a finite complex
if and only if the same holds in the flag complex of its nonempty faces. -/
theorem saturated_simplices_iff_flags (K : Complex V) [LinearOrder V] [Finite V] :
    Saturated (simplices K) ↔ Saturated (flags (Faces K)) := by
  have : Finite (LinearExtension (Faces K)) := inferInstanceAs (Finite (Faces K))
  exact Carrier.saturated_iff (Carrier.original K) (Carrier.subdivision K)

end TopologyByExample.CWTube.Dual
