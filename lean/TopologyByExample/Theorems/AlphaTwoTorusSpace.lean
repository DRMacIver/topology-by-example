/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoTorusExtension
public import TopologyByExample.Theorems.UniversalSpaces

/-!
# Connected pseudocompact extensions preserving selection

Every Tychonoff space of weight at most the continuum embeds in
the fixed power of the circle. Extend its image by translations.
For the empty space we can take a singleton.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.Alpha.Torus

private theorem arc : ∃ f : unitInterval → T, IsEmbedding f := by
  let f (x : unitInterval) := (((x.val / 2 : ℝ)) : T)
  have hc : Continuous f := (AddCircle.continuous_mk' (1 : ℝ)).comp
    (continuous_subtypeVal.div_const 2)
  have hm (x : unitInterval) : x.val / 2 ∈ Ico 0 (0 + (1 : ℝ)) :=
    ⟨by linarith [x.property.1], by linarith [x.property.2]⟩
  refine ⟨f, (hc.isClosedEmbedding ?_).isEmbedding⟩
  intro x y h
  exact Subtype.ext (by linarith [(AddCircle.coe_eq_coe_iff_of_mem_Ico (hm x) (hm y)).mp h])

private theorem finite_space {X : Type} [TopologicalSpace X] [Finite X] (k : Kind) :
    Space k X :=
  ⟨fun _ _ hs _ ↦ ((hs 0).2.1 (toFinite _)).elim⟩

private theorem trivial_ramsey {X : Type} [TopologicalSpace X] [Subsingleton X] :
    Ramsey X := by
  intro x s _ _ _
  refine ⟨Set.univ, infinite_univ, fun U hu ↦ ⟨0, fun i _ j _ _ _ ↦ ?_⟩⟩
  rw [Subsingleton.elim (s i j) x]
  exact mem_of_mem_nhds hu

/-- A connected pseudocompact Tychonoff extension preserving every
α property and the iterated-limit Ramsey property. -/
theorem connected_space {X : Type} [TopologicalSpace X] [T35Space X]
    (hw : Cardinals.weight X ≤ 𝔠) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y), IsClosedEmbedding f ∧
      T35Space Y ∧ ConnectedSpace Y ∧ PseudocompactSpace Y ∧
      (∀ k, Space k Y ↔ Space k X) ∧ (Ramsey Y ↔ Ramsey X) := by
  cases isEmpty_or_nonempty X with
  | inl h =>
    refine ⟨Unit, inferInstance, fun _ ↦ (), continuous_const.isClosedEmbedding
      (fun x _ _ ↦ (h.false x).elim), inferInstance, inferInstance, inferInstance,
      fun k ↦ ⟨fun _ ↦ finite_space k, fun _ ↦ finite_space k⟩,
      fun _ ↦ trivial_ramsey, fun _ ↦ trivial_ramsey⟩
  | inr h =>
    obtain ⟨g, hg⟩ := UniversalSpaces.exists_isEmbedding_tychonoffCube (hw.trans_eq card.symm)
    obtain ⟨u, hu⟩ := arc
    let f (x : X) : K := u ∘ g x
    have hf : IsEmbedding f := (IsEmbedding.piMap fun _ : I ↦ hu).comp hg
    let e := hf.toHomeomorph
    obtain ⟨a⟩ := matrix
    have hs := range_nonempty f
    have := a.connected_extension _ hs
    have hc := a.copies (range f)
    refine ⟨a.extension (range f), inferInstance, a.copy _ 0 ∘ e,
      (a.closed_copy _ _).comp e.isClosedEmbedding, inferInstance, inferInstance,
      (a.full_extension _ hs).pseudocompact, fun _ ↦ hc.space_iff.trans (space_iff e).symm,
      hc.ramsey_iff.trans ?_⟩
    exact ⟨fun h ↦ h.inducing e.isInducing, fun h ↦ h.inducing e.symm.isInducing⟩

end TopologyByExample.Alpha.Torus
