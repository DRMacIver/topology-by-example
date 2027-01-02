/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.PeriodicMotion.Wide.ObservedPairs
import TopologyByExample.Spaces.PeriodicMotion.Wide.ObservedColor
import TopologyByExample.Spaces.PeriodicMotion.Wide.ObservedViews
import TopologyByExample.Spaces.PeriodicMotion.Wide.ObservedProfile

/-!
# Nonseparable periodic spaces with discrete compact-open group

The affine action has fixed-point-free translations, whereas every linear
motion fixes some test axis. Both actions give Hausdorff and hyperconnected
realizations. Every countable set misses a dense open set, so the catalogue
condition of countable dense homogeneity holds vacuously.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology
open TopologyByExample.TorsionAction
open TopologyByExample.OpenProblems.HomeomorphismProfiles

namespace TopologyByExample.OpenProblems.Resolved.Motion.Wide

open TopologyByExample.PeriodicMotion TopologyByExample.PeriodicMotion.Wide

variable {K : Type} [Field K]

private theorem shears (K : Type) [Field K] :
    ∃ h : Label → linear K, ∀ a (x : V I K),
      (h a).val.val • x = x + x (0, 0) • basis K (0, a.val) := by
  have hm (x : V I K) : measure 0 x = x (0, 0) := even_measure 0 x
  have hv (a : Label) : measure 0 (basis K (0, a.val)) = 0 := by
    rw [hm]
    exact Finsupp.single_eq_of_ne (fun e ↦ a.property (Prod.mk.inj e).2.symm)
  choose g hg using fun a ↦ shear _ _ (hv a)
  exact ⟨g, fun a x ↦ by rw [hg, hm]⟩

private theorem fixed_free [TopologicalSpace (V I K)]
    (hc : ∀ g : affine K, Continuous (fun x : V I K ↦ g • x)) :
    ¬ HomeomorphismFixedPointProperty (V I K) := by
  intro h
  obtain ⟨a, ha⟩ := exists_ne (0 : V I K)
  let e : V I K ≃ₜ V I K :=
    { toFun := fun x ↦ a + x
      invFun := fun x ↦ -a + x
      left_inv := neg_add_cancel_left _
      right_inv := add_neg_cancel_left _
      continuous_toFun := hc (move a)
      continuous_invFun := hc (move (-a)) }
  obtain ⟨x, hx⟩ := h.out e
  exact ha (add_right_cancel ((show a + x = x from hx).trans (zero_add x).symm))

private theorem fixed_line_point [TopologicalSpace (Line.POn I K)]
    (he : ∀ e : Line.POn I K ≃ₜ Line.POn I K, ∃ g : linear K, ∀ x, e x = g • x) :
    HomeomorphismFixedPointProperty (Line.POn I K) := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨g, hg⟩ := he e
  obtain ⟨x, hx⟩ := Line.fixed_on g.val
  exact ⟨x, (hg x).trans hx⟩

private theorem subgroup_period {G : Type} [Group G] {U : Subgroup G}
    (p : ∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) (g : U) : ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  obtain ⟨n, h, hn⟩ := p g.val
  exact ⟨n, h, Subtype.ext (by simpa only [Subgroup.coe_pow, Subgroup.coe_one] using hn)⟩

private def realized (X : Type) (b : Bool) (P : TopologicalSpace X → Prop) : Prop :=
  ∃ (t : TopologicalSpace X), T1Space X ∧ (if b then T2Space X else ¬ T2Space X) ∧
    PreconnectedSpace X ∧ StronglyTwoHomogeneousSpace X ∧ TorsionHomeomorphismGroup X ∧
    ¬ CompactSpace X ∧ ¬ TopologicalSpace.MetrizableSpace X ∧
    ¬ CountableHomeomorphismGroup X ∧ ¬ StronglyLocallyHomogeneousSpace X ∧
    CountableDenseHomogeneousSpace X ∧ ¬ AdmitsTopologicalGroupStructure X ∧
    CompactOpenHomeoGroup X ∧ P t

