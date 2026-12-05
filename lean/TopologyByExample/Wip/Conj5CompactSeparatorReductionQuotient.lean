/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.Conj5CompactSeparatorReductionMaps

/-!
# Collapsing finitely many compact countable sets

The quotient identifying each member of a finite disjoint family of compact
countable sets satisfies the closed-map hypotheses for preservation of
biconnectedness and total disconnectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5CompactCollapse

variable {X ι : Type*} (K : ι → Set X)
    (hd : Pairwise fun i j ↦ Disjoint (K i) (K j))

/-- The equivalence relation collapsing each of a disjoint family of sets. -/
def collapseSetoid : Setoid X where
  r x y := x = y ∨ ∃ i, x ∈ K i ∧ y ∈ K i
  iseqv := by
    refine ⟨fun x ↦ Or.inl rfl, ?_, ?_⟩
    · rintro x y (h | ⟨i, hx, hy⟩)
      · exact Or.inl h.symm
      · exact Or.inr ⟨i, hy, hx⟩
    · rintro x y z (rfl | ⟨i, hx, hy⟩) hyz
      · exact hyz
      · rcases hyz with rfl | ⟨j, hyj, hz⟩
        · exact Or.inr ⟨i, hx, hy⟩
        · by_cases hij : i = j
          · subst j
            exact Or.inr ⟨i, hx, hz⟩
          · exact (disjoint_left.mp (hd hij) hy hyj).elim

/-- The space obtained by collapsing a disjoint family of sets. -/
abbrev Space := Quotient (collapseSetoid K hd)

/-- The canonical map to the finite-collapse quotient. -/
def map (x : X) : Space K hd := Quotient.mk _ x

/-- Equality of quotient points is equality or membership in the same cell. -/
theorem map_eq_map_iff {x y : X} :
    map K hd x = map K hd y ↔ x = y ∨ ∃ i, x ∈ K i ∧ y ∈ K i :=
  Quotient.eq

/-- The finite-collapse map is surjective. -/
theorem map_surjective : Function.Surjective (map K hd) := Quotient.mk_surjective

section Topological

variable [TopologicalSpace X]

/-- The finite-collapse map is continuous for the quotient topology. -/
theorem continuous_map : Continuous (map K hd) := continuous_quotient_mk'

/-- The canonical map carries the quotient topology. -/
theorem isQuotientMap_map : IsQuotientMap (map K hd) := isQuotientMap_quotient_mk'

omit [TopologicalSpace X] in
open Classical in
private theorem preimage_image (C : Set X) :
    map K hd ⁻¹' (map K hd '' C) =
      C ∪ ⋃ i, if (K i ∩ C).Nonempty then K i else ∅ := by
  classical
  ext x
  constructor
  · rintro ⟨y, hyC, hyx⟩
    rcases (map_eq_map_iff K hd).mp hyx with rfl | ⟨i, hyK, hxK⟩
    · exact Or.inl hyC
    · right
      exact mem_iUnion.mpr ⟨i, by simp [show (K i ∩ C).Nonempty from ⟨y, hyK, hyC⟩,
        hxK]⟩
  · rintro (hxC | hx)
    · exact ⟨x, hxC, rfl⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      by_cases hne : (K i ∩ C).Nonempty
      · obtain ⟨y, hyK, hyC⟩ := hne
        exact ⟨y, hyC, (map_eq_map_iff K hd).mpr
          (Or.inr ⟨i, hyK, by
            simpa [show (K i ∩ C).Nonempty from ⟨y, hyK, hyC⟩] using hi⟩)⟩
      · simp [hne] at hi

/-- A finite collapse of closed sets is a closed map. -/
theorem isClosedMap_map [Finite ι] (hK : ∀ i, IsClosed (K i)) :
    IsClosedMap (map K hd) := by
  classical
  intro C hC
  apply (isQuotientMap_map K hd).isClosed_preimage.mp
  rw [preimage_image K hd]
  exact hC.union (isClosed_iUnion_of_finite fun i ↦ by
    split_ifs
    · exact hK i
    · exact isClosed_empty)

/-- The finite-collapse quotient of a T₁ space is T₁ when its cells are closed. -/
theorem t1Space [T1Space X] [Finite ι] (hK : ∀ i, IsClosed (K i)) :
    T1Space (Space K hd) := by
  refine ⟨fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := map_surjective K hd y
  simpa using isClosedMap_map K hd hK {x} isClosed_singleton

