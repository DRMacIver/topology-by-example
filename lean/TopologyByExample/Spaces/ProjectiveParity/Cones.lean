/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveParity.Family

/-!
# Simultaneous refinement by pairs of cones

When two projected nodes extend a common integer row in their
respective projections, one later row gives cones inside both
prescribed neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveParity

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

namespace Family

variable (P : Family)

variable {i j : Fin 3}

/-- The cone of a projected row in the indicated space. -/
def cone (i : Fin 3) (u : Node) : Set (P.X i) :=
  {x | (P.part i).tree.Prefix (P.pt i u) x}

/-- Every projected node belongs to its own cone. -/
theorem pt_mem (i : Fin 3) (u : Node) : P.pt i u ∈ P.cone i u :=
  (P.part i).tree.prefix_refl _

/-- On the cone, labels below the root determine the binary code. -/
theorem cone_bit {u : Node} {x : P.X i} (hx : x ∈ P.cone i u) {a : OmegaOne}
    (ha : a < levels u.1) :
    (P.part i).code x a = bit i (label P.rows u a) := by
  have h : a < (P.part i).tree.height (P.pt i u) := by rw [pt_height]; exact ha
  exact ((P.part i).bit_prefix hx h).trans (P.pt_bit i u ha)

/-- With just one colour, finitely many bits suffice in every neighbourhood. -/
theorem cylinder {x : P.X i} {U : Set (P.X i)} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ F : Finset OmegaOne, ∀ y, (∀ a ∈ F, (P.part i).code y a = (P.part i).code x a) →
      y ∈ U := by
  obtain ⟨F,V,-,hm,h⟩ := (P.part i).rectangle ho hx
  exact ⟨F,fun y hy ↦ h y hy hm⟩

/-- Simultaneously refine neighbourhoods inside two projections using
a single higher row. -/
theorem simultaneous (h : i ≠ j) {u : Node} {x : P.X i} {y : P.X j}
    (hx : x ∈ P.cone i u) (hy : y ∈ P.cone j u)
    {U : Set (P.X i)} {V : Set (P.X j)} (ho : IsOpen U) (hv : IsOpen V)
    (hx' : x ∈ U) (hy' : y ∈ V) :
    ∃ v, Le P.rows u v ∧ P.cone i v ⊆ U ∧ P.cone j v ⊆ V := by
  obtain ⟨F,hF⟩ := P.cylinder ho hx'
  obtain ⟨G,hG⟩ := P.cylinder hv hy'
  have ex (a : OmegaOne) : ∃ k, (a < levels u.1 → label P.rows u a = k) ∧
      bit i k = (P.part i).code x a ∧ bit j k = (P.part j).code y a := by
    by_cases ha : a < levels u.1
    · exact ⟨_,fun _ ↦ rfl,(P.cone_bit hx ha).symm,(P.cone_bit hy ha).symm⟩
    obtain ⟨k,hi,hj⟩ := independent i j h ((P.part i).code x a) ((P.part j).code y a)
    exact ⟨k,fun h' ↦ (ha h').elim,hi,hj⟩
  choose b hb hi hj using ex
  obtain ⟨v,hu,he⟩ := force_labels P.free (F ∪ G) b u (fun a _ ↦ hb a)
  refine ⟨v,hu,fun z hz ↦ hF z fun a ha ↦ ?_,fun z hz ↦ hG z fun a ha ↦ ?_⟩
  · obtain ⟨hl,he'⟩ := he a (Finset.mem_union_left _ ha)
    rw [P.cone_bit hz hl,he',hi]
  obtain ⟨hl,he'⟩ := he a (Finset.mem_union_right _ ha)
  rw [P.cone_bit hz hl,he',hj]

end Family

end TopologyByExample.ProjectiveParity
