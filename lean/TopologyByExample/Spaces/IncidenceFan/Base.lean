/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidenceExamples
public import TopologyByExample.Theorems.AlphaProperties

/-!
# A fan of leaves over a Boolean incidence space

Over each point put a single isolated leaf. A new point collects the
leaves independently along the rows of the Boolean group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.IncidenceFan

open Spaces.Incidence

/-- The group indexing a row. -/
abbrev G := V 2

instance : Countable G := Model.countable boolean
instance : Infinite G := Model.infinite boolean

/-- The incidence model on the square of the group. -/
abbrev model : Model where
  G := G × G
  fc := fc_comm _
  S := (exists_labels (G × G)).choose
  labels := (exists_labels (G × G)).choose_spec
  rigidity := Or.inl fun x ↦ Prod.ext (neg_two x.1) (neg_two x.2)

/-- The base copy, labelled by pairs of group elements. -/
abbrev X := model.X

/-- A single leaf for each base point and one extra point. -/
inductive Space
  | base (x : X)
  | leaf (x : X)
  | tip

open Space

/-- The base point with given coordinates. -/
def point (i j : G) : X := ⟨(i, j)⟩

instance : Nonempty Space := ⟨tip⟩

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ (∀ x, base x ∈ U → leaf x ∈ U) ∧
    (tip ∈ U → ∀ i : G, {j : G | leaf (point i j) ∉ U}.Finite)
  isOpen_univ := by simp
  isOpen_inter U V h k := by
    refine ⟨h.1.inter k.1, fun x hx ↦ ⟨h.2.1 x hx.1, k.2.1 x hx.2⟩, fun ht i ↦ ?_⟩
    exact ((h.2.2 ht.1 i).union (k.2.2 ht.2 i)).subset fun _ hx ↦
      not_and_or.mp hx
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (hs u hu).1
    · rintro x ⟨u, hu, hx⟩
      exact ⟨u, hu, (hs _ hu).2.1 x hx⟩
    · rintro ⟨u, hu, ht⟩ i
      exact ((hs _ hu).2.2 ht i).subset fun _ h h' ↦ h ⟨u, hu, h'⟩

end TopologyByExample.IncidenceFan
