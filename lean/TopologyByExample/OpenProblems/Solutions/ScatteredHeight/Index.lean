/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ScatteredHeight.Representation

/-!
# A fixed index set for the countable-width height problem

Every level below a limit height must be infinite. Numbering each level by the
natural numbers reduces both questions to the existence of one binary relation
on the fixed set of pairs (ordinal below ω₃, natural number).

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal OnePoint

namespace TopologyByExample.OpenProblems.Weiss

open CardinalInvariantsAndPartitions

variable {X Y : Type} {r : X → Ordinal.{0}} {U : X → Set X}

/-- Removing the cones of all points at a lower rank would contradict fullness
if that rank were finite. -/
theorem IsConeFamily.infinite_level (h : IsConeFamily r U) {x : X} {β : Ordinal.{0}}
    (hlt : β < r x) : {y | r y = β}.Infinite := by
  intro hf
  obtain ⟨z, hz, he⟩ := h.full x β hlt _ hf fun y hy ↦ (show r y = β from hy).trans_lt hlt
  exact hz.2 (mem_iUnion₂.mpr ⟨z, he, h.center z⟩)

/-- Reindex a cone family along a bijection. -/
theorem IsConeFamily.reindex (h : IsConeFamily r U) (e : Y ≃ X) :
    IsConeFamily (r ∘ e) (fun y ↦ e ⁻¹' U (e y)) := by
  refine ⟨fun y ↦ h.center (e y), fun {_ _} hmem hne ↦
    h.lower hmem (fun he ↦ hne (e.injective he)), ?_, ?_⟩
  · intro x y
    obtain ⟨F, hf, hl, hs⟩ := h.decides (e x) (e y)
    refine ⟨e ⁻¹' F, hf.preimage e.injective.injOn, fun z hz ↦ hl (e z) hz, ?_⟩
    rintro z ⟨hz, hn⟩
    apply hs (a := e z)
    refine ⟨hz, ?_⟩
    intro hw
    obtain ⟨w, hw, hzw⟩ := mem_iUnion₂.mp hw
    obtain ⟨v, rfl⟩ := e.surjective w
    exact hn (mem_iUnion₂.mpr ⟨v, hw, hzw⟩)
  · intro x β hβ F hf hl
    have hle : ∀ z ∈ e '' F, r z < r (e x) := by
      rintro _ ⟨v, hv, rfl⟩
      exact hl v hv
    obtain ⟨z, hz, he⟩ := h.full (e x) β hβ _ (hf.image e) hle
    obtain ⟨v, rfl⟩ := e.surjective z
    refine ⟨v, ⟨hz.1, ?_⟩, he⟩
    intro hn
    obtain ⟨w, hw, hvw⟩ := mem_iUnion₂.mp hn
    exact hz.2 (mem_iUnion₂.mpr ⟨e w, mem_image_of_mem e hw, hvw⟩)

/-- A fixed copy of ω₃ × ω in the same universe as the two catalogue statements. -/
abbrev Index := (Ordinal.omega (3 : Ordinal.{0})).ToType × ℕ

/-- The first coordinate as an ordinal. -/
noncomputable def indexRank (i : Index) : Ordinal.{0} := (Ordinal.ToType.mk.symm i.1).val

private theorem indexRank_injective {i j : (Ordinal.omega (3 : Ordinal.{0})).ToType}
    {n m : ℕ} (h : indexRank (i, n) = indexRank (j, m)) : i = j :=
  Ordinal.ToType.mk.symm.injective (Subtype.ext h)

private theorem indexRank_range : range indexRank = Iio (Ordinal.omega 3) := by
  ext β
  constructor
  · rintro ⟨i, rfl⟩
    exact (Ordinal.ToType.mk.symm i.1).property
  · intro hb
    refine ⟨(Ordinal.ToType.mk ⟨β, hb⟩, 0), ?_⟩
    simp only [indexRank, OrderIso.symm_apply_apply]

private theorem indexRank_countable (β : Ordinal.{0}) :
    #{i | indexRank i = β} ≤ ℵ₀ := by
  rw [← Cardinal.mk_nat]
  apply Cardinal.mk_le_of_injective (f := fun i : {i | indexRank i = β} ↦ i.val.2)
  rintro ⟨⟨i, n⟩, hi⟩ ⟨⟨j, m⟩, hj⟩ he
  exact Subtype.ext (Prod.ext (indexRank_injective (hi.trans hj.symm)) he)

private theorem exists_enumeration (h : IsConeFamily r U) (he : range r = Iio (Ordinal.omega 3))
    (hw : ∀ β, #{x | r x = β} ≤ ℵ₀) : ∃ e : Index ≃ X, r ∘ e = indexRank := by
  let I := (Ordinal.omega (3 : Ordinal.{0})).ToType
  let ρ (i : I) := indexRank (i, 0)
  have hden (i : I) : Nonempty (ℕ ≃ {x | r x = ρ i}) := by
    have hi : ρ i < Ordinal.omega 3 := (Ordinal.ToType.mk.symm i).property
    obtain ⟨x, hx⟩ := he.symm.subset ((Cardinal.isSuccLimit_omega _).succ_lt hi)
    have hinf := h.infinite_level ((Order.lt_succ (ρ i)).trans_eq hx.symm)
    have : Infinite {x | r x = ρ i} := infinite_coe_iff.mpr hinf
    rw [← Cardinal.eq, Cardinal.mk_nat]
    exact (Cardinal.aleph0_le_mk _).antisymm (hw _)
  let f (i : I) := Classical.choice (hden i)
  let g : Index → X := fun i ↦ (f i.1 i.2).val
  have hg (i : Index) : r (g i) = indexRank i := (f i.1 i.2).property
  have hbij : Function.Bijective g := by
    constructor
    · rintro ⟨i, n⟩ ⟨j, m⟩ hnm
      have hij := indexRank_injective (((hg (i, n)).symm.trans
        (congrArg r hnm)).trans (hg (j, m)))
      subst j
      exact Prod.ext rfl ((f i).injective (Subtype.ext hnm))
    · intro x
      obtain ⟨i, hi⟩ := indexRank_range.symm.subset (he.subset (mem_range_self x))
      obtain ⟨n, hn⟩ := (f i.1).surjective ⟨x, hi.symm⟩
      exact ⟨(i.1, n), congrArg Subtype.val hn⟩
  exact ⟨Equiv.ofBijective g hbij, funext hg⟩

/-- TBE-OP-0092 as an incidence question with fixed levels and underlying set. -/
theorem lcs_iff_indexed_cones :
    LcsSpaceCountableWidthHeightOmegaThree ↔
      ∃ U : Index → Set Index, IsConeFamily indexRank U := by
  rw [lcs_iff_cones]
  constructor
  · rintro ⟨X, r, U, hr, hw, h⟩
    obtain ⟨e, he⟩ := exists_enumeration h hr hw
    exact ⟨_, he ▸ h.reindex e⟩
  · rintro ⟨U, h⟩
    exact ⟨Index, indexRank, U, indexRank_range, indexRank_countable, h⟩

/-- TBE-OP-0060 as nonexistence of a cone family on ω₃ × ω. -/
theorem weiss_iff_no_indexed_cones :
    WeissCompactScatteredCountableWidthHeightLtOmegaThree ↔
      ¬ ∃ U : Index → Set Index, IsConeFamily indexRank U :=
  weiss_iff.trans (not_congr lcs_iff_indexed_cones)

end TopologyByExample.OpenProblems.Weiss
