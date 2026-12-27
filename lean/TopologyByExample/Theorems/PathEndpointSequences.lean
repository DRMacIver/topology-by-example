/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CommonLimitHomotopy
public import TopologyByExample.Theorems.TorontoHomotopyPaths
public import TopologyByExample.Theorems.ClosedInitialSegments
import Mathlib.Topology.Algebra.Order.Field

/-!
# Approaching a path endpoint through a nondense set

A path from one point to another yields a curve approaching either
endpoint while staying away from it. Unless the ambient space is
contractible, a sequence along this curve must miss a nonempty open set.
In particular, if all proper closed sets have closed initial segments,
the endpoint cannot be the largest point of the path image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Cardinal Filter Topology
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T1Space X] {x y : X}

namespace CommonLimit

/-- Approach a path endpoint through the rest of the image. -/
theorem curve_of_path (p : Path x y) (hne : x ≠ y) :
    ∃ g : C(ℝ, X), Tendsto g atTop (𝓝 x) ∧ ∀ t, g t ∈ range p ∧ g t ≠ x := by
  have hc := (isClosed_singleton (x := x)).preimage p.continuous
  obtain ⟨u, hu, hmax⟩ := hc.isCompact.exists_isGreatest ⟨0, p.source⟩
  let a := fun t : ℝ ↦ (u : ℝ) + (max 1 t)⁻¹
  have hpos (t : ℝ) : 0 < max 1 t := lt_of_lt_of_le zero_lt_one (le_max_left _ _)
  have ha : Continuous a :=
    continuous_const.add ((continuous_const.max continuous_id).inv₀ fun t ↦ (hpos t).ne')
  have ht : Tendsto a atTop (𝓝 (u : ℝ)) := by
    have hm : Tendsto (fun t : ℝ ↦ max 1 t) atTop atTop :=
      tendsto_atTop_mono (fun _ ↦ le_max_right _ _) tendsto_id
    simpa [a, Function.comp_def] using
      (tendsto_const_nhds (x := (u : ℝ))).add (tendsto_inv_atTop_zero.comp hm)
  refine ⟨⟨p.extend ∘ a, p.continuous_extend.comp ha⟩, ?_, fun t ↦ ?_⟩
  · have hx : p.extend u = x := (p.extend_extends' u).trans hu
    have h := (p.continuous_extend.tendsto u).comp ht
    rw [hx] at h
    exact h
  change p.extend (a t) ∈ range p ∧ p.extend (a t) ≠ x
  refine ⟨p.extend_range ▸ mem_range_self (a t), ?_⟩
  intro he
  rcases le_total 1 (a t) with h | h
  · exact hne (he.symm.trans (p.extend_of_one_le h))
  have hg : (u : ℝ) < a t := lt_add_of_pos_right _ (inv_pos.mpr (hpos t))
  have hi : a t ∈ I := ⟨u.property.1.trans hg.le, h⟩
  exact hg.not_ge (hmax (show (⟨a t, hi⟩ : I) ∈ p ⁻¹' {x} from
    (p.extend_apply hi).symm.trans he))

/-- In a noncontractible T₁ space, each endpoint of a path joining distinct
points is approached by a nondense sequence through the other path values. -/
theorem nondense_sequence_of_path (h : ¬ContractibleSpace X) (p : Path x y) (hne : x ≠ y) :
    ∃ u : ℕ → X, Tendsto u atTop (𝓝 x) ∧ (∀ n, u n ∈ range p ∧ u n ≠ x) ∧
      ¬Dense (range u) := by
  obtain ⟨g, hg, hs⟩ := curve_of_path p hne
  by_contra he
  apply h
  apply contractible (g := g)
  intro z
  rw [tendsto_nhds]
  intro U ho hz
  by_contra hu
  have hf : ∃ᶠ t in atTop, g t ∉ U := not_eventually.mp hu
  obtain ⟨t, ht, hm⟩ := exists_seq_forall_of_frequently hf
  apply he
  refine ⟨g ∘ t, hg.comp ht, fun n ↦ hs _, fun hd ↦ ?_⟩
  obtain ⟨_, ha, n, rfl⟩ := hd.inter_open_nonempty U ho ⟨z, hz⟩
  exact hm n ha

end CommonLimit

/-- In a noncontractible T₁ space with an injective rank and closed
initial segments in proper closed sets, any path from a point to another
point must pass through a point of strictly greater rank. -/
theorem HasClosedInitialSegments.higher_on_path {α : Type*} [LinearOrder α] {r : X → α}
    (hr : HasClosedInitialSegments r) (hi : Function.Injective r) (h : ¬ContractibleSpace X)
    (p : Path x y) (hne : x ≠ y) : ∃ t, r x < r (p t) := by
  obtain ⟨u, hu, hm, hd⟩ := CommonLimit.nondense_sequence_of_path h p hne
  have hc := hr _ isClosed_closure (mt dense_iff_closure_eq.mpr hd) (r x)
  by_contra! hn
  have ha : x ∈ closure (range u) ∩ r ⁻¹' Iio (r x) := by
    apply hc.mem_of_tendsto hu
    filter_upwards with n
    obtain ⟨⟨t, ht⟩, he⟩ := hm n
    exact ⟨subset_closure (mem_range_self _), lt_of_le_of_ne
      (show r (u n) ≤ r x by rw [← ht]; exact hn t) (hi.ne he)⟩
  exact lt_irrefl _ ha.2

/-- From any full subset of a path connected T₁ Toronto space that is
not contractible, every point is a limit of a nondense sequence of
other points of the subset. -/
theorem TorontoSpace.nondense_sequence_of_full [TorontoSpace X] [Infinite X]
    [PathConnectedSpace X] (h : ¬ContractibleSpace X) {S : Set X} (hs : #X ≤ #S) (x : X) :
    ∃ u : ℕ → X, Tendsto u atTop (𝓝 x) ∧ (∀ n, u n ∈ S ∧ u n ≠ x) ∧
      ¬Dense (range u) := by
  have hS : ¬S.Subsingleton := by
    intro h'
    exact (aleph0_le_mk X).not_gt ((hs.trans h'.cardinalMk_le_one).trans_lt one_lt_aleph0)
  obtain ⟨y, hy, hne⟩ : ∃ y ∈ S, y ≠ x := by
    by_contra! hn
    exact hS fun a ha b hb ↦ (hn a ha).trans (hn b hb).symm
  have hp := isPathConnected_of_card (X := X)
    (hs.trans (mk_le_mk_of_subset (subset_insert x S)))
  obtain ⟨p, hm⟩ := hp.joinedIn x (mem_insert _ _) y (mem_insert_of_mem _ hy)
  obtain ⟨u, hu, hv, hd⟩ := CommonLimit.nondense_sequence_of_path h p hne.symm
  refine ⟨u, hu, fun n ↦ ⟨?_, (hv n).2⟩, hd⟩
  obtain ⟨t, ht⟩ := (hv n).1
  exact (show u n ∈ insert x S by rw [← ht]; exact hm t).resolve_left (hv n).2

end TopologyByExample
