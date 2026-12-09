/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Cardinals.Inequalities

/-!
# Resolution of TBE-OP-3159

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Cardinal TopologicalSpace Set Function
open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3159

/-- Verified resolution of TBE-OP-3159. -/
public theorem proved : TkachukFirstCountableLindelofExpOmegaCofinalCountableIWeight := by
  intro X _ hT hFC hL hExp
  -- Step 1: |X| ≤ 𝔠 (Arhangel'skii).
  have hcard : #X ≤ 𝔠 := by
    have hχ : TopologyByExample.Cardinals.character X ≤ ℵ₀ :=
      ((TopologyByExample.Cardinals.character_eq_aleph0_iff).2 hFC).le
    have hLd : TopologyByExample.Cardinals.lindelofDegree X ≤ ℵ₀ :=
      ((TopologyByExample.Cardinals.lindelofDegree_eq_aleph0_iff).2 hL).le
    exact (TopologyByExample.Cardinals.card_le_continuum_iff).1
      (open TopologyByExample.Cardinals in
        card_le_continuum_of_character_le_aleph0_of_lindelofDegree_le_aleph0
        hχ hLd)
  -- Step 2: separating functions.
  have hsep : ∀ p : {p : X × X // p.1 ≠ p.2}, ∃ f : CpSpace X, f.val p.val.1 ≠ f.val p.val.2 := by
    rintro ⟨⟨x, y⟩, hxy⟩
    obtain ⟨f, hf, hfx, hfy⟩ :=
      CompletelyRegularSpace.completely_regular x {y} isClosed_singleton
        (by simpa using hxy)
    refine ⟨⟨fun t => ((f t : unitInterval) : ℝ), continuous_subtypeVal.comp hf⟩, ?_⟩
    simp only
    have : f y = 1 := hfy (mem_singleton y)
    rw [hfx, this]
    norm_num
  choose g hg using hsep
  have hB : #(range g) ≤ 𝔠 := by
    calc #(range g) ≤ #{p : X × X // p.1 ≠ p.2} := Cardinal.mk_range_le
      _ ≤ #(X × X) := Cardinal.mk_subtype_le _
      _ = #X * #X := by simp [Cardinal.mk_prod]
      _ ≤ 𝔠 * 𝔠 := mul_le_mul' hcard hcard
      _ = 𝔠 := Cardinal.continuum_mul_self
  obtain ⟨A, hA, hBA⟩ := hExp (range g) hB
  -- Step 3: A separates points.
  have hAsep : ∀ x y : X, x ≠ y → ∃ a ∈ A, a.val x ≠ a.val y := by
    intro x y hxy
    by_contra hcon
    push Not at hcon
    let S : Set (CpSpace X) := {h | h.val x = h.val y}
    have hval : Continuous (fun h : CpSpace X => (h.val : X → ℝ)) :=
      (continuous_subtypeVal : Continuous (Subtype.val : {f : X → ℝ // Continuous f} → X → ℝ))
    have hS : IsClosed S :=
      isClosed_eq ((continuous_apply x).comp hval) ((continuous_apply y).comp hval)
    have hAS : A ⊆ S := fun a ha => hcon a ha
    have hmem : g ⟨(x, y), hxy⟩ ∈ closure A := hBA (mem_range_self _)
    exact hg ⟨(x, y), hxy⟩ (closure_minimal hAS hS hmem)
  -- Step 4: evaluation map.
  have : Countable A := hA.to_subtype
  let e : X → (A → ℝ) := fun x a => a.val.val x
  have he : Continuous e := continuous_pi fun a => a.val.property
  have heinj : Injective e := by
    intro x y hxy
    by_contra hne
    obtain ⟨a, ha, hne'⟩ := hAsep x y hne
    exact hne' (congrFun hxy ⟨a, ha⟩)
  refine ⟨range e, inferInstance, rangeFactorization e, inferInstance, inferInstance,
    he.rangeFactorization, ⟨?_, rangeFactorization_surjective⟩⟩
  intro x y hxy
  exact heinj (congrArg Subtype.val hxy)

end TopologyByExample.OpenProblems.Solutions.TbeOp3159
