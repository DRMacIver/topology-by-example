/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionQuillenFaces

/-!
# Barycentric parametrizations of joins in order complexes

When two disjoint sets of vertices are comparable across the two sides,
the subcomplex on their union is parametrized by convex combinations
of points supported on the respective sides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval BigOperators

namespace TopologyByExample.McCord.Realization

variable {α : Type*} [PartialOrder α] [Fintype α]

/-- The total barycentric mass on a set of vertices. -/
def vertexMass (s : Set α) (w : Realization α) : ℝ := by
  classical
  exact ∑ a, if a ∈ s then w.weight a else 0

theorem vertexMass_nonneg (s : Set α) (w : Realization α) : 0 ≤ vertexMass s w := by
  classical
  exact Finset.sum_nonneg fun a _ ↦ by simp [apply_ite, w.weight_nonneg]

theorem vertexMass_le_one (s : Set α) (w : Realization α) : vertexMass s w ≤ 1 := by
  classical
  rw [← w.sum_weight]
  refine Finset.sum_le_sum fun a _ ↦ ?_
  split_ifs
  · rfl
  · exact w.weight_nonneg a

/-- A positive weight on the chosen subset is bounded by its total mass. -/
theorem weight_le_vertexMass {s : Set α} (w : Realization α) {a : α} (ha : a ∈ s) :
    w.weight a ≤ vertexMass s w := by
  classical
  simpa only [vertexMass, ite_eq_left ha] using
    (Finset.single_le_sum (f := fun b ↦ if b ∈ s then w.weight b else 0)
      (fun b _ ↦ by simp [apply_ite, w.weight_nonneg]) (Finset.mem_univ a))

/-- A set supporting all the mass has total mass one. -/
theorem vertexMass_of_supported {s : Set α} (w : ↑(supported s)) : vertexMass s w.val = 1 := by
  classical
  rw [← w.val.sum_weight]
  refine Finset.sum_congr rfl fun a _ ↦ ?_
  by_cases ha : a ∈ s
  · simp [ha]
  · simp [ha, w.property _ ha]

/-- Total mass is additive on disjoint vertex sets. -/
theorem vertexMass_union {s t : Set α} (hst : Disjoint s t) (w : Realization α) :
    vertexMass (s ∪ t) w = vertexMass s w + vertexMass t w := by
  classical
  unfold vertexMass
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun a _ ↦ ?_
  by_cases hs : a ∈ s
  · have ht : a ∉ t := fun ht ↦ disjoint_left.mp hst hs ht
    simp [hs, ht]
  · simp [hs]

/-- Normalize the restriction to a vertex set of positive total mass. -/
def normalizeSupported {s : Set α} (w : Realization α) (h : 0 < vertexMass s w) :
    ↑(supported s) := by
  classical
  let g (a : α) := if a ∈ s then w.weight a / vertexMass s w else 0
  refine ⟨⟨g, ?_, ?_, ?_⟩, ?_⟩
  · intro a
    simp [g, apply_ite, div_nonneg, w.weight_nonneg, h.le]
  · change (∑ a, (if a ∈ s then w.weight a / vertexMass s w else 0)) = 1
    have heq : ∀ a : α, (if a ∈ s then w.weight a / vertexMass s w else 0) =
        (if a ∈ s then w.weight a else 0) / vertexMass s w := by
      intro a
      split_ifs <;> simp
    simp only [heq, ← Finset.sum_div]
    exact div_self h.ne'
  · intro a b ha hb
    have key (u : α) (hu : 0 < g u) : 0 < w.weight u := by
      by_cases hs : u ∈ s
      · exact (div_pos_iff_of_pos_right h).1 (by simpa [g, hs] using hu)
      · simp [g, hs] at hu
    exact w.weight_comparable (key _ ha) (key _ hb)
  · intro a ha
    change g a = 0
    simp [g, ha]

theorem normalizeSupported_weight {s : Set α} (w : Realization α) (h : 0 < vertexMass s w)
    {a : α} (ha : a ∈ s) :
    (normalizeSupported w h).val.weight a = w.weight a / vertexMass s w := by
  classical
  simp [normalizeSupported, weight, ha]

