/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin014
public import Mathlib.GroupTheory.Index
public import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Pointwise topology on the characters of a bounded abelian group

The character group is compact, and evaluating any character at an
element killed by four is locally constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrRetract

/-- The character group, equipped here with its pointwise topology. -/
abbrev Dual (D : Type) [AddCommGroup D] := D →+ UnitAddCircle

variable {D : Type} [AddCommGroup D]

/-- Forget the homomorphism structure. -/
def evalHom (D : Type) [AddCommGroup D] : Dual D →+ (D → UnitAddCircle) where
  toFun φ := φ
  map_zero' := rfl
  map_add' _ _ := rfl

/-- The topology of pointwise convergence on the character group. -/
scoped instance dualTopology : TopologicalSpace (Dual D) :=
  induced (evalHom D) inferInstance

theorem closedEmbedding (D : Type) [AddCommGroup D] : IsClosedEmbedding (evalHom D) :=
  ⟨⟨⟨rfl⟩, DFunLike.coe_injective⟩, AddMonoidHom.isClosed_range_coe _ _⟩

scoped instance dualT2 : T2Space (Dual D) := (closedEmbedding D).isEmbedding.t2Space

scoped instance dualCompact : CompactSpace (Dual D) := (closedEmbedding D).compactSpace

scoped instance dualTopGroup : IsTopologicalAddGroup (Dual D) :=
  isTopologicalAddGroup_induced (evalHom D)

theorem eval_continuous (x : D) : Continuous (fun φ : Dual D ↦ φ x) :=
  (continuous_apply x).comp (closedEmbedding D).continuous

/-- The four-torsion in the circle. -/
abbrev Fourth := {x : UnitAddCircle // 4 • x = 0}

scoped instance fourthFinite : Finite Fourth :=
  (AddCircle.finite_torsion (1 : ℝ) (show 0 < (4 : ℕ) by decide)).to_subtype

theorem isolated {X : Type} [TopologicalSpace X] {f : X → UnitAddCircle}
    (h : Continuous f) (hf : ∀ x, 4 • f x = 0) (x : X) :
    ∀ᶠ y in 𝓝 x, f y = f x := by
  let S := {z : UnitAddCircle | 4 • z = 0} \ {f x}
  have hs : S.Finite := (AddCircle.finite_torsion (1 : ℝ)
    (show 0 < (4 : ℕ) by decide)).sdiff
  have hx : f x ∈ Sᶜ := fun he ↦ he.2 rfl
  filter_upwards [h.continuousAt (hs.isClosed.isOpen_compl.mem_nhds hx)] with y hy
  exact by_contra fun he ↦ hy ⟨hf y, he⟩

theorem eval_fixed (h : ∀ d : D, 4 • d = 0) (x : D) (φ : Dual D) :
    ∀ᶠ ψ in 𝓝 φ, ψ x = φ x :=
  isolated (eval_continuous x) (fun ψ ↦ by rw [← map_nsmul, h, map_zero]) φ

theorem dual_infinite [Infinite D] (h : ∀ x : D, 4 • x = 0) : Infinite (Dual D) := by
  refine ⟨fun hf ↦ ?_⟩
  let f (x : D) (φ : Dual D) : Fourth := ⟨φ x, by rw [← map_nsmul, h, map_zero]⟩
  have hi : Injective f := by
    intro x y he
    by_contra hne
    obtain ⟨χ, hχ⟩ := Wallace.exists_unit_character_apply_ne_zero (sub_ne_zero.mpr hne)
    exact hχ (by rw [map_sub]; exact sub_eq_zero.mpr (congrArg Subtype.val (congrFun he χ)))
  exact not_injective_infinite_finite f hi

end TopologyByExample.OpenProblems.Resolved.BohrRetract
