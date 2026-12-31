/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.Punctures.Layers

/-!
# Tests from a closed trace

If the tip is cut out on a closed trace by a single real function,
taking the reciprocal gives a test on that trace. Normality of the
puncture allows a continuous extension there, giving a test whose
tails contain every sufficiently near trace point except the tip.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures

open Set Filter Cardinal Topology

variable {X : Type} [TopologicalSpace X] {t : X} {B P : Set X}

/-- A compact neighborhood admits a test controlling all approaches to the tip
through a closed trace on which it is a zero set. -/
theorem exists_test_of_trace (hb : IsCompact B) [NormalSpace ↥(B \ {t})]
    (hp : IsClosed P) (f : C(X, ℝ)) (ht : f t = 0)
    (hf : ∀ x ∈ P, x ≠ t → 0 < f x) :
    ∃ T : Test t, ∀ n : ℕ, ∀ᶠ x in 𝓝 t, x ∈ B → x ∈ P → x ≠ t → x ∈ T.sets n := by
  let Y := B \ {t}
  let A := Y ∩ P
  have ha : IsClosed ((↑) ⁻¹' A : Set Y) := by
    have he : ((↑) ⁻¹' A : Set Y) = (↑) ⁻¹' P := by
      ext x
      exact ⟨fun h ↦ h.2, fun h ↦ ⟨x.property, h⟩⟩
    rw [he]
    exact hp.preimage continuous_subtypeVal
  have hi : A ⊆ Y := inter_subset_left
  let g : C(A, ℝ) := ⟨fun x ↦ (f x.val)⁻¹,
    (f.continuous.comp continuous_subtypeVal).inv₀ fun x ↦
      (hf x x.property.2 x.property.1.2).ne'⟩
  obtain ⟨F, hF⟩ := g.exists_extension' (.inclusion hi ha)
  refine ⟨Frame.superlevel hb F, fun n ↦ ?_⟩
  have hlt : f t < (n + 1 : ℝ)⁻¹ := by
    rw [ht]
    exact inv_pos.mpr (Nat.cast_add_one_pos n)
  filter_upwards [f.continuous.continuousAt.eventually (gt_mem_nhds hlt)]
    with x hx hxb hxp hxt
  refine ⟨⟨hxb, hxt⟩, ?_⟩
  change (n : ℝ) < (F ∘ inclusion hi) ⟨x, ⟨hxb, hxt⟩, hxp⟩
  rw [hF]
  exact (lt_add_one _).trans ((lt_inv_comm₀ (Nat.cast_add_one_pos n) (hf x hxp hxt)).mpr hx)

end TopologyByExample.CoherentNormality.Punctures
