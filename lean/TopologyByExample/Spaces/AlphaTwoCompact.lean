/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoCompactDense
import TopologyByExample.Theorems.Connectedness

/-!
# A separable countably compact Fréchet Boolean group with α₃ but without α₂

Under CH the group also satisfies the Ramsey property for iterated limits.
The basis rows on the exact graph witness the failure of α₂.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F Pos reserve reserve_large)

namespace System

variable {r : Plan} (s : System r)

/-- Every element has order dividing two. -/
theorem boolean (p : s.G) : p + p = 0 := by
  have h : ∀ x : F, x + x = 0 := by decide
  exact Subtype.ext (Prod.ext (funext fun i ↦ h _) (funext fun i ↦ h _))

theorem nontrivial : Nontrivial s.G :=
  ⟨s.spike 0 0, s.spike 0 1, (s.spike_injective 0).ne zero_ne_one⟩

theorem zero_dimensional : ZeroDimensionalSpace s.G :=
  zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

end System

open Cardinal

/-- The countably compact graph with countably many corrections. -/
abbrev Carrier (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) := ↥(system hCH).G

/-- A selection gap among separable countably compact Fréchet Boolean groups. -/
theorem example_under_ch (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (G : Type) (_ : TopologicalSpace G) (_ : AddCommGroup G), IsTopologicalAddGroup G ∧
      (∀ x : G, x + x = 0) ∧ T2Space G ∧ SeparableSpace G ∧ CountablyCompactSpace G ∧
      FrechetUrysohnSpace G ∧ Ramsey G ∧ Space .three G ∧ ¬Space .two G := by
  let s := system hCH
  exact ⟨s.G, inferInstance, inferInstance, inferInstance, s.boolean, inferInstance,
    s.separable, s.countably_compact, s.frechet, s.ramsey, s.alpha_three, s.not_alpha_two⟩

end TopologyByExample.Alpha.CompactRamsey
