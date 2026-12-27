/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinOrbits

/-!
# Partial invariant colourings

Order pairs of disjoint invariant sets by extension, retaining the old subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open Cardinal

/-- A stage of the construction. -/
structure Position where
  /-- Accepted points. -/
  P : Set V
  /-- Forbidden points. -/
  Q : Set V
  /-- The motions admitted so far. -/
  G : Subgroup Motion
  good : Admissible G
  pos : Stable G P
  neg : Stable G Q
  disjoint : Disjoint P Q

namespace Position

instance : Preorder Position where
  le p q := p.P ⊆ q.P ∧ p.Q ⊆ q.Q ∧ p.G ≤ q.G
  le_refl _ := ⟨subset_rfl, subset_rfl, le_rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, h.2.1.trans k.2.1, h.2.2.trans k.2.2⟩

/-- The relevant bound on the size of a partial colouring. -/
noncomputable def size (p : Position) := max #p.P (max #p.Q #p.G)

/-- The bound in use before the final union under the continuum hypothesis. -/
def Small (p : Position) : Prop := p.P.Countable ∧ p.Q.Countable ∧ Countable p.G

theorem size_le {p : Position} {κ : Cardinal.{0}} :
    p.size ≤ κ ↔ #p.P ≤ κ ∧ #p.Q ≤ κ ∧ #p.G ≤ κ := by simp [size]

theorem small_iff {p : Position} : Small p ↔ size p ≤ ℵ₀ := by
  rw [size_le, le_aleph0_iff_set_countable, le_aleph0_iff_set_countable, mk_le_aleph0_iff]
  rfl

/-- The position after saturating enlarged sets. -/
def expand {P Q : Set V} {G : Subgroup Motion} (h : Safe G P Q) : Position :=
  ⟨saturate G P, saturate G Q, G, h.1, saturate_stable _ _, saturate_stable _ _,
    h.2.disjoint⟩

theorem expand_small {P Q : Set V} {G : Subgroup Motion} (h : Safe G P Q)
    (hp : P.Countable) (hq : Q.Countable) (hc : Countable G) : Small (expand h) :=
  ⟨countable_saturate G hp, countable_saturate G hq, hc⟩

theorem le_expand {P Q : Set V} {G : Subgroup Motion} (h : Safe G P Q)
    {p : Position} (hp : p.P ⊆ P) (hq : p.Q ⊆ Q) (hg : p.G ≤ G) : p ≤ expand h :=
  ⟨hp.trans (subset_saturate _ _), hq.trans (subset_saturate _ _), hg⟩

end Position

end TopologyByExample.VerticalBernstein
