/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinRectangles

/-!
# Closedness of the exceptional rectangles

The same endpoint conditions control every union formed by choosing
one tail length at each code, even when these lengths are unbounded.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Filter Topology TwinPatches Space

variable (G : Graph) (n : G.base.extra → ℕ)

theorem old_diagonal (x : G.base.Space) :
    (G.rectangles n)ᶜ ∈ 𝓝 (old x, old x) := by
  obtain ⟨W, hw, h⟩ := G.label_nhds x
  refine mem_of_superset (prod_mem_nhds hw hw) ?_
  rintro ⟨u, v⟩ ⟨hu, hv⟩ ⟨a, i, j, hn, hi, hj⟩
  exact hn (G.unique_label (h u hu a i _ hi) (h v hv a j _ hj))

theorem old_different {x y : G.base.Space} (h : G.base.code x ≠ G.base.code y) :
    (G.rectangles n)ᶜ ∈ 𝓝 (old x, old y) := by
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation h
  refine mem_of_superset (prod_mem_nhds (G.endpoint_nhds hu hx) (G.endpoint_nhds hv hy)) ?_
  rintro ⟨_, _⟩ ⟨a, b⟩ ⟨c, i, j, _, hc, hc'⟩
  exact disjoint_left.mp hd (a c i _ hc) (b c j _ hc')

theorem node_left {e : G.Edge} {i : Bool} {x : G.Space}
    (h : (node e i, x) ∉ G.rectangles n) : (G.rectangles n)ᶜ ∈ 𝓝 (node e i, x) := by
  apply mem_of_superset
    (prod_mem_nhds ((G.node_open e i).mem_nhds (mem_singleton _))
      ((G.node_section n e i).isOpen_compl.mem_nhds h))
  rintro ⟨_, _⟩ ⟨rfl, h⟩
  exact h

theorem rectangle_closed : IsClosed (G.rectangles n) := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)
  rintro ⟨x, y⟩ h
  cases x with
  | node e i => exact G.node_left n h
  | old x =>
    cases y with
    | node e i =>
      have hn := G.node_left n (e := e) (i := i) (x := old x)
        (fun h' ↦ h ((G.rectangle_swap n).mpr h'))
      exact mem_of_superset (continuous_swap.continuousAt.preimage_mem_nhds hn)
        fun _ h' e ↦ h' ((G.rectangle_swap n).mp e)
    | old y =>
      by_cases hs : x = y
      · subst y
        exact G.old_diagonal n x
      apply G.old_different
      intro he
      have hk : G.key (old x) = G.key (old y) := by simp [key, he]
      exact h (G.rectangles_of_eq n hk (fun e ↦ hs (old.inj e)))

theorem rectangles_clopen : IsClopen (G.rectangles n) :=
  ⟨G.rectangle_closed n, G.rectangle_open n⟩

end TopologyByExample.IncidentTwins.Graph
