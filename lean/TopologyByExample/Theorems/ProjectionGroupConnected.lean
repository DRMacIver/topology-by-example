/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionGroupSizes
import all TopologyByExample.Theorems.ProjectionGroupSizes
import TopologyByExample.Theorems.SparseTwin042
import Mathlib.Tactic.TypeStar

/-!
# A single connected summand and the full homeomorphism group

If one summand is preconnected, its translates are equal or disjoint.
When a homeomorphism moves that summand, exchange it back with its image.
The corrected map agrees with the original at every point that stayed on
its own side. This gives at most two double cosets and detects infinite
shifts inside the other summand.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.IndependentProjection

open HomeoGroups OpenProblems.Solutions.ClopenTranslationSwap

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- A homeomorphism preserving the side of one point of a preconnected
clopen set preserves the set. -/
theorem preserves_of_inter {A : Set Z} (ha : IsClopen A) (hp : IsPreconnected A)
    (h : Z ≃ₜ Z) {x : Z} (hx : x ∈ A) (he : h x ∈ A) :
    ∀ z, h z ∈ A ↔ z ∈ A := by
  have hs : A ⊆ h ⁻¹' A := hp.subset_isClopen (ha.preimage h.continuous) ⟨x, hx, he⟩
  have hs' : A ⊆ h.symm ⁻¹' A := hp.subset_isClopen (ha.preimage h.symm.continuous)
    ⟨h x, he, by simpa⟩
  exact fun z ↦ ⟨fun hz ↦ by simpa using hs' hz, fun hz ↦ hs hz⟩

/-- Exchange the displaced summand with its image, leaving all moves within each
summand unchanged. -/
theorem correct_on_preconnected {A : Set Z} (ha : IsClopen A) (hp : IsPreconnected A)
    (h : Z ≃ₜ Z) : ∃ k : Z ≃ₜ Z, (∀ z, k z ∈ A ↔ z ∈ A) ∧
      ∀ z, (h z ∈ A ↔ z ∈ A) → k z = h z := by
  by_cases he : ∀ z, h z ∈ A ↔ z ∈ A
  · exact ⟨h, he, fun _ _ ↦ rfl⟩
  have hd (z) (hz : z ∈ A) : h z ∉ A :=
    fun hm ↦ he (preserves_of_inter ha hp h hz hm)
  let k := h.trans (clopenSwap h A ha hd)
  have e (z) (hz : z ∈ A) : k z = z := by
    simp only [k, Homeomorph.trans_apply, clopenSwap, Homeomorph.homeomorph_mk_coe,
      Equiv.coe_fn_mk, hd z hz, ↓reduceIte, h.symm_apply_apply, hz]
  refine ⟨k, fun z ↦ ⟨fun hz ↦ (k.injective (e _ hz)) ▸ hz, fun hz ↦ (e z hz).symm ▸ hz⟩, ?_⟩
  intro z hz
  have hn : h z ∉ A := fun hm ↦ hd z (hz.mp hm) hm
  exact clopenSwap_apply_of_not_mem h A ha hd hn (by simpa using mt hz.mpr hn)

variable [PreconnectedSpace X]

private theorem left_preconnected (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y]
    [PreconnectedSpace X] : IsPreconnected (range (Sum.inl : X → X ⊕ Y)) := by
  rw [← image_univ]
  exact isPreconnected_univ.image _ continuous_inl.continuousOn

/-- The part of a self-homeomorphism acting within the summands is realised
by a pair of summand homeomorphisms. -/
theorem sumCongr_on_same_side (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) :
    ∃ (f : X ≃ₜ X) (g : Y ≃ₜ Y), ∀ z,
      (h z ∈ range Sum.inl ↔ z ∈ range Sum.inl) → f.sumCongr g z = h z := by
  obtain ⟨k, hk, he⟩ := correct_on_preconnected isClopen_range_inl (left_preconnected X Y) h
  obtain ⟨f, g, rfl⟩ := exists_sumCongr_of_preserves k hk
  exact ⟨f, g, he⟩

