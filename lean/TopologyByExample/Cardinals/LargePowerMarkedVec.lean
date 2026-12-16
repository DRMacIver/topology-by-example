/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Cardinals.SpacesCore
import TopologyByExample.Crosswalk.AssertDecl

/-!
# `TopologyByExample.Cardinals.LargePowerMarkedVec`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Cardinals.LargePowerMarked
section _Consolidated_001

/-!
# Finite subsets of a cube with marked vertices

A point consists of a finite set of vertices of a binary cube and a subset of
these vertices singled out by marks. A basic neighbourhood fixes the image of
the entire finite set on finitely many coordinates, and fixes the presence or
absence of a mark at each of finitely many vertices. These tests commute with
unions of pairs, making that operation continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Cardinals.MarkedCube

/-- A finite set of vertices with some vertices marked. -/
@[ext]
structure Point (I : Type) where
  /-- The finite set of vertices. -/
  support : Finset (I → Bool)
  /-- The marked vertices. -/
  marks : Finset (I → Bool)
  /-- Every marked vertex is present. -/
  sub : marks ⊆ support

variable {I : Type}

/-- Restrict a vertex to finitely many coordinates. -/
def restrict (t : Finset I) (x : I → Bool) : (↥t → Bool) := fun i ↦ x i.val

open Classical in
/-- The image of a finite set of vertices on a finite set of coordinates. -/
def trace (t : Finset I) (S : Finset (I → Bool)) := S.image (restrict t)

/-- All points matching the prescribed support projection and marking tests. -/
def basic (p : Point I) (t : Finset I) (F : Finset (I → Bool)) :=
  {q : Point I | trace t p.support = trace t q.support ∧
    ∀ x ∈ F, x ∈ p.marks ↔ x ∈ q.marks}

theorem mem_basic (p : Point I) (t : Finset I) (F : Finset (I → Bool)) : p ∈ basic p t F :=
  ⟨rfl, fun _ _ ↦ Iff.rfl⟩

private theorem trace_mono {S T : Finset (I → Bool)} {t u : Finset I} (ht : t ⊆ u)
    (h : trace u S = trace u T) : trace t S = trace t T := by
  classical
  let f : (↥u → Bool) → (↥t → Bool) := fun a i ↦ a ⟨i.val, ht i.property⟩
  have hh := congrArg (Finset.image f) h
  simp only [trace, Finset.image_image] at hh
  exact hh

theorem basic_mono {p : Point I} {t u : Finset I} {F G : Finset (I → Bool)}
    (ht : t ⊆ u) (hF : F ⊆ G) : basic p u G ⊆ basic p t F :=
  fun _ h ↦ ⟨trace_mono ht h.1, fun x hx ↦ h.2 x (hF hx)⟩

instance : TopologicalSpace (Point I) where
  IsOpen U := ∀ p ∈ U, ∃ t F, basic p t F ⊆ U
  isOpen_univ _ _ := ⟨∅, ∅, subset_univ _⟩
  isOpen_inter _ _ h₁ h₂ p hp := by
    classical
    obtain ⟨t, F, h⟩ := h₁ p hp.1
    obtain ⟨u, G, k⟩ := h₂ p hp.2
    exact ⟨t ∪ u, F ∪ G, fun _ hx ↦
      ⟨h (basic_mono Finset.subset_union_left Finset.subset_union_left hx),
        k (basic_mono Finset.subset_union_right Finset.subset_union_right hx)⟩⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨U, hU, hpU⟩ := mem_sUnion.mp hp
    obtain ⟨t, F, h⟩ := hS U hU p hpU
    exact ⟨t, F, h.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set (Point I)} :
    IsOpen U ↔ ∀ p ∈ U, ∃ t F, basic p t F ⊆ U := Iff.rfl

theorem isOpen_basic (p : Point I) (t : Finset I) (F : Finset (I → Bool)) :
    IsOpen (basic p t F) := by
  refine isOpen_iff.mpr fun q hq ↦ ⟨t, F, fun r hr ↦ ?_⟩
  exact ⟨hq.1.trans hr.1, fun x hx ↦ (hq.2 x hx).trans (hr.2 x hx)⟩

open Classical in
/-- Unite the supports and the markings separately. -/
def join (p q : Point I) : Point I :=
  ⟨p.support ∪ q.support, p.marks ∪ q.marks, Finset.union_subset_union p.sub q.sub⟩

