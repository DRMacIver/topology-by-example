/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.OpenProblems.Resolved.QagtPartQ2

/-!
# TBE-OP-0862: Dugundji compactness does not lift across actions of compact groups

We refute `CompactGroupActionCompactDugundjiOrbitSpace`. Let `W` be two copies of the cube
`C₂ ^ ℝ` glued at the identity, realised as the set of points of `C₂ ^ (ℝ ⊕ ℝ)` that are trivial
on one of the two copies of `ℝ`. The group of order two acts on `W` by exchanging the copies.
The orbit space is the cube `C₂ ^ ℝ`, with quotient map `x ↦ x|left * x|right`, and cubes are
Dugundji compacta. The space `W` is not a Dugundji compactum: this was proved in the solution of
TBE-OP-2421, whose lemmas are used here.

The question is Open Problem 10.4.3 of A. V. Arhangel'skii and M. G. Tkachenko, *Topological
Groups and Related Structures* (2008).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
open TopologyByExample.OpenProblems.Solutions.TbeOp2421 (C2 u c2_cases u_ne_one)

namespace TopologyByExample.OpenProblems.Resolved.DugundjiAction

/-- The set of points of the double cube that are trivial on one of the two copies. -/
private def W : Set (ℝ ⊕ ℝ → C2) := {x | (∀ i, x (.inl i) = 1) ∨ ∀ i, x (.inr i) = 1}

private theorem W_eq : W = Solutions.TbeOp2421.q '' Solutions.TbeOp2421.F := by
  ext x
  constructor
  · rintro (h | h)
    · exact ⟨Sum.elim x fun _ ↦ u, Or.inr ⟨rfl, h⟩, rfl⟩
    · exact ⟨Sum.elim x fun _ ↦ 1, Or.inl ⟨rfl, h⟩, rfl⟩
  · rintro ⟨g, ⟨-, h⟩ | ⟨-, h⟩, rfl⟩
    · exact Or.inr h
    · exact Or.inl h

private theorem isClosed_W : IsClosed W := by
  have h : W = (⋂ i, {x | x (.inl i) = 1}) ∪ ⋂ i, {x | x (.inr i) = 1} := by
    ext x; simp [W]
  rw [h]
  exact (isClosed_iInter fun i ↦ isClosed_eq (continuous_apply _) continuous_const).union
    (isClosed_iInter fun i ↦ isClosed_eq (continuous_apply _) continuous_const)

