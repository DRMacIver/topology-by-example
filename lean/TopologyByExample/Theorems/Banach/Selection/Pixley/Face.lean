/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Michael
public import Mathlib.Data.Finset.Powerset
import Mathlib.Topology.LocallyFinite

/-!
# Extension into closed convex sets on compact faces

A finite support map defines faces by inclusion of supports.
The boundary of each face is a finite union of lower faces.
Maps continuous on the lower faces extend over the whole face
with values in a prescribed closed convex set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.Banach

variable {X V E : Type*} [TopologicalSpace X] [T2Space X]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- Extend between compact and closed sets with values in a
fixed closed convex set. The ambient domain need not be paracompact. -/
theorem exists_extension_on_compact {F D : Set X} (hf : IsCompact F)
    (hd : IsClosed D) (hs : D ⊆ F) {C : Set E} (hn : C.Nonempty) (hc : Convex ℝ C)
    (hcl : IsClosed C) {f : X → E} (h : ContinuousOn f D) (hm : MapsTo f D C) :
    ∃ g : X → E, ContinuousOn g F ∧ MapsTo g F C ∧ EqOn g f D := by
  classical
  let A := (Subtype.val : F → X) ⁻¹' D
  let u : A → E := fun a ↦ f a.val.val
  have ha : IsClosed A := hd.preimage continuous_subtypeVal
  have hu : Continuous u :=
    h.comp_continuous (continuous_subtypeVal.comp continuous_subtypeVal) (fun a ↦ a.property)
  have : CompactSpace F := isCompact_iff_compactSpace.mp hf
  obtain ⟨v, hv, hvm, hvu⟩ := exists_selection_extension
    (φ := fun _ ↦ C) LowerHemicontinuous.const (fun _ ↦ hn) (fun _ ↦ hc)
    (fun _ ↦ hcl) ha hu (fun a ↦ hm a.property)
  let g (x : X) := if h : x ∈ F then v ⟨x, h⟩ else 0
  have he (x : X) (hx : x ∈ F) : g x = v ⟨x, hx⟩ := dite_eq_left hx
  refine ⟨g, continuousOn_iff_continuous_domRestrict.mpr ?_, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · exact hv.congr fun x ↦ (he _ x.property).symm
  · rw [he _ hx]
    exact hvm _
  · exact (he _ (hs hx)).trans (hvu ⟨⟨x, hs hx⟩, hx⟩)

namespace FaceExtension

variable (σ : X → Finset V)

/-- The face supported on a specified finite set. -/
def face (s : Finset V) := {x : X | σ x ⊆ s}

/-- The points whose support is strictly smaller than the whole face. -/
def boundary (s : Finset V) := {x : X | σ x ⊂ s}

omit [TopologicalSpace X] [T2Space X] in
theorem face_mono {s t : Finset V} (h : s ⊆ t) : face σ s ⊆ face σ t :=
  fun _ hx ↦ Finset.Subset.trans hx h

omit [TopologicalSpace X] [T2Space X] in
theorem boundary_subset (s : Finset V) : boundary σ s ⊆ face σ s :=
  fun _ hx ↦ hx.1

variable {σ} {S : Set (Finset V)} {s : Finset V}

/-- The boundary is closed, and facewise continuity on the lower
faces gives continuity on the boundary. -/
theorem boundary_closed_continuous {Y : Type*} [TopologicalSpace Y] {f : X → Y}
    (hσ : ∀ x, σ x ∈ S)
    (hc : ∀ t ∈ S, IsCompact (face σ t))
    (h : ∀ t ∈ S, t ⊂ s → ContinuousOn f (face σ t)) :
    IsClosed (boundary σ s) ∧ ContinuousOn f (boundary σ s) := by
  let T := {t ∈ S | t ⊂ s}
  have ht : T.Finite := s.powerset.finite_toSet.subset
    (fun _ h ↦ Finset.mem_powerset.mpr h.2.1)
  let F (t : T) := face σ t.val
  have he : boundary σ s = ⋃ t : T, F t := by
    ext x
    constructor
    · exact fun hx ↦ mem_iUnion.mpr ⟨⟨σ x, hσ x, hx⟩, Finset.Subset.refl _⟩
    · intro hx
      obtain ⟨t, ht⟩ := mem_iUnion.mp hx
      exact ⟨Finset.Subset.trans ht t.property.2.1,
        fun hs ↦ t.property.2.2 (Finset.Subset.trans hs ht)⟩
  rw [he]
  have : Finite T := ht
  have hcl (t : T) : IsClosed (F t) := (hc _ t.property.1).isClosed
  exact ⟨isClosed_iUnion_of_finite hcl, (locallyFinite_of_finite F).continuousOn_iUnion hcl
    (fun t ↦ h _ t.property.1 t.property.2)⟩

end FaceExtension

end TopologyByExample.Banach
