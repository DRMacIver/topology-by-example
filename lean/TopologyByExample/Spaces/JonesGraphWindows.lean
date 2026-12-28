/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphContinuity
public import Mathlib.Topology.DiscreteSubset

/-!
# Isolation and compact control of simple cycles

Near a simple cycle the derivative difference is nowhere zero on
a whole interval of initial inputs. Rolle's theorem excludes two
solutions there, even for nearby drafts.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Pattern

variable {G : Set Skew} {n : ℕ} {p : Pattern G n} {d : Draft}

theorem no_solves {K : Set (Coords n)} (hk : IsCompact K)
    (ha : ∀ u ∈ K, ¬p.Solves d u) : ∀ᶠ e in 𝓝 d, ∀ u ∈ K, ¬p.Solves e u := by
  have hs : {d} ×ˢ K ⊆ {z : Draft × Coords n | p.Solves z.1 z.2}ᶜ := by
    intro z hz
    have he : z.1 = d := hz.1
    change ¬p.Solves z.1 z.2
    rw [he]
    exact ha z.2 hz.2
  obtain ⟨U, V, ho, -, hd, hv, h⟩ := generalized_tube_lemma isCompact_singleton hk
    p.closed.isOpen_compl hs
  filter_upwards [ho.mem_nhds (hd (mem_singleton d))] with e he u hu
  exact @h (e, u) ⟨he, hv hu⟩

/-- At most one initial root lies in this interval. -/
def UniqueOn (p : Pattern G n) (d : Draft) (O : Set ℝ) : Prop :=
  ∀ x ∈ O, ∀ y ∈ O, d.axis x = p.required d x → d.axis y = p.required d y → x = y

theorem uniqueOn_Ioo {a b : ℝ} (hs : ∀ x ∈ Ioo a b, p.Simple d x) :
    p.UniqueOn d (Ioo a b) := by
  have hn (x y : ℝ) (hx : x ∈ Ioo a b) (hy : y ∈ Ioo a b) (h : x < y)
      (ex : d.axis x = p.required d x) (ey : d.axis y = p.required d y) : False := by
    obtain ⟨t, ht, he⟩ := exists_hasDerivAt_eq_zero
      (f := fun t ↦ d.axis t - p.required d t)
      (f' := fun t ↦ d.axis.slope t - (p.required d).slope t)
      h (d.axis.continuous.sub (p.required d).continuous).continuousOn
      (by rw [ex, ey, sub_self, sub_self])
      (fun t _ ↦ (d.axis.hasDerivAt t).sub ((p.required d).hasDerivAt t))
    exact hs t ⟨hx.1.trans ht.1, ht.2.trans hy.2⟩ (sub_eq_zero.mp he)
  intro x hx y hy ex ey
  exact le_antisymm (le_of_not_gt fun h ↦ hn y x hy hx h ey ex)
    (le_of_not_gt fun h ↦ hn x y hx hy h ex ey)

theorem Simple.window {x : ℝ} (h : p.Simple d x) :
    ∃ O : Set ℝ, IsOpen O ∧ x ∈ O ∧ ∀ᶠ e in 𝓝 d, p.UniqueOn e O := by
  obtain ⟨U, hu, V, hv, hs⟩ := mem_nhds_prod_iff.mp (p.simple_open.mem_nhds (x := (d, x)) h)
  obtain ⟨a, b, hx, hb⟩ := mem_nhds_iff_exists_Ioo_subset.mp hv
  refine ⟨Ioo a b, isOpen_Ioo, hx, ?_⟩
  filter_upwards [hu] with e he
  exact uniqueOn_Ioo fun y hy ↦ @hs (e, y) ⟨he, hb hy⟩

end Pattern

end TopologyByExample.JonesGraph
