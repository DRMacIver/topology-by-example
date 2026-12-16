/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.LuzinSets

/-!
# Convergence on a countable matrix under CH

Prescribe an ideal of allowed limits on the matrix. Run through all arrays in
order type ω₁, adding one convergent amalgamation or one obstruction at a time.
Only countably many restrictions need to be satisfied at any individual step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Topology Filter
open scoped Cardinal

namespace TopologyByExample.Alpha.Matrix

/-- The countable matrix, with its corner serving as the distinguished point. -/
abbrev D := ℕ × ℕ

/-- One horizontal row. -/
def row (n : ℕ) : Set D := {p | p.1 = n}

/-- A requirement on arrays to be amalgamated. -/
def Eligible (k : Kind) (s : ℕ → Set D) : Prop :=
  (∀ i, (s i).Infinite) ∧ (k = .half → Pairwise (Disjoint on s))

/-- The combinatorial part of a separation. -/
structure Plan where
  /-- The desired positive property. -/
  yes : Kind
  /-- The stronger property that should fail. -/
  no : Kind
  /-- The bounding ideal for all sets converging to the corner. -/
  small : Set D → Prop
  /-- Heredity of the ideal. -/
  mono : ∀ {s t}, s ⊆ t → small t → small s
  /-- Closure of the ideal under binary unions. -/
  union : ∀ {s t}, small s → small t → small (s ∪ t)
  /-- Every row is allowed. -/
  rows : ∀ n, small (row n)
  /-- Arbitrary eligible arrays admit sufficiently small amalgamations. -/
  thin : ∀ s, Eligible yes s → ∃ A ⊆ ⋃ i, s i, A.Infinite ∧ small A ∧ Captures s A yes
  /-- The rows admit no small amalgamation with the stronger property. -/
  block : ∀ A, small A → ¬Captures row A no

variable (p : Plan)

private theorem empty : p.small ∅ := p.mono (empty_subset _) (p.rows 0)

private theorem finite_union {f : ℕ → Set D} (hf : ∀ n, p.small (f n))
    {s : Set ℕ} (hs : s.Finite) : p.small (⋃ n ∈ s, f n) := by
  induction s, hs using Set.Finite.induction_on with
  | empty => simpa using empty p
  | insert h _ ih => simpa using p.union (hf _) ih

private theorem cover {F : Set (Set D)} (hc : F.Countable) :
    ∃ f : ℕ → Set D, F ⊆ range f ∧ ∀ n, f n ∈ F ∨ f n = ∅ := by
  obtain ⟨f, hf⟩ := (hc.insert ∅).exists_eq_range (insert_nonempty _ _)
  refine ⟨f, hf ▸ subset_insert _ _, fun n ↦ ?_⟩
  have h : f n ∈ insert ∅ F := hf.symm ▸ mem_range_self n
  exact (mem_insert_iff.mp h).symm

private theorem kill {F : Set (Set D)} (hc : F.Countable) (hF : ∀ A ∈ F, p.small A)
    {K : Set D} (hK : ¬p.small K) :
    ∃ B : Set D, (K ∩ B).Infinite ∧ (∀ i, (row i ∩ B).Finite) ∧ ∀ A ∈ F, (A ∩ B).Finite := by
  obtain ⟨f, hf, hm⟩ := cover hc
  have hall : ∀ i, p.small (f i) := fun i ↦
    (hm i).elim (hF _) (fun he ↦ he.symm ▸ empty p)
  have ex (n : ℕ) : ∃ x ∈ K, n < x.1 ∧ ∀ i ≤ n, x ∉ f i := by
    by_contra! h
    apply hK
    refine p.mono ?_ (p.union (finite_union p p.rows (finite_Iic n))
      (finite_union p hall (finite_Iic n)))
    intro x hx
    rcases le_or_gt x.1 n with hl | hl
    · exact Or.inl (mem_iUnion₂.mpr ⟨x.1, hl, rfl⟩)
    · obtain ⟨i, hi, hxi⟩ := h x hx hl
      exact Or.inr (mem_iUnion₂.mpr ⟨i, hi, hxi⟩)
  choose g hg ht hu using ex
  refine ⟨range g, ?_, fun i ↦ ?_, fun A ha ↦ ?_⟩
  · have hi : (Prod.fst '' (K ∩ range g)).Infinite := by
      apply infinite_of_forall_exists_gt
      exact fun n ↦ ⟨_, ⟨g n, ⟨hg n, mem_range_self n⟩, rfl⟩, ht n⟩
    exact hi.of_image _
  · apply ((finite_Iio i).image g).subset
    rintro _ ⟨he, n, rfl⟩
    exact ⟨n, (ht n).trans_eq (show (g n).1 = i from he), rfl⟩
  · obtain ⟨i, rfl⟩ := hf ha
    apply ((finite_Iio i).image g).subset
    rintro _ ⟨hx, n, rfl⟩
    exact ⟨n, lt_of_not_ge fun he ↦ hu n i he hx, rfl⟩