omit [TopologicalSpace X] in
open Classical in
private theorem fiber_eq (x : X) :
    map K hd ⁻¹' {map K hd x} = {x} ∪ ⋃ i, if x ∈ K i then K i else ∅ := by
  classical
  ext y
  simp only [mem_preimage, mem_singleton_iff, map_eq_map_iff, mem_union, mem_iUnion]
  constructor
  · rintro (h | ⟨i, hy, hx⟩)
    · exact Or.inl h
    · exact Or.inr ⟨i, by simp [hx, hy]⟩
  · rintro (h | ⟨i, hi⟩)
    · exact Or.inl h
    · by_cases hx : x ∈ K i
      · exact Or.inr ⟨i, by simpa [hx] using hi, hx⟩
      · simp [hx] at hi

/-- All fibers of a finite compact collapse are compact. -/
theorem isCompact_fiber [Finite ι] (hK : ∀ i, IsCompact (K i)) (y : Space K hd) :
    IsCompact (map K hd ⁻¹' {y}) := by
  classical
  obtain ⟨x, rfl⟩ := map_surjective K hd y
  rw [fiber_eq K hd]
  exact isCompact_singleton.union (isCompact_iUnion fun i ↦ by
    split_ifs
    · exact hK i
    · exact isCompact_empty)

omit [TopologicalSpace X] in
/-- All fibers of a finite countable collapse are countable. -/
theorem countable_fiber [Finite ι] (hK : ∀ i, (K i).Countable) (y : Space K hd) :
    (map K hd ⁻¹' {y}).Countable := by
  classical
  obtain ⟨x, rfl⟩ := map_surjective K hd y
  rw [fiber_eq K hd]
  exact (countable_singleton x).union (countable_iUnion fun i ↦ by
    split_ifs
    · exact hK i
    · exact countable_empty)

end Topological

/-- The images of the collapsed cells form the finite exceptional set. -/
def exceptional : Set (Space K hd) := ⋃ i, map K hd '' K i

/-- The exceptional image set of a finite collapse is finite. -/
theorem finite_exceptional [Finite ι] : (exceptional K hd).Finite := by
  apply Set.finite_iUnion
  intro i
  apply Set.Subsingleton.finite
  rintro y ⟨x, hx, rfl⟩ z ⟨w, hw, rfl⟩
  exact (map_eq_map_iff K hd).mpr (Or.inr ⟨i, hx, hw⟩)

/-- Fibers outside the exceptional image set have at most one point. -/
theorem subsingleton_fiber_of_not_mem {y : Space K hd} (hy : y ∉ exceptional K hd) :
    (map K hd ⁻¹' {y}).Subsingleton := by
  intro x hx z hz
  rcases (map_eq_map_iff K hd).mp (hx.trans hz.symm) with heq | ⟨i, hxi, _⟩
  · exact heq
  · exact (hy (mem_iUnion.mpr ⟨i, ⟨x, hxi, hx⟩⟩)).elim

/-- A cell containing a point is exactly the fiber over that point's image. -/
theorem preimage_singleton_map {i : ι} {x : X} (hx : x ∈ K i) :
    map K hd ⁻¹' {map K hd x} = K i := by
  ext z
  constructor
  · intro hz
    rcases (map_eq_map_iff K hd).mp hz with rfl | ⟨j, hzj, hxj⟩
    · exact hx
    · by_cases hij : i = j
      · simpa [← hij] using hzj
      · exact (disjoint_left.mp (hd hij) hx hxj).elim
  · intro hz
    exact (map_eq_map_iff K hd).mpr (Or.inr ⟨i, hz, hx⟩)

/-- The exceptional image set has precisely the collapsed cells as preimage. -/
theorem preimage_exceptional : map K hd ⁻¹' exceptional K hd = ⋃ i, K i := by
  ext x
  constructor
  · intro hx
    obtain ⟨i, z, hz, hzx⟩ := mem_iUnion.mp hx
    refine mem_iUnion.mpr ⟨i, ?_⟩
    have hmem : x ∈ map K hd ⁻¹' {map K hd z} := hzx.symm
    rwa [preimage_singleton_map K hd hz] at hmem
  · intro hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨i, ⟨x, hi, rfl⟩⟩

/-- Finite compact countable collapses preserve biconnectedness. -/
theorem biconnectedSpace [MetricSpace X] [BiconnectedSpace X] [Finite ι]
    (hK : ∀ i, IsCompact (K i)) (hcount : ∀ i, (K i).Countable) :
    BiconnectedSpace (Space K hd) := by
  let : T1Space (Space K hd) := t1Space K hd (fun i ↦ (hK i).isClosed)
  exact biconnectedSpace_of_closed_surjective_of_finite_compact_countable_fibers
    (continuous_map K hd) (isClosedMap_map K hd (fun i ↦ (hK i).isClosed))
    (map_surjective K hd) (isCompact_fiber K hd hK) (countable_fiber K hd hcount)
    (finite_exceptional K hd) (fun _ hy ↦ subsingleton_fiber_of_not_mem K hd hy)

/-- Total disconnectedness is equivalent on a set and its inverse image under
a finite compact countable collapse. -/
theorem isTotallyDisconnected_preimage_iff [MetricSpace X] [Finite ι]
    (hK : ∀ i, IsCompact (K i)) (hcount : ∀ i, (K i).Countable)
    (A : Set (Space K hd)) :
    IsTotallyDisconnected (map K hd ⁻¹' A) ↔ IsTotallyDisconnected A := by
  let : T1Space (Space K hd) := t1Space K hd (fun i ↦ (hK i).isClosed)
  exact isTotallyDisconnected_preimage_iff_of_finite_compact_countable_fibers
    (continuous_map K hd) (isClosedMap_map K hd (fun i ↦ (hK i).isClosed))
    (map_surjective K hd) (isCompact_fiber K hd hK) (countable_fiber K hd hcount)
    (finite_exceptional K hd) (fun _ hy ↦ subsingleton_fiber_of_not_mem K hd hy) A

/-- Collapsing finitely many compact countable sets does not collapse a
nontrivial metrizable biconnected space to one point. -/
theorem nontrivial [MetricSpace X] [Nontrivial X] [BiconnectedSpace X] [Finite ι]
    (hK : ∀ i, IsCompact (K i)) (hcount : ∀ i, (K i).Countable) :
    Nontrivial (Space K hd) := by
  by_contra hn
  have hsub : Subsingleton (Space K hd) := not_nontrivial_iff_subsingleton.mp hn
  have htd : IsTotallyDisconnected (univ : Set (Space K hd)) :=
    fun _ _ _ ↦ @Set.subsingleton_of_subsingleton _ hsub _
  have htdX : IsTotallyDisconnected (univ : Set X) := by
    simpa using (isTotallyDisconnected_preimage_iff K hd hK hcount univ).mpr htd
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  exact hxy (htdX univ subset_rfl isPreconnected_univ (mem_univ x) (mem_univ y))

/-- A dispersion point in a finite-collapse quotient of a dispersion-free
metrizable biconnected space comes from a collapsed dispersion cell. -/
theorem exists_dispersion_cell_of_hasDispersionPoint
    [MetricSpace X] [BiconnectedSpace X]
    [Finite ι] (hnd : ¬HasDispersionPoint X)
    (hK : ∀ i, IsCompact (K i)) (hcount : ∀ i, (K i).Countable)
    (hhas : HasDispersionPoint (Space K hd)) :
    ∃ i, IsTotallyDisconnected (K i)ᶜ := by
  classical
  obtain ⟨y, hy⟩ := hhas.exists_point
  have hyt : IsTotallyDisconnected (map K hd ⁻¹' {y})ᶜ := by
    simpa [preimage_compl] using
      (isTotallyDisconnected_preimage_iff K hd hK hcount ({y}ᶜ : Set (Space K hd))).mpr hy
  have hyD : y ∈ exceptional K hd := by
    by_contra hyD
    obtain ⟨x, hx⟩ := map_surjective K hd y
    have heq : map K hd ⁻¹' {y} = {x} := by
      apply (subsingleton_fiber_of_not_mem K hd hyD).eq_singleton_of_mem
      exact hx
    exact hnd ⟨x, heq ▸ hyt⟩
  obtain ⟨i, x, hx, hxy⟩ := mem_iUnion.mp hyD
  refine ⟨i, ?_⟩
  rw [← hxy, preimage_singleton_map K hd hx] at hyt
  exact hyt

include hd in
/-- If a finite disjoint union of compact countable cells is a dispersion set
in a dispersion-free metrizable biconnected space, some cell is a dispersion
set. -/
theorem exists_dispersion_cell [MetricSpace X] [Nontrivial X] [BiconnectedSpace X]
    [Finite ι] (hnd : ¬HasDispersionPoint X)
    (hK : ∀ i, IsCompact (K i)) (hcount : ∀ i, (K i).Countable)
    (htd : IsTotallyDisconnected (⋃ i, K i)ᶜ) :
    ∃ i, IsTotallyDisconnected (K i)ᶜ := by
  classical
  let : T1Space (Space K hd) := t1Space K hd (fun i ↦ (hK i).isClosed)
  let : BiconnectedSpace (Space K hd) := biconnectedSpace K hd hK hcount
  let : Nontrivial (Space K hd) := nontrivial K hd hK hcount
  have htdD : IsTotallyDisconnected (exceptional K hd)ᶜ := by
    apply (isTotallyDisconnected_preimage_iff K hd hK hcount _).mp
    simpa [preimage_compl, preimage_exceptional] using htd
  have hhas : HasDispersionPoint (Space K hd) := by
    by_contra hno
    exact not_isTotallyDisconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion
      hno (finite_exceptional K hd) htdD
  exact exists_dispersion_cell_of_hasDispersionPoint K hd hnd hK hcount hhas

end TopologyByExample.Conj5CompactCollapse
