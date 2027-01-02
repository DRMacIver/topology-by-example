/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.PeriodicMotion.Frame
public import TopologyByExample.Spaces.PeriodicMotion.Marked
public import TopologyByExample.Spaces.PeriodicMotion.Wide.Marked
public import TopologyByExample.Spaces.PeriodicMotion.Line.Pairs
public import TopologyByExample.Spaces.PeriodicMotion.Line.Chart
import all TopologyByExample.Spaces.PeriodicMotion.Line.Chart
import Mathlib.Data.Finsupp.Fintype
import Mathlib.Analysis.Real.Cardinality

/-!
# The affine and projective frames

Over the algebraic closure of the field with three elements, take the affine motions of a vector
space with basis `ℕ` or `ℕ × ℝ`, and the linear motions of its projective space. Translations,
respectively the shears that translate an affine chart, supply the chart of each frame.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov. Reorganised as a library module by Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.ContactRigid
open TopologyByExample.TorsionAction

namespace TopologyByExample.PeriodicMotion

/-- The algebraic closure of a finite field is countable. -/
instance instCountableField : Countable F := countable_field

/-- A shear reading the zeroth coordinate translates the affine chart and fixes its complement. -/
theorem chart_shift {I K : Type} [Zero I] [Field K] {l : Filter I}
    {g : Line.groupOn l K} {v : Line.Plane I K}
    (hg : ∀ x : V I K, g.val • x = x + x 0 • v.val) :
    (∀ x : Line.Plane I K, g • Line.chart x = Line.chart (v + x)) ∧
      ∀ p ∉ range (Line.chart (I := I) (K := K)), g • p = p := by
  refine ⟨fun x ↦ ?_, fun p hp ↦ ?_⟩
  · have hn : basis K (0 : I) + x.val ≠ 0 :=
      fun he ↦ one_ne_zero ((Line.unit x).symm.trans (he ▸ rfl))
    unfold Line.chart
    rw [Line.smul_proj g hn, hg, Line.unit, one_smul, add_assoc, add_comm x.val]
    rfl
  · refine (congrArg (fun q ↦ g • q) (Line.proj_rep p)).symm.trans ?_
    rw [Line.smul_proj g p.rep_ne_zero, hg, Line.outside p hp, zero_smul, add_zero, Line.proj_rep]

/-- The affine motions of the countable-dimensional space. -/
noncomputable def vectorFrame : Frame where
  X := X F
  G := action F
  color := (marked F).choose
  base := 0
  seq := (marked F).choose_spec.choose
  rich := rich (marked F).choose_spec.choose_spec.1
  pairs := two
  period := period
  big := uncountable F
  converge := (marked F).choose_spec.choose_spec.2.1
  quiet := (marked F).choose_spec.choose_spec.2.2.1
  safe := (marked F).choose_spec.choose_spec.2.2.2.1
  sees := (marked F).choose_spec.choose_spec.2.2.2.2
  A := X F
  nontrivial := inferInstance
  chart := id
  shift := shift
  chart_injective := Function.injective_id
  shift_chart := shift_apply
  shift_off _ x hx := (hx ⟨x, rfl⟩).elim

/-- The linear motions of the countable-dimensional projective space. -/
noncomputable def lineFrame : Frame where
  X := Line.P F
  G := Line.group F
  color := (Line.marked F).choose
  base := Line.pt F
  seq := (Line.marked F).choose_spec.choose
  rich := Line.rich (Line.marked F).choose_spec.choose_spec.1
  pairs := Line.two
  period := Line.period
  big := Line.uncountable F
  converge := (Line.marked F).choose_spec.choose_spec.2.1
  quiet := (Line.marked F).choose_spec.choose_spec.2.2.1
  safe := (Line.marked F).choose_spec.choose_spec.2.2.2.1
  sees := (Line.marked F).choose_spec.choose_spec.2.2.2.2
  A := Line.Plane ℕ F
  nontrivial := Line.nontrivial_plane ℕ F
  chart := Line.chart
  shift v := (Line.coord 0 v.val v.property).choose
  chart_injective := Line.chart_injective
  shift_chart v := (chart_shift (Line.coord 0 v.val v.property).choose_spec).1
  shift_off v := (chart_shift (Line.coord 0 v.val v.property).choose_spec).2

namespace Wide

/-- Finite orders pass to a subgroup. -/
theorem subgroup_period {G : Type} [Group G] {U : Subgroup G}
    (p : ∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) (g : U) : ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  obtain ⟨n, h, hn⟩ := p g.val
  exact ⟨n, h, Subtype.ext (by simpa only [Subgroup.coe_pow, Subgroup.coe_one] using hn)⟩

/-- A transitive group on a set with an injective image of the real line is uncountable. -/
theorem big_of_transitive {G Y : Type} [Group G] [MulAction G Y] (p : Y)
    (trans : ∀ y : Y, ∃ g : G, g • p = y) (f : ℝ → Y) (hf : Function.Injective f) :
    ¬ Countable G := by
  intro h
  have : Countable Y := Function.Surjective.countable (f := fun g : G ↦ g • p) trans
  have := hf.countable
  exact not_countable_univ (α := ℝ) countable_univ

/-- Different labels give different basis vectors. -/
theorem basis_injective : Function.Injective fun r : ℝ ↦ basis F ((0, r) : I) := by
  intro r s h
  by_contra hn
  have hne : ((0, r) : I) ≠ (0, s) := fun e ↦ hn (Prod.mk.inj e).2
  have e := congrArg (fun x : V I F ↦ x (0, r)) h
  simp [basis, Finsupp.single_eq_of_ne hne] at e