open Classical in
@[simp] theorem join_support (p q : Point I) : (join p q).support = p.support ∪ q.support :=
  rfl

open Classical in
@[simp] theorem join_marks (p q : Point I) : (join p q).marks = p.marks ∪ q.marks :=
  rfl

/-- The union of marked pairs varies continuously with both arguments. -/
theorem continuous_join : Continuous (fun x : Point I × Point I ↦ join x.1 x.2) := by
  classical
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_forall_mem_open.mpr ?_
  rintro ⟨p, q⟩ hpq
  obtain ⟨t, F, h⟩ := isOpen_iff.mp hU (join p q) hpq
  refine ⟨basic p t F ×ˢ basic q t F, ?_, (isOpen_basic p t F).prod (isOpen_basic q t F),
    mem_basic .., mem_basic ..⟩
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  apply h
  refine ⟨?_, fun x hx ↦ ?_⟩
  · simp only [join_support, trace, Finset.image_union]
    exact congrArg₂ (· ∪ ·) ha.1 hb.1
  · simp only [join_marks, Finset.mem_union]
    exact or_congr (ha.2 x hx) (hb.2 x hx)

assert_standard_axioms continuous_join

end TopologyByExample.Cardinals.MarkedCube

end
end _Consolidated_001

-- Source: TopologyByExample.Cardinals.LargePowerMarkedCompact
section _Consolidated_002

/-!
# Compact layers of marked finite subsets

The points with singleton support form a compact subspace. Open sets covering
the unmarked points yield a cover of the binary cube by cylinders. A finite
selection of these covers all but finitely many of the marked points as well.
Continuity of union now gives a countable compact cover of the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Cardinals.MarkedCube

variable {I : Type}

private def plain (x : I → Bool) : Point I := ⟨{x}, ∅, Finset.empty_subset _⟩

private def flagged (x : I → Bool) : Point I := ⟨{x}, {x}, Finset.Subset.refl _⟩

private def singles (I : Type) : Set (Point I) := range plain ∪ range flagged

private theorem isCompact_singles (I : Type) : IsCompact (singles I) := by
  classical
  refine isCompact_iff_finite_subcover.mpr ?_
  intro ι U hU hcov
  have hplain (x : I → Bool) : ∃ i, plain x ∈ U i :=
    mem_iUnion.mp (hcov (Or.inl (mem_range_self x)))
  have hflag (x : I → Bool) : ∃ i, flagged x ∈ U i :=
    mem_iUnion.mp (hcov (Or.inr (mem_range_self x)))
  choose u hu using hplain
  choose v hv using hflag
  choose t F htest using fun x ↦ isOpen_iff.mp (hU (u x)) (plain x) (hu x)
  let C (x : I → Bool) := {y | restrict (t x) x = restrict (t x) y}
  have hopen (x : I → Bool) : IsOpen (C x) := by
    have hc : Continuous (restrict (t x)) := continuous_pi fun i ↦ continuous_apply i.val
    have heq : C x = restrict (t x) ⁻¹' {restrict (t x) x} := by
      ext y
      simp [C, eq_comm]
    rw [heq]
    exact (isOpen_discrete _).preimage hc
  have hcover : (univ : Set (I → Bool)) ⊆ ⋃ x, C x := fun y _ ↦ mem_iUnion.mpr ⟨y, rfl⟩
  obtain ⟨A, hA⟩ := isCompact_univ.elim_finite_subcover C hopen hcover
  let B := A.biUnion F
  refine ⟨A.image u ∪ B.image v, ?_⟩
  rintro _ (⟨y, rfl⟩ | ⟨y, rfl⟩)
  · obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (hA (mem_univ y))
    refine mem_iUnion₂.mpr ⟨u x, Finset.mem_union_left _ (Finset.mem_image_of_mem u hx),
      htest x ?_⟩
    exact ⟨by simpa [plain, trace] using (show restrict (t x) x = restrict (t x) y from hxy),
      fun _ _ ↦ Iff.rfl⟩
  · by_cases hy : y ∈ B
    · exact mem_iUnion₂.mpr ⟨v y, Finset.mem_union_right _ (Finset.mem_image_of_mem v hy), hv y⟩
    obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (hA (mem_univ y))
    refine mem_iUnion₂.mpr ⟨u x, Finset.mem_union_left _ (Finset.mem_image_of_mem u hx),
      htest x ?_⟩
    refine ⟨by simpa [plain, flagged, trace] using
      (show restrict (t x) x = restrict (t x) y from hxy), fun z hz ↦ ?_⟩
    have hne : z ≠ y := fun h ↦ hy (Finset.mem_biUnion.mpr ⟨x, hx, h ▸ hz⟩)
    simp [plain, flagged, hne]

