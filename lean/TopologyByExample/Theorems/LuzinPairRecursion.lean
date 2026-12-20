/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinPairSections

/-!
# Simultaneous residual avoidance with prescribed sums

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinPair

variable {X : Type} [TopologicalSpace X]

/-- A pair of points and the requirements they impose on later points. -/
abbrev Stage (X : Type) [TopologicalSpace X] := X × X × Requirements X

/-- A step must meet every previous requirement and retain both sections. -/
def Meets (B : Requirements X) (x : X) (D : Requirements X) : Prop :=
  ∀ R ∈ B.val, ∃ h : x ∈ allowed R, nextRow x R h ∈ D.val

/-- The union of all earlier families is countable. -/
def earlier (a : OmegaOne) (old : ∀ b, b < a → Stage X) : Requirements X :=
  ⟨⋃ b : Iio a, (old b b.property).2.2.val, by
    let := (OmegaOne.countable_Iio a).to_subtype
    exact countable_iUnion fun b ↦ (old b b.property).2.2.property⟩

variable [AddCommGroup X] [IsTopologicalAddGroup X] [BaireSpace X]
  [SecondCountableTopology X]

theorem exists_step (B E : Requirements X) (z : X) :
    ∃ p : Stage X, p.1 + p.2.1 = z ∧ E.val ⊆ p.2.2.val ∧
      Meets B p.1 p.2.2 ∧ Meets B p.2.1 p.2.2 := by
  let M := (⋂ R ∈ B.val, allowed R)ᶜ
  have hm : IsMeagre M := by
    rw [IsMeagre, compl_compl]
    exact (countable_bInter_mem B.property).mpr fun R _ ↦ allowed_mem R
  obtain ⟨x, y, hxy, hx, hy⟩ := LuzinSpecial.exists_pair_outside M hm z
  have hx' := mem_iInter₂.mp (notMem_compl_iff.mp hx)
  have hy' := mem_iInter₂.mp (notMem_compl_iff.mp hy)
  let D : Requirements X := ⟨E.val ∪ (sections B x hx' ∪ sections B y hy'),
    E.property.union ((countable_sections _ _ hx').union (countable_sections _ _ hy'))⟩
  refine ⟨(x, y, D), hxy, subset_union_left, ?_, ?_⟩
  · exact fun R h ↦ ⟨hx' R h, Or.inr (Or.inl ⟨⟨R, h⟩, rfl⟩)⟩
  exact fun R h ↦ ⟨hy' R h, Or.inr (Or.inr ⟨⟨R, h⟩, rfl⟩)⟩

variable (E : OmegaOne → Requirements X) (z : OmegaOne → X)

/-- Realize all the sums while recording a countable family at each stage. -/
def stages : OmegaOne → Stage X :=
  wellFounded_lt.fix fun a old ↦ (exists_step (earlier a old) (E a) (z a)).choose

theorem stages_spec (a : OmegaOne) :
    (stages E z a).1 + (stages E z a).2.1 = z a ∧
    (E a).val ⊆ (stages E z a).2.2.val ∧
    ∀ b < a, Meets (stages E z b).2.2 (stages E z a).1 (stages E z a).2.2 ∧
      Meets (stages E z b).2.2 (stages E z a).2.1 (stages E z a).2.2 := by
  have eq : stages E z a =
      (exists_step (earlier a (fun b _ ↦ stages E z b)) (E a) (z a)).choose := by
    rw [stages, WellFounded.fix_eq]
  have h := (exists_step (earlier a (fun b _ ↦ stages E z b)) (E a) (z a)).choose_spec
  rw [← eq] at h
  refine ⟨h.1, h.2.1, fun b hb ↦ ?_⟩
  exact ⟨fun R hr ↦ h.2.2.1 R (mem_iUnion.mpr ⟨⟨b, hb⟩, hr⟩),
    fun R hr ↦ h.2.2.2 R (mem_iUnion.mpr ⟨⟨b, hb⟩, hr⟩)⟩

end TopologyByExample.LuzinPair
