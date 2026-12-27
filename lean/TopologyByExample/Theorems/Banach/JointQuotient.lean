/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.ClosedHom
public import TopologyByExample.Theorems.Banach.JointClosure

/-!
# A criterion for quotients of closed subgroups

Start with two homomorphisms out of the same abstract group.
A one-sided continuity estimate and local density of the targets
produce a quotient homomorphism on a closed subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.Banach.JointClosure

universe u v w z

open TopologicalSpace

variable {H : Type u} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
  {G : Type v} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  {D : Type w} [Group D] (a : D →* H) (b : D →* G)

/-- Local density in the second group, measured in the first. -/
def LocallyDense {D H G : Type*} [Group H] [Group G] [TopologicalSpace H]
    [TopologicalSpace G] (a : D → H) (b : D → G) : Prop :=
  ∀ U ∈ 𝓝 (1 : H), closure (b '' (a ⁻¹' U)) ∈ 𝓝 (1 : G)

variable [IsCompletelyMetrizableSpace H] [IsCompletelyMetrizableSpace G]

theorem open_second (h : ControlsAtOne a b) (hl : LocallyDense a b) :
    IsOpenMap (second a b) := by
  have : IsCompletelyMetrizableSpace (joint a b) :=
    (closed a b).isCompletelyMetrizableSpace
  apply isOpenMap_of_nearlyOpen _ (continuous_second a b)
  apply nearlyOpen_of_nhds_one
  intro U hu
  rw [(embedding a b h).isInducing.nhds_eq_comap, map_one, mem_comap] at hu
  obtain ⟨V, hv, hs⟩ := hu
  apply mem_of_superset (hl V hv)
  apply closure_mono
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨point a b x, hs hx, rfl⟩

/-- Quotient of a closed subgroup from a pair of abstract homomorphisms. -/
theorem quotient (h : ControlsAtOne a b) (hl : LocallyDense a b) (hd : DenseRange b) :
    ∃ (S : Subgroup H) (p : S →* G), IsClosed (S : Set H) ∧
      Continuous p ∧ IsOpenMap p ∧ Surjective p := by
  have : IsCompletelyMetrizableSpace (joint a b) :=
    (closed a b).isCompletelyMetrizableSpace
  have he := embedding a b h
  have ho := open_second a b h hl
  have hr : DenseRange (second a b) := by
    apply hd.mono
    rintro _ ⟨d, rfl⟩
    exact ⟨point a b d, rfl⟩
  obtain ⟨e, ce, oe⟩ := range_equivalence _ he
  exact ⟨(first a b).range, (second a b).comp e.toMonoidHom,
    (closedEmbedding_of_embedding _ he).isClosed_range, (continuous_second a b).comp ce,
    ho.comp oe, (surjective_of_dense_open _ ho hr).comp e.surjective⟩

end TopologyByExample.Banach.JointClosure