private theorem lifts {s t : ℕ → Set D} {A : Set D} {k : Kind}
    (h : ∀ i, t i ⊆ s i) (hf : ∀ i, (s i \ t i).Finite) (hc : Captures t A k) :
    Captures s A k := by
  have he (i) (hi : (t i \ A).Finite) : (s i \ A).Finite := by
    apply ((hf i).union hi).subset
    exact fun x hx ↦ (em (x ∈ t i)).elim (fun ht ↦ Or.inr ⟨ht, hx.2⟩)
      (fun ht ↦ Or.inl ⟨hx.1, ht⟩)
  cases k <;> simp only [Captures] at *
  · exact fun i ↦ he i (hc i)
  · exact hc.mono fun i ↦ he i
  · exact fun i ↦ (hc i).mono (inter_subset_inter (h i) Subset.rfl)
  · apply hc.mono
    intro i hi
    exact hi.mono (inter_subset_inter (h i) Subset.rfl)
  · apply hc.mono
    intro i hi
    exact hi.mono (inter_subset_inter (h i) Subset.rfl)

private theorem add {F : Set (Set D)} (hc : F.Countable) {s : ℕ → Set D}
    (he : Eligible p.yes s) (hF : ∀ i, ∀ B ∈ F, (s i ∩ B).Finite) :
    ∃ A ⊆ ⋃ i, s i, A.Infinite ∧ p.small A ∧ Captures s A p.yes ∧
      ∀ B ∈ F, (A ∩ B).Finite := by
  obtain ⟨f, hf, hm⟩ := cover hc
  have hall (i j : ℕ) : (s i ∩ f j).Finite := by
    rcases hm j with h | h
    · exact hF i _ h
    · simp [h]
  let t := fun i ↦ s i \ ⋃ j ∈ Iic i, f j
  have ht (i) : t i ⊆ s i := sdiff_subset
  have hd (i) : (s i \ t i).Finite := by
    apply ((finite_Iic i).biUnion (fun j _ ↦ hall i j)).subset
    intro x hx
    have hu : x ∈ ⋃ j ∈ Iic i, f j := Classical.byContradiction fun hn ↦ hx.2 ⟨hx.1, hn⟩
    obtain ⟨j, hj, hf⟩ := mem_iUnion₂.mp hu
    exact mem_iUnion₂.mpr ⟨j, hj, hx.1, hf⟩
  have hel : Eligible p.yes t := by
    refine ⟨fun i ↦ ?_, fun h i j hij ↦ (he.2 h hij).mono (ht i) (ht j)⟩
    apply ((he.1 i).sdiff (hd i)).mono
    exact fun x hx ↦ Classical.byContradiction fun hn ↦ hx.2 ⟨hx.1, hn⟩
  obtain ⟨A, hA, hI, hS, hC⟩ := p.thin t hel
  refine ⟨A, hA.trans (iUnion_mono ht), hI, hS, lifts ht hd hC, fun B hb ↦ ?_⟩
  obtain ⟨j, rfl⟩ := hf hb
  apply ((finite_Iio j).biUnion fun i _ ↦ hall i j).subset
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hA hx.1)
  exact mem_iUnion₂.mpr ⟨i, show i < j from lt_of_not_ge fun h ↦
    hi.2 (mem_iUnion₂.mpr ⟨j, h, hx.2⟩), hi.1, hx.2⟩

private structure Step where
  pos : Set D
  neg : Set D
  small : p.small pos
  rowTest : ∀ i, (row i ∩ neg).Finite
  orth : (pos ∩ neg).Finite

private def Works (s : ℕ → Set D) (a : OmegaOne) (old : ∀ b, b < a → Step p)
    (t : Step p) : Prop :=
  (∀ b, ∀ h : b < a, ((old b h).pos ∩ t.neg).Finite ∧ (t.pos ∩ (old b h).neg).Finite) ∧
  (¬p.small (s 0) → (s 0 ∩ t.neg).Infinite) ∧
  (p.small (s 0) → Eligible p.yes s →
    (∀ i, ∀ b, ∀ h : b < a, (s i ∩ (old b h).neg).Finite) →
      t.pos ⊆ ⋃ i, s i ∧ t.pos.Infinite ∧ Captures s t.pos p.yes)

