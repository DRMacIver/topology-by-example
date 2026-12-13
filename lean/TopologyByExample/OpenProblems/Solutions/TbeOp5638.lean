/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Spaces.IrrationalCoordinatePlane

/-!
# Covering dimension of the plane with the rational pairs removed

Split the space according as both coordinates are irrational or exactly one is rational.
The first subspace embeds in the product of two irrational lines. The second is a
countable union of relatively closed irrational lines, hence is also zero-dimensional.
The dimension addition theorem gives the bound one.

This file was written by Codex (OpenAI's AI model) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions
namespace IrrationalPlaneDimension

private abbrev Irr := {x : ℝ // Irrational x}

private theorem irr_zero : ZeroDimensionalSpace Irr := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s (h : IsClopen s) ↦ h.isOpen)
    fun x U hx ho ↦ ?_
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hW x.val hx
  obtain ⟨a, ha, hax⟩ := exists_rat_btwn (sub_lt_self x.val hε)
  obtain ⟨b, hxb, hb⟩ := exists_rat_btwn (lt_add_of_pos_right x.val hε)
  let V : Set Irr := Subtype.val ⁻¹' Ioo (a : ℝ) (b : ℝ)
  have hc : V = Subtype.val ⁻¹' Icc (a : ℝ) (b : ℝ) := by
    ext z
    change (_ < z.val ∧ z.val < _) ↔ (_ ≤ z.val ∧ z.val ≤ _)
    exact ⟨fun h ↦ ⟨h.1.le, h.2.le⟩, fun h ↦
      ⟨lt_of_le_of_ne h.1 (z.property.ne_rat a).symm,
       lt_of_le_of_ne h.2 (z.property.ne_rat b)⟩⟩
  refine ⟨V, ⟨hc ▸ isClosed_Icc.preimage continuous_subtypeVal,
    isOpen_Ioo.preimage continuous_subtypeVal⟩, ⟨hax, hxb⟩, ?_⟩
  intro z hz
  apply hball
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  change (a : ℝ) < z.val ∧ z.val < (b : ℝ) at hz
  constructor <;> linarith [hz.1, hz.2]

private abbrev X := IrrationalCoordinatePlane
private def both : Set X := {p | Irrational p.val.1 ∧ Irrational p.val.2}

private theorem both_zero : ZeroDimensionalSpace both := by
  have := irr_zero
  let f (x : both) : Irr × Irr := (⟨x.val.val.1, x.property.1⟩, ⟨x.val.val.2, x.property.2⟩)
  have h := (IsInducing.subtypeVal (t := irrationalCoordinateSet)).comp
    (IsInducing.subtypeVal (t := both))
  have hval := (IsInducing.subtypeVal (t := {x : ℝ | Irrational x})).prodMap
    (IsInducing.subtypeVal (t := {x : ℝ | Irrational x}))
  exact zeroDimensionalSpace_of_isInducing (f := f) (hval.of_comp_iff.mp h)

private def face (i : ℚ ⊕ ℚ) : Set (↥(bothᶜ)) :=
  match i with
  | .inl q => {p | p.val.val.1 = (q : ℝ)}
  | .inr q => {p | p.val.val.2 = (q : ℝ)}

private theorem face_closed (i : ℚ ⊕ ℚ) : IsClosed (face i) := by
  cases i <;> apply isClosed_eq _ continuous_const <;> fun_prop

private theorem face_zero (i : ℚ ⊕ ℚ) : ZeroDimensionalSpace (face i) := by
  have := irr_zero
  have he := (IsInducing.subtypeVal (t := irrationalCoordinateSet)).comp
    ((IsInducing.subtypeVal (t := bothᶜ)).comp (IsInducing.subtypeVal (t := face i)))
  cases i with
  | inl q =>
    let f (p : face (.inl q)) : Irr := ⟨p.val.val.val.2, by
      rcases p.val.val.property with h | h
      · exact False.elim (h.ne_rat q p.property)
      · exact h⟩
    let g (t : Irr) : ℝ × ℝ := ((q : ℝ), t.val)
    have hf : Continuous f := by fun_prop
    have hg : Continuous g := by fun_prop
    apply zeroDimensionalSpace_of_isInducing (f := f)
    apply IsInducing.of_comp hf hg
    convert he using 1
    funext p
    exact Prod.ext p.property.symm rfl
  | inr q =>
    let f (p : face (.inr q)) : Irr := ⟨p.val.val.val.1, by
      rcases p.val.val.property with h | h
      · exact h
      · exact False.elim (h.ne_rat q p.property)⟩
    let g (t : Irr) : ℝ × ℝ := (t.val, (q : ℝ))
    have hf : Continuous f := by fun_prop
    have hg : Continuous g := by fun_prop
    apply zeroDimensionalSpace_of_isInducing (f := f)
    apply IsInducing.of_comp hf hg
    convert he using 1
    funext p
    exact Prod.ext rfl p.property.symm

private theorem dimension : DimAtMostOneSpace X := by
  classical
  have := both_zero
  obtain ⟨e, he⟩ := exists_surjective_nat (ℚ ⊕ ℚ)
  have hcov : (⋃ n, face (e n)) = univ := by
    apply eq_univ_of_forall
    intro p
    have h : ¬ (Irrational p.val.val.1 ∧ Irrational p.val.val.2) := p.property
    by_cases a : Irrational p.val.val.1
    · obtain ⟨q,hq⟩ : p.val.val.2 ∈ range ((↑) : ℚ → ℝ) := not_not.mp (fun b ↦ h ⟨a,b⟩)
      obtain ⟨n, hn⟩ := he (.inr q)
      exact mem_iUnion.mpr ⟨n, hn ▸ hq.symm⟩
    · obtain ⟨q,hq⟩ : p.val.val.1 ∈ range ((↑) : ℚ → ℝ) := not_not.mp a
      obtain ⟨n, hn⟩ := he (.inl q)
      exact mem_iUnion.mpr ⟨n, hn ▸ hq.symm⟩
  have := PolishSpaces.zeroDimensionalSpace_of_countable_isClosed_union _
    (fun n ↦ face_closed (e n))
    hcov (fun n ↦ face_zero (e n))
  exact PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional both bothᶜ (union_compl_self _)

end IrrationalPlaneDimension

/-- The irrational-coordinate plane has covering dimension at most one. -/
public theorem TbeOp5638.proved :
    FrontierMined.PartialMatchIrrationalCoordinatePlaneHasDimAtMostOne :=
  IrrationalPlaneDimension.dimension

/-- In particular the irrational-coordinate plane is finite dimensional. -/
public theorem TbeOp5639.proved :
    FrontierMined.PartialMatchIrrationalCoordinatePlaneHasFiniteDimensional :=
  ⟨1, TbeOp5638.proved.out⟩

end TopologyByExample.OpenProblems.Solutions
