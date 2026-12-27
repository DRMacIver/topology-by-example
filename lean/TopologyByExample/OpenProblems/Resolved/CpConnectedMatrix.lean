/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpOmegaDual
import TopologyByExample.OpenProblems.Resolved.CpConnectedHull
import TopologyByExample.Theorems.CpInterpolation
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Topology.ContinuousMap.Algebra

/-!
# A connected space of rows of a matrix

Extend each row of an interval-valued matrix to the ultrafilters on its
column set, then restrict to the ultrafilters with a countable member.
Countable universality for rows makes this space of restrictions dense in
the cube. Moreover, it realizes every countable projection of the connected
space of restrictions of all continuous functions on the ultrafilter space.
Indeed, countably many such ultrafilters share one countable support.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology Filter

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.CpConnected

variable {T : Type}

/-- Rows extended to the countably supported ultrafilters on the set of columns. -/
@[expose] public def row (e : T → T → unitInterval) (x : T) (p : Q T) : unitInterval :=
  Ultrafilter.extend (e x) p.val

private def restrict (u : C(Ultrafilter T, ℝ)) (p : Q T) : unitInterval :=
  projIcc (0 : ℝ) 1 zero_le_one (u p.val)

private theorem restrict_mem (u : Ultrafilter T → unitInterval) (hu : Continuous u) :
    (fun p : Q T ↦ u p.val) ∈ range restrict := by
  refine ⟨⟨fun p ↦ (u p).val, continuous_subtypeVal.comp hu⟩, ?_⟩
  exact funext fun p ↦ projIcc_val zero_le_one (u p.val)

private theorem connected_restrictions : IsPreconnected (range (restrict (T := T))) := by
  let : PathConnectedSpace C(Ultrafilter T, ℝ) := IsTopologicalAddGroup.pathConnectedSpace
  apply isPreconnected_range
  exact continuous_pi fun p ↦ continuous_projIcc.comp (continuous_eval_const p.val)

private theorem finite_restriction (F : Finset (Q T)) (z : Q T → unitInterval) :
    ∃ u : C(Ultrafilter T, ℝ), ∀ p ∈ F, restrict u p = z p := by
  let i : Q T → Ultrafilter T := Subtype.val
  have hi : Function.Injective i := Subtype.val_injective
  let g := fun p ↦ (z p).val
  let : PathConnectedSpace ℝ := IsTopologicalAddGroup.pathConnectedSpace
  obtain ⟨u, hu⟩ := PointwiseFunctionSpace.exists_interpolant (F.finite_toSet.image i)
    (Function.extend i g (fun _ ↦ 0))
  refine ⟨u.toContinuousMap, fun p hp ↦ ?_⟩
  change projIcc (0 : ℝ) 1 zero_le_one (u.toFun (i p)) = _
  rw [hu _ (mem_image_of_mem i hp), hi.extend_apply]
  exact projIcc_val zero_le_one (z p)

private theorem agree (v : Ultrafilter T → unitInterval) (hv : Continuous v)
    (g : T → unitInterval) {p : Ultrafilter T} {S : Set T} (hs : S ∈ p)
    (h : ∀ t ∈ S, g t = v (pure t)) :
    Ultrafilter.extend g p = v p := by
  have he : Ultrafilter.extend (v ∘ pure) = v :=
    denseRange_pure.equalizer (continuous_ultrafilter_extend _) hv
      (ultrafilter_extend_extends _)
  have ht : Tendsto (v ∘ pure) (p : Filter T) (𝓝 (v p)) :=
    ultrafilter_extend_eq_iff.mp (congrFun he p)
  exact ultrafilter_extend_eq_iff.mpr (ht.congr' (eventually_of_mem hs fun t ht ↦ (h t ht).symm))

/-- A matrix realizing countable prescriptions on rows gives a preconnected
space of rows when tested at countably supported ultrafilters. -/
public theorem connected_rows (e : T → T → unitInterval)
    (hr : ∀ S : Set T, S.Countable → ∀ g : T → unitInterval, ∃ x : T, ∀ t ∈ S, e x t = g t) :
    PreconnectedSpace (range (row e)) := by
  have h : ∀ y ∈ range (restrict (T := T)), ∀ D : Set (Q T), D.Countable →
      ∃ a ∈ range (row e), ∀ p ∈ D, a p = y p := by
    rintro _ ⟨u, rfl⟩ D hD
    obtain ⟨S, hs, hp⟩ := common D hD
    let v (p : Ultrafilter T) := projIcc (0 : ℝ) 1 zero_le_one (u p)
    have hv : Continuous v := continuous_projIcc.comp u.continuous
    obtain ⟨x, hx⟩ := hr S hs (v ∘ pure)
    exact ⟨row e x, mem_range_self x, fun p hpd ↦ agree v hv _ (hp p hpd) hx⟩
  have hd : Dense (range (row e)) := by
    intro z
    refine mem_closure_iff.mpr fun U hu hz ↦ ?_
    obtain ⟨F, V, hv, hf⟩ := isOpen_pi_iff.mp hu z hz
    obtain ⟨u, hu'⟩ := finite_restriction F z
    obtain ⟨x, hx, he⟩ := h _ (mem_range_self u) _ F.countable_toSet
    exact ⟨x, hf fun p hp ↦ (he p hp).trans (hu' p hp) ▸ (hv p hp).2, hx⟩
  apply Subtype.preconnectedSpace
  refine hull hd ?_ connected_restrictions h
  rintro _ ⟨x, rfl⟩
  exact restrict_mem _ (continuous_ultrafilter_extend (e x))

end TopologyByExample.OpenProblems.Resolved.CpConnected
