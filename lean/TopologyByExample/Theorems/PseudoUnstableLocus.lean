/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoAvoidance
public import TopologyByExample.Theorems.DendroidHulls
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The pseudo-unstable locus and subcontinua in its complement

For a compact metric space, pseudo-unstable points form a Gδ. After
deleting a pseudo-avoidable set from a continuum, every compact subset
of the remaining space still lies in a subcontinuum. In particular,
weak cut points and points of indecomposable continua are excluded.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Filter Topology

namespace TopologyByExample.UnstablePoint

/-- Pseudo-unstable points form a Gδ subset of a compact metric space. -/
theorem isGδ_pseudoAvoids (X : Type*) [MetricSpace X] [CompactSpace X] :
    IsGδ {x : X | PseudoAvoids {x}} := by
  let B (n : ℕ) := ball (ContinuousMap.id X) (1 / (n + 1 : ℝ))
  let U (n : ℕ) := {x : X | ∃ K ⊆ B n, IsCompact K ∧ IsConnected K ∧
    ContinuousMap.id X ∈ K ∧ ∃ f ∈ K, x ∉ range f}
  have ho (n : ℕ) : IsOpen (U n) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro x ⟨K, hb, hk, hc, he, f, hf, hx⟩
    filter_upwards [(isCompact_range f.continuous).isClosed.compl_mem_nhds hx]
      with y hy using ⟨K, hb, hk, hc, he, f, hf, hy⟩
  have hset : {x : X | PseudoAvoids {x}} = ⋂ n, U n := by
    ext x
    rw [mem_ofPred_eq, pseudoAvoids_iff_small isClosed_singleton (singleton_nonempty _),
      mem_iInter]
    constructor
    · intro h n
      obtain ⟨K, hb, hk, hc, he, f, hf, hm⟩ := h _ (Nat.one_div_pos_of_nat (n := n))
      exact ⟨K, hb, hk, hc, he, f, hf, fun hx ↦ hm hx rfl⟩
    · intro h ε hε
      obtain ⟨n, hn⟩ :=
        (tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds hε)).exists
      obtain ⟨K, hb, hk, hc, he, f, hf, hx⟩ := h n
      refine ⟨K, hb.trans (ball_subset_ball (le_of_lt hn)), hk, hc, he, f, hf, ?_⟩
      rintro _ hy (rfl : _ = x)
      exact hx hy
  rw [hset]
  exact IsGδ.iInter_of_isOpen ho

variable {X : Type*} [TopologicalSpace X] {S T : Set X}

/-- Every subset of a pseudo-avoidable set is pseudo-avoidable. -/
theorem PseudoAvoids.mono (h : PseudoAvoids S) (ht : T ⊆ S) : PseudoAvoids T := by
  obtain ⟨C, _, a, H, hk, hc, hn, hh, ha, he⟩ := h
  exact ⟨C, _, a, H, hk, hc, hn, hh, ha, fun b hb x hx ↦ he b hb x (ht hx)⟩

variable [CompactSpace X] [ConnectedSpace X]

/-- Every compact set in the complement of a pseudo-avoidable set lies
in a subcontinuum of that complement. -/
theorem PseudoAvoids.subcontinuum (h : PseudoAvoids S) (ht : IsCompact T) (hs : T ⊆ Sᶜ) :
    ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ T ⊆ K ∧ K ⊆ Sᶜ := by
  obtain ⟨C, _, a, H, _, _, _, hh, ha, he⟩ := h
  obtain ⟨b, hb⟩ := exists_ne a
  let A := (univ : Set X) ×ˢ {b}
  let D := A ∪ T ×ˢ (univ : Set C)
  have hA : IsConnected A := isConnected_univ.prod isConnected_singleton
  obtain ⟨p, hp⟩ := hA.nonempty
  have hd : IsConnected D := by
    refine ⟨⟨p, Or.inl hp⟩, isPreconnected_of_forall p ?_⟩
    rintro ⟨x, c⟩ (hx | hx)
    · exact ⟨A, subset_union_left, hp, hx, hA.isPreconnected⟩
    exact ⟨A ∪ {x} ×ˢ (univ : Set C),
      union_subset_union_right _ (Set.prod_mono (singleton_subset_iff.mpr hx.1) Subset.rfl),
      Or.inl hp, Or.inr ⟨rfl, mem_univ _⟩, hA.isPreconnected.union (x, b)
        ⟨mem_univ _, rfl⟩ ⟨rfl, mem_univ _⟩ (isPreconnected_singleton.prod isPreconnected_univ)⟩
  have hk : IsCompact D :=
    (isCompact_univ.prod isCompact_singleton).union (ht.prod isCompact_univ)
  refine ⟨H '' D, hk.image hh, hd.image _ hh.continuousOn, ?_, ?_⟩
  · exact fun x hx ↦ ⟨(x, a), Or.inr ⟨hx, mem_univ _⟩, ha x⟩
  rintro _ ⟨⟨x, c⟩, (hx | hx), rfl⟩
  · exact he c (fun hca ↦ hb ((show c = b from hx.2).symm.trans hca)) x
  by_cases hca : c = a
  · rw [hca, ha]
    exact hs hx.1
  exact he c hca x

