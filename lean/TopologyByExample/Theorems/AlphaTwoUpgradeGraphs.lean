/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Order.Zorn

/-!
# Partial presentations of a compact space by a Cantor cube

A partial presentation of the image of a compact space in a product assigns
continuous functions to some output coordinates. It parametrizes their joint
range exactly, using only the corresponding input coordinates. Compactness
preserves both directions of this assertion under unions of chains.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


@[expose] public section

open Set

namespace TopologyByExample.Alpha.CompactGroup

/-- Reserve a Cantor set of input bits for each output coordinate. -/
abbrev Cube (ι : Type*) := ι → ℕ → Bool

/-- Pairs of output coordinates with the maps assigned to them. -/
abbrev Graph (ι Y : Type*) [TopologicalSpace Y] := Set (ι × C(Cube ι, Y))

variable {ι G Y : Type*} [TopologicalSpace G] [TopologicalSpace Y]
  (v : ι → C(G, Y)) (A : Graph ι Y)

/-- All prescribed coordinate values at an input agree with a given point. -/
def Matches (z : Cube ι) (x : G) : Prop :=
  ∀ p ∈ A, p.2 z = v p.1 x

/-- Each side of the closed relation projects onto its full domain, and every
coordinate map depends only on the inputs already used. -/
structure Presents : Prop where
  /-- Every input gives values compatible with a point of the compact space. -/
  valid : ∀ z, ∃ x, Matches v A z x
  /-- Every point of the compact space is represented. -/
  onto : ∀ x, ∃ z, Matches v A z x
  /-- Coordinates outside the domain have no effect. -/
  stable : ∀ z w : Cube ι, EqOn z w (Prod.fst '' A) → ∀ p ∈ A, p.2 z = p.2 w

variable [T2Space Y]

theorem matches_closed : IsClosed {p : Cube ι × G | Matches v A p.1 p.2} := by
  simp only [Matches, ofPred_forall]
  exact isClosed_iInter fun p ↦ isClosed_iInter fun _ ↦
    isClosed_eq (p.2.continuous.comp continuous_fst) ((v p.1).continuous.comp continuous_snd)

private theorem chain_witness {B X : Type*} [TopologicalSpace X] [CompactSpace X]
    {c : Set (Set B)} (hc : IsChain (· ⊆ ·) c) (hn : c.Nonempty)
    (P : B → X → Prop) (hcl : ∀ b, IsClosed {x | P b x})
    (he : ∀ a ∈ c, ∃ x, ∀ b ∈ a, P b x) :
    ∃ x, ∀ b ∈ ⋃₀ c, P b x := by
  have := hn.to_subtype
  let F (a : c) := {x | ∀ b ∈ a.val, P b x}
  have hF (a : c) : IsClosed (F a) := by
    simp only [F, ofPred_forall]
    exact isClosed_iInter fun b ↦ isClosed_iInter fun _ ↦ hcl b
  have hd : Directed (· ⊇ ·) F := by
    intro a b
    obtain ⟨d, ha, hb⟩ := hc.directedOn.directed_val a b
    exact ⟨d, fun _ h p hp ↦ h p (ha hp), fun _ h p hp ↦ h p (hb hp)⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    F hd (fun a ↦ he a a.property) (fun a ↦ (hF a).isCompact) hF
  exact ⟨x, fun b ⟨a, ha, hb⟩ ↦ mem_iInter.mp hx ⟨a, ha⟩ b hb⟩

variable [CompactSpace G] [Nonempty G]

/-- Both projections stay surjective at limits, so a maximal presentation exists. -/
theorem maximal_presentation : ∃ A : Graph ι Y, Presents v A ∧
    ∀ B, Presents v B → A ⊆ B → B ⊆ A := by
  let P := {A : Graph ι Y | Presents v A}
  have he : ∅ ∈ P := by
    obtain ⟨x⟩ := ‹Nonempty G›
    exact ⟨fun _ ↦ ⟨x, fun _ h ↦ h.elim⟩, fun _ ↦ ⟨fun _ _ ↦ false, fun _ h ↦ h.elim⟩,
      fun _ _ _ _ h ↦ h.elim⟩
  obtain ⟨M, -, hM⟩ := zorn_subset_nonempty P (fun c hc hch hn ↦ by
    refine ⟨⋃₀ c, ⟨?_, ?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
    · intro z
      exact chain_witness hch hn (fun p x ↦ p.2 z = v p.1 x)
        (fun p ↦ isClosed_eq continuous_const (v p.1).continuous)
        (fun _ h ↦ (hc h).valid z)
    · intro x
      exact chain_witness hch hn (fun p z ↦ p.2 z = v p.1 x)
        (fun p ↦ isClosed_eq p.2.continuous continuous_const)
        (fun _ h ↦ (hc h).onto x)
    · rintro z w hw p ⟨A, hA, hp⟩
      exact (hc hA).stable z w (hw.mono (image_mono (subset_sUnion_of_mem hA))) p hp) ∅ he
  exact ⟨M, hM.prop, fun _ hB h ↦ hM.2 hB h⟩

end TopologyByExample.Alpha.CompactGroup
