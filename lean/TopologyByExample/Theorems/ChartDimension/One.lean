/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDimension.Saturation
public import TopologyByExample.Theorems.ChartDimension.Clopen
import Mathlib.Tactic.FinCases

/-!
# The sharper bound when every point meets countably many fibres locally

The trace intersection for the second pair singles out the
neighbourhood on which the first partition must have sparse vertical
slices. Elsewhere the countable horizontal projection alone suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDimension

variable {X J : Type*} [TopologicalSpace X] [T1Space X] [NormalSpace X] [TopologicalSpace J]
    {p : X → J} {q : X → ℝ} {i : J → ℝ}

private theorem last_partition (hi : IsEmbedding i) (hp : Continuous p) (hq : Coordinate p q)
    {P V A B : Set X} (hP : IsClosed P) (hc : (p '' P).Countable)
    (hv : IsOpen V) (hd : Dense (q '' (P ∩ V))ᶜ)
    (ha : IsClosed A) (hb : IsClosed B) (hab : Disjoint A B)
    (ht : p ⁻¹' (closure (p '' A) ∩ closure (p '' B)) ⊆ V) :
    ∃ Q, IsPartitionBetween Q A B ∧ Disjoint Q P := by
  let r := p ∘ (Subtype.val : P → X)
  have hr : (range r).Countable := hc.mono (by
    rintro _ ⟨x, rfl⟩
    exact mem_image_of_mem p x.property)
  have hm (S : Set X) : closure (r '' (Subtype.val ⁻¹' S)) ⊆ closure (p '' S) :=
    closure_mono (by rintro _ ⟨x, hx, rfl⟩; exact ⟨x.val, hx, rfl⟩)
  have he : Dense (((q ∘ (Subtype.val : P → X)) '' (Subtype.val ⁻¹' V))ᶜ) := by
    refine hd.mono (compl_subset_compl.mpr ?_)
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨x.val, ⟨x.property, hx⟩, rfl⟩
  obtain ⟨W, hw, hs, hs'⟩ := clopen_of_slices hi (hp.comp continuous_subtypeVal) hr
    (hq.restrict P) (hv.preimage continuous_subtypeVal) he
    (ha.preimage continuous_subtypeVal) (hb.preimage continuous_subtypeVal)
    (hab.preimage Subtype.val) (fun _ hx ↦ ht ⟨hm _ hx.1, hm _ hx.2⟩)
  exact avoid_clopen ha hb hab hP hw (fun _ hx ↦ hs hx) (fun _ hx ↦ hs' hx)

/-- Two closed pairs admit disjoint partitions if the projection with
countable trace intersections also has locally countable range. -/
theorem CountableTraces.two_pairs (h : CountableTraces p)
    (hp : Continuous p) (hs : Surjective p) (hi : IsEmbedding i)
    (hq : Coordinate p q) (hl : LocallyCountable p) : Partitions X 1 := by
  intro A B hc
  obtain ⟨ha, hb, hd⟩ := hc 1
  obtain ⟨V, hv, ht, hv'⟩ := h.neighbourhood hp hs hl hq
    (isClosed_closure.inter isClosed_closure) (h ha hb hd)
  obtain ⟨P, hP, h₁, h₂⟩ := h.sparse hp hi hq hv hv' (hc 0).1 (hc 0).2.1 (hc 0).2.2
  obtain ⟨Q, hQ, he⟩ := last_partition hi hp hq hP.1 h₁ hv h₂ ha hb hd ht
  refine ⟨![P, Q], fun j ↦ ?_, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  · fin_cases j
    exacts [hP, hQ]
  exact disjoint_left.mp he (mem_iInter.mp hx 1) (mem_iInter.mp hx 0)

/-- A normal T₁ space projecting onto a subspace of the line has
covering dimension at most one if every fibre embeds in the line,
disjoint closed sets have countably intersecting traces, and every
point has a neighbourhood meeting only countably many fibres. -/
theorem CountableTraces.one (h : CountableTraces p)
    (hp : Continuous p) (hs : Surjective p) (hi : IsEmbedding i)
    (hq : Coordinate p q) (hl : LocallyCountable p) : CoveringDimLe X 1 :=
  (h.two_pairs hp hs hi hq hl).coveringDimLe

end TopologyByExample.ChartDimension