private def stages (I : Type) : ℕ → Set (Point I)
  | 0 => {⟨∅, ∅, Finset.empty_subset _⟩}
  | n + 1 => (fun p : Point I × Point I ↦ join p.1 p.2) '' (stages I n ×ˢ singles I)

private theorem isCompact_stages (I : Type) (n : ℕ) : IsCompact (stages I n) := by
  induction n with
  | zero => exact isCompact_singleton
  | succ n ih => exact (ih.prod (isCompact_singles I)).image continuous_join

private theorem mem_stages (S R : Finset (I → Bool)) (h : R ⊆ S) :
    ∃ n, (⟨S, R, h⟩ : Point I) ∈ stages I n := by
  classical
  induction S using Finset.induction_on generalizing R with
  | empty =>
    obtain rfl := Finset.subset_empty.mp h
    exact ⟨0, rfl⟩
  | @insert x S hx ih =>
    have hsub : R.erase x ⊆ S := by
      intro y hy
      obtain ⟨hne, hyR⟩ := Finset.mem_erase.mp hy
      exact (Finset.mem_insert.mp (h hyR)).resolve_left hne
    obtain ⟨n, hn⟩ := ih (R.erase x) hsub
    let p : Point I := ⟨S, R.erase x, hsub⟩
    by_cases hR : x ∈ R
    · refine ⟨n + 1, (p, flagged x), ⟨hn, Or.inr (mem_range_self x)⟩, ?_⟩
      apply Point.ext <;> simp [p, flagged, Finset.insert_erase hR]
    · refine ⟨n + 1, (p, plain x), ⟨hn, Or.inl (mem_range_self x)⟩, ?_⟩
      apply Point.ext <;> simp [p, plain, Finset.erase_eq_of_notMem hR]

/-- Each point is a finite union of marked or unmarked singletons. -/
theorem sigmaCompactSpace (I : Type) : SigmaCompactSpace (Point I) := by
  refine ⟨⟨stages I, isCompact_stages I, eq_univ_of_forall ?_⟩⟩
  rintro ⟨S, R, h⟩
  exact mem_iUnion.mpr (mem_stages S R h)

/-- The space of marked finite sets is Lindelöf. -/
theorem lindelof_eq (I : Type) : lindelofDegree (Point I) = ℵ₀ := by
  let _ := sigmaCompactSpace I
  exact lindelofDegree_eq_aleph0_iff.mpr inferInstance

assert_standard_axioms lindelof_eq

end TopologyByExample.Cardinals.MarkedCube

end
end _Consolidated_002

-- Source: TopologyByExample.Cardinals.LargePowerMarkedBounds
section _Consolidated_003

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

end
end _Consolidated_003

-- Source: TopologyByExample.Cardinals.LargePowerMarkedVec
section _Consolidated_004

/-!
# Lindelöf spaces of prescribed high density

Restricting the allowed marks to any subset of a binary cube gives a closed
subspace. The support itself may be restricted to a closed set in the cube.
A Fort summand gives the desired lower bounds for cellularity and character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Cardinals.MarkedCube

variable {I : Type} {B A : Set (I → Bool)}