/-- Join two supported points from vertex sets comparable across the two sides. -/
def joinMap {s t : Set α} (hcomp : ∀ a ∈ s, ∀ b ∈ t, a ≤ b ∨ b ≤ a) :
    C(I × ↑(supported s) × ↑(supported t), ↑(supported (s ∪ t))) := by
  let g (p : I × ↑(supported s) × ↑(supported t)) (a : α) :=
    (1 - (p.1 : ℝ)) * p.2.1.val.weight a + (p.1 : ℝ) * p.2.2.val.weight a
  have hl (p : I × ↑(supported s) × ↑(supported t)) (a : α) :
      0 ≤ (1 - (p.1 : ℝ)) * p.2.1.val.weight a :=
    mul_nonneg (sub_nonneg.mpr p.1.property.2) (p.2.1.val.weight_nonneg a)
  have hr (p : I × ↑(supported s) × ↑(supported t)) (a : α) :
      0 ≤ (p.1 : ℝ) * p.2.2.val.weight a :=
    mul_nonneg p.1.property.1 (p.2.2.val.weight_nonneg a)
  refine ⟨fun p ↦ ⟨⟨g p, fun a ↦ add_nonneg (hl p a) (hr p a), ?_, ?_⟩, ?_⟩, ?_⟩
  · unfold g
    simp only [Finset.sum_add_distrib, ← Finset.mul_sum, sum_weight, mul_one, sub_add_cancel]
  · intro a b ha hb
    have key (a : α) (ha : 0 < g p a) :
        0 < p.2.1.val.weight a ∨ 0 < p.2.2.val.weight a := by
      contrapose! ha
      simp only [g, le_antisymm ha.1 (p.2.1.val.weight_nonneg a),
        le_antisymm ha.2 (p.2.2.val.weight_nonneg a), mul_zero, zero_add, le_rfl]
    have hls {c : α} (hc : 0 < p.2.1.val.weight c) : c ∈ s :=
      by_contra fun hh ↦ hc.ne' (p.2.1.property _ hh)
    have hrt {c : α} (hc : 0 < p.2.2.val.weight c) : c ∈ t :=
      by_contra fun hh ↦ hc.ne' (p.2.2.property _ hh)
    rcases key a ha with ha | ha <;> rcases key b hb with hb | hb
    · exact p.2.1.val.weight_comparable ha hb
    · exact hcomp a (hls ha) b (hrt hb)
    · exact (hcomp b (hls hb) a (hrt ha)).symm
    · exact p.2.2.val.weight_comparable ha hb
  · intro a ha
    have hs (h : a ∈ s) : False := ha (Or.inl h)
    have ht (h : a ∈ t) : False := ha (Or.inr h)
    change g p a = 0
    simp [g, p.2.1.property _ hs, p.2.2.property _ ht]
  · apply Continuous.subtype_mk
    apply continuous_of_weights
    intro a
    change Continuous (fun p ↦ g p a)
    have hs : Continuous (fun p : I × ↑(supported s) × ↑(supported t) ↦ (p.1 : ℝ)) :=
      continuous_subtypeVal.comp continuous_fst
    have hL : Continuous (fun p : I × ↑(supported s) × ↑(supported t) ↦ p.2.1.val.weight a) :=
      (continuous_weight a).comp
      (continuous_subtypeVal.comp (continuous_fst.comp continuous_snd))
    have hR : Continuous (fun p : I × ↑(supported s) × ↑(supported t) ↦ p.2.2.val.weight a) :=
      (continuous_weight a).comp
      (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd))
    exact ((continuous_const.sub hs).mul hL).add (hs.mul hR)

theorem joinMap_weight {s t : Set α} (hcomp : ∀ a ∈ s, ∀ b ∈ t, a ≤ b ∨ b ≤ a)
    (r : I) (w : ↑(supported s)) (z : ↑(supported t)) (a : α) :
    (joinMap hcomp (r, w, z)).val.weight a =
      (1 - (r : ℝ)) * w.val.weight a + (r : ℝ) * z.val.weight a := rfl

/-- The total mass on the right component recovers the join parameter for
disjoint vertex sets. -/
theorem vertexMass_joinMap_right {s t : Set α} (hcomp : ∀ a ∈ s, ∀ b ∈ t, a ≤ b ∨ b ≤ a)
    (hst : Disjoint s t) (r : I) (w : ↑(supported s)) (z : ↑(supported t)) :
    vertexMass t (joinMap hcomp (r, w, z)).val = (r : ℝ) := by
  classical
  unfold vertexMass
  have heq (a : α) :
      (if a ∈ t then (joinMap hcomp (r, w, z)).val.weight a else 0) =
        (r : ℝ) * (if a ∈ t then z.val.weight a else 0) := by
    by_cases ha : a ∈ t
    · simp [ha, joinMap_weight, w.property a (fun h ↦ disjoint_left.mp hst h ha)]
    · simp [ha]
  simp only [heq, ← Finset.mul_sum]
  exact congrArg ((r : ℝ) * ·) (vertexMass_of_supported z) |>.trans (mul_one _)

open scoped Classical in
/-- A restricted weight vector is a scalar multiple of a point of the face if
the face is nonempty. When the mass is zero, any point of the face works. -/
theorem exists_scaled_supported (s : Set α) [Nonempty ↑(supported s)] (w : Realization α) :
    ∃ z : ↑(supported s), ∀ a,
      vertexMass s w * z.val.weight a = if a ∈ s then w.weight a else 0 := by
  by_cases h : 0 < vertexMass s w
  · refine ⟨normalizeSupported w h, fun a ↦ ?_⟩
    by_cases ha : a ∈ s
    · rw [ite_eq_left ha, normalizeSupported_weight w h ha]
      field_simp
    · simp [ha, (normalizeSupported w h).property a ha]
  · obtain ⟨z⟩ := ‹Nonempty ↑(supported s)›
    have hs : vertexMass s w = 0 := (le_of_not_gt h).antisymm (vertexMass_nonneg s w)
    refine ⟨z, fun a ↦ ?_⟩
    by_cases ha : a ∈ s
    · have hw := (weight_le_vertexMass w ha).trans (le_of_eq hs)
      simp [hs, ha, hw.antisymm (w.weight_nonneg a)]
    · simp [hs, ha]

