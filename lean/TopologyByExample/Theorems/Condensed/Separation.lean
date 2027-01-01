/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.ClosedCoincidence
public import TopologyByExample.Theorems.Condensed.QuasiseparatedSpaces
public import TopologyByExample.Theorems.CompactTests.KelleySeparation

/-!
# Ordinary quasiseparatedness and k₂-Hausdorff spaces

The closed coincidence test for compact Hausdorff probes characterizes
quasiseparatedness after ordinary condensation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

open CompactTests

variable (H : Type u) [TopologicalSpace H]

/-- A quasiseparated condensation forces closed coincidence sets on compact Hausdorff probes. -/
theorem kTwoHausdorff_of_quasiseparated_obj (h : Quasiseparated (obj H)) :
    KTwoHausdorff H := by
  constructor
  intro K _ _ _ f g hf hg
  let a : C(K, H) := ⟨f, hf⟩
  let b : C(K, H) := ⟨g, hg⟩
  have hc := h.isClosed_coincidence (map a) (map b)
  rw [coincidence_of_factor a b (𝟙 (obj H)) (Category.comp_id _) (Category.comp_id _)] at hc
  exact hc

/-- Ordinary condensation is quasiseparated exactly for k₂-Hausdorff spaces. -/
theorem quasiseparated_obj_iff : Quasiseparated (obj H) ↔ KTwoHausdorff H :=
  ⟨kTwoHausdorff_of_quasiseparated_obj H, fun _ ↦ quasiseparated_obj_of_kTwoHausdorff H⟩

/-- Equivalently, the topology recovered from ordinary condensation is weak Hausdorff. -/
theorem quasiseparated_obj_iff_weakHausdorffSpace_kelleyfication :
    Quasiseparated (obj H) ↔ WeakHausdorffSpace (Kelleyfication H) :=
  (quasiseparated_obj_iff H).trans (weakHausdorffSpace_kelleyfication_iff H).symm

end TopologyByExample.CondensedTopology.Ordinary
