/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinRigidity
public import TopologyByExample.Spaces.VerticalBernsteinFibres

/-!
# First-coordinate rigidity

A motion preserving both colours and the punctured part must preserve
the distinguished hyperplane.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

variable {p : Position} {g : Motion} {h : off p.P ≃ₜ off p.P}

theorem preserves_fibre (hp : Complete p) (hg : g ∈ p.G)
    (hh : ∀ x : off p.P, g x.val = (h x).val) : MapsTo g B B := by
  let A := {v : Tail | (g (0, v)).1 = 0}
  have hc : IsClosed A := isClosed_eq
    (g.continuous.comp (continuous_const.prodMk continuous_id)).fst continuous_const
  have hm : fibre p.P 0 ⊆ A := by
    intro v hv
    change (g (0, v)).1 = 0
    by_contra hn
    let y : off p.P := ⟨g (0, v), p.pos _ hg hv, hn⟩
    obtain ⟨x, hx⟩ := h.surjective y
    have he : x.val = (0, v) :=
      g.injective ((hh x).trans (congrArg Subtype.val hx))
    exact x.property.2 (congrArg Prod.fst he)
  rintro ⟨z, v⟩ hz
  have he : z = 0 := hz
  rw [he]
  exact closure_minimal hm hc (fibre_dense hp.bernstein 0 v)

theorem Complete.vertical_motion (hp : Complete p) (h : off p.P ≃ₜ off p.P) :
    ∃ g ∈ p.G, Vertical g ∧ ∀ x : off p.P, g x.val = (h x).val := by
  obtain ⟨g, hg, hh⟩ := hp.restricted h
  refine ⟨g, hg, (p.good g hg).resolve_right ?_, hh⟩
  intro hv
  obtain ⟨_, ⟨x, hx, rfl⟩, _, ⟨y, hy, rfl⟩, he⟩ := hv
  have hm := preserves_fibre hp hg hh
  exact he ((show (g x).1 = 0 from hm hx).trans (show (g y).1 = 0 from hm hy).symm)

theorem Complete.scaled (hp : Complete p) (h : off p.P ≃ₜ off p.P) :
    ∃ c : ℂˣ, ∀ x : off p.P, (h x).val.1 = c.val * x.val.1 := by
  obtain ⟨g, _, ⟨c, hc⟩, he⟩ := hp.vertical_motion h
  exact ⟨c, fun x ↦ (congrArg Prod.fst (he x)).symm.trans (hc _)⟩

end TopologyByExample.VerticalBernstein