/-- Different labels give different coordinate lines. -/
theorem line_injective :
    Function.Injective fun r : ℝ ↦ Line.proj (basis F ((0, r) : I)) := by
  intro r s h
  by_contra hn
  have hne : ((0, r) : I) ≠ (0, s) := fun e ↦ hn (Prod.mk.inj e).2
  have e := (linearView F).supp (Line.basis_ne F _) (Line.basis_ne F _) h
  have hr : ((0, r) : I) ∈ (basis F ((0, r) : I)).support :=
    Finsupp.mem_support_iff.mpr (by simp [basis])
  rw [e, Finsupp.mem_support_iff] at hr
  exact hr (Finsupp.single_eq_of_ne hne)

/-- The shear reading the zeroth coordinate belongs to the group. -/
theorem plane_shear (v : Line.Plane I F) :
    ∃ g : linear F, ∀ x : V I F, g.val.val • x = x + x 0 • v.val := by
  have hm (x : V I F) : measure 0 x = x 0 := even_measure 0 x
  obtain ⟨g, hg⟩ := shear 0 v.val ((hm _).trans v.property)
  exact ⟨g, fun x ↦ by rw [hg, hm]⟩

/-- The affine motions of the uncountable-dimensional space that are determined by finitely many
observations. -/
noncomputable def vectorFrame : Frame where
  X := V I F
  G := affine F
  color := (marked F).choose
  base := 0
  seq := (marked F).choose_spec.choose
  rich := (marked F).choose_spec.choose_spec.1
  pairs := Wide.pairs
  period := subgroup_period PeriodicMotion.period
  big := big_of_transitive 0 (of_two Wide.pairs 0) _ basis_injective
  converge := (marked F).choose_spec.choose_spec.2.1
  quiet := (marked F).choose_spec.choose_spec.2.2.1
  safe := (marked F).choose_spec.choose_spec.2.2.2.1
  sees := (marked F).choose_spec.choose_spec.2.2.2.2.1
  A := V I F
  nontrivial := inferInstance
  chart := id
  shift := move
  chart_injective := Function.injective_id
  shift_chart := move_apply
  shift_off _ x hx := (hx ⟨x, rfl⟩).elim

/-- The linear motions of the uncountable-dimensional projective space that are determined by
finitely many observations. -/
noncomputable def lineFrame : Frame where
  X := Line.POn I F
  G := linear F
  color := (line_marked F).choose
  base := Line.base I F
  seq := (line_marked F).choose_spec.choose
  rich := (line_marked F).choose_spec.choose_spec.1
  pairs := line_pairs
  period := subgroup_period Line.period
  big := big_of_transitive (Line.base I F) (of_two line_pairs _) _ line_injective
  converge := (line_marked F).choose_spec.choose_spec.2.1
  quiet := (line_marked F).choose_spec.choose_spec.2.2.1
  safe := (line_marked F).choose_spec.choose_spec.2.2.2.1
  sees := (line_marked F).choose_spec.choose_spec.2.2.2.2.1
  A := Line.Plane I F
  nontrivial := Line.nontrivial_plane I F
  chart := Line.chart
  shift v := (plane_shear v).choose
  chart_injective := Line.chart_injective
  shift_chart v := (chart_shift (plane_shear v).choose_spec).1
  shift_off v := (chart_shift (plane_shear v).choose_spec).2

end Wide

/-- The frame of affine motions, or of projective motions if `line` holds, on the countable or, if
`wide` holds, the uncountable basis. -/
noncomputable def frame (line wide : Bool) : Frame :=
  match line, wide with
  | false, false => vectorFrame
  | true, false => lineFrame
  | false, true => Wide.vectorFrame
  | true, true => Wide.lineFrame

/-- Over the countable basis the space is countable. -/
theorem frame_countable (line : Bool) : Countable (frame line false).X := by
  cases line
  · exact inferInstanceAs (Countable (ℕ →₀ F))
  · exact inferInstanceAs (Countable (Line.P F))

/-- Over the uncountable basis every countable set misses a dense open set. -/
theorem frame_avoids (line : Bool) (D : Set (frame line true).X) (hD : D.Countable) :
    ∃ U : Set (frame line true).X,
      @IsOpen _ (coarse (frame line true).G (frame line true).color) U ∧
      @Dense _ (coarse (frame line true).G (frame line true).color) U ∧ Disjoint D U := by
  cases line
  · exact (Wide.marked F).choose_spec.choose_spec.2.2.2.2.2 D hD
  · exact (Wide.line_marked F).choose_spec.choose_spec.2.2.2.2.2 D hD

/-- Some affine motion moves every vector. -/
theorem frame_free (wide : Bool) :
    ∃ g : (frame false wide).G, ∀ x : (frame false wide).X, g • x ≠ x := by
  cases wide
  · obtain ⟨a, ha⟩ := exists_ne (0 : X F)
    exact ⟨shift a, fun (x : X F) hx ↦ ha (add_right_cancel
      ((show a + x = x from hx).trans (zero_add x).symm))⟩
  · obtain ⟨a, ha⟩ := exists_ne (0 : V Wide.I F)
    exact ⟨Wide.move a, fun (x : V Wide.I F) hx ↦ ha (add_right_cancel
      ((show a + x = x from hx).trans (zero_add x).symm))⟩

/-- Every projective motion fixes a line. -/
theorem frame_fixed (wide : Bool) (g : (frame true wide).G) :
    ∃ x : (frame true wide).X, g • x = x := by
  cases wide
  · exact Line.fixed g
  · obtain ⟨x, hx⟩ := Line.fixed_on (Subgroup.subtype (Wide.linear F) g)
    exact ⟨x, hx⟩

end TopologyByExample.PeriodicMotion
