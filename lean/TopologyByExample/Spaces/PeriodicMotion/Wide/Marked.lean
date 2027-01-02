/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.PeriodicMotion.Wide.ObservedPairs
public import TopologyByExample.Spaces.ContactRigid.Base
public import TopologyByExample.Spaces.PeriodicMotion.Wide.ObservedViews
import TopologyByExample.Spaces.PeriodicMotion.Wide.ObservedColor

/-!
# Colourings with a test sequence on the uncountable-dimensional spaces

Both the affine and the linear motions determined by finitely many observations have a colouring
with all finite patterns, a convergent sequence detecting every nonidentity motion, and a
dense open set missing any given countable set.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov. Reorganised as a library module by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

open Set Filter Topology
open TopologyByExample.ContactRigid

namespace TopologyByExample.PeriodicMotion.Wide

variable (K : Type) [Field K]

private theorem shears :
    ∃ h : Label → linear K, ∀ a (x : V I K),
      (h a).val.val • x = x + x (0, 0) • basis K (0, a.val) := by
  have hm (x : V I K) : measure 0 x = x (0, 0) := even_measure 0 x
  have hv (a : Label) : measure 0 (basis K (0, a.val)) = 0 := by
    rw [hm]
    exact Finsupp.single_eq_of_ne (fun e ↦ a.property (Prod.mk.inj e).2.symm)
  choose g hg using fun a ↦ shear _ _ (hv a)
  exact ⟨g, fun a x ↦ by rw [hg, hm]⟩

/-- A marked colouring for the affine motions of the uncountable-dimensional space. -/
public theorem marked [Countable K] [Infinite K] :
    ∃ (c : V I K → Color) (S : Set (V I K)), Rich (affine K) c univ ∧
      (∀ U ∈ @nhds (V I K) (coarse (affine K) c) 0, (S \ U).Finite) ∧
      (∀ g : affine K, (S \ {x | (c (g • x)).2 = 0}).Finite) ∧
      (∀ y ∈ insert 0 S, (c y).2 = 0) ∧
      (∀ g : affine K, g ≠ 1 → ∃ y ∈ S, (c (g • y)).2 = 2) ∧
      ∀ D : Set (V I K), D.Countable → ∃ U : Set (V I K),
        @IsOpen (V I K) (coarse (affine K) c) U ∧
        @Dense (V I K) (coarse (affine K) c) U ∧ Disjoint D U := by
  obtain ⟨g, hg⟩ := shears K
  let h := fun a ↦ underlying (g a)
  have rep (y : V I K) : (y = 0 ∧ ∀ a, h a • y = y) ∨
      ∃ x : V I K, x ≠ 0 ∧ (affineView K).j x = y := by
    by_cases hy : y = 0
    · exact .inl ⟨hy, fun a ↦ by rw [hy]; exact Line.zero (g a).val⟩
    exact .inr ⟨y, hy, rfl⟩
  exact (affineView K).color (affine K) (fun a b ↦ (flip K a b).val) (fun _ _ ↦ rfl)
    h hg (fun u ↦ u.property) (affine_limit K) (fun a b ↦ Line.zero (flip K a b)) rep

/-- A marked colouring for the linear motions on the uncountable-dimensional projective space. -/
public theorem line_marked [Countable K] [Infinite K] :
    ∃ (c : Line.POn I K → Color) (S : Set (Line.POn I K)), Rich (linear K) c univ ∧
      (∀ U ∈ @nhds (Line.POn I K) (coarse (linear K) c) (Line.base I K), (S \ U).Finite) ∧
      (∀ g : linear K, (S \ {x | (c (g • x)).2 = 0}).Finite) ∧
      (∀ y ∈ insert (Line.base I K) S, (c y).2 = 0) ∧
      (∀ g : linear K, g ≠ 1 → ∃ y ∈ S, (c (g • y)).2 = 2) ∧
      ∀ D : Set (Line.POn I K), D.Countable → ∃ U : Set (Line.POn I K),
        @IsOpen (Line.POn I K) (coarse (linear K) c) U ∧
        @Dense (Line.POn I K) (coarse (linear K) c) U ∧ Disjoint D U := by
  obtain ⟨g, hg⟩ := shears K
  have fix (a d : Label) : flip K a d • Line.base I K = Line.base I K := by
    have he : Line.base I K = Line.proj (basis K (0 : I)) :=
      (Line.proj_ne (Line.basis_ne K (0 : I))).symm
    rw [he, Line.smul_proj _ (Line.basis_ne _ _)]
    exact congrArg Line.proj (flip_axis a d 0)
  exact (linearView K).color (linear K) (flip K) (fun _ _ ↦ rfl)
    g hg (fun u ↦ u.property) (linear_limit K) fix
    (fun y ↦ .inr ⟨y.rep, y.rep_ne_zero, Line.proj_rep y⟩)

end TopologyByExample.PeriodicMotion.Wide
