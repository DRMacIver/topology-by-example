/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Optimal.Protection
public import TopologyByExample.Theorems.AlphaTriple.Display
public import TopologyByExample.Theorems.AlphaTriple.Raw
public import TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Axioms.SetTheoryFoundation
import all TopologyByExample.Theorems.AlphaTriple.Construct
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# A matrix for the three ideals

Ask for a transversal whenever the input rows lie in distinct fibres
whose labels form a member of the hit ideal. Ask for α₄ as well when
that ideal is tall. For the two stronger modes of capture, cofinite
amalgamation of traces lets us compute all row ideals directly from
the prescribed bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter TallIdeal

namespace TopologyByExample.Alpha.Triple.Scheduled

open TopologyByExample.Alpha.Matrix SetTheory Timing Forcing.RowBounds

variable {p : Ultrafilter ℕ} {B H T : Set (Set ℕ)} {J : Set (Set D)}

/-- On an infinite array we request all the indicated ordinary hits
and, for a tall hit ideal, at least one hit on infinitely many rows. -/
def Request (T : Set (Set ℕ)) (s : ℕ → Set D) (A : Set D) : Prop :=
  (Tall T → Captures s A .four) ∧ ∀ g : ℕ → ℕ, Injective g → range g ∈ T →
    (∀ n, s n ⊆ row (g n)) → ∀ n, (s n ∩ A).Nonempty

/-- In the non-tall case only the transversal requests need a nonempty solution. -/
theorem requirements (hp : IsPPointUltrafilter p) (hc : Nested B H T) (hb : B ≠ univ) :
    Requirements (Allowed p B H T) (Request T) := by
  refine ⟨fun h ha ↦ ha.mono hc h, Allowed.union hc, allowed_row hp hc, ?_⟩
  intro s hs U hU hu
  by_cases ht : Tall T
  · obtain ⟨A, ha, -, hi, hf, hw⟩ := Triple.feasible hp hc ht hb s hs U hU hu
    exact ⟨A, ha, hi, fun _ ↦ hf, fun g h h' he ↦ hw ⟨g, h, h', he⟩⟩
  by_cases hd : DistinctLabels T s
  · have hi (n) : (s n ∩ U).Infinite := by
      simpa only [_root_.sdiff_sdiff_right_self] using (hs n).sdiff (hu n)
    choose u he using fun n ↦ (hi n).nonempty
    exact ⟨range u, range_subset_iff.mpr fun n ↦ (he n).2,
      allowed_range hp hc hd u (fun n ↦ (he n).1), fun h ↦ (ht h).elim,
      fun _ _ _ _ n ↦ ⟨u n, (he n).1, mem_range_self n⟩⟩
  exact ⟨∅, empty_subset _, (allowed_row hp hc 0).mono hc (empty_subset _),
    fun h ↦ (ht h).elim, fun g h h' he ↦ (hd ⟨g, h, h', he⟩).elim⟩

/-- A P-point, nested bounds and a test family protecting their requests. -/
structure Solution (J : Set (Set D)) (p : Ultrafilter ℕ) (B H T : Set (Set ℕ)) : Prop where
  /-- The ultrafilter used for the cofinite bound. -/
  point : IsPPointUltrafilter p
  /-- The three ideals are nested. -/
  nested : Nested B H T
  /-- The protected arrays and the bound on all converging sets. -/
  tests : Protected (Allowed p B H T) (Request T) J

/-- Construct the test family for any proper cofinite bound. -/
theorem construct (h : Hypothesis) (hc : Nested B H T) (hb : B ≠ univ) :
    ∃ J p, Solution J p B H T := by
  obtain ⟨p, hp⟩ := SetTheory.existsPPointUltrafilter_of_dominatingNumber_eq_continuum
    h.dominatingNumber_eq_continuum
  obtain ⟨J, ht⟩ := (requirements hp hc hb).protect h
  exact ⟨J, p, hp, hc, ht⟩

namespace Solution

/-- The standard fibres give an array converging to the origin. -/
theorem rows (h : Solution J p B H T) : Rows (Raw.origin J) row :=
  Raw.rows J h.tests.rows

/-- Every converging set satisfies the three prescribed bounds. -/
theorem allowed (h : Solution J p B H T) {A} (ha : Converges (Raw.origin J) A) :
    Allowed p B H T A :=
  h.tests.bound ((Raw.converges J _).mp ha)

/-- On any converging array the scheduled selections solve all the requests. -/
theorem select (h : Solution J p B H T) {s} (hs : Rows (Raw.origin J) s) :
    ∃ A, Converges (Raw.origin J) A ∧ Request T s A := by
  obtain ⟨A, ha, hw⟩ := h.tests.select s (fun n ↦ (hs n).2.1)
    (fun n ↦ (Raw.converges J _).mp (hs n).2.2)
  exact ⟨A, (Raw.converges J _).mpr ha, hw⟩

/-- For a tall hit ideal the solution has α₄ at the origin. -/
theorem four (h : Solution J p B H T) (ht : Tall T) : Selects .four (Raw.origin J) := by
  intro s hs _
  obtain ⟨A, ha, hf, -⟩ := h.select hs
  exact Rows.solution hs ha (hf ht)

/-- Approximate the trace of an allowed set simultaneously in every row,
including rows on which the trace is finite. -/
theorem approximate (h : Solution J p B H T) {s} (hs : Rows (Raw.origin J) s)
    {A : Set D} (ha : Allowed p B H T A) :
    ∃ C, Converges (Raw.origin J) C ∧ ∀ n, ((s n ∩ A) \ C).Finite := by
  let t (n : ℕ) := s n ∩ A
  have ht (n) : Avoids J (t n) :=
    (Raw.converges J _).mp ((hs n).2.2.subset inter_subset_left)
  obtain ⟨C, hc, he⟩ := h.tests.merge t ht (ha.mono h.nested (iUnion_subset
    fun _ ↦ inter_subset_right))
  exact ⟨C, (Raw.converges J _).mpr hc, he⟩