/-- The convex parametrization covers the span of two nonempty faces when
they are comparable across the two sides. -/
theorem joinMap_surjective {s t : Set α} [Nonempty ↑(supported s)] [Nonempty ↑(supported t)]
    (hcomp : ∀ a ∈ s, ∀ b ∈ t, a ≤ b ∨ b ≤ a) (hst : Disjoint s t) :
    Function.Surjective (joinMap hcomp) := by
  classical
  intro w
  obtain ⟨l, hl⟩ := exists_scaled_supported s w.val
  obtain ⟨r, hr⟩ := exists_scaled_supported t w.val
  let u : I := ⟨vertexMass t w.val, vertexMass_nonneg t w.val, vertexMass_le_one t w.val⟩
  have hsum := (vertexMass_union hst w.val).symm.trans (vertexMass_of_supported w)
  have heq : 1 - (u : ℝ) = vertexMass s w.val := by
    change 1 - vertexMass t w.val = vertexMass s w.val
    linarith
  refine ⟨(u, l, r), ?_⟩
  apply Subtype.ext
  apply eq_of_forall_weight_eq
  intro a
  rw [joinMap_weight, heq, hl, show (u : ℝ) = vertexMass t w.val from rfl, hr]
  by_cases hs : a ∈ s
  · have ht : a ∉ t := fun ht ↦ disjoint_left.mp hst hs ht
    simp [hs, ht]
  by_cases ht : a ∈ t
  · simp [hs, ht]
  · simp [hs, ht, w.property a (fun h ↦ h.elim hs ht)]

/-- The only identifications in the parametrization of disjoint faces occur
where one of the two masses vanishes. -/
theorem joinMap_eq_iff {s t : Set α} (hcomp : ∀ a ∈ s, ∀ b ∈ t, a ≤ b ∨ b ≤ a)
    (hst : Disjoint s t) (p q : I × ↑(supported s) × ↑(supported t)) :
    joinMap hcomp p = joinMap hcomp q ↔
      p.1 = q.1 ∧ (p.1 = 1 ∨ p.2.1 = q.2.1) ∧ (p.1 = 0 ∨ p.2.2 = q.2.2) := by
  classical
  obtain ⟨u, l, r⟩ := p
  obtain ⟨v, l', r'⟩ := q
  constructor
  · intro h
    have huv : u = v := by
      apply Subtype.ext
      rw [← vertexMass_joinMap_right hcomp hst u l r,
        ← vertexMass_joinMap_right hcomp hst v l' r', h]
    subst v
    refine ⟨rfl, ?_, ?_⟩
    · by_cases hu : u = 1
      · exact Or.inl hu
      refine Or.inr ?_
      apply Subtype.ext
      apply eq_of_forall_weight_eq
      intro a
      by_cases ha : a ∈ s
      · have hnt : a ∉ t := fun hb ↦ disjoint_left.mp hst ha hb
        have hw := congrArg (fun w : ↑(supported (s ∪ t)) ↦ w.val.weight a) h
        simp only [joinMap_weight, r.property _ hnt, r'.property _ hnt, mul_zero, add_zero] at hw
        apply mul_left_cancel₀ _ hw
        intro hzero
        apply hu
        apply Subtype.ext
        change (u : ℝ) = 1
        linarith
      · exact (l.property _ ha).trans (l'.property _ ha).symm
    · by_cases hu : u = 0
      · exact Or.inl hu
      refine Or.inr ?_
      apply Subtype.ext
      apply eq_of_forall_weight_eq
      intro a
      by_cases ha : a ∈ t
      · have hns : a ∉ s := fun hb ↦ disjoint_left.mp hst hb ha
        have hw := congrArg (fun w : ↑(supported (s ∪ t)) ↦ w.val.weight a) h
        simp only [joinMap_weight, l.property _ hns, l'.property _ hns, mul_zero, zero_add] at hw
        exact mul_left_cancel₀ (fun hh ↦ hu (Subtype.ext hh)) hw
      · exact (r.property _ ha).trans (r'.property _ ha).symm
  · rintro ⟨hu, hl, hr⟩
    change u = v at hu
    subst v
    apply Subtype.ext
    apply eq_of_forall_weight_eq
    intro a
    simp only [joinMap_weight]
    apply congrArg₂ (· + ·)
    · rcases hl with h | h
      · change u = 1 at h
        subst u
        simp
      · rw [show l = l' from h]
    · rcases hr with h | h
      · change u = 0 at h
        subst u
        simp
      · rw [show r = r' from h]

assert_standard_axioms joinMap
assert_standard_axioms vertexMass_joinMap_right
assert_standard_axioms joinMap_surjective
assert_standard_axioms joinMap_eq_iff

end TopologyByExample.McCord.Realization
