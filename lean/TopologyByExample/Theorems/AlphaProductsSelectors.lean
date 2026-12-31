/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle013
public import TopologyByExample.Spaces.WideDiscreteBounds
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Incompatible selections for α₄

Assume 𝔟 = 𝔠. On two copies of the countable matrix we arrange that each
side admits the selections for α₄ while any selection meeting infinitely many
standard rows in one point each must fail on at least one side. At each
stage only fewer than 𝔟 earlier choices on the opposite side have to be
avoided. A marked column also witnesses failure of sequentiality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.Alpha.Crossed

open TopologyByExample.Alpha.Matrix CardinalCharacteristics

/-- A set that can test convergence along the standard rows. -/
def RowFinite (A : Set D) : Prop := ∀ i, (row i ∩ A).Finite

/-- Two families of tests, one for each copy of the matrix. -/
structure Pair where
  /-- Tests on each side. A set passes when it meets each test only finitely. -/
  tests : Bool → Set (Set D)
  /-- The rows pass every test on either side. -/
  rows : ∀ i n, Avoids (tests i) (row n)
  /-- Each side admits the selections required for α₄. -/
  select : ∀ i (s : ℕ → Set D), (∀ n, (s n).Infinite) → (∀ n, Avoids (tests i) (s n)) →
    ∃ A ⊆ ⋃ n, s n, A.Infinite ∧ Avoids (tests i) A ∧ Captures s A .four
  /-- The two sides admit no simultaneous infinite row-finite selection. -/
  separate : ∀ A, RowFinite A → Avoids (tests false) A → Avoids (tests true) A → A.Finite
  /-- A row-finite set that meets all intersections of the two neighbourhoods. -/
  witness : ∃ E, RowFinite E ∧ (0, 0) ∉ E ∧ ∀ U V,
    (∀ A, Avoids (tests false) A → (A \ U).Finite) →
    (∀ A, Avoids (tests true) A → (A \ V).Finite) → ∃ z ∈ E, z ∈ U ∧ z ∈ V

/-- Disjoint infinite blocks in the marked column. -/
private def block (n : ℕ) : Set D := range fun k ↦ (Nat.pair n k, 1)

private theorem column : RowFinite (⋃ n, block n) := by
  intro i
  refine (finite_singleton (i, 1)).subset fun z hz ↦ ?_
  obtain ⟨n, k, he⟩ := mem_iUnion.mp hz.2
  exact Prod.ext hz.1 (show z.2 = 1 by rw [← he])

private def Sparse (A : Set D) : Prop := ∀ n, (block n ∩ A).Finite

/-- The blocks are admissible on the first side. On the second side trim
each input row to ensure that the chosen set meets each block finitely. -/
private def trim (i : Bool) (s : ℕ → Set D) (n : ℕ) :=
  if i then s n \ ⋃ k ∈ Iio n, block k else s n

private theorem trim_subset (i : Bool) (s : ℕ → Set D) (n : ℕ) : trim i s n ⊆ s n := by
  cases i
  · exact Subset.rfl
  exact sdiff_subset

private theorem sparse_of_trim {s : ℕ → Set D} {f : ℕ → D}
    (h : ∀ n, f n ∈ trim true s n) : Sparse (range f) := by
  intro k
  apply ((finite_Iic k).image f).subset
  rintro _ ⟨hk, n, rfl⟩
  exact ⟨n, show n ≤ k from le_of_not_gt fun hn ↦ (h n).2 (mem_iUnion₂.mpr ⟨k, hn, hk⟩), rfl⟩

private def Works {K : Type} (i : Bool) (s : ℕ → Set D) (F : K → Set D) (A : Set D) : Prop :=
  (RowFinite A ∧ Sparse A) ∧ (∀ j, (A ∩ F j).Finite) ∧
    ((∀ n, (trim i s n).Infinite) → (∀ n j, (s n ∩ F j).Finite) →
      ∃ B ⊆ ⋃ n, s n, B.Infinite ∧ Captures s B .four ∧
        (B ⊆ A ∨ (∃ k, B ⊆ row k) ∨ (i = false ∧ ∃ k, B ⊆ block k)))