/-- Covering dimension is invariant under homeomorphisms. -/
private theorem coveringDimLe_congr {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (h : CoveringDimLe 0 X) : CoveringDimLe 0 Y := by
  intro k U hU hcov
  obtain ⟨m, V, hV, hVc, ho⟩ := h k (fun i ↦ e ⁻¹' U i) (fun i ↦ (hU i).preimage e.continuous)
    (by rw [← preimage_iUnion, hcov, preimage_univ])
  refine ⟨m, fun j ↦ e.symm ⁻¹' V j, fun j ↦ ⟨(hV j).1.preimage e.symm.continuous, ?_⟩, ?_,
    fun x ↦ ho (e.symm x)⟩
  · obtain ⟨i, hj⟩ := (hV j).2
    exact ⟨i, fun x hx ↦ by simpa using hj hx⟩
  · rw [← preimage_iUnion, hVc, preimage_univ]

/-- For compact Hausdorff spaces the two covering dimensions agree. -/
private theorem cozeroCoveringDimLe_iff {Z : Type} [TopologicalSpace Z] [CompactSpace Z]
    [T2Space Z] : CozeroCoveringDimLe 0 Z ↔ CoveringDimLe 0 Z := by
  have hc : Continuous (stoneCechUnit : Z → StoneCech Z) := continuous_stoneCechUnit
  have hs : Surjective (stoneCechUnit : Z → StoneCech Z) := by
    rw [← range_eq_univ, ← (isCompact_range hc).isClosed.closure_eq]
    exact denseRange_stoneCechUnit.closure_range
  have hi : Injective (stoneCechUnit : Z → StoneCech Z) := by
    have he : stoneCechExtend (continuous_id : Continuous (id : Z → Z)) ∘ stoneCechUnit = id :=
      stoneCechExtend_extends continuous_id
    exact (show LeftInverse (stoneCechExtend (continuous_id : Continuous (id : Z → Z)))
      stoneCechUnit from congrFun he).injective
  let e : Z ≃ₜ StoneCech Z :=
    hc.homeoOfEquivCompactToT2 (f := Equiv.ofBijective _ ⟨hi, hs⟩)
  exact ⟨coveringDimLe_congr e.symm, coveringDimLe_congr e⟩

private theorem not_dugundji : ¬ IsDugundjiCompact W := by
  rintro ⟨h1, h2, h3⟩
  refine Solutions.TbeOp2421.not_isDugundjiCompact_image ?_
  rw [← W_eq]
  have hne : ¬ IsEmpty W := not_isEmpty_iff.2 ⟨⟨fun _ ↦ 1, Or.inl fun _ ↦ rfl⟩⟩
  exact ⟨h1, h2, fun Z _ hZ hZ' hd ↦ h3.resolve_left hne Z hZ hZ' (cozeroCoveringDimLe_iff.2 hd)⟩

/-- Exchange of the two copies. -/
private def flip (x : W) : W := ⟨fun s ↦ x.val s.swap, x.property.symm⟩

private theorem flip_flip (x : W) : flip (flip x) = x := by
  ext s; simp [flip]

private theorem continuous_flip : Continuous flip :=
  (continuous_pi fun s ↦ (continuous_apply s.swap).comp continuous_subtypeVal).subtype_mk _

private def act (g : C2) (x : W) : W := if g = 1 then x else flip x

private theorem isGAction_act : IsGAction act := by
  refine ⟨continuous_prod_of_discrete_left.2 fun g ↦ ?_, fun x ↦ by simp [act], fun g h x ↦ ?_⟩
  · by_cases hg : g = 1
    · simp only [act, hg, ite_true]; exact continuous_id
    · simpa [act, hg] using continuous_flip
  · have huu : u * u = 1 := by decide
    rcases c2_cases g with rfl | rfl <;> rcases c2_cases h with rfl | rfl <;>
      simp [act, u_ne_one, huu, flip_flip]

/-- The orbit map. -/
private def orb (x : W) : ℝ → C2 := fun i ↦ x.val (.inl i) * x.val (.inr i)

private theorem isQuotientMap_orb : IsQuotientMap orb := by
  refine IsQuotientMap.of_inverse
    (f := fun y ↦ (⟨Sum.elim y fun _ ↦ 1, Or.inr fun _ ↦ rfl⟩ : W)) ?_ ?_ fun y ↦ ?_
  · refine (continuous_pi fun s ↦ ?_).subtype_mk _
    rcases s with i | i
    · exact continuous_apply i
    · exact continuous_const
  · exact continuous_pi fun i ↦ ((continuous_apply _).comp continuous_subtypeVal).mul
      ((continuous_apply _).comp continuous_subtypeVal)
  · funext i; simp [orb]

private theorem orb_eq_iff (x y : W) : orb x = orb y ↔ ∃ g : C2, act g x = y := by
  constructor
  · intro h
    have h' (i : ℝ) : x.val (.inl i) * x.val (.inr i) = y.val (.inl i) * y.val (.inr i) :=
      congrFun h i
    have hsame (hh : ∀ s, x.val s = y.val s) : ∃ g : C2, act g x = y :=
      ⟨1, by simp only [act, ite_true]; exact Subtype.ext (funext hh)⟩
    have hflip (hh : ∀ s : ℝ ⊕ ℝ, x.val s.swap = y.val s) : ∃ g : C2, act g x = y :=
      ⟨u, by simp only [act, u_ne_one, ite_false]; exact Subtype.ext (funext hh)⟩
    rcases x.property with hx | hx <;> rcases y.property with hy | hy <;>
      simp only [hx, hy, one_mul, mul_one] at h'
    · refine hsame ?_
      rintro (i | i)
      · rw [hx, hy]
      · exact h' i
    · refine hflip ?_
      rintro (i | i)
      · exact h' i
      · exact (hx i).trans (hy i).symm
    · refine hflip ?_
      rintro (i | i)
      · exact (hx i).trans (hy i).symm
      · exact h' i
    · refine hsame ?_
      rintro (i | i)
      · exact h' i
      · rw [hx, hy]
  · rintro ⟨g, rfl⟩
    by_cases hg : g = 1
    · simp [act, hg]
    · funext i
      simp [act, hg, orb, flip, mul_comm]

private theorem dugundji_cube : IsDugundjiCompact (ℝ → C2) := by
  refine ⟨inferInstance, inferInstance, Or.inr ?_⟩
  intro Z _ _ _ hZ C hC f hf
  exact Solutions.TbeOp2421.cube_extend (cozeroCoveringDimLe_iff.1 hZ) hC f hf

/-- **TBE-OP-0862** is refuted: two copies of a Cantor cube glued at a point, with the action of
the group of order two that exchanges them, have a Dugundji orbit space but are not Dugundji. -/
theorem op0862 : ¬ CompactGroupActionCompactDugundjiOrbitSpace := by
  intro h
  have : CompactSpace W := isCompact_iff_compactSpace.1 isClosed_W.isCompact
  exact not_dugundji (h C2 W (ℝ → C2) act orb inferInstance inferInstance inferInstance
    inferInstance inferInstance isGAction_act isQuotientMap_orb orb_eq_iff dugundji_cube)

end TopologyByExample.OpenProblems.Resolved.DugundjiAction
