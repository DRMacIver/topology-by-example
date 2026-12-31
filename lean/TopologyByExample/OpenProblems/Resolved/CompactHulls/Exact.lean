/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactHulls.Hull
public import TopologyByExample.OpenProblems.Resolved.CompactHulls.Separable
import TopologyByExample.OpenProblems.Resolved.CompactHulls.Steinhaus
import TopologyByExample.OpenProblems.Resolved.AvoidLimits.Solution
import Mathlib.Tactic

/-!
# Exactness of the Bohr embedding under the continuum hypothesis

Every iterated ultrafilter limit is a homomorphism depending on countably
many coordinates. In the intersection over all ultrafilters its restriction
to each separable closed subgroup must be measurable, hence continuous.
This gives continuity everywhere, so the point is an evaluation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.CompactHulls

variable {G : Type} [CommGroup G] {p : Free} {y : Cube G}

private theorem mul_hull (h : Hull p (range (ev G)) y) (a b : ↥(dual G)) :
    y (a * b) = y a * y b := by
  induction h with
  | base h =>
    obtain ⟨x, rfl⟩ := h
    rfl
  | step u _ h ih =>
    have ht := tendsto_pi_nhds.mp h
    exact tendsto_nhds_unique (ht (a * b)) (((ht a).mul (ht b)).congr'
      (Eventually.of_forall fun n ↦ (ih n).symm))

private theorem depends (h : Hull p (range (ev G)) y) :
    ∃ s : Set G, s.Countable ∧
      ∀ a b : ↥(dual G), (∀ x ∈ s, a.val x = b.val x) → y a = y b := by
  induction h with
  | base h =>
    obtain ⟨x, rfl⟩ := h
    exact ⟨{x}, countable_singleton x, fun _ _ e ↦ e x rfl⟩
  | step u _ h ih =>
    choose s hc he using ih
    refine ⟨⋃ n, s n, countable_iUnion hc, fun a b e ↦ ?_⟩
    have ht := tendsto_pi_nhds.mp h
    exact tendsto_nhds_unique (ht a) ((ht b).congr' (Eventually.of_forall
      fun n ↦ (he n a b (fun x hx ↦ e x (mem_iUnion.mpr ⟨n, hx⟩))).symm))

private theorem on_subgroup (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (h : ∀ p, Hull p (range (ev G)) y)
    (L : Subgroup ↥(dual G)) [CompactSpace L] [SeparableSpace L] :
    Continuous (fun a : L ↦ y a.val) := by
  let _ : MeasurableSpace L := borel L
  have _ : BorelSpace L := ⟨rfl⟩
  let f := MonoidHom.mk' y (mul_hull (h regularChoice))
  refine continuous_measurable_character (f.comp L.subtype) ?_
  by_contra hn
  obtain ⟨p, hp, S, hs, hc, hl⟩ := AvoidLimits.avoid hCH _ hn
  apply hs
  suffices hr : ∀ z, Hull ⟨p, hp⟩ (range (ev G)) z → (fun a : L ↦ z a.val) ∈ S from
    hr y (h ⟨p, hp⟩)
  intro z hz
  induction hz with
  | base hz =>
    obtain ⟨x, rfl⟩ := hz
    exact hc _ ((ev_continuous G x).comp continuous_subtypeVal)
  | @step u z _ ht ih =>
    have he : (fun a : L ↦ limUnder (p : Filter ℕ) (fun n ↦ u n a.val)) =
        fun a : L ↦ z a.val := funext fun a ↦ (tendsto_pi_nhds.mp ht a.val).limUnder_eq
    rw [← he]
    exact hl (fun n a ↦ u n a.val) ih

/-- The Bohr embedding has no extra points common to all the hulls. -/
theorem bohr_exact (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (G : Type)
    [CommGroup G] : Exact (range (ev G)) := by
  intro y h
  refine represented G (MonoidHom.mk' y (mul_hull (h regularChoice))) ?_
  obtain ⟨s, hs, he⟩ := depends (h regularChoice)
  have := hs.to_subtype
  let q (a : ↥(dual G)) (x : s) := a.val x
  have hq : Continuous q :=
    continuous_pi fun x ↦ (continuous_apply x.val).comp continuous_subtypeVal
  obtain ⟨L, hc, hd, hl⟩ := matching_projection q hq
  exact descend hq hc hl (fun a b e ↦ he a b fun x hx ↦ congrFun e ⟨x, hx⟩)
    (on_subgroup hCH h L)

end TopologyByExample.OpenProblems.Resolved.CompactHulls
