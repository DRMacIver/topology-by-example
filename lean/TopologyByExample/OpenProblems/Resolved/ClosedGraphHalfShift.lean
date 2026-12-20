/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic

/-!
# A closed graph with no open color class

The counterexample in the catalogue notes for TBE-OP-4253 translates the
left half of the unit interval onto the right half.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.ClosedGraphHalfShift

/-- The two inverse images of an open color class would disconnect the parameter interval. -/
theorem no_open_coloring :
    ¬ Opit1SetTheoretic.StepransClosedGraphSierpinskiColoringUnitInterval := by
  intro h
  let f : unitInterval → unitInterval := fun t ↦
    ⟨t.val / 2, by constructor <;> linarith [t.property.1, t.property.2]⟩
  let g : unitInterval → unitInterval := fun t ↦
    ⟨(t.val + 1) / 2, by constructor <;> linarith [t.property.1, t.property.2]⟩
  have hf : Continuous f := by unfold f; fun_prop
  have hg : Continuous g := by unfold g; fun_prop
  let G := range fun t ↦ (f t, g t)
  have hc : IsClosed G := (isCompact_range (hf.prodMk hg)).isClosed
  let c : unitInterval → Bool := fun t ↦ if 1 / 2 ≤ t.val ∧ t.val < 1 then true else false
  have hcol : ∀ x y, (x, y) ∈ G → c x ≠ c y := by
    rintro x y ⟨t, heq⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj heq
    simp only [c, f, g]
    split_ifs with h₁ h₂ h₃
    · exfalso
      linarith [h₁.1, h₂.2]
    · decide
    · decide
    · exfalso
      push Not at h₁ h₃
      have ht := h₃ (by linarith [t.property.1])
      linarith [h₁ (by linarith), t.property.2]
  obtain ⟨U, hu, hl, hr⟩ := h G hc ⟨c, hcol⟩
  have he : (f ⁻¹' U)ᶜ = g ⁻¹' U := by
    ext t
    exact ⟨fun ht ↦ by_contra fun hn ↦ hr _ ht _ hn ⟨t, rfl⟩,
      fun ht hn ↦ hl _ hn _ ht ⟨t, rfl⟩⟩
  have hcl : IsClopen (f ⁻¹' U) :=
    ⟨isOpen_compl_iff.mp (he.symm ▸ hu.preimage hg), hu.preimage hf⟩
  have hm : f 1 = g 0 := Subtype.ext (by simp [f, g])
  have hi : (1 : unitInterval) ∈ f ⁻¹' U ↔ (0 : unitInterval) ∈ (f ⁻¹' U)ᶜ := by
    rw [he, mem_preimage, mem_preimage, hm]
  rcases isClopen_iff.mp hcl with e | e <;> simp [e] at hi

end TopologyByExample.OpenProblems.Resolved.ClosedGraphHalfShift