/-- The stabiliser of a connected summand has at most two double cosets. -/
theorem two_double_cosets (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y]
    [PreconnectedSpace X] :
    ∃ t : (X ⊕ Y) ≃ₜ (X ⊕ Y), ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y),
      (∃ (f : X ≃ₜ X) (g : Y ≃ₜ Y), h = f.sumCongr g) ∨
      ∃ (f p : X ≃ₜ X) (g q : Y ≃ₜ Y), h = ((f.sumCongr g).trans t).trans (p.sumCongr q) := by
  let A := range (Sum.inl : X → X ⊕ Y)
  let P (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) := ∀ z, h z ∈ A ↔ z ∈ A
  by_cases hall : ∀ h, P h
  · exact ⟨Homeomorph.refl _, fun h ↦ Or.inl (exists_sumCongr_of_preserves h (hall h))⟩
  obtain ⟨t, ht⟩ := not_forall.mp hall
  have moves (h) (hh : ¬P h) {z} (hz : z ∈ A) : h z ∉ A :=
    fun hm ↦ hh (preserves_of_inter isClopen_range_inl (left_preconnected X Y) h hz hm)
  refine ⟨t, fun h ↦ ?_⟩
  by_cases hh : P h
  · exact Or.inl (exists_sumCongr_of_preserves h hh)
  obtain ⟨p, q, he⟩ := sumCongr_on_same_side (t.symm.trans h)
  let k := p.sumCongr q
  have hit (z) (hz : z ∈ A) : k (t z) = h z := by
    have e : (t.symm.trans h) (t z) = h z := by simp
    exact (he _ (iff_of_false (e ▸ moves h hh hz) (moves t ht hz))).trans e
  let r := (h.trans k.symm).trans t.symm
  have fix (z) (hz : z ∈ A) : r z = z := by
    change t.symm (k.symm (h z)) = z
    rw [← hit z hz, k.symm_apply_apply, t.symm_apply_apply]
  have hp : P r := fun z ↦
    ⟨fun hz ↦ (r.injective (fix _ hz)) ▸ hz, fun hz ↦ (fix z hz).symm ▸ hz⟩
  obtain ⟨f, g, hr⟩ := exists_sumCongr_of_preserves r hp
  refine Or.inr ⟨f, p, g, q, ?_⟩
  rw [← hr]
  change h = (r.trans t).trans k
  ext z
  simp [r]

private abbrev Pair (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] :=
  (X ≃ₜ X) × (Y ≃ₜ Y)

private theorem two_cosets_surjection (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y]
    [PreconnectedSpace X] : ∃ f : Pair X Y ⊕ Pair X Y × Pair X Y → ((X ⊕ Y) ≃ₜ (X ⊕ Y)),
      Surjective f := by
  obtain ⟨t, ht⟩ := two_double_cosets X Y
  let m (p : Pair X Y) := p.1.sumCongr p.2
  refine ⟨Sum.elim m (fun pq ↦ ((m pq.1).trans t).trans (m pq.2)), fun h ↦ ?_⟩
  rcases ht h with ⟨f, g, rfl⟩ | ⟨f, p, g, q, rfl⟩
  · exact ⟨Sum.inl (f, g), rfl⟩
  exact ⟨Sum.inr ((f, g), (p, q)), rfl⟩

/-- A connected first summand suffices for preservation and reflection of finiteness. -/
theorem finiteHomeomorphismGroup_sum_iff_of_connected_left (X Y : Type*)
    [TopologicalSpace X] [TopologicalSpace Y] [PreconnectedSpace X] :
    FiniteHomeomorphismGroup (X ⊕ Y) ↔ FiniteHomeomorphismGroup X ∧ FiniteHomeomorphismGroup Y := by
  constructor
  · intro _
    exact sum_finiteHomeo_reflects
  rintro ⟨_, _⟩
  have := FiniteHomeomorphismGroup.out (X := X)
  have := FiniteHomeomorphismGroup.out (X := Y)
  obtain ⟨f, hf⟩ := two_cosets_surjection X Y
  exact ⟨Finite.of_surjective f hf⟩

/-- A connected first summand suffices for preservation and reflection of countability. -/
theorem countableHomeomorphismGroup_sum_iff_of_connected_left (X Y : Type*)
    [TopologicalSpace X] [TopologicalSpace Y] [PreconnectedSpace X] :
    CountableHomeomorphismGroup (X ⊕ Y) ↔
      CountableHomeomorphismGroup X ∧ CountableHomeomorphismGroup Y := by
  constructor
  · intro _
    exact sum_countableHomeo_reflects
  rintro ⟨_, _⟩
  have := CountableHomeomorphismGroup.out (X := X)
  have := CountableHomeomorphismGroup.out (X := Y)
  obtain ⟨f, hf⟩ := two_cosets_surjection X Y
  exact ⟨hf.countable⟩

