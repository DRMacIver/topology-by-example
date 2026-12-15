/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerMarked
public import TopologyByExample.Cardinals.SpacesCore
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Bounds for subspaces of marked finite subsets of a cube

We may restrict supports to an arbitrary subspace and allow markings only on a
further subset. Separating finitely many vertices by finitely many coordinates
means that a point only needs to check the marks on its own support. In a
disjoint family we can record the projections of both the support and the
markings. Two points with identical records can be combined by union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.Cardinals.MarkedCube

variable {I : Type}

/-- Any finite family of vertices becomes distinguishable on sufficiently many coordinates. -/
private theorem separates (t : Finset I) (F : Finset (I → Bool)) :
    ∃ u : Finset I, t ⊆ u ∧ InjOn (restrict u) (↑F) := by
  classical
  let P := {p : F × F // p.1 ≠ p.2}
  have h (p : P) : ∃ i, p.val.1.val i ≠ p.val.2.val i :=
    Function.ne_iff.mp fun e ↦ p.property (Subtype.ext e)
  choose f hf using h
  refine ⟨t ∪ Finset.univ.image f, Finset.subset_union_left, ?_⟩
  intro x hx y hy he
  by_contra hne
  let p : P := ⟨(⟨x, hx⟩, ⟨y, hy⟩), fun e ↦ hne (congrArg Subtype.val e)⟩
  exact hf p (congrFun he ⟨f p, Finset.mem_union_right _
    (Finset.mem_image_of_mem f (Finset.mem_univ p))⟩)

private theorem mem_of_trace {t : Finset I} {F S : Finset (I → Bool)}
    (hi : InjOn (restrict t) (↑F)) (hs : S ⊆ F) {x : I → Bool} (hx : x ∈ F)
    (hm : restrict t x ∈ trace t S) : x ∈ S := by
  classical
  obtain ⟨y, hy, he⟩ := Finset.mem_image.mp hm
  exact hi (hs hy) hx he ▸ hy

instance : T2Space (Point I) where
  t2 p q hne := by
    classical
    let F := p.support ∪ q.support
    obtain ⟨t, -, hi⟩ := separates ∅ F
    refine ⟨basic p t F, basic q t F, isOpen_basic p t F, isOpen_basic q t F, mem_basic ..,
      mem_basic .., disjoint_left.mpr fun r h₁ h₂ ↦ hne ?_⟩
    have he := h₁.1.trans h₂.1.symm
    apply Point.ext
    · ext x
      constructor
      · intro hx
        apply mem_of_trace hi Finset.subset_union_right (Finset.mem_union_left _ hx)
        rw [← he]
        exact Finset.mem_image_of_mem _ hx
      · intro hx
        apply mem_of_trace hi Finset.subset_union_left (Finset.mem_union_right _ hx)
        rw [he]
        exact Finset.mem_image_of_mem _ hx
    · ext x
      by_cases hx : x ∈ F
      · exact (h₁.2 x hx).trans (h₂.2 x hx).symm
      exact iff_of_false (fun h ↦ hx (Finset.mem_union_left _ (p.sub h)))
        (fun h ↦ hx (Finset.mem_union_right _ (q.sub h)))

/-- Points whose supports lie in B and whose marks lie in A. -/
def carrier (B A : Set (I → Bool)) : Set (Point I) :=
  {p | (↑p.support : Set (I → Bool)) ⊆ B ∧ (↑p.marks : Set (I → Bool)) ⊆ A}

variable {B A : Set (I → Bool)}

/-- At a point it suffices to test the marks on its support. -/
private theorem refine_basic {U : Set (carrier B A)} (hU : IsOpen U)
    {p : carrier B A} (hp : p ∈ U) :
    ∃ t : Finset I, InjOn (restrict t) (↑p.val.support) ∧
      Subtype.val ⁻¹' basic p.val t p.val.support ⊆ U := by
  classical
  obtain ⟨V, ho, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨u, F, h⟩ := isOpen_iff.mp ho p.val hp
  obtain ⟨t, ht, hi⟩ := separates u (p.val.support ∪ F)
  refine ⟨t, hi.mono (fun _ hx ↦ Finset.mem_union_left _ hx), fun q hq ↦ ?_⟩
  apply h
  apply basic_mono ht (Finset.Subset.refl F)
  refine ⟨hq.1, fun x hx ↦ ?_⟩
  by_cases hs : x ∈ p.val.support
  · exact hq.2 x hs
  refine iff_of_false (fun hm ↦ hs (p.val.sub hm)) fun hm ↦ hs ?_
  apply mem_of_trace hi Finset.subset_union_left (Finset.mem_union_right _ hx)
  rw [hq.1]
  exact Finset.mem_image_of_mem _ (q.val.sub hm)

theorem character_le (B A : Set (I → Bool)) [Infinite I] :
    character (carrier B A) ≤ #I := by
  refine (character_le_iff (aleph0_le_mk I)).mpr fun p ↦ ?_
  let f (t : Finset I) : Set (carrier B A) := Subtype.val ⁻¹' basic p.val t p.val.support
  refine ⟨range f, ?_, ?_, mk_range_le.trans_eq (mk_finset_of_infinite I)⟩
  · rintro _ ⟨t, rfl⟩
    exact ⟨(isOpen_basic p.val t _).preimage continuous_subtypeVal, mem_basic p.val t _⟩
  · intro U ho hp
    obtain ⟨t, -, ht⟩ := refine_basic ho hp
    exact ⟨f t, mem_range_self t, ht⟩

/-- The choice of coordinates and the two traces on them. -/
private abbrev Code (I : Type) :=
  Σ t : Finset I, Finset (↥t → Bool) × Finset (↥t → Bool)

private theorem mk_codes_le (I : Type) [Infinite I] (P : Finset I → Type)
    [∀ t, Finite (P t)] : #(Σ t : Finset I, P t) ≤ #I := by
  have hI := aleph0_le_mk I
  calc
    #(Σ t : Finset I, P t) = Cardinal.sum (fun t : Finset I ↦ #(P t)) := mk_sigma _
    _ ≤ Cardinal.sum (fun _ : Finset I ↦ ℵ₀) :=
      Cardinal.sum_le_sum _ _ fun t ↦ (lt_aleph0_of_finite _).le
    _ = #I * ℵ₀ := by rw [sum_const, lift_id, lift_id, mk_finset_of_infinite]
    _ = #I := Cardinal.mul_eq_left hI hI aleph0_ne_zero

private def code (p : Point I) (t : Finset I) : Code I :=
  ⟨t, trace t p.support, trace t p.marks⟩

private theorem compatible {p q : Point I} {t u : Finset I}
    (hp : InjOn (restrict t) (↑p.support)) (he : code p t = code q u) :
    join p q ∈ basic p t p.support := by
  classical
  obtain ⟨rfl, he'⟩ := Sigma.mk.inj he
  obtain ⟨hs, hm⟩ := Prod.mk.inj (eq_of_heq he')
  refine ⟨?_, fun x hx ↦ ?_⟩
  · simp only [join_support, trace, Finset.image_union] at hs ⊢
    rw [hs, Finset.union_self]
  · rw [join_marks, Finset.mem_union]
    refine ⟨Or.inl, fun h ↦ h.elim id fun hq ↦ mem_of_trace hp p.sub hx ?_⟩
    rw [hm]
    exact Finset.mem_image_of_mem _ hq

/-- A disjoint family is bounded by the number of codes, since equal codes give
a common refinement at the union of the two marked pairs. -/
theorem cellularity_le (B A : Set (I → Bool)) [Infinite I] :
    cellularity (carrier B A) ≤ #I := by
  classical
  refine (cellularity_le_iff (aleph0_le_mk I)).mpr fun S ho hd ↦ ?_
  have h (U : S) : ∃ (p : carrier B A) (t : Finset I),
      InjOn (restrict t) (↑p.val.support) ∧
      Subtype.val ⁻¹' basic p.val t p.val.support ⊆ U.val := by
    obtain ⟨po, x, hx⟩ := ho _ U.property
    exact ⟨x, refine_basic po hx⟩
  choose p t hi hs using h
  refine (mk_le_of_injective (f := fun U ↦ code (p U).val (t U)) ?_).trans
    (mk_codes_le I (fun t ↦ Finset (↥t → Bool) × Finset (↥t → Bool)))
  intro U V he
  by_contra hne
  have hd' := disjoint_left.mp (hd U.property V.property (fun h ↦ hne (Subtype.ext h)))
  have hmem : join (p U).val (p V).val ∈ carrier B A := by
    refine ⟨fun x hx ↦ ?_, fun x hx ↦ ?_⟩
    · exact (Finset.mem_union.mp hx).elim (fun h ↦ (p U).property.1 h)
        (fun h ↦ (p V).property.1 h)
    · exact (Finset.mem_union.mp hx).elim (fun h ↦ (p U).property.2 h)
        (fun h ↦ (p V).property.2 h)
  apply hd' (show (⟨_, hmem⟩ : carrier B A) ∈ U.val from hs U (compatible (hi U) he))
  apply hs V
  have hcomm : join (p U).val (p V).val = join (p V).val (p U).val :=
    Point.ext (Finset.union_comm ..) (Finset.union_comm ..)
  change join (p U).val (p V).val ∈ basic (p V).val (t V) (p V).val.support
  rw [hcomm]
  exact compatible (hi V) he.symm

private abbrev Shape (I : Type) := Σ t : Finset I, Finset (↥t → Bool)

/-- A trace together with a finite domain of marking tests and the required positive tests. -/
private def test (B A : Set (I → Bool)) (c : Shape I × Finset A × Finset A) :
    Set (carrier B A) :=
  {q | c.1.2 = trace c.1.1 q.val.support ∧
    ∀ x ∈ c.2.1, x ∈ c.2.2 ↔ x.val ∈ q.val.marks}

private theorem isOpen_test (B A : Set (I → Bool)) (c : Shape I × Finset A × Finset A) :
    IsOpen (test B A c) := by
  classical
  refine isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_
  let F := c.2.1.image Subtype.val
  refine ⟨Subtype.val ⁻¹' basic p.val c.1.1 F, fun q hq ↦ ?_,
    (isOpen_basic p.val _ _).preimage continuous_subtypeVal, mem_basic p.val _ _⟩
  exact ⟨hp.1.trans hq.1, fun x hx ↦ (hp.2 x hx).trans
    (hq.2 x.val (Finset.mem_image_of_mem _ hx))⟩

/-- Only the permitted marks need to be included in the tests of a base. -/
theorem weight_le (B A : Set (I → Bool)) [Infinite I] (hIA : #I ≤ #A) :
    weight (carrier B A) ≤ #A := by
  classical
  have hA := (aleph0_le_mk I).trans hIA
  have : Infinite A := aleph0_le_mk_iff.mp hA
  refine (weight_le_iff hA).mpr ⟨range (test B A), ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨c, rfl⟩
      exact isOpen_test B A c
    · intro p U hp hU
      obtain ⟨t, -, hs⟩ := refine_basic hU hp
      let c : Shape I × Finset A × Finset A :=
        (⟨t, trace t p.val.support⟩, p.val.support.subtype (· ∈ A), p.val.marks.subtype (· ∈ A))
      refine ⟨test B A c, mem_range_self c, ⟨rfl, fun _ _ ↦ Finset.mem_subtype⟩,
        fun q hq ↦ hs ⟨hq.1, fun x hx ↦ ?_⟩⟩
      by_cases ha : x ∈ A
      · exact Finset.mem_subtype.symm.trans (hq.2 ⟨x, ha⟩ (Finset.mem_subtype.mpr hx))
      exact iff_of_false (fun h ↦ ha (p.property.2 h)) (fun h ↦ ha (q.property.2 h))
  · refine mk_range_le.trans ?_
    simp only [mk_prod, lift_id, mk_finset_of_infinite, Cardinal.mul_eq_self hA]
    have hc : #(Shape I) ≤ #A := (mk_codes_le I (fun t ↦ Finset (↥t → Bool))).trans hIA
    exact (mul_le_mul' hc le_rfl).trans_eq (Cardinal.mul_eq_self hA)

/-- Positive marking tests force every allowed vertex into the union of the marks
of any dense subfamily. -/
theorem le_density (hAB : A ⊆ B) : #A ≤ density (carrier B A) := by
  classical
  obtain ⟨D, hd, hc⟩ := exists_dense_mk_le_density (carrier B A)
  have hcov : A ⊆ ⋃ x : D, (x.val.val.marks : Set (I → Bool)) := by
    intro a ha
    let p : carrier B A := ⟨⟨{a}, {a}, Finset.Subset.refl _⟩,
      by simp [carrier, hAB ha, ha]⟩
    let U : Set (carrier B A) := Subtype.val ⁻¹' basic p.val ∅ {a}
    have hU : IsOpen U := (isOpen_basic p.val _ _).preimage continuous_subtypeVal
    obtain ⟨x, hx, hxD⟩ := dense_iff_inter_open.mp hd U hU ⟨p, mem_basic p.val _ _⟩
    exact mem_iUnion.mpr ⟨⟨x, hxD⟩, (hx.2 a (Finset.mem_singleton_self _)).mp
      (Finset.mem_singleton_self _)⟩
  calc
    #A ≤ #(⋃ x : D, (x.val.val.marks : Set (I → Bool))) := mk_le_mk_of_subset hcov
    _ ≤ #D * ℵ₀ := (mk_iUnion_le _).trans
      (mul_le_mul' le_rfl (ciSup_le' fun x ↦ (lt_aleph0_of_finite _).le))
    _ ≤ density (carrier B A) * ℵ₀ := mul_le_mul' hc le_rfl
    _ = density (carrier B A) := Cardinal.mul_eq_left (aleph0_le_density _)
      (aleph0_le_density _) aleph0_ne_zero

/-- All singleton supports occur, and two finite subsets of the permitted support
determine the point. -/
theorem card_eq (B A : Set (I → Bool)) [Infinite B] : card (carrier B A) = #B := by
  classical
  let f (p : carrier B A) : Finset B × Finset B :=
    (p.val.support.subtype (· ∈ B), p.val.marks.subtype (· ∈ B))
  have hf : Function.Injective f := by
    intro p q he
    obtain ⟨hs, hm⟩ := Prod.mk.inj he
    apply Subtype.ext
    apply Point.ext
    · refine (Finset.subtype_map_of_mem (p := (· ∈ B))
        (s := p.val.support) (fun _ h ↦ p.property.1 h)).symm.trans ?_
      rw [hs]
      exact Finset.subtype_map_of_mem (fun _ h ↦ q.property.1 h)
    · refine (Finset.subtype_map_of_mem (p := (· ∈ B))
        (s := p.val.marks) (fun _ h ↦ p.property.1 (p.val.sub h))).symm.trans ?_
      rw [hm]
      exact Finset.subtype_map_of_mem (fun _ h ↦ q.property.1 (q.val.sub h))
  refine le_antisymm ((card_le_iff (aleph0_le_mk B)).mpr
    ((mk_le_of_injective hf).trans ?_)) ?_
  · simp only [mk_prod, lift_id, mk_finset_of_infinite, Cardinal.mul_eq_self (aleph0_le_mk B)]
    exact le_rfl
  · let g (x : B) : carrier B A :=
      ⟨⟨{x.val}, ∅, Finset.empty_subset _⟩, by simp [carrier, x.property]⟩
    refine (mk_le_of_injective (f := g) ?_).trans (mk_le_card _)
    intro x y he
    apply Subtype.ext
    exact Finset.singleton_injective (congrArg (fun p : carrier B A ↦ p.val.support) he)

assert_standard_axioms character_le
assert_standard_axioms cellularity_le
assert_standard_axioms weight_le
assert_standard_axioms le_density
assert_standard_axioms card_eq

end TopologyByExample.Cardinals.MarkedCube
