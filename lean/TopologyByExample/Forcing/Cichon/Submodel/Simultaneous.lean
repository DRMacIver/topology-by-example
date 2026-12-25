/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Submodel.Evaluation

/-!
# Simultaneous interpretation over a countable diagram

The closure requirements for individual frames and for the maps between
them can be met at once. This permits a uniform choice of names in the
ambient extension for all the reals presented at earlier stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

open Filter

namespace TopologyByExample.Forcing.Reflection

open Preparation CompleteSubalgebra

variable {B : Type u} [CompleteBooleanAlgebra B] {I : Type v}

/-- Visible real names stay visible along every inclusion in the diagram. -/
structure VisibleMaps (s : Hull.{u}) (F : I → CompleteSubalgebra B) : Prop where
  ambient : ∀ i (x : RealName (F i)), nameCode (F i) x ∈ s.carrier →
    nameCode B (mapReal (F i).incl x) ∈ s.carrier
  edge : ∀ i j (h : F i ≤ F j) (x : RealName (F i)), nameCode (F i) x ∈ s.carrier →
    nameCode (F j) (mapReal (inclusion h) x) ∈ s.carrier

variable [Countable I] (F : I → CompleteSubalgebra B)

theorem eventually_visibleMaps : ∀ᶠ s in hulls, VisibleMaps s F := by
  have he (i j : I) :
      ∀ᶠ s in hulls, ∀ (h : F i ≤ F j) (x : RealName (F i)), nameCode (F i) x ∈ s.carrier →
        nameCode (F j) (mapReal (inclusion h) x) ∈ s.carrier := by
    by_cases h : F i ≤ F j
    · filter_upwards [eventually_at (nameCode (F i))
        (fun x ↦ nameCode (F j) (mapReal (inclusion h) x))] with s hs _
      exact hs
    · exact Eventually.of_forall fun _ hh ↦ (h hh).elim
  filter_upwards [eventually_countable_forall.mpr (fun i ↦ eventually_at (nameCode (F i))
      fun x ↦ nameCode B (mapReal (F i).incl x)),
    eventually_countable_forall.mpr (fun i ↦ eventually_countable_forall.mpr (he i))]
    with s ha he
  exact ⟨ha, he⟩

variable [Nontrivial B] (hc : BooleanCCC B)
  (Ψ : Frame B → Prop) (Φ : ∀ i, Frame (F i) → Prop)
  (hΨ : ∀ᶠ t in frames B, Ψ t) (hΦ : ∀ i, ∀ᶠ t in frames (F i), Φ i t)

include hΨ hΦ in
theorem eventually_simultaneous :
    ∀ᶠ s in hulls, VisibleMaps s F ∧ ∃ D : ConeDiagram s F,
      ∀ G, ∀ e : D.Evaluation G, Ψ (e.ambient hc) ∧ ∀ i, Φ i (e.atStep hc i) := by
  filter_upwards [eventually_visibleMaps F, eventually_diagram F,
    eventually_comap.mp hΨ, eventually_countable_forall.mpr (fun i ↦ eventually_comap.mp (hΦ i))]
    with s hv hD hΨ hΦ
  obtain ⟨D⟩ := hD
  exact ⟨hv, D, fun _ e ↦ ⟨hΨ _ rfl, fun i ↦ hΦ i _ rfl⟩⟩

include hΨ hΦ in
theorem simultaneous_frames :
    ∃ s, VisibleMaps s F ∧ ∃ (D : ConeDiagram s F) (G : Set ZFSet.{u}) (e : D.Evaluation G),
      Ψ (e.ambient hc) ∧ ∀ i, Φ i (e.atStep hc i) := by
  obtain ⟨s, hv, D, h⟩ := (eventually_simultaneous F hc Ψ Φ hΨ hΦ).exists
  obtain ⟨G, hg⟩ := D.exists_generic
  obtain ⟨e⟩ := D.exists_evaluation hg
  exact ⟨s, hv, D, G, e, h G e⟩

end TopologyByExample.Forcing.Reflection
