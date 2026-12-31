/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Square
public import TopologyByExample.Spaces.Octagon.Involution

/-!
# A hexagonal link at a vertex of the surface

Cut each annulus into two squares, one on each half of the cuff.
For the sweep around a vertex, alternating seams identify the halves
of a cuff and then identify two copies of a graph edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Parallel Bridge

theorem Parallel.edge_injective {L : Type} {t : I} (ht : t ≠ 0) (ht' : t ≠ 1) :
    Injective fun i ↦ edge L i t :=
  fun _ _ he ↦ congrArg Sigma.fst (line_injective (f := pole L) (g := pole L) ht ht' he)

theorem next_left : Bijective fun i ↦ next i false := by
  constructor
  · intro i j
    revert i j
    decide
  intro i
  revert i
  decide

theorem attach_surjective : Surjective attach := by
  intro x
  obtain ⟨j, u, rfl⟩ := cases_edge _ x
  obtain ⟨i, rfl⟩ := next_left.surjective j
  exact ⟨⟨i, angle (edge Bool false u)⟩,
    (gamma_angle _ _).trans (relabel_edge _ _ _)⟩

namespace Surface

/-- Six half-annuli. -/
abbrev Label := Fin 3 × Bool

/-- Order the two halves of each annulus consecutively. -/
def hexagon : Numbering Label where
  count := 6
  pos := by decide
  index := (Equiv.prodCongr (Equiv.refl _) finTwoEquiv.symm).trans finProdFinEquiv
  next l := if l.2 then (l.1 + 1, false) else (l.1, true)
  step := by decide

/-- Square coordinates, with a trivial transverse factor. -/
def patch (l : Label) (t u : I) (_ : Unit) : Surface :=
  line attach attach t ⟨l.1, angle (edge Bool l.2 u)⟩

theorem patch_left (l : Label) (u : I) (y : Unit) :
    patch l 0 u y = left (edge _ (next l.1 l.2) u) := by
  rw [patch, line_zero]
  exact congrArg left ((gamma_angle _ _).trans (relabel_edge _ _ _))

theorem patch_right (l : Label) (u : I) (y : Unit) :
    patch l 1 u y = right (edge _ (next l.1 l.2) u) := by
  rw [patch, line_one]
  exact congrArg right ((gamma_angle _ _).trans (relabel_edge _ _ _))

theorem patch_onto (x : Surface) : ∃ i t u y, patch i t u y = x := by
  cases x with
  | left x =>
    obtain ⟨j, u, rfl⟩ := cases_edge _ x
    obtain ⟨i, rfl⟩ := next_left.surjective j
    exact ⟨(i, false), 0, u, (), patch_left _ _ _⟩
  | right x =>
    obtain ⟨j, u, rfl⟩ := cases_edge _ x
    obtain ⟨i, rfl⟩ := next_left.surjective j
    exact ⟨(i, false), 1, u, (), patch_right _ _ _⟩
  | mid t a =>
    rcases a with ⟨i, x⟩
    obtain ⟨z, rfl⟩ := angle.surjective x
    obtain ⟨b, u, rfl⟩ := cases_edge _ z
    exact ⟨(i, b), t, u, (), line_mid _ _ _ _⟩

theorem patch_fold (l : Label) (t u : I) (y : Unit) :
    height (fold (patch l t u y)) = u := by
  erw [patch, fold, desc_line]
  change height (gamma l.1 (angle (edge Bool l.2 u))) = _
  rw [gamma_angle, cuff, relabel_edge, edge_apply, height_line]

theorem patches : Square hexagon Prod.snd patch := by
  constructor
  · intro i
    exact (tube attach attach).continuous.comp (continuous_fst.prodMk (continuous_sigmaMk.comp
      (angle.continuous.comp ((edge Bool i.2).continuous.comp continuous_snd.fst))))
  · exact patch_onto
  · intro i j y
    rw [patch_left, patch_left, edge_zero, edge_zero]
  · decide
  · rintro ⟨i, b⟩ t y (rfl : b = false)
    simp only [patch, edge_zero]
    rfl
  · rintro ⟨i, b⟩ u y (rfl : b = true)
    rw [patch_left, patch_left]
    exact congrArg (fun k ↦ left (edge _ k u))
      (show next i true = next (i + 1) false by revert i; decide)
  · intro i j t u a b y z h
    exact ⟨by simpa only [patch, height_line] using congrArg height h,
      by rw [← patch_fold i t u y, h, patch_fold]⟩
  · exact fun _ _ _ _ _ _ _ _ _ ↦ Subsingleton.elim _ _
  intro i j t u y ht hu hi hj hi' hj' he
  by_cases h : t = 0
  · subst t
    have hu₀ : u ≠ 0 := fun e ↦ Bool.false_ne_true ((hi rfl).symm.trans (hi' e))
    rw [patch_left, patch_left] at he
    have hl := edge_injective hu₀ hu.ne (left.inj he)
    rw [hi rfl, hj rfl] at hl
    exact Prod.ext (next_left.injective hl) ((hi rfl).trans (hj rfl).symm)
  have he' := line_injective (f := attach) (g := attach) h ht.ne he
  refine Prod.ext (congrArg Sigma.fst he') ?_
  by_cases hu₀ : u = 0
  · exact (hi' hu₀).trans (hj' hu₀).symm
  exact edge_injective hu₀ hu.ne
    (angle.injective (congrArg (fun a : Cuffs ↦ a.2) he'))

end Surface

end TopologyByExample.CWOctagon
