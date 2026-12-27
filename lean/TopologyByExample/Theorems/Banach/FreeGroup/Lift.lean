/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.RandomAction.Section
public import Mathlib.Algebra.Group.Subgroup.Ker

/-!
# Lifting homomorphisms of free topological groups

A continuous section of a group quotient lets us lift a homomorphism
from a free topological group. Apply the section to the generators,
then extend the resulting continuous map by freeness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach.Markov

universe u v w z

open scoped Oscillation.Strong

variable {G : Type u} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
variable {X : Type z} [TopologicalSpace X] {ι : X → G}

/-- The universal mapping property with Hausdorff targets in a fixed universe. -/
def Universal (ι : X → G) : Prop :=
  ∀ (H : Type v) [Group H] [TopologicalSpace H], IsTopologicalGroup H → T2Space H →
    ∀ f : X → H, Continuous f → ∃! φ : G →* H, Continuous φ ∧ ∀ x, φ (ι x) = f x

/-- The universal mapping property forces the generators to generate algebraically. -/
theorem generated [T2Space G] (hi : Continuous ι) (hu : Universal.{u, u, z} ι) :
    Subgroup.closure (range ι) = ⊤ := by
  let A := Subgroup.closure (range ι)
  let i (x : X) : A := ⟨ι x, Subgroup.subset_closure (mem_range_self _)⟩
  obtain ⟨φ, ⟨hc, hφ⟩, -⟩ := hu A inferInstance inferInstance i (hi.subtype_mk _)
  have he : A.subtype.comp φ = MonoidHom.id G :=
    (hu G inferInstance inferInstance ι hi).unique
      ⟨continuous_subtypeVal.comp hc, fun x ↦ congrArg Subtype.val (hφ x)⟩
      ⟨continuous_id, fun _ ↦ rfl⟩
  refine top_unique fun g _ ↦ ?_
  have h : (φ g).val = g := DFunLike.congr_fun he g
  exact h ▸ (φ g).property

variable {P : Type w} [Group P] [TopologicalSpace P]

omit [IsTopologicalGroup G] in
/-- Lift a homomorphism through a quotient with continuous section. -/
theorem lift_hom (hi : Continuous ι) (hgen : Subgroup.closure (range ι) = ⊤)
    (hu : Universal.{u, v, z} ι) {H : Type v} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] [T2Space H] (p : H →* P) {s : P → H}
    (hs : Continuous s) (h : LeftInverse p s) {π : G →* P} (hc : Continuous π) :
    ∃ φ : G →* H, Continuous φ ∧ p.comp φ = π := by
  obtain ⟨φ, ⟨hφ, hι⟩, -⟩ :=
    hu H inferInstance inferInstance (s ∘ π ∘ ι) (hs.comp (hc.comp hi))
  refine ⟨φ, hφ, MonoidHom.eq_of_eqOn_dense hgen ?_⟩
  rintro _ ⟨x, rfl⟩
  rw [MonoidHom.comp_apply, hι]
  exact h _

omit [IsTopologicalGroup G] in
/-- Any homomorphism into a Polish group can be tested by a
strongly continuous unitary representation on a separable Hilbert space. -/
theorem unitary_test [IsTopologicalGroup P] [PolishSpace P] (hi : Continuous ι)
    (hgen : Subgroup.closure (range ι) = ⊤) (hu : Universal.{u, 0, z} ι)
    {π : G →* P} (hc : Continuous π) :
    ∃ (E : Type) (_ : NormedAddCommGroup E) (_ : InnerProductSpace ℂ E)
      (_ : CompleteSpace E) (_ : SeparableSpace E) (ρ : G →* (E ≃ₗᵢ[ℂ] E)),
        Continuous ρ ∧ comap ρ (𝓝 1) ≤ comap π (𝓝 1) := by
  obtain ⟨E, _, _, _, _, S, p, s, -, hp, -, hs, h⟩ := exists_closed_unitary_quotient_section P
  obtain ⟨φ, hφ, rfl⟩ := lift_hom hi hgen hu p hs h hc
  refine ⟨E, inferInstance, inferInstance, inferInstance, inferInstance, S.subtype.comp φ,
    continuous_subtypeVal.comp hφ, ?_⟩
  have ht := (hp.tendsto 1).le_comap
  rw [map_one, IsInducing.subtypeVal.nhds_eq_comap] at ht
  exact (comap_comap (m := φ)).symm.le.trans
    ((comap_mono ht).trans comap_comap.le)

end TopologyByExample.Banach.Markov
