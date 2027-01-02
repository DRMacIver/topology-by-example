/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.OpenProblems.Resolved.MotionNegative
import TopologyByExample.Spaces.PeriodicMotion.Line.Chart
import TopologyByExample.Spaces.PeriodicMotion.Wide.WideFixed
import TopologyByExample.Spaces.PeriodicMotion.Wide.WideProfile
import Mathlib.Data.Finsupp.Fintype
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Four nonseparable periodic spaces with discontinuous compact-open operations

Finitary affine and projective transformations act on the direct sum over
an uncountable index set. A fresh direction supplies a motion fixing any
countable set, ruling out separability. The compact-open obstruction now
comes from failure of Urysohn separation on the affine chart.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter
open TopologyByExample.TorsionAction
open TopologyByExample.OpenProblems.HomeomorphismProfiles

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Motion.Wide

open TopologyByExample.PeriodicMotion TopologyByExample.PeriodicMotion.Wide

private abbrev A := V I F
private abbrev B := Line.POn I F

variable {K : Type} [Field K]

private theorem affine_failure [TopologicalSpace (V I K)] [T1Space (V I K)]
    (hc : ∀ g : actionOn (cofinite : Filter I) K,
      Continuous (fun x : V I K ↦ g • x))
    (hf : ∀ D : Set (V I K), IsCompact D → D.Finite) (nt : ¬ T25Space (V I K)) :
    ¬ CompactOpenHomeoGroup (V I K) := by
  intro h
  have : T35Space (V I K) :=
    regular_of_translations (fun v ↦ hc (translation cofinite v)) hf h
  exact nt inferInstance

private theorem projective_failure [t : TopologicalSpace (Line.POn I K)] [T1Space (Line.POn I K)]
    (hc : ∀ g : Line.groupOn (cofinite : Filter I) K,
      Continuous (fun x : Line.POn I K ↦ g • x))
    (hf : ∀ D : Set (Line.POn I K), IsCompact D → D.Finite)
    (hb : ∀ g : Line.groupOn (cofinite : Filter I) K,
      g ≠ 1 → BadChart {x : Line.POn I K | g • x ≠ x}) :
    ¬ CompactOpenHomeoGroup (Line.POn I K) := by
  intro h
  let := TopologicalSpace.induced (Line.chart (I := I) (K := K)) t
  have : T35Space (Line.Plane I K) := Line.chart_regular hc le_rfl hf h
  have := Line.nontrivial_plane I K
  obtain ⟨g, hg, he⟩ := Line.moved_on (le_refl (cofinite : Filter I)) K
  exact hb g hg _ _ Line.chart_injective he inferInstance

private theorem kept [TopologicalSpace (Line.POn I K)]
    (he : ∀ e : Line.POn I K ≃ₜ Line.POn I K,
      ∃ g : Line.groupOn (cofinite : Filter I) K, ∀ x, e x = g • x) :
    HomeomorphismFixedPointProperty (Line.POn I K) := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨g, hg⟩ := he e
  obtain ⟨x, hx⟩ := Line.fixed_on g
  exact ⟨x, (hg x).trans hx⟩

/-- TBE-OP-6276. The non-Hausdorff affine realization. -/
public theorem op6276 : HomeomorphismProfile00001011101100101001000 := by
  have : Countable F := countable_field
  obtain ⟨c, r⟩ := rich F
  obtain ⟨t, h1, h2, _, two, tor, nc, _, cnt, slh, cdh, _, hc, _, hf, nt, _⟩ :=
    profiles false r (two_on le_rfl) (fun _ ↦ fixed) period
  exact ⟨A, t, two, tor, nc, h2, h1, cnt, affine_failure hc hf nt, free hc, slh, cdh⟩

/-- TBE-OP-6279. The Hausdorff affine realization. -/
public theorem op6279 : HomeomorphismProfile00001011101100101101000 := by
  have : Countable F := countable_field
  obtain ⟨c, r⟩ := rich F
  obtain ⟨t, h1, h2, con, two, tor, nc, nm, cnt, slh, cdh, grp, hc, _, hf, nt, _⟩ :=
    profiles true r (two_on le_rfl) (fun _ ↦ fixed) period
  exact ⟨A, t, two, tor, nc, h2, con, nm, cnt, affine_failure hc hf nt, free hc, slh, cdh, grp⟩

/-- TBE-OP-6300. The non-Hausdorff projective realization. -/
public theorem op6300 : HomeomorphismProfile00001011101110101001000 := by
  have : Countable F := countable_field
  obtain ⟨c, r⟩ := rich_line F
  obtain ⟨t, h1, h2, _, two, tor, nc, _, cnt, slh, cdh, _, hc, he, hf, _, hb⟩ :=
    profiles false r (Line.two_on le_rfl) (fun _ ↦ fixed_line) Line.period
  exact ⟨B, t, two, tor, nc, h2, h1, cnt, projective_failure hc hf hb, kept he, slh, cdh⟩

/-- TBE-OP-6303. The Hausdorff projective realization. -/
public theorem op6303 : HomeomorphismProfile00001011101110101101000 := by
  have : Countable F := countable_field
  obtain ⟨c, r⟩ := rich_line F
  obtain ⟨t, h1, h2, con, two, tor, nc, nm, cnt, slh, cdh, _, hc, he, hf, _, hb⟩ :=
    profiles true r (Line.two_on le_rfl) (fun _ ↦ fixed_line) Line.period
  exact ⟨B, t, two, tor, nc, h2, con, nm, cnt, projective_failure hc hf hb, kept he, slh, cdh⟩

end TopologyByExample.OpenProblems.Resolved.Motion.Wide
