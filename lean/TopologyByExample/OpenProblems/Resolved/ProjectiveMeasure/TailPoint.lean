/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
import Mathlib.Topology.Piecewise
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# A one-point extension using countable clopen initial segments

Suppose a Tychonoff space is exhausted by an increasing ω₁-sequence of
countable clopen sets. Add a point whose basic neighbourhoods are the
complements of those sets. A coordinate for each initial segment records
the original point there and is constant elsewhere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set TopologicalSpace Topology Function

namespace TopologyByExample.TailPoint

variable {Z : Type} [TopologicalSpace Z] [T35Space Z]

/-- Adjoin a point all of whose neighbourhoods have countable complement. -/
public theorem extension [Nonempty Z] (b : Z → OmegaOne)
    (hb : ∀ a, IsClopen {z | b z ≤ a})
    (hc : ∀ a, {z | b z ≤ a}.Countable) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (p : Y) (e : Z → Y),
      T35Space Y ∧ IsEmbedding e ∧ range e = {p}ᶜ ∧
        ∀ V, IsOpen V → p ∈ V → Vᶜ.Countable := by
  classical
  obtain ⟨z₀⟩ := ‹Nonempty Z›
  let d := (z₀, false)
  let f : Option Z → OmegaOne → Z × Bool
    | none, _ => d
    | some z, a => if b z ≤ a then (z, true) else d
  let : TopologicalSpace (Option Z) := induced f inferInstance
  have hi : Injective f := by
    rintro (_ | z) (_ | w) h
    · rfl
    · simpa [f, d] using congrFun h (b w)
    · simpa [f, d] using congrFun h (b z)
    · have he := congrFun h (max (b z) (b w))
      simpa [f] using he
  have he : IsEmbedding f := IsEmbedding.induced hi
  refine ⟨Option Z, inferInstance, none, some, he.t35Space, ?_, ?_, ?_⟩
  · have hs : Continuous (some : Z → Option Z) := by
      apply he.isInducing.continuous_iff.mpr
      apply continuous_pi
      intro a
      change Continuous fun z ↦ if b z ≤ a then (z, true) else d
      refine Continuous.if ?_ (continuous_id.prodMk continuous_const) continuous_const
      rw [(hb a).frontier_eq]
      exact fun _ h ↦ h.elim
    have ho : IsOpenMap (some : Z → Option Z) := by
      intro U hu
      let W := U ×ˢ ({true} : Set Bool)
      have hw : IsOpen W := hu.prod (isOpen_discrete _)
      have hW : some '' U = ⋃ a, {y | f y a ∈ W} := by
        ext y
        cases y with
        | none => simp [W, f, d]
        | some z =>
          constructor
          · intro hz
            exact mem_iUnion.mpr ⟨b z, by simpa [W, f] using hz⟩
          intro hz
          obtain ⟨a, ha⟩ := mem_iUnion.mp hz
          by_cases h : b z ≤ a
          · simpa [W, f, h] using ha
          · simp [W, f, d, h] at ha
      rw [hW]
      exact isOpen_iUnion fun a ↦ hw.preimage ((continuous_apply a).comp he.continuous)
    exact (IsOpenEmbedding.of_continuous_injective_isOpenMap hs
      (fun _ _ h ↦ Option.some.inj h) ho).isEmbedding
  · ext y
    cases y <;> simp
  intro V hv hp
  obtain ⟨U, hu, rfl⟩ := he.isInducing.isOpen_iff.mp hv
  obtain ⟨F, W, hw, hs⟩ := isOpen_pi_iff.mp hu _ hp
  obtain ⟨a, ha⟩ := F.finite_toSet.bddAbove
  apply ((hc a).image some).mono
  rintro (_ | z) hz
  · exact (hz hp).elim
  refine ⟨z, ?_, rfl⟩
  by_contra h
  apply hz
  apply hs
  intro i hi
  have h' : ¬ b z ≤ i := fun he ↦ h (he.trans (ha hi))
  simpa only [f, ite_eq_right h'] using (hw i hi).2

end TopologyByExample.TailPoint
