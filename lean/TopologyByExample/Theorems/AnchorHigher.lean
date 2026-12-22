/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Anchor

/-!
# Higher homotopy groups of the extension by countable subsets

The projection is continuous on each finite cube. Project two based cubes,
take a relative homotopy and compose it with the inclusion. Specialising
values on the boundary and at the two ends restores the original maps
without changing the basepoint of the desired homotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.Anchor

variable {A Y : Type} [TopologicalSpace A] [TopologicalSpace Y] {S : Set A}

private theorem continuous_splice [DecidablePred (· ∈ S)] (hs : IsClosed S)
    {f g : A → Y} (hf : Continuous f) (hg : Continuous g) (h : ∀ a ∈ S, g a ⤳ f a) :
    Continuous (S.piecewise f g) := by
  apply continuous_def.mpr
  intro U ho
  have he : S.piecewise f g ⁻¹' U = g ⁻¹' U ∩ (Sᶜ ∪ f ⁻¹' U) := by
    ext a
    by_cases ha : a ∈ S
    · simp only [mem_preimage, piecewise_eq_of_mem _ _ _ ha, mem_inter_iff,
        mem_union, mem_compl_iff, ha, not_true_eq_false, false_or]
      exact ⟨fun hu ↦ ⟨(h a ha).mem_open ho hu, hu⟩, And.right⟩
    · simp [piecewise, ha]
  rw [he]
  exact (ho.preimage hg).inter (hs.isOpen_compl.union (ho.preimage hf))

/-- A relative homotopy persists after specialising the two maps pointwise,
provided they still agree on the closed set held fixed. -/
theorem lift_rel (hs : IsClosed S) {p q u v : C(A, Y)}
    (hp : ∀ a, u a ⤳ p a) (hq : ∀ a, v a ⤳ q a) (he : EqOn p q S)
    (h : u.HomotopicRel v S) : p.HomotopicRel q S := by
  classical
  obtain ⟨H⟩ := h
  let B : Set (I × A) := (Prod.fst ⁻¹' {0}) ∪ (Prod.snd ⁻¹' S)
  let D : Set (I × A) := Prod.fst ⁻¹' {1}
  let F := B.piecewise (p ∘ Prod.snd) H
  have hB : IsClosed B := (isClosed_singleton.preimage continuous_fst).union
    (hs.preimage continuous_snd)
  have hD : IsClosed D := isClosed_singleton.preimage continuous_fst
  have hc : Continuous F := by
    refine continuous_splice hB (p.continuous.comp continuous_snd) H.continuous ?_
    rintro ⟨t, a⟩ (ht | ha)
    · change t = 0 at ht
      rw [ht, H.apply_zero]
      exact hp a
    · rw [show H (t, a) = u a from H.prop t a ha]
      exact hp a
  refine ⟨{
    toFun := D.piecewise (q ∘ Prod.snd) F
    continuous_toFun := continuous_splice hD (q.continuous.comp continuous_snd) hc ?_
    map_zero_left := fun a ↦ by simp [piecewise, D, F, B]
    map_one_left := fun a ↦ by simp [piecewise, D]
    prop' := fun t a ha ↦ by simp [piecewise, D, F, B, ha, he ha] }⟩
  rintro ⟨t, a⟩ (ht : t = 1)
  subst t
  by_cases ha : a ∈ S
  · simpa [F, B, piecewise, ha, he ha] using (specializes_refl (x := q a))
  · simpa [F, B, piecewise, ha] using hq a

private theorem closed_boundary (n : ℕ) : IsClosed (Cube.boundary (Fin n)) := by
  have he : Cube.boundary (Fin n) =
      ⋃ k : Fin n, (fun t : Fin n → I ↦ t k) ⁻¹' ({0, 1} : Set I) := by
    ext t
    simp [Cube.boundary]
  rw [he]
  exact isClosed_iUnion_of_finite fun k ↦
    (isClosed_singleton.union isClosed_singleton).preimage (continuous_apply k)

variable {X : Type} [TopologicalSpace X]

/-- Asphericity transfers along a projection continuous on maps from
sequential spaces when the composite back specialises to the identity. -/
theorem aspherical_of_lift [AsphericalSpace X] (i : C(X, Y)) (r : Y → X)
    (hr : ∀ {B : Type} [TopologicalSpace B] [SequentialSpace B] {f : B → Y},
      Continuous f → Continuous (r ∘ f)) (hi : ∀ y, i (r y) ⤳ y) : AsphericalSpace Y := by
  constructor
  intro y n hn
  let proj (p : GenLoop (Fin n) Y y) : GenLoop (Fin n) X (r y) :=
    ⟨⟨r ∘ p, hr p.val.continuous⟩, fun t ht ↦ congrArg r (p.property t ht)⟩
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩
  have hh : GenLoop.Homotopic (proj p) (proj q) :=
    Quotient.exact ((AsphericalSpace.out (r y) n hn).elim ⟦proj p⟧ ⟦proj q⟧)
  change (proj p).val.HomotopicRel (proj q).val (Cube.boundary (Fin n)) at hh
  exact lift_rel (closed_boundary n) (p := p.val) (q := q.val) (fun t ↦ hi (p t))
    (fun t ↦ hi (q t)) (fun t ht ↦ (p.property t ht).trans (q.property t ht).symm)
    (hh.comp_continuousMap i)

/-- Adjoining points indexed by countable subsets preserves asphericity. -/
theorem aspherical (o : X) [T2Space X] [SequentialSpace X] [AsphericalSpace X] :
    AsphericalSpace (Space o) :=
  aspherical_of_lift ⟨old o, (old_embedding o).continuous⟩ (down o)
    (fun h ↦ continuous_down o h) (specializes o)

end TopologyByExample.Anchor
