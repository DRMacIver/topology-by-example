/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofiniteTopology

/-!
# Closed sets prescribed as fibres of paths in the cofinite topology

Two endpoint fibres and a third closed set can be prescribed simultaneously,
even if finitely many values are forbidden. If the endpoints have the same
value, their two assigned sets together form a single fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.CofiniteCube

/-- Three disjoint closed sets of the interval, including one at each endpoint. -/
structure Test where
  /-- The initial fibre. -/
  left : Set I
  /-- The final fibre. -/
  right : Set I
  /-- An additional fibre away from the endpoints. -/
  middle : Set I
  /-- The initial fibre is closed. -/
  closedLeft : IsClosed left
  /-- The final fibre is closed. -/
  closedRight : IsClosed right
  /-- The additional fibre is closed. -/
  closedMiddle : IsClosed middle
  /-- The initial fibre contains zero. -/
  zero : 0 ∈ left
  /-- The final fibre contains one. -/
  one : 1 ∈ right
  /-- The endpoint fibres are disjoint. -/
  lr : Disjoint left right
  /-- The additional fibre misses the initial fibre. -/
  lm : Disjoint left middle
  /-- The additional fibre misses the final fibre. -/
  rm : Disjoint right middle

/-- A cofinite space with infinitely many disjoint copies of the unit interval. -/
abbrev Colour := _root_.CofiniteTopology (ℝ × Option I)

private theorem fresh {U : Set Colour} (hU : IsOpen U) {p q : Colour} (hp : p ∈ U) :
    ∃ e : Option I → Colour, Function.Injective e ∧
      ∀ t, e t ∈ U ∧ e t ≠ p ∧ e t ≠ q := by
  have hfin := _root_.CofiniteTopology.isOpen_iff.mp hU ⟨p, hp⟩
  let fst : Colour → ℝ := fun c ↦ (_root_.CofiniteTopology.of.symm c).1
  obtain ⟨r, hr⟩ := ((hfin.union ((finite_singleton q).insert p)).image fst).exists_notMem
  let e (t : Option I) : Colour := _root_.CofiniteTopology.of (r, t)
  refine ⟨e, fun _ _ h ↦ (Prod.mk.inj (_root_.CofiniteTopology.of.injective h)).2, fun t ↦ ?_⟩
  have he : e t ∉ Uᶜ ∪ {p, q} := fun h ↦ hr ⟨_, h, rfl⟩
  simpa [and_assoc, and_left_comm, and_comm] using he

/-- The three prescribed fibres can be realized in any open set containing the two
endpoint values. The remaining values avoid both endpoints. -/
theorem Test.realize (T : Test) {U : Set Colour} (hU : IsOpen U) {p q : Colour}
    (hp : p ∈ U) (hq : q ∈ U) :
    ∃ (f : I → Colour) (c : Colour), Continuous f ∧ (∀ t, f t ∈ U) ∧ c ≠ p ∧ c ≠ q ∧
      (∀ t ∈ T.left, f t = p) ∧ (∀ t ∈ T.right, f t = q) ∧
      (∀ t ∈ T.middle, f t = c) ∧
      (∀ t, t ∉ T.left → t ∉ T.right → f t ≠ p ∧ f t ≠ q) := by
  classical
  obtain ⟨e, hinj, he⟩ := fresh (q := q) hU hp
  let f (t : I) :=
    if t ∈ T.left then p else if t ∈ T.right then q else
      if t ∈ T.middle then e none else e (some t)
  have hl : ∀ t ∈ T.left, f t = p := fun t ht ↦ by simp [f, ht]
  have hr : ∀ t ∈ T.right, f t = q := fun t ht ↦ by
    simp [f, ht, disjoint_right.mp T.lr ht]
  have hm : ∀ t ∈ T.middle, f t = e none := fun t ht ↦ by
    simp [f, ht, disjoint_right.mp T.lm ht, disjoint_right.mp T.rm ht]
  refine ⟨f, e none, ?_, ?_, (he none).2.1, (he none).2.2, hl, hr, hm, ?_⟩
  · apply CofiniteTopology.continuous_of_isClosed_preimage_singleton
    intro z
    let S := {t | t ∉ T.left ∧ t ∉ T.right ∧ t ∉ T.middle ∧ e (some t) = z}
    have hS : S.Subsingleton := fun _ hx _ hy ↦
      Option.some.inj (hinj (hx.2.2.2.trans hy.2.2.2.symm))
    have hpre : f ⁻¹' {z} =
        (T.left ∩ Set.ofPred (fun _ ↦ p = z)) ∪ (T.right ∩ Set.ofPred (fun _ ↦ q = z)) ∪
        (T.middle ∩ Set.ofPred (fun _ ↦ e none = z)) ∪ S := by
      ext t
      by_cases h : t ∈ T.left
      · simp [S, hl t h, h, disjoint_left.mp T.lr h, disjoint_left.mp T.lm h]
      by_cases h' : t ∈ T.right
      · simp [S, hr t h', h, h', disjoint_left.mp T.rm h']
      by_cases h'' : t ∈ T.middle
      · simp [S, hm t h'', h, h', h'']
      simp [f, S, h, h', h'']
    rw [hpre]
    have hc (P : Prop) : IsClosed (Set.ofPred fun _ : I ↦ P) := by by_cases h : P <;> simp [h]
    exact (((T.closedLeft.inter (hc _)).union (T.closedRight.inter (hc _))).union
      (T.closedMiddle.inter (hc _))).union hS.isClosed
  · intro t
    unfold f
    split_ifs
    · exact hp
    · exact hq
    · exact (he none).1
    · exact (he (some t)).1
  · intro t ht ht'
    simp only [f, ite_eq_right ht, ite_eq_right ht']
    split
    · exact (he none).2
    · exact (he (some t)).2

end TopologyByExample.CofiniteCube