/-- For cofinite and infinite capture the bounding ideal computes the entire row ideal. -/
theorem row_iff (h : Solution J p B H T) {s} (hs : Rows (Raw.origin J) s)
    {q : Portion} (hq : q ≠ .hit) {E : Set ℕ} :
    E ∈ rowIdeal q (Raw.origin J) s ↔
      ∃ A : Set D, Allowed p B H T A ∧ ∀ n ∈ E, q.Takes (s n) A := by
  constructor
  · rintro ⟨A, ha, ht⟩
    exact ⟨A, h.allowed ha, ht⟩
  rintro ⟨A, ha, ht⟩
  obtain ⟨C, hc, he⟩ := h.approximate hs ha
  refine ⟨C, hc, fun n hn ↦ ?_⟩
  cases q with
  | hit => exact (hq rfl).elim
  | cofinite =>
    have hf : (s n \ A).Finite := ht n hn
    apply (hf.union (he n)).subset
    intro z hz
    by_cases h : z ∈ A
    · exact .inr ⟨⟨hz.1, h⟩, hz.2⟩
    exact .inl ⟨hz.1, h⟩
  | infinite =>
    have hi : (s n ∩ A).Infinite := ht n hn
    apply (hi.sdiff (he n)).mono
    intro z hz
    exact ⟨hz.1.1, by_contra fun he ↦ hz.2 ⟨hz.1, he⟩⟩

/-- The prescribed cofinite ideal is realized by the standard array. -/
theorem cofinite (h : Solution J p B H T) : rowIdeal .cofinite (Raw.origin J) row = B := by
  have hc := h.nested
  apply Subset.antisymm
  · rintro L ⟨A, ha, ht⟩
    exact hc.cofinite.lower (fun i hi ↦ forced_large h.point (ht i hi)) (h.allowed ha).cofinite
  intro L hl
  have hu := hc.cofinite.lower (image_preimage_subset (Prod.fst : D → ℕ) L) hl
  have hm := hc.cofinite.lower (many_subset _) hu
  apply (h.row_iff h.rows (by nofun)).mpr
  refine ⟨Prod.fst ⁻¹' L, ⟨hc.cofinite.lower (large_subset h.point _) hm, hc.first hm,
    hc.second (hc.first hu)⟩, fun i hi ↦ ?_⟩
  exact (Portion.takes_self _ (row_infinite i)).mono
    fun z hz ↦ show z.1 ∈ L from (show z.1 = i from hz).symm ▸ hi

/-- Taking an infinite ultrafilter-small section realizes the infinite-hit ideal. -/
theorem infinite (h : Solution J p B H T) : rowIdeal .infinite (Raw.origin J) row = H := by
  have hc := h.nested
  apply Subset.antisymm
  · rintro L ⟨A, ha, ht⟩
    exact hc.infinite.lower (fun i hi ↦ mem_many.mpr (ht i hi)) (h.allowed ha).infinite
  intro L hl
  obtain ⟨W, -, hw, hp⟩ := exists_infinite_subset_notMem infinite_univ p
  let A := {z : D | z.1 ∈ L ∧ z.2 ∈ W}
  apply (h.row_iff h.rows (by nofun)).mpr
  refine ⟨A, of_no_large hc (hc.infinite.lower ?_ hl) ?_, fun i hi ↦ ?_⟩
  · rintro _ ⟨z, hz, rfl⟩
    exact hz.1
  · exact fun i e ↦ hp (mem_of_superset e fun _ h ↦ h.2)
  exact mem_many.mp (hw.mono fun _ ht ↦ ⟨hi, ht⟩)

/-- The transversal requirement gives ordinary hits on every member of T. -/
theorem hit (h : Solution J p B H T) : rowIdeal .hit (Raw.origin J) row = T := by
  apply Subset.antisymm
  · rintro L ⟨A, ha, ht⟩
    apply h.nested.hit.lower _ (h.allowed ha).hit
    intro i hi
    obtain ⟨z, hz, hm⟩ := ht i hi
    exact ⟨z, hm, hz⟩
  intro L hl
  by_cases hf : L.Finite
  · exact rowIdeal.finite h.rows hf
  have : Infinite L := Set.infinite_coe_iff.mpr hf
  obtain ⟨e⟩ : Nonempty (ℕ ≃ L) := nonempty_equiv_of_countable
  let g := Subtype.val ∘ (e : ℕ → L)
  have he : range g = L := by
    unfold g
    rw [range_comp, e.surjective.range_eq, image_univ, Subtype.range_val]
  obtain ⟨A, ha, -, hw⟩ := h.select (h.rows.reindex g)
  refine ⟨A, ha, fun i hi ↦ ?_⟩
  obtain ⟨n, rfl⟩ := he.symm.subset hi
  exact hw g (Subtype.val_injective.comp e.injective) (he.symm ▸ hl) (fun _ ↦ Subset.rfl) n

/-- The standard disjoint array displays the entire triple. -/
theorem displays (h : Solution J p B H T) : Displays (Raw.origin J) B H T :=
  ⟨row, h.rows, disjoint_rows, h.cofinite, h.infinite, h.hit⟩

end Solution

end TopologyByExample.Alpha.Triple.Scheduled
