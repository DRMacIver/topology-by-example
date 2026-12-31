/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle013
public import TopologyByExample.Spaces.WideDiscreteBounds
public import TopologyByExample.Theorems.PseudoIntersectionCompactness
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Small selections for matrix spaces with Fréchet–Urysohn powers

A matrix plan specifies an ideal and two amalgamation properties. The
ideal is tall because disjoint infinite rows can be amalgamated inside it.
We use a diagonal subsequence to fit countably many coordinate ranges
into the ideal simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal Function Filter

namespace TopologyByExample.Alpha.PowerMatrices

open TopologyByExample.Alpha.Matrix CardinalCharacteristics

variable (p : Plan)

private theorem countable_lt : ℵ₀ < pseudoIntersectionNumber :=
  aleph0_lt_aleph_one.trans_le aleph_one_le_pseudoIntersectionNumber

private theorem countable_union {I : Type} (hi : #I < pseudoIntersectionNumber) :
    #(ℕ × I) < pseudoIntersectionNumber := by
  rw [mk_prod, lift_id, lift_id, mk_nat]
  exact mul_lt_of_lt countable_lt.le countable_lt hi

private theorem add_countable {I K : Type} [Countable K] (hi : #I < pseudoIntersectionNumber) :
    #(I ⊕ K) < pseudoIntersectionNumber := by
  rw [mk_sum, lift_id, lift_id]
  exact add_lt_of_lt countable_lt.le hi ((show #K ≤ ℵ₀ from mk_le_aleph0).trans_lt countable_lt)

private theorem small_finite {A : Set D} (ha : A.Finite) : p.small A := by
  apply p.mono _ (finite_union p p.rows (ha.image Prod.fst))
  exact fun z hz ↦ mem_iUnion₂.mpr ⟨z.1, mem_image_of_mem _ hz, rfl⟩

/-- Every infinite set has an infinite subset in the bounding ideal. -/
private theorem tall {A : Set D} (ha : A.Infinite) : ∃ B ⊆ A, B.Infinite ∧ p.small B := by
  let e := ha.natEmbedding _
  let f (n : ℕ) := (e n).val
  have hi : Injective f := Subtype.val_injective.comp e.injective
  let s i := range fun j ↦ f (Nat.pair i j)
  have he : Eligible p.yes s := by
    refine ⟨fun i ↦ infinite_range_of_injective fun _ _ h ↦ (Nat.pair_eq_pair.mp (hi h)).2,
      fun _ _ _ h ↦ disjoint_left.mpr ?_⟩
    rintro _ ⟨j, rfl⟩ ⟨k, hk⟩
    exact h (Nat.pair_eq_pair.mp (hi hk.symm)).1
  obtain ⟨B, hb, hb', hs, -⟩ := p.thin s he
  refine ⟨B, hb.trans (iUnion_subset fun i ↦ ?_), hb', hs⟩
  rintro _ ⟨j, rfl⟩
  exact (e _).property

private theorem thin_image (f : ℕ → D) (A : Set ℕ) (ha : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ p.small (f '' B) := by
  by_cases h : (f '' A).Finite
  · exact ⟨A, Subset.rfl, ha, small_finite p h⟩
  obtain ⟨B, hb, hi, hs⟩ := tall p h
  refine ⟨A ∩ f ⁻¹' B, inter_subset_left, ?_, p.mono (image_subset_iff.mpr inter_subset_right) hs⟩
  intro hf
  apply hi
  apply (hf.image f).subset
  intro y hy
  obtain ⟨x, hx, rfl⟩ := hb hy
  exact ⟨x, ⟨hx, hy⟩, rfl⟩

/-- One common increasing-to-infinity reindexing puts every coordinate
range of a sequence in the ideal. -/
theorem thin_coordinates (f : ℕ → ℕ → D) :
    ∃ φ : ℕ → ℕ, Tendsto φ atTop atTop ∧
      ∀ i, p.small (range fun n ↦ f (φ n) i) := by
  classical
  let step (i : ℕ) (A : {S : Set ℕ // S.Infinite}) : {S : Set ℕ // S.Infinite} :=
    ⟨(thin_image p (fun n ↦ f n i) A.val A.property).choose,
      (thin_image p (fun n ↦ f n i) A.val A.property).choose_spec.2.1⟩
  let U (n : ℕ) := Nat.rec (motive := fun _ ↦ {S : Set ℕ // S.Infinite})
    ⟨univ, infinite_univ⟩ step n
  have hm : Antitone (fun i ↦ (U i).val) :=
    antitone_nat_of_succ_le fun i ↦
      (thin_image p (fun n ↦ f n i) (U i).val (U i).property).choose_spec.1
  choose φ hp hφ using fun n ↦ ((U n).property.exists_gt n)
  refine ⟨φ, tendsto_atTop_mono (fun n ↦ (hφ n).le) tendsto_id, fun i ↦ ?_⟩
  have hs : p.small ((fun n ↦ f n i) '' (U (i + 1)).val) :=
    (thin_image p (fun n ↦ f n i) (U i).val (U i).property).choose_spec.2.2
  apply p.mono _ (p.union hs (small_finite p ((finite_Iic i).image fun n ↦ f (φ n) i)))
  rintro _ ⟨n, rfl⟩
  rcases le_or_gt n i with hn | hn
  · exact .inr ⟨n, hn, rfl⟩
  exact .inl ⟨φ n, hm hn (hp n), rfl⟩

/-- One new test can rule out a prescribed set outside the ideal while
preserving fewer than 𝔭 previous choices. -/
private theorem forbid {I : Type} (hi : #I < pseudoIntersectionNumber)
    (F : I → Set D) (hf : ∀ i, p.small (F i)) {A : Set D} (ha : ¬p.small A) :
    ∃ B, (A ∩ B).Infinite ∧ (∀ n, (row n ∩ B).Finite) ∧ ∀ i, (F i ∩ B).Finite := by
  let G : I ⊕ ℕ → Set D := Sum.elim F row
  have hg (j) : p.small (G j) := by cases j with
    | inl i => exact hf i
    | inr n => exact p.rows n
  have test (J : Finset (I ⊕ ℕ)) : ∃ z : A, ∀ j ∈ J, z.val ∉ G j := by
    have hs : p.small (⋃ j ∈ J, G j) := by
      classical
      induction J using Finset.induction_on with
      | empty => simpa using Matrix.empty p
      | insert j J _ ih => simpa using p.union (hg j) ih
    obtain ⟨z, hz, hn⟩ := not_subset.mp (show ¬A ⊆ ⋃ j ∈ J, G j from fun h ↦ ha (p.mono h hs))
    exact ⟨⟨z, hz⟩, fun j hj h ↦ hn (mem_iUnion₂.mpr ⟨j, hj, h⟩)⟩
  obtain ⟨u, hu⟩ := exists_eventually_of_lt_pseudoIntersectionNumber (add_countable hi)
    (fun j (z : A) ↦ z.val ∉ G j) test
  let f (n) := (u n).val
  have ho (j) : (G j ∩ range f).Finite := by
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hu j)
    apply ((finite_Iio N).image f).subset
    rintro _ ⟨hz, n, rfl⟩
    exact ⟨n, show n < N from lt_of_not_ge fun hn ↦ hN n hn hz, rfl⟩
  refine ⟨range f, ?_, fun n ↦ ho (.inr n), fun i ↦ ho (.inl i)⟩
  intro h
  have hb : range f ⊆ A := range_subset_iff.mpr fun _ ↦ (u _).property
  have hs : (range f).Finite := h.subset (subset_inter hb Subset.rfl)
  obtain ⟨n, hn⟩ := ((hs.image Prod.fst).eventually_all.mpr
    fun i _ ↦ hu (.inr i)).exists
  exact hn (f n).1 (mem_image_of_mem _ (mem_range_self n)) rfl

/-- Thin an array simultaneously against the old tests before invoking
the prescribed amalgamation property of the ideal. -/
private theorem permit {I : Type} (hi : #I < pseudoIntersectionNumber) (F : I → Set D)
    {s : ℕ → Set D} (he : Eligible p.yes s) (hF : ∀ n i, (s n ∩ F i).Finite) :
    ∃ A ⊆ ⋃ n, s n, A.Infinite ∧ p.small A ∧ Captures s A p.yes ∧
      ∀ i, (A ∩ F i).Finite := by
  obtain ⟨U, -, hu, hf⟩ := WideDiscrete.thin (s := s) (fun _ ↦ to_countable _)
    (fun i ↦ (F i)ᶜ) (fun i n ↦ by simpa only [sdiff_compl] using hF n i)
    (hi.trans_le pseudoIntersectionNumber_le_boundingNumber)
  let t n := s n ∩ U
  have hm (n) : t n ⊆ s n := inter_subset_left
  have ht (n) : (s n \ t n).Finite := (hu n).subset fun _ h ↦
    ⟨h.1, fun hz ↦ h.2 ⟨h.1, hz⟩⟩
  have hel : Eligible p.yes t :=
    ⟨fun n hn ↦ (he.1 n) (.of_sdiff (ht n) hn),
      fun h _ _ hij ↦ (he.2 h hij).mono (hm _) (hm _)⟩
  obtain ⟨A, ha, hA, hs, hc⟩ := p.thin t hel
  refine ⟨A, ha.trans (iUnion_mono hm), hA, hs, Matrix.lifts hm ht hc, fun i ↦ ?_⟩
  have hh : (U ∩ F i).Finite := by simpa only [sdiff_compl] using hf i
  exact hh.subset (inter_subset_inter (ha.trans (iUnion_subset fun _ ↦ inter_subset_right))
    Subset.rfl)

end TopologyByExample.Alpha.PowerMatrices
