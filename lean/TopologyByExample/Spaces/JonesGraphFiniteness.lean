/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphBands
public import TopologyByExample.Spaces.JonesGraphWindows

/-!
# Finiteness and separation of the constrained solutions

Two different solutions have disjoint sets of inputs. A compact
product of constraints yields finitely many solutions if all are
simple, and a common neighbourhood controls all their first inputs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Pattern

variable {G : Set Skew} {n : ℕ} (p : Pattern G n)

/-- Solutions of the horizontal equations in the specified closed intervals. -/
def solutions (k : Bands n) (d : Draft) : Set (Coords n) :=
  k.box ∩ {u | p.Solves d u}

variable {p} {d : Draft} {k : Bands n}

theorem compact_solutions : IsCompact (p.solutions k d) :=
  k.compact.inter_right (p.closed.preimage
    (show Continuous (fun u : Coords n ↦ (d, u)) from continuous_const.prodMk continuous_id))

theorem different_inputs {u v} (hu : u ∈ p.solutions k d) (hv : v ∈ p.solutions k d)
    {i j} (h : u i = v j) : u = v := by
  obtain rfl := Bands.same_edge hu.1 hv.1 h
  exact Solves.unique hu.2 hv.2 h

theorem miss_input {j : Edge n} {t : ℝ}
    (h : ∀ u ∈ p.solutions k d, u j ≠ t) :
    ∀ᶠ e in 𝓝 d, ∀ u ∈ p.solutions k e, u j ≠ t := by
  have hc : IsClosed {v : Coords n | v j = t} := isClosed_eq (continuous_apply _) continuous_const
  have ht := no_solves (p := p) (d := d) (k.compact.inter_right hc)
    (fun u hu hm ↦ h u ⟨hu.1, hm⟩ hu.2)
  exact ht.mono fun _ he u hu hv ↦ he u ⟨hu.1, hv⟩ hu.2

theorem finite_solutions (h : ∀ u ∈ p.solutions k d, p.Simple d (u 0)) :
    (p.solutions k d).Finite := by
  apply compact_solutions.finite
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun u hu ↦ ?_
  obtain ⟨O, ho, hx, ht⟩ := (h u hu).window
  refine ⟨(fun v ↦ v 0) ⁻¹' O, ho.preimage (continuous_apply _), ?_⟩
  refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hx, hu⟩)
  rintro v ⟨hv, hs⟩
  exact different_inputs hs hu (ht.self_of_nhds _ hv _ hx
    (Solves.root hs.2) (Solves.root hu.2))

theorem cover_near {O : Set ℝ} (ho : IsOpen O) (h : ∀ u ∈ p.solutions k d, u 0 ∈ O) :
    ∀ᶠ e in 𝓝 d, ∀ u ∈ p.solutions k e, u 0 ∈ O := by
  have hc : IsClosed ((fun u : Coords n ↦ u 0) ⁻¹' Oᶜ) :=
    ho.isClosed_compl.preimage (continuous_apply _)
  have ht := no_solves (p := p) (d := d) (k.compact.inter_right hc)
    (fun u hu hm ↦ hu.2 (h u ⟨hu.1, hm⟩))
  filter_upwards [ht] with e he u hu
  exact by_contra fun hn ↦ he u ⟨hu.1, hn⟩ hu.2

end Pattern

end TopologyByExample.JonesGraph
