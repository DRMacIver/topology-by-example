/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Classes

/-!
# Catalogues of names

Order the array codes by countable ordinals. For each array of variables
keep a measurable transversal for equality of its germs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Germ

open CaptureVertices Partition

variable {A E P U r w c f g h x y z t v k a d η : ZFSet.{u}}

/-- Data used for canonical choices of variables at one guide. -/
structure Catalogue (V : Set ZFSet.{u}) [TransitiveModel V] (S X B A E P r w c : ZFSet.{u}) :
    Prop extends Classes V S B A E P where
  /-- The numbering belongs to the model. -/
  ranks : r ∈ V
  /-- Number all tests by countable ordinals. -/
  index : IsInjection A (aleph1In V) r
  /-- The labelling of ordinals belongs to the model. -/
  vertices : w ∈ V
  /-- Countable ordinals are assigned distinct vertices. -/
  labels : IsInjection (aleph1In V) X w
  /-- The assignment of transversals belongs to the model. -/
  choices : c ∈ V
  /-- Each array is provided with a measurable transversal. -/
  picks : ∀ ⦃f⦄, f ∈ A → Transversal S B (same E f f) (apply c f)

/-- The prescription of a transversal for an array. -/
def Chooses (S E f d : ZFSet.{u}) : Prop :=
  (∀ x ∈ S, ∃ y ∈ d, same E f f x y) ∧ ∀ x ∈ d, ∀ y ∈ d, same E f f x y → x = y

/-- Choosing a transversal from a test is definable. -/
theorem chooses_def (hs : S ∈ V) (he : E ∈ V) : Definable2 V (Chooses S E) := by
  unfold Chooses same row
  zfdef [def_app, app_mem]

/-- Any fixed numbering admits a catalogue. -/
theorem catalogue (F : Frame V S X B) (hs : Stored V S B)
    (C : Classes V S B A E P) (hr : r ∈ V) (hi : IsInjection A (aleph1In V) r)
    (hw : w ∈ V) (hw' : IsInjection (aleph1In V) X w) :
    ∃ c, Catalogue V S X B A E P r w c := by
  have hex (f) (hf : f ∈ A) : ∃ d ∈ B, Chooses S E f d := by
    obtain ⟨d, hd⟩ := transversal F (C.related hf) (C.meas F.alg hf hf)
    exact ⟨d, hd.mem, hd.hits, fun _ hx _ hy ↦ hd.unique hx hy⟩
  obtain ⟨c, hc, hcf, h⟩ := exists_selector_of_definable C.arrays hs.tests
    (chooses_def hs.domain C.comparisons) hex
  refine ⟨c, C, hr, hi, hw, hw', hc, fun f hf ↦ ?_⟩
  obtain ⟨h₁, h₂⟩ := h f hf
  exact ⟨apply_mem_codomain hcf hf, h₁, fun _ _ hx hy ↦ h₂ _ hx _ hy⟩

namespace Catalogue

variable (H : Catalogue V S X B A E P r w c)

include H

/-- Every array has a countable index. -/
theorem rank (hf : f ∈ A) : apply r f ∈ aleph1In V :=
  apply_mem_codomain H.index.1 hf

/-- Its index is represented by a vertex. -/
theorem vertex (hf : f ∈ A) : apply w (apply r f) ∈ X :=
  apply_mem_codomain H.labels.1 (H.rank hf)

/-- The vertex determines the array. -/
theorem injective (hf : f ∈ A) (hg : g ∈ A)
    (he : apply w (apply r f) = apply w (apply r g)) : f = g :=
  H.index.apply_inj hf hg (H.labels.apply_inj (H.rank hf) (H.rank hg) he)

end Catalogue

end Germ

end TopologyByExample.Forcing.CaptureSmall
