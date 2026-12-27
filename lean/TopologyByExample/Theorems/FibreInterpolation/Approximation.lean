/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Coincidence
public import TopologyByExample.Theorems.FibreInterpolation.Lift
public import TopologyByExample.Theorems.FibreInterpolation.Stability
public import Mathlib.Topology.MetricSpace.Thickening

/-!
# Approximating fibre homeomorphisms by chains

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace
open PolishSpaces PseudoArcChains OpenProblems.Solutions.PseudoArcExtension

variable {X : Type*} [MetricSpace X] {A : Set X} {F : NonemptyCompacts X}
  {R S : Set (X × X)}

/-- The graph in the ambient square. -/
def traceGraph (u : A ≃ₜ A) : Set (X × X) := range fun x : A ↦ (x.val, (u x).val)

theorem compact_graph (hc : IsCompact A) (u : A ≃ₜ A) : IsCompact (traceGraph u) := by
  let := isCompact_iff_compactSpace.mp hc
  exact isCompact_range (continuous_subtypeVal.prodMk
    (continuous_subtypeVal.comp u.continuous))

theorem graph_radius (hc : IsCompact A) (ho : IsOpen R) (u : A ≃ₜ A)
    (hu : ∀ x : A, (x.val, (u x).val) ∈ R) :
    ∃ δ > 0, ∀ x y : A, dist (u x) y < δ → (x.val, y.val) ∈ R := by
  obtain ⟨δ, hδ, hs⟩ := (compact_graph hc u).exists_thickening_subset_open ho
    (range_subset_iff.mpr hu)
  refine ⟨δ, hδ, fun x y hy ↦ hs (Metric.mem_thickening_iff.mpr ⟨_, mem_range_self x, ?_⟩)⟩
  rw [Prod.dist_eq]
  exact max_lt (by simpa) (dist_comm (u x) y ▸ hy)

/-- Two maps can use one target chain, with the transition marked in both sources. -/
theorem common_chains (hf : Fibre A) (ho : IsOpen R) (hs : IsOpen S)
    (hr : Admits A R) (ht : Admits A S) :
    ∃ (n : ℕ) (C E D : Fin n → Set X), 2 ≤ n ∧ Links A C ∧ Links A E ∧ Links A D ∧
      Fits A C D R ∧ Fits A E D S ∧ ∃ a ∈ A, (∃ j, a ∈ C j ∧ a ∈ E j) ∧
        ∀ i j, a ∈ closure (C i ∪ E i) → a ∈ closure (C j ∪ E j) →
          i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1 := by
  obtain ⟨u, hu⟩ := hr
  obtain ⟨v, hv⟩ := ht
  obtain ⟨a, ha⟩ := hf.coincidence u v
  obtain ⟨δ, hδ, hr⟩ := graph_radius hf.compact ho u hu
  obtain ⟨ε, hε, hs⟩ := graph_radius hf.compact hs v hv
  obtain ⟨B, hn, hm, hb⟩ := hf.marked (lt_min hδ hε)
  obtain ⟨j, hj⟩ := B.exists_mem (u a)
  obtain ⟨C, hc, hcj, hcu⟩ := lift_pullback hf.compact B hb u a j hj
  obtain ⟨E, he, hej, hev⟩ := lift_pullback hf.compact B hb v a j (ha ▸ hj)
  obtain ⟨D, hd, -, hd'⟩ :=
    lift_pullback hf.compact B hb (Homeomorph.refl _) (u a) j hj
  refine ⟨B.length, C, E, D, hn, hc, he, hd, ?_, ?_, a, a.property, ⟨j, hcj, hej⟩, ?_⟩
  · intro i x hx y hy hxi hyi
    exact hr ⟨x, hx⟩ ⟨y, hy⟩ (lt_of_lt_of_le
      (hm i _ (hcu i ⟨x, hx⟩ hxi) _ (hd' i ⟨y, hy⟩ hyi)) (min_le_left _ _))
  · intro i x hx y hy hxi hyi
    exact hs ⟨x, hx⟩ ⟨y, hy⟩ (lt_of_lt_of_le
      (hm i _ (hev i ⟨x, hx⟩ hxi) _ (hd' i ⟨y, hy⟩ hyi)) (min_le_right _ _))
  · have hcommon (i) (hi : a.val ∈ closure (C i ∪ E i)) : u a ∈ B.link i := by
      rw [closure_union] at hi
      rcases hi with hi | hi
      · exact hcu i a hi
      · rw [ha]
        exact hev i a hi
    exact fun i k hi hk ↦ (B.inter_nonempty i k).mp ⟨u a, hcommon i hi, hcommon k hk⟩

/-- Admissibility of an open relation persists on nearby nondegenerate fibres. -/
theorem Admits.near (h : Admits F R) (hf : Fibre (F : Set X)) (ho : IsOpen R) :
    ∀ᶠ G : NonemptyCompacts X in 𝓝 F, Fibre (G : Set X) → Admits G R := by
  obtain ⟨n, C, E, D, hn, hc, -, hd, hcd, -⟩ := common_chains hf ho ho h h
  filter_upwards [hc.near, hd.near, hcd.near ho] with G hc' hd' hcd' hg
  exact hcd'.admits hg hn hc' hd'

end TopologyByExample.FibreInterpolation