/-- Almost avoid the old choices across the whole array, then pick distinct
points. An infinite trace on a row or an admissible block suffices by itself. -/
private theorem step {K : Type} (hk : #K < boundingNumber) (i : Bool) (s : ℕ → Set D)
    (F : K → Set D) : ∃ A, Works i s F A := by
  by_cases h : (∀ n, (trim i s n).Infinite) ∧ ∀ n j, (s n ∩ F j).Finite
  · have hF (j : K) (n : ℕ) : (trim i s n \ (F j)ᶜ).Finite := by
      rw [sdiff_compl]
      exact (h.2 n j).subset (inter_subset_inter (trim_subset i s n) Subset.rfl)
    obtain ⟨U, -, hu, hf⟩ := WideDiscrete.thin (s := trim i s) (fun _ ↦ to_countable _)
      (fun j ↦ (F j)ᶜ) hF hk
    have hi (n) : (trim i s n ∩ U).Infinite := by
      intro hn
      apply h.1 n
      exact ((hu n).union hn).subset fun _ hz ↦
        or_iff_not_imp_right.mpr fun he ↦ ⟨hz, fun hh ↦ he ⟨hz, hh⟩⟩
    obtain ⟨f, hinj, hm⟩ := choose_distinct _ hi
    have mem (n) := trim_subset i s n (hm n).1
    have hsub : range f ⊆ ⋃ n, s n := by
      rintro _ ⟨n, rfl⟩
      exact mem_iUnion.mpr ⟨n, mem n⟩
    have hit {B : Set D} (hb : B ⊆ range f) (hi : B.Infinite) : Captures s B .four := by
      intro he
      apply hi
      apply (Set.Finite.image f he).subset
      intro z hz
      obtain ⟨n, rfl⟩ := hb hz
      exact ⟨n, ⟨f n, mem n, hz⟩, rfl⟩
    by_cases hr : RowFinite (range f) ∧ Sparse (range f)
    · have inf := infinite_range_of_injective hinj
      refine ⟨range f, hr, fun j ↦ ?_, fun _ _ ↦
        ⟨_, hsub, inf, hit Subset.rfl inf, .inl Subset.rfl⟩⟩
      have hu : (U ∩ F j).Finite := by simpa only [sdiff_compl] using hf j
      apply hu.subset
      rintro _ ⟨⟨n, rfl⟩, hn⟩
      exact ⟨(hm n).2, hn⟩
    refine ⟨∅, by simp [RowFinite, Sparse], by simp, fun _ _ ↦ ?_⟩
    rcases not_and_or.mp hr with hr | hr
    · unfold RowFinite at hr
      push Not at hr
      obtain ⟨k, hi⟩ := hr
      exact ⟨_, inter_subset_right.trans hsub, hi, hit inter_subset_right hi,
        .inr (.inl ⟨k, inter_subset_left⟩)⟩
    have he : i = false := by
      cases i
      · rfl
      exact (hr (sparse_of_trim fun n ↦ (hm n).1)).elim
    unfold Sparse at hr
    push Not at hr
    obtain ⟨k, hi⟩ := hr
    exact ⟨_, inter_subset_right.trans hsub, hi, hit inter_subset_right hi,
      .inr (.inr ⟨he, k, inter_subset_left⟩)⟩
  exact ⟨∅, by simp [RowFinite, Sparse], by simp, fun hi ho ↦ (h ⟨hi, ho⟩).elim⟩

private abbrev Stage := continuum.{0}.ord.ToType
private abbrev Demand := Bool × (ℕ → Set D)

private theorem size : #Stage = 𝔠 := by simp [Stage]

private theorem enumeration : ∃ e : Stage → Demand, Surjective e := by
  have he : #Demand = #Stage := by
    simp only [size, Demand, mk_prod, mk_bool, mk_arrow, lift_id, mk_set, mk_eq_aleph0 D,
      mk_nat, two_power_aleph0, continuum_power_aleph0]
    exact mul_eq_right aleph0_le_continuum (le_trans (by simp) aleph0_le_continuum) two_ne_zero
  obtain ⟨e⟩ := Cardinal.eq.mp he.symm
  exact ⟨e, e.surjective⟩

private theorem small (h : boundingNumber = 𝔠) (a : Stage) : #(Iio a) < boundingNumber :=
  (mk_Iio_lt a (by rw [size, Ordinal.type_toType])).trans_eq (size.trans h.symm)

private def earlier (e : Stage → Demand) (a : Stage) (old : ∀ b, b < a → Set D)
    (b : Iio a) : Set D :=
  if (e b.val).1 = (e a).1 then ∅ else old b.val b.property

private def choices (h : boundingNumber = 𝔠) (e : Stage → Demand) : Stage → Set D :=
  wellFounded_lt.fix fun a old ↦ (step (small h a) (e a).1 (e a).2 (earlier e a old)).choose

private theorem spec (h : boundingNumber = 𝔠) (e : Stage → Demand) (a : Stage) :
    Works (e a).1 (e a).2 (earlier e a (fun b _ ↦ choices h e b)) (choices h e a) := by
  conv => rhs; rw [choices, WellFounded.fix_eq]
  exact (step (small h a) (e a).1 (e a).2 (earlier e a (fun b _ ↦ choices h e b))).choose_spec

private theorem cross (h : boundingNumber = 𝔠) (e : Stage → Demand)
    {a b : Stage} (hne : (e a).1 ≠ (e b).1) :
    (choices h e a ∩ choices h e b).Finite := by
  rcases lt_trichotomy a b with hab | rfl | hba
  · rw [inter_comm]
    simpa only [earlier, ite_eq_right hne] using (spec h e b).2.1 ⟨a, hab⟩
  · exact (hne rfl).elim
  simpa only [earlier, ite_eq_right hne.symm] using (spec h e a).2.1 ⟨b, hba⟩

/-- Test against every row-finite set almost disjoint from the choices on
the given side. This includes all choices made on the other side. -/
private def tests (h : boundingNumber = 𝔠) (e : Stage → Demand) (i : Bool) : Set (Set D) :=
  {A | (RowFinite A ∧ (i = false → Sparse A)) ∧
    ∀ a, (e a).1 = i → (A ∩ choices h e a).Finite}

private theorem opposite (h : boundingNumber = 𝔠) (e : Stage → Demand)
    (i : Bool) (b : Stage) (hne : (e b).1 ≠ i) :
    choices h e b ∈ tests h e i :=
  ⟨⟨(spec h e b).1.1, fun _ ↦ (spec h e b).1.2⟩, fun _ ha ↦ cross h e fun hc ↦ hne (hc.trans ha)⟩

private theorem passes (h : boundingNumber = 𝔠) (e : Stage → Demand) (a : Stage)
    (i : Bool) (ha : (e a).1 = i) {A : Set D} (hm : A ⊆ choices h e a) :
    Avoids (tests h e i) A := by
  intro C hC
  rw [inter_comm]
  exact (hC.2 a ha).subset (inter_subset_inter Subset.rfl hm)

private theorem admissible_block (h : boundingNumber = 𝔠) (e : Stage → Demand)
    (n : ℕ) : Avoids (tests h e false) (block n) :=
  fun _ hC ↦ hC.1.2 rfl n

private theorem selection (h : boundingNumber = 𝔠) (e : Stage → Demand) (he : Surjective e)
    (i : Bool) (s : ℕ → Set D) (hi : ∀ n, (s n).Infinite)
    (ho : ∀ n, Avoids (tests h e i) (s n)) :
    ∃ A ⊆ ⋃ n, s n, A.Infinite ∧ Avoids (tests h e i) A ∧ Captures s A .four := by
  obtain ⟨a, ha⟩ := he (i, s)
  have hs := (spec h e a).2.2
  rw [ha] at hs
  have hd (n) : (trim i s n).Infinite := by
    cases i
    · exact hi n
    have ht (k) (_ : k ∈ Iio n) : (s n ∩ block k).Finite := by
      apply ho n
      exact ⟨⟨fun j ↦ (column j).subset (inter_subset_inter Subset.rfl (subset_iUnion block k)),
        by simp⟩, fun b _ ↦ (spec h e b).1.2 k⟩
    intro hn
    apply hi n
    refine (hn.union ((finite_Iio n).biUnion ht)).subset fun z hz ↦ ?_
    by_cases hm : z ∈ ⋃ k ∈ Iio n, block k
    · obtain ⟨k, hk, hm⟩ := mem_iUnion₂.mp hm
      exact .inr (mem_iUnion₂.mpr ⟨k, hk, hz, hm⟩)
    exact .inl ⟨hz, hm⟩
  obtain ⟨B, hb, hbi, hc, ht⟩ := hs hd (fun n b ↦ by
    unfold earlier
    split
    · simp
    rename_i hn
    exact ho n _ (opposite h e i b.val (by simpa only [ha] using hn)))
  refine ⟨B, hb, hbi, ?_, hc⟩
  rcases ht with ht | ⟨n, ht⟩ | ⟨rfl, n, ht⟩
  · exact passes h e a i (by rw [ha]) ht
  · exact fun _ hc ↦ (hc.1.1 n).subset (inter_subset_inter ht Subset.rfl)
  exact fun _ hc ↦ (admissible_block h e n _ hc).subset (inter_subset_inter ht Subset.rfl)

/-- Any set almost containing every block contains an infinite set admissible
on the second side. No previous choice can block this demand, since every
choice meets each block in a finite set. -/
private theorem positive (h : boundingNumber = 𝔠) (e : Stage → Demand) (he : Surjective e)
    {U : Set D} (hu : ∀ n, (block n \ U).Finite) :
    ∃ B ⊆ (⋃ n, block n) ∩ U, B.Infinite ∧ Avoids (tests h e true) B := by
  let s n := block n ∩ U
  obtain ⟨a, ha⟩ := he (true, s)
  have hs := (spec h e a).2.2
  rw [ha] at hs
  have hd (n) : (trim true s n).Infinite := by
    have hi : (block n).Infinite := infinite_range_of_injective fun _ _ h ↦
      (Nat.pair_eq_pair.mp (Prod.mk.inj h).1).2
    intro hn
    apply hi
    refine ((hu n).union hn).subset fun z hz ↦ ?_
    by_cases hm : z ∈ U
    · refine .inr ⟨⟨hz, hm⟩, fun he ↦ ?_⟩
      obtain ⟨m, hmn, j, hj⟩ := mem_iUnion₂.mp he
      obtain ⟨k, hk⟩ := hz
      exact (ne_of_lt hmn) (Nat.pair_eq_pair.mp (Prod.mk.inj (hj.trans hk.symm)).1).1
    exact .inl ⟨hz, hm⟩
  obtain ⟨B, hb, hi, -, ht⟩ := hs hd (fun n b ↦ by
    unfold earlier
    split
    · simp
    exact ((spec h e b.val).1.2 n).subset (inter_subset_inter inter_subset_left Subset.rfl))
  have hm : B ⊆ (⋃ n, block n) ∩ U := by
    intro z hz
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hb hz)
    exact ⟨subset_iUnion block n hn.1, hn.2⟩
  refine ⟨B, hm, hi, ?_⟩
  rcases ht with ht | ⟨n, ht⟩ | ⟨hf, -⟩
  · exact passes h e a true (by rw [ha]) ht
  · exact (hi ((column n).subset (subset_inter ht (hm.trans inter_subset_left)))).elim
  cases hf

/-- Existence of two matrix tests whose α₄ selections cannot be combined. -/
theorem exists_pair (h : boundingNumber = 𝔠) : Nonempty Pair := by
  obtain ⟨e, he⟩ := enumeration
  refine ⟨tests h e, fun _ n _ ha ↦ ha.1.1 n, selection h e he, ?_, ?_⟩
  · intro A hr h0 h1
    have ht : A ∈ tests h e true :=
      ⟨⟨hr, by simp⟩, fun b hb ↦ h0 _ (opposite h e false b (by simp [hb]))⟩
    simpa only [inter_self] using h1 _ ht
  refine ⟨_, column, ?_, fun U V hu hv ↦ ?_⟩
  · intro hm
    obtain ⟨_, _, he⟩ := mem_iUnion.mp hm
    exact one_ne_zero (Prod.mk.inj he).2
  obtain ⟨B, hb, hi, ha⟩ := positive h e he fun n ↦ hu _ (admissible_block h e n)
  obtain ⟨z, hz, hn⟩ := hi.exists_notMem_finite (hv B ha)
  exact ⟨z, (hb hz).1, (hb hz).2, by_contra fun h ↦ hn ⟨hz, h⟩⟩

end TopologyByExample.Alpha.Crossed