/-- Removing a pseudo-avoidable set from a compact connected space
leaves a connected space. -/
theorem PseudoAvoids.connected_compl (h : PseudoAvoids S) : IsConnected Sᶜ := by
  obtain ⟨K, -, hc, -, hs⟩ := h.subcontinuum isCompact_empty (empty_subset _)
  refine ⟨hc.nonempty.mono hs, isPreconnected_of_forall_pair ?_⟩
  intro x hx y hy
  obtain ⟨L, -, hl, hp, hL⟩ := h.subcontinuum (isCompact_singleton (x := y) |>.insert x)
    (insert_subset hx (singleton_subset_iff.mpr hy))
  exact ⟨L, hL, hp (mem_insert _ _), hp (mem_insert_of_mem _ rfl), hl.isPreconnected⟩

variable [T2Space X] {a : X}

/-- A pseudo-unstable point has arbitrarily small open neighbourhoods
with connected complement. -/
theorem PseudoAvoids.connected_compl_basis (h : PseudoAvoids {a}) {U : Set X}
    (hu : IsOpen U) (ha : a ∈ U) : ∃ V ⊆ U, IsOpen V ∧ a ∈ V ∧ IsConnected Vᶜ := by
  obtain ⟨K, hk, hc, hsub, hs⟩ := h.subcontinuum hu.isClosed_compl.isCompact
    (compl_subset_compl.mpr (singleton_subset_iff.mpr ha))
  exact ⟨Kᶜ, compl_subset_comm.mp hsub, hk.isClosed.isOpen_compl,
    fun hx ↦ hs hx rfl, by rwa [compl_compl]⟩

/-- A pseudo-unstable point cannot be a weak cut point. In a dendroid
this says that it must be an endpoint. -/
theorem PseudoAvoids.isEnd {Y : Type} [TopologicalSpace Y] [CompactSpace Y]
    [ConnectedSpace Y] [T2Space Y] {p : Y} (h : PseudoAvoids {p}) : Dendroids.IsEnd p := by
  intro x y hp
  by_contra! hn
  obtain ⟨K, hk, hc, hs, hK⟩ := h.subcontinuum (isCompact_singleton (x := y) |>.insert x)
    (insert_subset hn.1.symm (singleton_subset_iff.mpr hn.2.symm))
  exact hK (hp K hk.isClosed hc.isPreconnected (hs (mem_insert _ _))
    (hs (mem_insert_of_mem _ rfl))) rfl

/-- No point of an indecomposable continuum is pseudo-unstable. -/
theorem not_pseudoAvoids_of_indecomposable [Nontrivial X]
    (hi : IndecomposableSpace X) (a : X) : ¬ PseudoAvoids {a} := by
  intro h
  obtain ⟨b, hb⟩ := exists_ne a
  obtain ⟨U, V, hu, hv, ha, hb', hd⟩ := t2_separation hb.symm
  obtain ⟨K, hk, hc, hs, hK⟩ := h.subcontinuum hu.isClosed_compl.isCompact
    (compl_subset_compl.mpr (singleton_subset_iff.mpr ha))
  have hn : K ≠ univ := fun he ↦ hK (he.symm ▸ mem_univ a) rfl
  have hbi : b ∈ interior K := mem_interior_iff_mem_nhds.mpr
    (mem_of_superset (hv.mem_nhds hb') fun _ hy ↦ hs (disjoint_left.mp hd.symm hy))
  rw [hi.interior_eq_empty hk hc.isPreconnected hn] at hbi
  exact hbi

end TopologyByExample.UnstablePoint