/-- A connected summand always returns if the other summand has torsion group.
Otherwise deleting that summand from a shift gives an infinite-order map of
the second summand. -/
theorem exists_return_of_connected [TorsionHomeomorphismGroup Y]
    (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) :
    ∃ n : ℕ, 0 < n ∧ ∀ z, (h ^ n) z ∈ range Sum.inl ↔ z ∈ range Sum.inl := by
  by_contra hn
  have exits (i : ℕ) (hi : 0 < i) (x : X) : (h ^ i) (Sum.inl x) ∉ range Sum.inl := by
    intro hx
    exact hn ⟨i, hi, preserves_of_inter isClopen_range_inl (left_preconnected X Y)
      _ (mem_range_self x) hx⟩
  rcases isEmpty_or_nonempty X with hx | hx
  · have empty : range (Sum.inl : X → X ⊕ Y) = ∅ := by simp [hx]
    exact hn ⟨1, by decide, by simp [empty]⟩
  obtain ⟨x⟩ := hx
  have hr : h (Sum.inl x) ∈ range Sum.inr := by
    rw [← compl_range_inl, mem_compl_iff]
    simpa using exits 1 (by decide) x
  obtain ⟨y, hy⟩ := hr
  obtain ⟨f, g, he⟩ := sumCongr_on_same_side h
  have step (i : ℕ) : Sum.inr ((g ^ i) y) = (h ^ (i + 1)) (Sum.inl x) := by
    induction i with
    | zero => simpa
    | succ i ih =>
      rw [pow_succ' g, Homeomorph.mul_apply, pow_succ' h (i + 1), Homeomorph.mul_apply]
      change (f.sumCongr g) (Sum.inr ((g ^ i) y)) = _
      rw [ih]
      apply he
      apply iff_of_false _ (exits _ (Nat.succ_pos i) x)
      rw [← Homeomorph.mul_apply, ← pow_succ']
      exact exits _ (Nat.succ_pos _) x
  obtain ⟨m, hm, hg⟩ := exists_pow_eq_one g
  have e := step m
  rw [hg, Homeomorph.one_apply, hy, pow_succ', Homeomorph.mul_apply] at e
  exact exits m hm x ⟨x, h.injective e⟩

/-- A connected first summand suffices for preservation and reflection of torsion. -/
theorem torsionHomeomorphismGroup_sum_iff_of_connected_left (X Y : Type*)
    [TopologicalSpace X] [TopologicalSpace Y] [PreconnectedSpace X] :
    TorsionHomeomorphismGroup (X ⊕ Y) ↔
      TorsionHomeomorphismGroup X ∧ TorsionHomeomorphismGroup Y := by
  constructor
  · intro _
    exact sum_torsion_reflects
  rintro ⟨_, _⟩
  apply (torsionHomeomorphismGroup_sum_iff_returns X Y).mpr
  refine ⟨inferInstance, inferInstance, fun h ↦ ?_⟩
  obtain ⟨n, hn, he⟩ := exists_return_of_connected h
  exact ⟨n, hn, SetLike.ext he⟩

omit [PreconnectedSpace X] in
private theorem finite_orbits_of_restriction [FinitelyManyOrbitsSpace Z] (i : X → Z)
    (hr : ∀ (h : Z ≃ₜ Z) (x y : X), h (i x) = i y → ∃ f : X ≃ₜ X, f x = y) :
    FinitelyManyOrbitsSpace X := by
  have := FinitelyManyOrbitsSpace.out (X := Z)
  let u : Quotient (homeoOrbitSetoid X) → Quotient (homeoOrbitSetoid Z) :=
    fun q ↦ Quotient.mk _ (i q.out)
  refine ⟨Finite.of_injective u ?_⟩
  intro q r he
  obtain ⟨h, hh⟩ := Quotient.exact (show Quotient.mk (homeoOrbitSetoid Z) (i q.out) =
    Quotient.mk (homeoOrbitSetoid Z) (i r.out) from he)
  exact q.out_eq.symm.trans ((Quotient.sound (hr h _ _ hh)).trans r.out_eq)

/-- A connected first summand suffices to reflect finiteness of the orbit set. -/
theorem finitelyManyOrbits_sum_iff_of_connected_left (X Y : Type*)
    [TopologicalSpace X] [TopologicalSpace Y] [PreconnectedSpace X] :
    FinitelyManyOrbitsSpace (X ⊕ Y) ↔ FinitelyManyOrbitsSpace X ∧ FinitelyManyOrbitsSpace Y := by
  constructor
  · intro _
    refine ⟨finite_orbits_of_restriction (Sum.inl : X → X ⊕ Y) ?_,
      finite_orbits_of_restriction (Sum.inr : Y → X ⊕ Y) ?_⟩
    · intro h x y he
      obtain ⟨f, g, hf⟩ := sumCongr_on_same_side h
      exact ⟨f, Sum.inl_injective ((hf (Sum.inl x) (by simp [he])).trans he)⟩
    intro h x y he
    obtain ⟨f, g, hf⟩ := sumCongr_on_same_side h
    exact ⟨g, Sum.inr_injective ((hf (Sum.inr x) (by simp [he])).trans he)⟩
  rintro ⟨_, _⟩
  exact sum_finitelyManyOrbits

end TopologyByExample.IndependentProjection