private theorem affine_example (b : Bool) :
    realized (V I F) b (fun t ↦ ¬ @HomeomorphismFixedPointProperty (V I F) t) := by
  have : Countable F := countable_field
  obtain ⟨g, hg⟩ := shears F
  let h := fun a ↦ underlying (g a)
  have rep (y : V I F) : (y = 0 ∧ ∀ a, h a • y = y) ∨
      ∃ x : V I F, x ≠ 0 ∧ (affineView F).j x = y := by
    by_cases hy : y = 0
    · exact .inl ⟨hy, fun a ↦ by rw [hy]; exact Line.zero (g a).val⟩
    exact .inr ⟨y, hy, rfl⟩
  obtain ⟨c, S, r, conv, avoid, safe, detect, nd⟩ :=
    (affineView F).color (affine F) (fun a b ↦ (flip F a b).val) (fun _ _ ↦ rfl)
      h hg (fun u ↦ u.property) (affine_limit F) (fun a b ↦ Line.zero (flip F a b)) rep
  obtain ⟨t, h1, h2, con, two, tor, nc, nm, cnt, slh, cdh, grp, hc, _, cog⟩ :=
    observed_profiles b r pairs (subgroup_period period) 0 S conv avoid safe detect nd
  exact ⟨t, h1, h2, con, two, tor, nc, nm, cnt, slh, cdh, grp, cog, fixed_free hc⟩

private theorem projective_example (b : Bool) :
    realized (Line.POn I F) b (fun t ↦ @HomeomorphismFixedPointProperty (Line.POn I F) t) := by
  have : Countable F := countable_field
  obtain ⟨g, hg⟩ := shears F
  have fix (a d : Label) : flip F a d • Line.base I F = Line.base I F := by
    have he : Line.base I F = Line.proj (basis F (0 : I)) :=
      (Line.proj_ne (Line.basis_ne F (0 : I))).symm
    rw [he, Line.smul_proj _ (Line.basis_ne _ _)]
    exact congrArg Line.proj (flip_axis a d 0)
  obtain ⟨c, S, r, conv, avoid, safe, detect, nd⟩ :=
    (linearView F).color (linear F) (flip F) (fun _ _ ↦ rfl)
      g hg (fun u ↦ u.property) (linear_limit F) fix
      (fun y ↦ .inr ⟨y.rep, y.rep_ne_zero, Line.proj_rep y⟩)
  obtain ⟨t, h1, h2, con, two, tor, nc, nm, cnt, slh, cdh, grp, _, he, cog⟩ :=
    observed_profiles b r line_pairs (subgroup_period Line.period)
      (Line.base I F) S conv avoid safe detect nd
  exact ⟨t, h1, h2, con, two, tor, nc, nm, cnt, slh, cdh, grp, cog, fixed_line_point he⟩

/-- TBE-OP-6320. A hyperconnected affine space. -/
public theorem op6320 : HomeomorphismProfile00001111101100101001000 := by
  obtain ⟨t, h1, h2, _, two, tor, nc, _, cnt, slh, cdh, _, cog, free⟩ := affine_example false
  exact ⟨V I F, t, two, tor, nc, h2, h1, cnt, cog, free, slh, cdh⟩

/-- TBE-OP-6323. A Hausdorff affine space. -/
public theorem op6323 : HomeomorphismProfile00001111101100101101000 := by
  obtain ⟨t, _, h2, con, two, tor, nc, nm, cnt, slh, cdh, grp, cog, free⟩ := affine_example true
  exact ⟨V I F, t, two, tor, nc, h2, con, nm, cnt, cog, free, slh, cdh, grp⟩

/-- TBE-OP-6344. A hyperconnected projective space. -/
public theorem op6344 : HomeomorphismProfile00001111101110101001000 := by
  obtain ⟨t, h1, h2, _, two, tor, nc, _, cnt, slh, cdh, _, cog, fixed⟩ := projective_example false
  exact ⟨Line.POn I F, t, two, tor, nc, h2, h1, cnt, cog, fixed, slh, cdh⟩

/-- TBE-OP-6347. A Hausdorff projective space. -/
public theorem op6347 : HomeomorphismProfile00001111101110101101000 := by
  obtain ⟨t, _, h2, con, two, tor, nc, nm, cnt, slh, cdh, _, cog, fixed⟩ := projective_example true
  exact ⟨Line.POn I F, t, two, tor, nc, h2, con, nm, cnt, cog, fixed, slh, cdh⟩

end TopologyByExample.OpenProblems.Resolved.Motion.Wide
