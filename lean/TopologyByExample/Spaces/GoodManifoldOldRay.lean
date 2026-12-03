/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldCarrier

/-!
# The central ray in an old stage

Before the new fibre is inserted, its longitude contains only original strip
points. The central ray above any fixed height is therefore a closed set
whenever the old-stage blowdown is continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.GoodManifold

/-- The original central vertical in the old stage at a positive index. -/
def centralVertical (a : PositiveIndex) (r : Ioo (0 : ℝ) 1) : old a.val :=
  ⟨stripPoint (positiveCut a, r), strictMono_cut (lt_next a.val)⟩

/-- There are no old attached fibres on the new central longitude. -/
theorem centralVertical_image (a : PositiveIndex) (r₀ : ℝ) :
    centralVertical a '' {r : Ioo (0 : ℝ) 1 | r₀ ≤ r.val} =
      {p : old a.val | longitude p.val = cut a.val ∧ r₀ ≤ height p.val} := by
  ext p
  constructor
  · rintro ⟨r, hr, rfl⟩
    exact ⟨rfl, hr⟩
  · rintro ⟨hl, hr⟩
    obtain ⟨p, hp⟩ := p
    cases p with
    | inl p =>
      have hfst : p.1 = positiveCut a := Subtype.ext hl
      exact ⟨p.2, hr, Subtype.ext (congrArg stripPoint (Prod.ext hfst.symm rfl))⟩
    | inr p =>
      have he : p.1.val = a.val := strictMono_cut.injective hl
      exact ((ne_of_lt hp) he).elim

/-- Continuous blowdown makes the central ray closed in the old surface. -/
theorem isClosed_centralVertical_image (a : PositiveIndex) [TopologicalSpace (old a.val)]
    (h : Continuous (fun p : old a.val ↦ blowdown p.val)) (r₀ : ℝ) :
    IsClosed (centralVertical a '' {r : Ioo (0 : ℝ) 1 | r₀ ≤ r.val}) := by
  rw [centralVertical_image]
  exact (isClosed_eq h.fst continuous_const).inter
    (isClosed_le continuous_const (continuous_subtypeVal.comp h.snd))

end TopologyByExample.GoodManifold
