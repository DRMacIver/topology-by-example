/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.Solutions.RealImage

/-!
# Nonmetrizable images of functions on a singleton

Evaluation at the unique point maps the one-coordinate real product and the function
space on a singleton continuously onto the real line. Thus a nonmetrizable real-line
image in a countably tight compact Hausdorff space refutes all four metrizability
assertions. These are the metrizability parts of Tkachuk's Problems 4.1, 4.2, 4.4 and
4.5 in *Condensations of Cp(X) onto σ-compact spaces* (2009).

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1901

open Set Function Topology TopologicalSpace TkachukCpOpenProblems

private abbrev evaluation : CpSpace Unit → ℝ := fun u ↦ u.val ()

private theorem continuous_evaluation : Continuous evaluation :=
  (continuous_apply ()).comp continuous_subtypeVal

private theorem surjective_evaluation : Surjective evaluation :=
  fun x ↦ ⟨⟨fun _ ↦ x, continuous_const⟩, rfl⟩

/-- A singleton index suffices to disprove metrizability for real powers. -/
theorem disproved : ¬ RealPowerImageInCountablyTightCompactIsMetrizable := by
  obtain ⟨K, _, f, hK, hHaus, ht, hf, hn⟩ := RealImage.exists_counterexample
  intro h
  let e : (Unit → ℝ) → ℝ := fun x ↦ x ()
  have he : Surjective e := fun t ↦ ⟨fun _ ↦ t, rfl⟩
  have hm := h Unit K (f ∘ e) hK hHaus ht (hf.comp (continuous_apply ()))
  exact hn (he.range_comp f ▸ hm)

/-- Metrizability also fails for maps whose domain is an arbitrary pointwise function space. -/
theorem disproved_cp : ¬ CpImageInCountablyTightCompactIsMetrizable := by
  obtain ⟨K, _, f, hK, hHaus, ht, hf, hn⟩ := RealImage.exists_counterexample
  intro h
  have hm := h Unit K (f ∘ evaluation) inferInstance hK hHaus ht (hf.comp continuous_evaluation)
  exact hn (surjective_evaluation.range_comp f ▸ hm)

/-- A one-point compact domain suffices in the compact-domain version. -/
theorem disproved_compact_cp : ¬ CompactCpImageInCountablyTightCompactIsMetrizable := by
  obtain ⟨K, _, f, hK, hHaus, ht, hf, hn⟩ := RealImage.exists_counterexample
  intro h
  have hm := h Unit K (f ∘ evaluation) inferInstance inferInstance inferInstance
    hK hHaus ht (hf.comp continuous_evaluation)
  exact hn (surjective_evaluation.range_comp f ▸ hm)

/-- The one-point function space is Lindelöf as it is second countable. -/
theorem disproved_lindelof_cp : ¬ LindelofCpImageInCountablyTightCompactIsMetrizable := by
  obtain ⟨K, _, f, hK, hHaus, ht, hf, hn⟩ := RealImage.exists_counterexample
  intro h
  have : SecondCountableTopology (CpSpace Unit) :=
    inferInstanceAs (SecondCountableTopology {g : Unit → ℝ // Continuous g})
  have hm := h Unit K (f ∘ evaluation) inferInstance inferInstance hK hHaus ht
    (hf.comp continuous_evaluation)
  exact hn (surjective_evaluation.range_comp f ▸ hm)

end TopologyByExample.OpenProblems.Solutions.TbeOp1901
