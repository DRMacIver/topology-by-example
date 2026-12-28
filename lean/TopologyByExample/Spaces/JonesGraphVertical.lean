/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphExits
public import TopologyByExample.Spaces.JonesGraphBarriers

/-!
# Closing the height equations of a relocated cycle

The affine transformation required on the first edge is independent
of that edge. Varying the vertical multiplier there suffices to
ensure that the two affine maps agree at some initial height.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

noncomputable section

open Draft (Frozen)

theorem Loop.required_replace {n : ℕ} {F : Type} [Arrows F] (c : Loop n F) {e : Edge n → F}
    (he : ∀ i, i ≠ 0 → c.edge i = e i) :
    (c.useEdges e).required = c.required := by
  have hw (i : Edge n) : (c.useEdges e).walk i = c.walk i := by
    induction i using Fin.induction with
    | zero => rfl
    | succ i ih =>
      rw [walk_succ, walk_succ, ih, he i.succ (Fin.succ_ne_zero _)]
      rfl
  have hb : (c.useEdges e).back = c.back := by rw [back, back, hw]; rfl
  rw [required, required, hb]
  rfl

namespace Pattern

variable {G : Set Skew} {n : ℕ} (p : Pattern G n)

/-- The height equations along chosen first coordinates. -/
def vertical (d : Draft) (z : Coords n) : Loop n Rise :=
  ⟨p.sign, fun i ↦ d.skew.over (p.arg z i), fun i ↦ (p.g i).val.over (z (prev n i))⟩

variable {p} {d : Draft} {z : Coords n}

theorem close_heights {P : Set ℝ} (hp : P.Finite) (hi : Injective (p.arg z))
    (hn : p.arg z 0 ∉ P) (hf : (p.horiz d).Fits z)
    {U : Set Draft} (hu : U ∈ 𝓝 d) :
    ∃ e ∈ U, Frozen P d e ∧ (p.horiz e).Fits z ∧ ∃ y, (p.vertical e z).Fits y := by
  let Q := P ∪ p.arg z '' {0}ᶜ
  have hq : Q.Finite := hp.union ((toFinite _).image _)
  have hc : p.arg z 0 ∉ Q := by
    rintro (h | ⟨i, hx, he⟩)
    · exact hn h
    exact hx (hi he)
  obtain ⟨b, hb, he⟩ := Pulse.away hq hc
  let V := (p.vertical d z).required
  obtain ⟨t, ⟨e, hU, ht⟩, hx⟩ :=
    avoid_value (Draft.multiplier hu b) (V.scale - (d.skew.over (p.arg z 0)).scale)
  have hz := ht.frozen (P := Q) (fun x h ↦ Pulse.zero (hb x h))
  refine ⟨e, hU, hz.mono subset_union_left, ?_, ?_⟩
  · intro i
    change e.axis (p.arg z i) = p.target z i
    rw [ht.axis, zero_mul, add_zero]
    exact hf i
  have hv : (p.vertical e z).required = V :=
    Loop.required_replace (p.vertical d z) (e := fun i ↦ e.skew.over (p.arg z i))
      fun i h ↦ (hz _ (Or.inr ⟨i, h, rfl⟩)).2
  have hd : ((p.vertical e z).edge 0).scale ≠ (p.vertical e z).required.scale := by
    intro hs
    change (e.skew.over (p.arg z 0)).scale = _ at hs
    rw [ht.scale, he.self_of_nhds, mul_one, hv] at hs
    exact hx (eq_sub_of_add_eq' hs)
  obtain ⟨x, ha⟩ := Rise.agree _ _ hd
  obtain ⟨y, hy, -⟩ := Loop.of_root (c := p.vertical e z) (t := x) ha
  exact ⟨y, hy⟩

end Pattern

end

end TopologyByExample.JonesGraph