/-- A forbidden mark can be witnessed by a single test. A support meeting the
open complement of B can be detected by a single finite projection. -/
theorem isClosed_carrier (hB : IsClosed B) (A : Set (I → Bool)) :
    IsClosed (carrier B A) := by
  classical
  refine isOpen_compl_iff.mp (isOpen_iff.mpr fun p hp ↦ ?_)
  change ¬ ((↑p.support : Set (I → Bool)) ⊆ B ∧ (↑p.marks : Set (I → Bool)) ⊆ A) at hp
  by_cases h : (↑p.support : Set (I → Bool)) ⊆ B
  · obtain ⟨x, hx, hxa⟩ := not_subset.mp (fun k ↦ hp ⟨h, k⟩)
    refine ⟨∅, {x}, fun q hq hmem ↦ hxa (hmem.2 ?_)⟩
    exact (hq.2 x (Finset.mem_singleton_self _)).mp hx
  obtain ⟨x, hx, hxb⟩ := not_subset.mp h
  obtain ⟨t, V, hv, hs⟩ := isOpen_pi_iff.mp hB.isOpen_compl x hxb
  refine ⟨t, ∅, fun q hq hmem ↦ ?_⟩
  have hm : restrict t x ∈ trace t q.support := by
    rw [← hq.1]
    exact Finset.mem_image_of_mem _ hx
  obtain ⟨y, hy, he⟩ := Finset.mem_image.mp hm
  have hn : y ∈ Bᶜ := hs fun i hi ↦ by
    rw [show y i = x i from congrFun he ⟨i, hi⟩]
    exact (hv i hi).2
  exact hn (hmem.1 hy)

/-- The Classic Six for marked pairs over any Lindelöf carrier, with a Fort
summand bringing both cellularity and character up to the width of the cube. -/
theorem vec [Infinite I] (hIA : #I ≤ #A) (hAB : A ⊆ B)
    (hL : LindelofSpace (carrier B A)) :
    classicSixVec (carrier B A ⊕ FortCard #I) = ![#I, #A, #A, ℵ₀, #I, #B] := by
  have hI := aleph0_le_mk I
  have hIB := hIA.trans (mk_le_mk_of_subset hAB)
  have : Infinite B := aleph0_le_mk_iff.mp (hI.trans hIB)
  have hw := weight_le B A hIA
  have hd := le_density hAB
  have hD := le_antisymm ((density_le_weight _).trans hw) hd
  have hW := le_antisymm hw (hd.trans (density_le_weight _))
  ext i
  fin_cases i <;> simp [classicSixVec, cellularity_sum, density_sum, weight_sum, lindelofDegree_sum,
    character_sum, card_sum, FortCard.cellularity_eq hI, FortCard.density_eq hI,
    FortCard.weight_eq hI, FortCard.lindelofDegree_eq, FortCard.character_eq hI,
    FortCard.card_eq hI, max_eq_right (cellularity_le B A), hD, hW,
    lindelofDegree_eq_aleph0_iff.mpr hL, max_eq_right (character_le B A), card_eq B A,
    max_eq_left hIA, max_eq_left hIB]

/-- For every intermediate cardinal we can restrict the marks to exactly that
many vertices, prescribing both density and weight. -/
theorem exists_vec_of_le {κ μ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hκμ : κ ≤ μ) (hμ : μ ≤ 2 ^ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, μ, μ, ℵ₀, κ, 2 ^ κ] := by
  have : Infinite κ.out := aleph0_le_mk_iff.mp (hκ.trans_eq (mk_out κ).symm)
  have hm : #(κ.out → Bool) = 2 ^ κ := by rw [mk_arrow, lift_id, lift_id, mk_bool, mk_out]
  obtain ⟨A, hA⟩ := le_mk_iff_exists_set.mp (hμ.trans_eq hm.symm)
  have hi : #κ.out ≤ #A := by rw [mk_out, hA]; exact hκμ
  have : LindelofSpace (Point κ.out) := lindelofDegree_eq_aleph0_iff.mp (lindelof_eq κ.out)
  have hl := isLindelof_iff_lindelofSpace.mp (isClosed_carrier isClosed_univ A).isLindelof
  have hv := vec hi (subset_univ A) hl
  have : Infinite (FortCard #κ.out) := FortCard.infinite (aleph0_le_mk _)
  refine ⟨carrier univ A ⊕ FortCard #κ.out, inferInstance, inferInstance, inferInstance, ?_⟩
  rw [hv, mk_univ, hm, hA, mk_out]

/-- A Lindelöf Hausdorff space with character and cellularity κ and maximal
possible size, density and weight at this character. -/
theorem exists_vec {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![κ, 2 ^ κ, 2 ^ κ, ℵ₀, κ, 2 ^ κ] :=
  exists_vec_of_le hκ (Cardinal.cantor κ).le le_rfl

assert_standard_axioms vec
assert_standard_axioms exists_vec_of_le
assert_standard_axioms exists_vec

end TopologyByExample.Cardinals.MarkedCube

end
end _Consolidated_004
