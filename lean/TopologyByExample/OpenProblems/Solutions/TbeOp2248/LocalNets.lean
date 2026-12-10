/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Locally finite families in a metric space

Small-mesh locally finite refinements provide a sequence of closed discrete sets dense
in any given subset. Noncompact closed sets support infinite locally finite families of
nonempty open neighborhoods.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology TopologicalSpace Function Filter Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

/-- A locally finite union of closed discrete sets is closed and discrete. -/
theorem closed_discrete_union {X ι : Type*} [TopologicalSpace X] {D : ι → Set X}
    (h : LocallyFinite D) (hc : ∀ i, IsClosed (D i)) (hd : ∀ i, IsDiscrete (D i)) :
    IsClosed (⋃ i, D i) ∧ IsDiscrete (⋃ i, D i) := by
  refine ⟨h.isClosed_iUnion hc, isDiscrete_iff_forall_mem_exists_isClosed.2 ?_⟩
  intro S hS
  refine ⟨S, ?_, inter_eq_left.2 hS⟩
  have he : S = ⋃ i, S ∩ D i := by rw [← inter_iUnion, inter_eq_left.2 hS]
  rw [he]
  exact (h.subset fun _ => inter_subset_right).isClosed_iUnion fun i =>
    isClosed_of_subset_discrete_closed inter_subset_right (hd i) (hc i)

private theorem exists_net {X : Type*} [MetricSpace X] (s : Set X) {ε : ℝ} (hε : 0 < ε) :
    ∃ d : Set X, d ⊆ s ∧ IsClosed d ∧ IsDiscrete d ∧ ∀ x ∈ s, ∃ y ∈ d, dist x y < ε := by
  classical
  obtain ⟨V, _, hcov, hf, hsub⟩ := precise_refinement (fun x : X => ball x (ε / 2))
    (fun _ => isOpen_ball) (iUnion_eq_univ_iff.2 fun x => ⟨x, mem_ball_self (by positivity)⟩)
  let I := {x : X // (V x ∩ s).Nonempty}
  let f (i : I) := i.property.choose
  have hmem (i : I) : f i ∈ V i.val ∩ s := i.property.choose_spec
  have hlf : LocallyFinite (fun i : I => ({f i} : Set X)) :=
    (hf.comp_injective (g := ((↑) : I → X)) Subtype.val_injective).subset
      fun i => singleton_subset_iff.2 (hmem i).1
  have hcd := closed_discrete_union hlf (fun _ => isClosed_singleton)
    (fun _ => subsingleton_singleton.isDiscrete)
  rw [iUnion_singleton_eq_range] at hcd
  refine ⟨range f, range_subset_iff.2 fun i => (hmem i).2, hcd.1, hcd.2, ?_⟩
  intro x hx
  obtain ⟨a, ha⟩ := iUnion_eq_univ_iff.1 hcov x
  let i : I := ⟨a, x, ha, hx⟩
  refine ⟨f i, mem_range_self _, ?_⟩
  have h1 := mem_ball.1 (hsub a ha)
  have h2 := mem_ball.1 (hsub a (hmem i).1)
  linarith [dist_triangle_right x (f i) a]

/-- A countable union of closed discrete subsets of any set is dense in it. The sets are
closed and discrete in the ambient metric space. -/
theorem exists_dense_nets {X : Type*} [MetricSpace X] (s : Set X) :
    ∃ D : ℕ → Set X, (∀ n, D n ⊆ s ∧ IsClosed (D n) ∧ IsDiscrete (D n)) ∧
      s ⊆ closure (⋃ n, D n) := by
  choose D hD hc hd hnet using fun n : ℕ =>
    exists_net s (show 0 < 1 / (n + 1 : ℝ) by positivity)
  refine ⟨D, fun n => ⟨hD n, hc n, hd n⟩, fun x hx => Metric.mem_closure_iff.2 ?_⟩
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  obtain ⟨z, hz, hz'⟩ := hnet n x hx
  exact ⟨z, mem_iUnion.2 ⟨n, hz⟩, hz'.trans hn⟩

/-- Inside an open neighborhood of a closed noncompact subset of a metric space there
are countably infinitely many locally finite, nonempty open sets. -/
theorem exists_probe_regions {X : Type*} [MetricSpace X] {F W : Set X} (hF : IsClosed F)
    (hn : ¬ IsCompact F) (hW : IsOpen W) (hFW : F ⊆ W) :
    ∃ V : ℕ → Set X, LocallyFinite V ∧ ∀ n, IsOpen (V n) ∧ (V n).Nonempty ∧ V n ⊆ W := by
  classical
  rw [isCompact_iff_finite_subcover] at hn
  push Not at hn
  obtain ⟨ι, U, hU, hcov, hno⟩ := hn
  obtain ⟨V, hV, hVc, hVf, hVU⟩ := precise_refinement_set hF (fun i => U i ∩ W)
    (fun i => (hU i).inter hW) (by simpa [← iUnion_inter] using subset_inter hcov hFW)
  let I := {i : ι // (V i).Nonempty}
  have hI : Infinite I := by
    by_contra! hn
    have := Fintype.ofFinite I
    obtain ⟨x, hx, hx'⟩ := not_subset.1 (hno (Finset.univ.image ((↑) : I → ι)))
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hVc hx)
    let j : I := ⟨i, x, hi⟩
    exact hx' (mem_iUnion₂.2 ⟨i, Finset.mem_image.2 ⟨j, Finset.mem_univ _, rfl⟩, (hVU i hi).1⟩)
  let e : ℕ ↪ I := Infinite.natEmbedding I
  exact ⟨fun n => V (e n).val,
    hVf.comp_injective (Subtype.val_injective.comp e.injective),
    fun n => ⟨hV _, (e n).property, (hVU _).trans inter_subset_right⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2248