private theorem step (s : ℕ → Set D) (a : OmegaOne) (old : ∀ b, b < a → Step p) :
    ∃ t, Works p s a old t := by
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  by_cases h : p.small (s 0)
  · let F := range fun b : Iio a ↦ (old b.val b.property).neg
    by_cases he : Eligible p.yes s ∧ ∀ i, ∀ B ∈ F, (s i ∩ B).Finite
    · obtain ⟨A, ha, hi, hs, ht, ho⟩ := add p (countable_range _) he.1 he.2
      refine ⟨⟨A, ∅, hs, by simp, by simp⟩, fun b hb ↦ ⟨by simp, ?_⟩,
        fun hn ↦ (hn h).elim, fun _ _ _ ↦ ⟨ha, hi, ht⟩⟩
      exact ho _ (mem_range_self (⟨b, hb⟩ : Iio a))
    · refine ⟨⟨∅, ∅, empty p, by simp, by simp⟩, fun _ _ ↦ ⟨by simp, by simp⟩,
        fun hn ↦ (hn h).elim, fun _ hel ho ↦ False.elim (he ⟨hel, ?_⟩)⟩
      rintro i _ ⟨b, rfl⟩
      exact ho i b.val b.property
  · let A := fun b : Iio a ↦ (old b.val b.property).pos
    have ha : ∀ U ∈ range A, p.small U := by
      rintro _ ⟨b, rfl⟩
      exact (old b.val b.property).small
    obtain ⟨B, hb, hr, ho⟩ := kill p (countable_range _) ha h
    exact ⟨⟨∅, B, empty p, hr, by simp⟩,
      fun b hba ↦ ⟨ho _ (mem_range_self (⟨b, hba⟩ : Iio a)), by simp⟩,
      fun _ ↦ hb, fun h' ↦ (h h').elim⟩

private def stages (e : OmegaOne → ℕ → Set D) : OmegaOne → Step p :=
  wellFounded_lt.fix fun a old ↦ (step p (e a) a old).choose

private theorem spec (e : OmegaOne → ℕ → Set D) (a : OmegaOne) :
    Works p (e a) a (fun b _ ↦ stages p e b) (stages p e a) := by
  conv => rhs; rw [stages, WellFounded.fix_eq]
  exact (step p (e a) a (fun b _ ↦ stages p e b)).choose_spec

/-- The tests that any convergent set must meet only finitely. -/
def Avoids (J : Set (Set D)) (A : Set D) := ∀ B ∈ J, (A ∩ B).Finite

/-- Under CH one can prescribe an ideal bound and amalgamate all eligible arrays. -/
theorem exists_tests (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ J : Set (Set D), (∀ i, Avoids J (row i)) ∧ (∀ A, Avoids J A → p.small A) ∧
      ∀ s, Eligible p.yes s → (∀ i, Avoids J (s i)) →
        ∃ A ⊆ ⋃ i, s i, A.Infinite ∧ Avoids J A ∧ Captures s A p.yes := by
  have hc : Cardinal.mk (ℕ → Set D) ≤ Cardinal.mk OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← h, Cardinal.mk_arrow, Cardinal.lift_id,
      Cardinal.lift_id, Cardinal.mk_set, Cardinal.mk_eq_aleph0 D, Cardinal.mk_nat,
      Cardinal.two_power_aleph0, Cardinal.continuum_power_aleph0]
  obtain ⟨u⟩ := hc
  let e := invFun u
  have he : Surjective e := (leftInverse_invFun u.injective).surjective
  let J := range fun a ↦ (stages p e a).neg
  have bound (A) (ha : Avoids J A) : p.small A := by
    obtain ⟨a, heq⟩ := he (fun _ ↦ A)
    by_contra hn
    have hk := (spec p e a).2.1
    rw [heq] at hk
    exact hk hn (ha _ (mem_range_self a))
  refine ⟨J, ?_, bound, ?_⟩
  · rintro i _ ⟨a, rfl⟩
    exact (stages p e a).rowTest i
  · intro s hs ht
    obtain ⟨a, rfl⟩ := he s
    obtain ⟨hA, hi, ht⟩ := (spec p e a).2.2 (bound _ (ht 0)) hs
      (fun i b _ ↦ ht i _ (mem_range_self b))
    refine ⟨_, hA, hi, ?_, ht⟩
    rintro _ ⟨b, rfl⟩
    rcases lt_trichotomy a b with hab | rfl | hba
    · exact ((spec p e b).1 a hab).1
    · exact (stages p e a).orth
    · exact ((spec p e a).1 b hba).2

