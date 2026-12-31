/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartGood.Model
public import TopologyByExample.Theorems.ChartDimension.Glue

/-!
# Two zero-dimensional pieces on the attached intervals

The longitude on the upper edge is locally supported on only
countably many fibres. Their individual interval coordinates need
not be continuous jointly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

open GoodManifold OrdinalCombinatorics TopologicalSpace

variable {D : StageData} (H : Model D)

open ChartDimension

/-- The closed part made up of the attached intervals. -/
def boundary (D : StageData) : Set D.Space := (range (inside D))ᶜ

/-- The attached part is exactly the level at height one. -/
theorem boundary_eq (D : StageData) : boundary D = alt ⁻¹' {1} := by
  ext p
  change p ∉ range (inside D) ↔ alt p = 1
  exact ⟨fun h ↦ le_antisymm (down D p).2.property.2 (le_of_not_gt fun hx ↦
    h ((height_lt_one_iff p).mp hx)), fun h hx ↦ h.not_lt ((height_lt_one_iff p).mpr hx)⟩

private def pair {D : StageData} (p : boundary D) : PositiveIndex × Fibre :=
  match (show Strip ⊕ (PositiveIndex × Fibre) from p.val) with
  | .inl _ => (⟨next zero, lt_next _⟩, icoZero)
  | .inr q => q

private theorem repr (p : boundary D) : edge D (pair p).1 (pair p).2 = p.val := by
  obtain ⟨p, hp⟩ := p
  cases p with
  | inl p => exact (hp ⟨p, rfl⟩).elim
  | inr p => rfl

private theorem proj_eq (p : boundary D) : base p.val = cut (pair p).1.val :=
  congrArg base (repr p).symm

private def point (D : StageData) := (@base D) ∘ (Subtype.val : boundary D → D.Space)

private theorem countable_proj : LocallyCountable (point D) := by
  intro x
  obtain ⟨a, y, hy⟩ := D.unionData.exists_stage x.val
  have h := (D.unionData.isOpenEmbedding_inclusion a).isOpen_range
  have hc := (TopologyByExample.OmegaOne.countable_Iic (indexEquiv a)).image
    (cut ∘ indexEquiv.symm)
  refine ⟨_, continuous_subtypeVal.continuousAt.preimage_mem_nhds
    (h.mem_nhds ⟨y, hy⟩), hc.mono ?_⟩
  rintro _ ⟨p, ⟨q, hq⟩, rfl⟩
  have hm : p.val ∈ stage a := hq ▸ q.property
  rw [stage_eq_longitude] at hm
  change base p.val < cut (next a) at hm
  rw [proj_eq, strictMono_cut.lt_iff_lt, lt_next_iff] at hm
  refine ⟨indexEquiv (pair p).1.val, indexEquiv.monotone hm, ?_⟩
  rw [comp_apply, OrderIso.symm_apply_apply]
  exact (proj_eq p).symm

include H

private theorem coordinate : Coordinate (point D) (fun p ↦ (pair p).2.val) := by
  intro x
  let A := point D ⁻¹' {x}
  cases isEmpty_or_nonempty A with
  | inl h => exact IsEmbedding.of_subsingleton _
  | inr h =>
    obtain ⟨z⟩ := h
    let t (p : A) := (pair p.val).2
    have he : edge D (pair z.val).1 ∘ t =
        (Subtype.val : boundary D → D.Space) ∘ (Subtype.val : A → boundary D) := by
      funext p
      have hp : base p.val.val = x := p.property
      have hz : base z.val.val = x := z.property
      rw [proj_eq] at hp hz
      have hidx := strictMono_cut.injective (hz.trans hp.symm)
      rw [Subtype.ext hidx]
      exact repr p.val
    have ht : IsEmbedding t := (H.fibre _).of_comp_iff.mp (he.symm ▸
      (show IsEmbedding ((Subtype.val : boundary D → D.Space) ∘
        (Subtype.val : A → boundary D)) from IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal))
    exact IsEmbedding.subtypeVal.comp ht

/-- The attached intervals together are covered by two zero-dimensional sets. -/
theorem Model.boundary_pieces :
    ∃ S : Set (boundary D), ZeroDimensionalSpace S ∧ ZeroDimensionalSpace (Sᶜ : Set (boundary D)) :=
  countable_proj.pieces (H.horizontal.comp continuous_subtypeVal) (coordinate H)

end TopologyByExample.ChartGood
