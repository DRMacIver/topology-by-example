/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements

/-!
# Closed subspaces of meta-Lindelöf and submetacompact spaces

Extend the original open cover by the complement of a closed embedding.
The nonempty traces of the resulting refinements preserve point-countability
and point-finiteness at each stage where these properties hold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.Refinements

universe u v

variable {X : Type u} {Y : Type v} {e : X → Y}

private def traces (e : X → Y) (V : Set (Set Y)) : Set (Set X) :=
  preimage e '' {v ∈ V | (e ⁻¹' v).Nonempty}

private theorem through (e : X → Y) (V : Set (Set Y)) (x : X) :
    {w ∈ traces e V | x ∈ w} ⊆ preimage e '' {v ∈ V | e x ∈ v} := by
  rintro _ ⟨⟨v, ⟨hv, _⟩, rfl⟩, hx⟩
  exact ⟨v, ⟨hv, hx⟩, rfl⟩

variable [TopologicalSpace X] [TopologicalSpace Y]

private theorem pull_of_closed (he : IsClosedEmbedding e)
    {P : (ℕ → Set (Set Y)) → Prop} {Q : (ℕ → Set (Set X)) → Prop}
    (h : CoverRefinable Y P) (hp : ∀ V, P V → Q (fun n ↦ traces e (V n))) :
    CoverRefinable X Q := by
  constructor
  intro U ho hc
  let A := insert (range e)ᶜ {v : Set Y | IsOpen v ∧ e ⁻¹' v ∈ U}
  have hA : ∀ v ∈ A, IsOpen v := by
    rintro _ (rfl | hv)
    · exact he.isClosed_range.isOpen_compl
    · exact hv.1
  have hcov : ⋃₀ A = univ := by
    apply eq_univ_of_forall
    intro y
    by_cases hy : y ∈ range e
    · obtain ⟨x, rfl⟩ := hy
      obtain ⟨u, hu, hx⟩ := member hc x
      obtain ⟨v, hv, rfl⟩ := he.isOpen_iff.mp (ho _ hu)
      exact mem_sUnion.mpr ⟨v, Or.inr ⟨hv, hu⟩, hx⟩
    exact mem_sUnion.mpr ⟨_, Or.inl rfl, hy⟩
  obtain ⟨V, hv, hvp⟩ := h.refineCover A hA hcov
  refine ⟨_, fun n ↦ ⟨?_, ?_, ?_⟩, hp V hvp⟩
  · rintro _ ⟨v, ⟨h, _⟩, rfl⟩
    exact ((hv n).isOpen _ h).preimage he.continuous
  · apply eq_univ_of_forall
    intro x
    obtain ⟨v, h, hx⟩ := member (hv n).cover (e x)
    exact mem_sUnion.mpr ⟨e ⁻¹' v, ⟨v, ⟨h, x, hx⟩, rfl⟩, hx⟩
  · rintro _ ⟨v, ⟨h, x, hx⟩, rfl⟩
    obtain ⟨u, rfl | hu, hs⟩ := (hv n).refines _ h
    · exact (hs hx (mem_range_self x)).elim
    · exact ⟨_, hu.2, preimage_mono hs⟩

/-- Closed subspaces of meta-Lindelöf spaces are meta-Lindelöf. -/
public theorem _root_.Topology.IsClosedEmbedding.metaLindelofSpace [h : MetaLindelofSpace Y]
    (he : IsClosedEmbedding e) : MetaLindelofSpace X :=
  pull_of_closed he h fun V hV x ↦ ((hV (e x)).image _).mono (through e (V 0) x)

/-- Closed subspaces of submetacompact spaces are submetacompact. -/
public theorem _root_.Topology.IsClosedEmbedding.submetacompactSpace [h : SubmetacompactSpace Y]
    (he : IsClosedEmbedding e) : SubmetacompactSpace X :=
  pull_of_closed he h fun V hV x ↦ by
    obtain ⟨n, hn⟩ := hV (e x)
    exact ⟨n, (hn.image _).subset (through e (V n) x)⟩

end TopologyByExample.Refinements