/-- The family of obstructions, chosen under CH. -/
def tests : Set (Set D) := by
  classical
  exact if h : Cardinal.continuum.{0} = Cardinal.aleph 1 then (exists_tests p h).choose else ∅

/-- The topology making the permitted sets converge to the corner. -/
@[instance_reducible] def grid (J : Set (Set D)) : TopologicalSpace D where
  IsOpen U := (0, 0) ∈ U → ∀ A, Avoids J A → (A \ U).Finite
  isOpen_univ := by simp
  isOpen_inter U V hu hv h A ha := by
    rw [sdiff_inter]
    exact (hu h.1 A ha).union (hv h.2 A ha)
  isOpen_sUnion S hs h A ha := by
    obtain ⟨U, hu, hx⟩ := h
    exact (hs U hu hx A ha).subset (sdiff_subset_sdiff Subset.rfl (subset_sUnion_of_mem hu))

/-- The matrix space for a given amalgamation requirement. -/
def Point (_p : Plan) := D

instance : TopologicalSpace (Point p) := grid (tests p)

instance : Nonempty (Point p) := ⟨(0, 0)⟩
instance : Nontrivial (Point p) := ⟨(0, 0), (0, 1), fun h ↦ Nat.zero_ne_one (congrArg Prod.snd h)⟩
instance : Countable (Point p) := inferInstanceAs (Countable D)

private theorem converges_iff (J : Set (Set D)) (A : Set D) :
    @Converges D (grid J) (0, 0) A ↔ Avoids J A := by
  let := grid J
  constructor
  · intro hc B hb
    let U := insert ((0, 0) : D) Bᶜ
    have ho : IsOpen U := by
      intro _ S hs
      exact (hs B hb).subset fun x hx ↦
        ⟨hx.1, Classical.byContradiction fun hn ↦ hx.2 (Or.inr hn)⟩
    apply ((hc U (ho.mem_nhds (mem_insert _ _))).insert (0, 0)).subset
    intro x hx
    rw [mem_insert_iff]
    exact or_iff_not_imp_left.mpr fun hn ↦
      ⟨hx.1, fun hu ↦ (mem_insert_iff.mp hu).elim hn (fun h ↦ h hx.2)⟩
  · intro ha U hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact (ho hx A ha).subset (sdiff_subset_sdiff Subset.rfl hv)

private theorem row_infinite (i : ℕ) : (row i).Infinite := by
  apply (infinite_range_of_injective (Prod.mk_right_injective i : Injective
    (fun k : ℕ ↦ (i, k)))).mono
  rintro _ ⟨k, rfl⟩
  rfl

/-- The requested positive amalgamation property. -/
theorem positive (h : Cardinal.continuum.{0} = Cardinal.aleph 1) : Space p.yes (Point p) := by
  change @Space p.yes D (grid (tests p))
  let := grid (tests p)
  constructor
  intro x s hs hd
  by_cases hx : x = (0, 0)
  · subst x
    have he : Eligible p.yes s := ⟨fun n ↦ (hs n).2.1, hd⟩
    have ht (i) := (converges_iff (tests p) (s i)).mp (hs i).2.2
    have spec := (exists_tests p h).choose_spec.2.2
    rw [show (exists_tests p h).choose = tests p by simp [tests, h]] at spec
    obtain ⟨A, ha, hi, hu, hc⟩ := spec s he ht
    exact ⟨A, ha, to_countable _, hi, (converges_iff _ _).mpr hu, hc⟩
  · have ho : IsOpen {x} := fun hn ↦ False.elim (hx (Eq.symm hn))
    have hf := (hs 0).2.2 {x} (ho.mem_nhds (mem_singleton x))
    exact False.elim ((hs 0).2.1 (hf.of_sdiff (finite_singleton _)))

/-- The rows exclude the stronger amalgamation property. -/
theorem negative (h : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬Space p.no (Point p) := by
  change ¬@Space p.no D (grid (tests p))
  let := grid (tests p)
  intro hp
  have spec := (exists_tests p h).choose_spec
  rw [show (exists_tests p h).choose = tests p by simp [tests, h]] at spec
  have hd : Pairwise (Disjoint on row) := by
    intro i j hij
    exact disjoint_left.mpr fun x hi hj ↦ hij ((show x.1 = i from hi).symm.trans hj)
  obtain ⟨A, _, _, _, ht, hc⟩ := hp.out (0, 0) row (fun i ↦
    ⟨to_countable _, row_infinite i, (converges_iff _ _).mpr (spec.1 i)⟩) (fun _ ↦ hd)
  exact p.block A (spec.2.1 A ((converges_iff _ _).mp ht)) hc

end TopologyByExample.Alpha.Matrix
