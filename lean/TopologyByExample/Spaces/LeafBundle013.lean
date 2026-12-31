/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.GapTransfers
import all TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CofiniteSuspension
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.PeriodicSpectrum
public import TopologyByExample.Spaces.ThreeColourGraph
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.DowkerTransfers
public import TopologyByExample.Theorems.FiniteCovers
import all TopologyByExample.Theorems.FiniteCovers
public import TopologyByExample.Theorems.FiniteHomotopyExamples
public import TopologyByExample.Theorems.K3Pairs
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.PairLoops
import all TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.ScottPairs
import TopologyByExample.Theorems.SparseTwin001
public import TopologyByExample.Theorems.StronglyConnectedHomology
public import TopologyByExample.Theorems.WeakSphere

/-!
# `TopologyByExample.Spaces.LeafBundle013`

Sparse DAG bundle of 10 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.AlphaMatrices
section _Consolidated_001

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
  | empty => simpa only [mem_empty_iff_false, iUnion_of_empty, iUnion_empty] using empty p
  | insert h _ ih => simpa only [mem_insert_iff, iUnion_iUnion_eq_or_left] using p.union (hf _) ih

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
    · simp only [h, empty_subset, inf_of_le_right, finite_empty]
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
    exact ⟨⟨∅, B, empty p, hr, by simp only [empty_subset, inf_of_le_left, finite_empty]⟩,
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
    rw [show (exists_tests p h).choose = tests p by simp only [tests, h, ↓reduceDIte]] at spec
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
  rw [show (exists_tests p h).choose = tests p by simp only [tests, h, ↓reduceDIte]] at spec
  have hd : Pairwise (Disjoint on row) := by
    intro i j hij
    exact disjoint_left.mpr fun x hi hj ↦ hij ((show x.1 = i from hi).symm.trans hj)
  obtain ⟨A, _, _, _, ht, hc⟩ := hp.out (0, 0) row (fun i ↦
    ⟨to_countable _, row_infinite i, (converges_iff _ _).mpr (spec.1 i)⟩) (fun _ ↦ hd)
  exact p.block A (spec.2.1 A ((converges_iff _ _).mp ht)) hc

end TopologyByExample.Alpha.Matrix

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.AlphaSeparations
section _Consolidated_002

/-!
# Four separations of the sequence amalgamation properties

Use either finiteness or absence from a free ultrafilter as the notion of
smallness within rows, then make the same choice independently for the set
of exceptional rows. The four bounding ideals yield four different examples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Function Filter

namespace TopologyByExample.Alpha.Matrix

/-- The chosen ultrafilter on a row. -/
def along (n : ℕ) : Ultrafilter D := (hyperfilter ℕ).map (Prod.mk n)

/-- Two possible tests of smallness. -/
def low {X : Type} (u : Ultrafilter X) (b : Bool) (S : Set X) : Prop :=
  match b with
  | true => S ∉ u
  | false => S.Finite

/-- The ideal obtained by testing first within rows, then on the row indices. -/
def allowed (a b : Bool) (S : Set D) : Prop :=
  low (hyperfilter ℕ) a {n | ¬low (along n) b (row n ∩ S)}

variable {a b : Bool} {X : Type} {u : Ultrafilter X}

private theorem low_mono {S T : Set X} (h : S ⊆ T) (hT : low u b T) : low u b S := by
  cases b
  · exact Set.Finite.subset hT h
  · exact fun hm ↦ hT (mem_of_superset hm h)

private theorem low_union {S T : Set X} (hs : low u b S) (ht : low u b T) :
    low u b (S ∪ T) := by
  cases b
  · exact Set.Finite.union hs ht
  · change S ∪ T ∉ u
    rw [← Ultrafilter.compl_mem_iff_notMem, compl_union]
    exact inter_mem (Ultrafilter.compl_mem_iff_notMem.mpr hs)
      (Ultrafilter.compl_mem_iff_notMem.mpr ht)

private theorem low_empty : low u b ∅ := by
  cases b
  · exact finite_empty
  · exact u.empty_notMem

private theorem low_fin {S : Set ℕ} (h : S.Finite) : low (hyperfilter ℕ) b S := by
  cases b
  · exact h
  · exact Ultrafilter.compl_mem_iff_notMem.mp (hyperfilter_le_cofinite h.compl_mem_cofinite)

private theorem low_univ : ¬low (hyperfilter ℕ) b univ := by
  cases b
  · exact infinite_univ
  · exact fun h ↦ h univ_mem

private theorem allowed_mono {S T : Set D} (h : S ⊆ T) (hT : allowed a b T) :
    allowed a b S :=
  by
    refine low_mono ?_ hT
    exact fun _ hn hm ↦ hn (low_mono (inter_subset_inter Subset.rfl h) hm)

private theorem allowed_union {S T : Set D} (hs : allowed a b S) (ht : allowed a b T) :
    allowed a b (S ∪ T) := by
  refine low_mono ?_ (low_union hs ht)
  intro n hn
  by_contra h
  simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
  exact hn (by rw [inter_union_distrib_left]; exact low_union h.1 h.2)

private theorem allowed_row (n : ℕ) : allowed a b (row n) := by
  refine low_mono ?_ (low_fin (finite_singleton n))
  intro i hi
  by_contra hn
  apply hi
  have he : row i ∩ row n = ∅ := eq_empty_of_forall_notMem fun x hx ↦
    hn ((show x.1 = i from hx.1).symm.trans hx.2)
  rw [he]
  exact low_empty

private theorem forced {A : Set D} {i : ℕ} (h : (row i \ A).Finite) :
    ¬low (along i) true (row i ∩ A) := by
  intro hn
  apply hn
  change Prod.mk i ⁻¹' (row i ∩ A) ∈ hyperfilter ℕ
  apply hyperfilter_le_cofinite
  rw [mem_cofinite]
  apply (h.preimage (Prod.mk_right_injective i).injOn).subset
  intro n hn
  exact ⟨rfl, fun ha ↦ hn ⟨rfl, ha⟩⟩

private theorem dichotomy {A B : Set D} (hd : Disjoint A B) :
    allowed true true A ∨ allowed true true B := by
  by_contra! h
  have hA : {n | ¬low (along n) true (row n ∩ A)} ∈ hyperfilter ℕ := not_not.mp h.1
  have hB : {n | ¬low (along n) true (row n ∩ B)} ∈ hyperfilter ℕ := not_not.mp h.2
  obtain ⟨n, hn, hm⟩ := Ultrafilter.nonempty_of_mem (inter_mem hA hB)
  have ha : row n ∩ A ∈ along n := not_not.mp hn
  have hb : row n ∩ B ∈ along n := not_not.mp hm
  obtain ⟨x, hx, hy⟩ := Ultrafilter.nonempty_of_mem (inter_mem ha hb)
  exact disjoint_left.mp hd hx.2 hy.2

/-- The double ultrafilter bound separates α₁.₅ from α₁. -/
def half : Plan where
  yes := .half
  no := .one
  small := allowed true true
  mono := allowed_mono
  union := allowed_union
  rows := allowed_row
  thin s hs := by
    obtain ⟨I, _, J, _, hi, hj, hd⟩ :=
      InfiniteThinning.exists_disjoint_infinite_subsets (infinite_univ (α := ℕ))
    have dis : Disjoint (⋃ i ∈ I, s i) (⋃ j ∈ J, s j) := by
      apply disjoint_left.mpr
      intro x hx hy
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hy
      have hn : i ≠ j := fun he ↦ disjoint_left.mp hd hi (he.symm ▸ hj)
      exact disjoint_left.mp (hs.2 rfl hn) hxi hxj
    obtain ⟨K, hk, h⟩ : ∃ K : Set ℕ, K.Infinite ∧ allowed true true (⋃ i ∈ K, s i) :=
      (dichotomy dis).elim (fun h ↦ ⟨I, hi, h⟩) (fun h ↦ ⟨J, hj, h⟩)
    obtain ⟨j, hj⟩ := hk.nonempty
    refine ⟨_, iUnion₂_subset fun i _ ↦ subset_iUnion s i,
      (hs.1 j).mono (subset_iUnion₂ (s := fun i _ ↦ s i) j hj), h, ?_⟩
    apply hk.mono
    intro i hi
    have he : s i ⊆ ⋃ j ∈ K, s j := fun _ hx ↦ mem_iUnion₂.mpr ⟨i, hi, hx⟩
    change (s i \ _).Finite
    rw [sdiff_eq_empty.mpr he]
    exact finite_empty
  block A ha h := low_univ (low_mono (fun n _ ↦ forced (h n)) ha)

/-- The double finiteness bound separates α₄ from α₃. -/
def four : Plan where
  yes := .four
  no := .three
  small := allowed false false
  mono := allowed_mono
  union := allowed_union
  rows := allowed_row
  thin s hs := by
    obtain ⟨f, hi, hf⟩ := choose_distinct s hs.1
    have hu : range f ⊆ ⋃ i, s i := by
      rintro _ ⟨i, rfl⟩
      exact mem_iUnion.mpr ⟨i, hf i⟩
    by_cases h : ∃ n, (row n ∩ range f).Infinite
    · obtain ⟨n, hn⟩ := h
      refine ⟨_, inter_subset_right.trans hu, hn,
        allowed_mono inter_subset_left (allowed_row n), ?_⟩
      intro he
      apply hn
      apply (Set.Finite.image f he).subset
      rintro _ ⟨hx, i, rfl⟩
      exact ⟨i, ⟨f i, hf i, hx, mem_range_self i⟩, rfl⟩
    · refine ⟨_, hu, infinite_range_of_injective hi, ?_, ?_⟩
      · exact low_mono (fun n hn ↦ False.elim (h ⟨n, hn⟩)) low_empty
      · exact infinite_univ.mono fun i _ ↦ ⟨_, hf i, mem_range_self i⟩
  block _ ha h := h ha


private def sparse (S : Set D) := ∀ n, (row n ∩ S).Finite

private def tails (s : ℕ → Set D) : Set D :=
  {x | ∃ i ≤ x.1, sparse (s i) ∧ x ∈ s i}

private theorem tails_subset (s : ℕ → Set D) : tails s ⊆ ⋃ i, s i := by
  rintro x ⟨i, _, _, hx⟩
  exact mem_iUnion.mpr ⟨i, hx⟩

private theorem tails_sparse (s : ℕ → Set D) : sparse (tails s) := by
  intro n
  have hf : {i ∈ Iic n | sparse (s i)}.Finite := (finite_Iic _).subset fun _ h ↦ h.1
  apply (hf.biUnion (fun i hi ↦ hi.2 n)).subset
  rintro x ⟨he, i, hi, hs, hx⟩
  exact mem_iUnion₂.mpr ⟨i, ⟨hi.trans_eq (show x.1 = n from he), hs⟩, he, hx⟩

private theorem tails_hit {s : ℕ → Set D} {i : ℕ} (hi : (s i).Infinite) (hs : sparse (s i)) :
    (s i ∩ tails s).Infinite := by
  apply (hi.sdiff ((finite_Iio i).biUnion fun n _ ↦ hs n)).mono
  intro x hx
  exact ⟨hx.1, i, le_of_not_gt fun h ↦
    hx.2 (mem_iUnion₂.mpr ⟨x.1, h, rfl, hx.1⟩), hs, hx.1⟩

private theorem finite_low {n : ℕ} {S : Set D} (hs : S.Finite) : S ∉ along n := by
  apply Ultrafilter.compl_mem_iff_notMem.mp
  change Prod.mk n ⁻¹' Sᶜ ∈ hyperfilter ℕ
  rw [preimage_compl]
  exact hyperfilter_le_cofinite (hs.preimage (Prod.mk_right_injective n).injOn).compl_mem_cofinite

private theorem splitSets (s : ℕ → Set D) (n : ℕ) :
    ∃ A ⊆ row n ∩ ⋃ i, s i, A ∉ along n ∧
      ∀ i, (row n ∩ s i).Infinite → (s i ∩ A).Infinite := by
  classical
  let e : ℕ × (ℕ × ℕ) ≃ ℕ :=
    (Equiv.prodCongr (Equiv.refl ℕ) Nat.pairEquiv).trans Nat.pairEquiv
  let t (i : ℕ) := if (row n ∩ s i).Infinite then row n ∩ s i else univ
  have ht (i : ℕ) : (t i).Infinite := by
    unfold t
    split_ifs with h
    · exact h
    · exact infinite_univ
  obtain ⟨f, hf, hm⟩ := choose_distinct (fun k ↦ t (e.symm k).1) (fun k ↦ ht _)
  let C (j : ℕ) := range fun p : ℕ × ℕ ↦ f (e (p.1, j, p.2))
  have hd : Disjoint (C 0) (C 1) := by
    rw [disjoint_iff_forall_ne]
    rintro _ ⟨u, rfl⟩ _ ⟨v, rfl⟩ he
    exact Nat.zero_ne_one (Prod.mk.inj (Prod.mk.inj (e.injective (hf he))).2).1
  obtain ⟨j, hj⟩ : ∃ j, C j ∉ along n := by
    by_contra! h
    obtain ⟨x, hx, hy⟩ := Ultrafilter.nonempty_of_mem (inter_mem (h 0) (h 1))
    exact disjoint_left.mp hd hx hy
  refine ⟨C j ∩ (row n ∩ ⋃ i, s i), inter_subset_right,
    fun h ↦ hj (mem_of_superset h inter_subset_left), fun i hi ↦ ?_⟩
  have inj : Injective fun k ↦ f (e (i, j, k)) :=
    fun _ _ he ↦ (Prod.mk.inj (Prod.mk.inj (e.injective (hf he))).2).2
  apply (infinite_range_of_injective inj).mono
  rintro _ ⟨k, rfl⟩
  have hx : f (e (i, j, k)) ∈ row n ∩ s i := by simpa [t, hi] using hm (e (i, j, k))
  exact ⟨hx.2, ⟨(i, k), rfl⟩, hx.1, mem_iUnion.mpr ⟨i, hx.2⟩⟩

/-- An ultrafilter test in each row and only finitely many exceptions. -/
def two : Plan where
  yes := .two
  no := .half
  small := allowed false true
  mono := allowed_mono
  union := allowed_union
  rows := allowed_row
  thin s hs := by
    choose A hA hn hh using splitSets s
    let B := tails s ∪ ⋃ n, A n
    have hit (i) : (s i ∩ B).Infinite := by
      by_cases h : sparse (s i)
      · exact (tails_hit (hs.1 i) h).mono (inter_subset_inter Subset.rfl subset_union_left)
      · unfold sparse at h
        push Not at h
        obtain ⟨n, h⟩ := h
        exact (hh n i h).mono (inter_subset_inter Subset.rfl
          ((subset_iUnion A n).trans subset_union_right))
    refine ⟨B, union_subset (tails_subset s) (iUnion_subset fun n ↦
      (hA n).trans inter_subset_right), (hit 0).mono inter_subset_right, ?_, hit⟩
    refine low_mono ?_ low_empty
    intro n h
    apply False.elim
    apply h
    refine low_mono ?_ (low_union (finite_low (n := n) (tails_sparse s n)) (hn n))
    rintro x ⟨hx, ht | ht⟩
    · exact Or.inl ⟨hx, ht⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp ht
    have he : m = n := (show x.1 = m from (hA m hm).1).symm.trans hx
    exact Or.inr (he ▸ hm)
  block _ ha h := h (Set.Finite.subset ha fun _ hi ↦ forced hi)

private theorem frequently {s : ℕ → Set D} (hs : {i | sparse (s i)}.Finite) :
    ∃ K : Set ℕ, K ∉ hyperfilter ℕ ∧
      {i | ∃ n ∈ K, (row n ∩ s i).Infinite}.Infinite := by
  classical
  let H := {i | sparse (s i)}ᶜ
  have hi : H.Infinite := by
    apply (infinite_univ.sdiff hs).mono
    exact fun _ h ↦ h.2
  have ex (i : H) : ∃ n, (row n ∩ s i).Infinite := by
    by_contra! h
    exact i.property (show sparse (s i) from h)
  choose g hg using ex
  by_cases h : (range g).Finite
  · exact ⟨range g, low_fin (b := true) h,
      hi.mono fun i h ↦ ⟨_, mem_range_self (⟨i, h⟩ : H), hg _⟩⟩
  obtain ⟨K, hk, hinf, hn⟩ := InfiniteThinning.exists_infinite_subset_notMem h (hyperfilter ℕ)
  refine ⟨K, hn, fun hf ↦ hinf ?_⟩
  apply (Set.Finite.image g (hf.preimage (Subtype.val_injective.injOn))).subset
  intro n hnk
  obtain ⟨i, rfl⟩ := hk hnk
  exact ⟨i, ⟨_, hnk, hg i⟩, rfl⟩

/-- Finite intersections with all rows outside an ultrafilter-small set of exceptions. -/
def three : Plan where
  yes := .three
  no := .two
  small := allowed true false
  mono := allowed_mono
  union := allowed_union
  rows := allowed_row
  thin s hs := by
    by_cases h : {i | sparse (s i)}.Infinite
    · obtain ⟨j, hj⟩ := h.nonempty
      refine ⟨_, tails_subset s, (tails_hit (hs.1 j) hj).mono inter_subset_right,
        low_mono ?_ low_empty, ?_⟩
      · exact fun i hi ↦ False.elim (hi (tails_sparse s i))
      · apply h.mono
        exact fun i hi ↦ tails_hit (hs.1 i) hi
    obtain ⟨K, hk, hi⟩ := frequently (not_infinite.mp h)
    let A := {x : D | x.1 ∈ K} ∩ ⋃ i, s i
    have hit : {i | (s i ∩ A).Infinite}.Infinite := by
      apply hi.mono
      rintro i ⟨n, hn, h⟩
      apply h.mono
      intro x hx
      exact ⟨hx.2, show x.1 ∈ K from (show x.1 = n from hx.1).symm ▸ hn, mem_iUnion.mpr ⟨i, hx.2⟩⟩
    obtain ⟨i, hi⟩ := hit.nonempty
    refine ⟨A, inter_subset_right, (show (s i ∩ A).Infinite from hi).mono inter_subset_right,
      ?_, hit⟩
    refine low_mono ?_ (show low (hyperfilter ℕ) true K from hk)
    intro n hn
    obtain ⟨x, hx, hm⟩ := (show (row n ∩ A).Infinite from hn).nonempty
    exact (show x.1 = n from hx) ▸ (show x.1 ∈ K from hm.1)
  block A ha h := low_univ (low_mono (fun i _ ↦ h i) ha)

/-- Both conclusions of the matrix construction under the continuum hypothesis. -/
theorem separates (p : Plan) (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Space p.yes (Point p) ∧ ¬Space p.no (Point p) :=
  ⟨positive p h, negative p h⟩

/-- The positive property for the half construction. -/
theorem half_yes (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Space .half (Point half) := positive half h

/-- Failure of the next stronger property for the half construction. -/
theorem half_no (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬Space .one (Point half) := negative half h

/-- The positive property for the two construction. -/
theorem two_yes (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Space .two (Point two) := positive two h

/-- Failure of the next stronger property for the two construction. -/
theorem two_no (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬Space .half (Point two) := negative two h

/-- The positive property for the three construction. -/
theorem three_yes (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Space .three (Point three) := positive three h

/-- Failure of the next stronger property for the three construction. -/
theorem three_no (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬Space .two (Point three) := negative three h

/-- The positive property for the four construction. -/
theorem four_yes (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Space .four (Point four) := positive four h

/-- Failure of the next stronger property for the four construction. -/
theorem four_no (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬Space .three (Point four) := negative four h

end TopologyByExample.Alpha.Matrix

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.CountableCofinalityTopology
section _Consolidated_003

/-!
# Local bases in the space of countable-cofinality ordinals

At each point, countably many lower bounds suffice to define the neighbourhood filter.
Open initial segments isolate the least element of any nonempty subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Ordinal Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals

private theorem countablyGenerated_nhds (a : Ordinal.{0}) (ha : a.cof ≤ ℵ₀) :
    (𝓝 a).IsCountablyGenerated := by
  obtain ⟨s, hs, hm⟩ := Order.exists_cof_eq (Iio a)
  have : Countable s := by
    rw [← mk_le_aleph0_iff, hm, Ordinal.cof_Iio, ← lift_cof]
    simpa only [lift_cof, lift_aleph0, ge_iff_le] using Cardinal.lift_le.mpr ha
  have he : 𝓝 a = (⨅ c : s, 𝓟 (Ioi c.val.val)) ⊓ 𝓟 (Iic a) := by
    refine le_antisymm (le_inf (le_iInf fun c ↦ le_principal_iff.mpr
      (isOpen_Ioi.mem_nhds c.val.property))
      (le_principal_iff.mpr (SuccOrder.isOpen_Iic.mem_nhds (mem_Iic.mpr le_rfl)))) ?_
    rw [nhds_eq_order]
    refine le_inf (le_iInf₂ fun b hb ↦ ?_) (le_iInf₂ fun b hb ↦ ?_)
    · obtain ⟨c, hc, hbc⟩ := hs ⟨b, hb⟩
      exact inf_le_left.trans (iInf_le_of_le (⟨c, hc⟩ : s)
        (principal_mono.mpr (Ioi_subset_Ioi hbc)))
    · exact inf_le_right.trans (principal_mono.mpr (Iic_subset_Iio.mpr hb))
  rw [he]
  infer_instance

/-- The countable-cofinality ordinals up to ω₁ · ω are first countable. -/
theorem firstCountableTopology : FirstCountableTopology Space := by
  have : FirstCountableTopology Big := by
    constructor
    intro x
    have := countablyGenerated_nhds x.val (mem_carrierSet.mp x.property).2
    rw [nhds_subtype]
    infer_instance
  exact homeomorph.isInducing.firstCountableTopology

/-- The countable-cofinality ordinals up to ω₁ · ω form a scattered space. -/
theorem scatteredSpace : ScatteredSpace Space := by
  have : ScatteredSpace Ordinal.{0} := scatteredSpace_of_isOpen_Iic fun _ ↦ SuccOrder.isOpen_Iic
  exact ScatteredSpace.of_injective (Subtype.val_injective.comp homeomorph.injective)
    (continuous_subtypeVal.comp homeomorph.continuous)

end TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.DescendingCircles
section _Consolidated_004

/-!
# Relative contractions without simply connected neighbourhoods

A sequence of nested tails contracts one level at a time. Every neighbourhood
of the limit point nevertheless has a retract homeomorphic to the pseudocircle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DescendingCircles

/-- The limit point, two increasing chains and two maximal points at each level. -/
inductive Point
  | p
  | r (n : ℕ)
  | c (n : ℕ)
  | tip (n : ℕ) (b : Bool)

open Point

instance : Countable Point := by
  let f : Point → Unit ⊕ ℕ ⊕ ℕ ⊕ (ℕ × Bool)
    | p => .inl ()
    | r n => .inr (.inl n)
    | c n => .inr (.inr (.inl n))
    | tip n b => .inr (.inr (.inr (n, b)))
  exact Function.Injective.countable (f := f) (by
    rintro (_ | _ | _ | _) (_ | _ | _ | _) <;> simp [f])

instance : Nontrivial Point := ⟨p, r 0, by simp only [ne_eq, reduceCtorEq, not_false_eq_true]⟩

/-- The right chain joins the central chain one level later. -/
def rel : Point → Point → Prop
  | p, r _ => False
  | p, _ => True
  | r i, r j => i ≤ j
  | r i, c j => i < j
  | c i, c j => i ≤ j
  | r i, tip j _ => i ≤ j
  | c i, tip j _ => i ≤ j
  | tip i a, tip j b => i = j ∧ a = b
  | _, _ => False

variable {x y z : Point}

private theorem rel_self (x : Point) : rel x x := by cases x <;> simp [rel]

private theorem rel_trans (h : rel x y) (g : rel y z) : rel x z := by
  cases x <;> cases y <;> cases z <;> simp [rel] at * <;> grind

private theorem rel_antisymm (h : rel x y) (g : rel y x) : x = y := by
  cases x <;> cases y <;> simp [rel] at * <;> grind

instance : TopologicalSpace Point where
  IsOpen U := (∀ x ∈ U, ∀ y, rel x y → y ∈ U) ∧ (p ∈ U → ∃ n, r n ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ ↦ ⟨0, trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun _ hx _ h ↦ ⟨hu.1 _ hx.1 _ h, hv.1 _ hx.2 _ h⟩, fun hs ↦ ?_⟩
    obtain ⟨n, hn⟩ := hu.2 hs.1
    obtain ⟨m, hm⟩ := hv.2 hs.2
    exact ⟨max n m, hu.1 _ hn _ (le_max_left _ _), hv.1 _ hm _ (le_max_right _ _)⟩
  isOpen_sUnion S hs := by
    refine ⟨fun _ ⟨u, hu, hx⟩ _ h ↦ ⟨u, hu, (hs u hu).1 _ hx _ h⟩, ?_⟩
    rintro ⟨u, hu, hx⟩
    obtain ⟨n, hn⟩ := (hs u hu).2 hx
    exact ⟨n, u, hu, hn⟩

private theorem spec_iff : y ⤳ x ↔ rel x y := by
  rw [specializes_iff_forall_open]
  refine ⟨fun h ↦ ?_, fun g _ ho hx ↦ ho.1 _ hx _ g⟩
  have ho : IsOpen {z | ¬rel z y} := by
    refine ⟨fun a ha b hab hby ↦ ha (rel_trans hab hby), fun hs ↦ ?_⟩
    cases y with
    | r n => exact ⟨n + 1, Nat.not_succ_le_self n⟩
    | _ => exact (hs trivial).elim
  by_contra hn
  exact h _ ho hn (rel_self y)

instance : T0Space Point := (t0Space_iff_inseparable _).mpr fun _ _ h ↦
  rel_antisymm (spec_iff.mp h.symm.specializes) (spec_iff.mp h.specializes)

private def tail (n : ℕ) : Set Point := {x | ∀ i, x = r i → n ≤ i}

private theorem p_mem (n : ℕ) : p ∈ tail n := by simp only [tail, mem_ofPred_eq, reduceCtorEq,
    IsEmpty.forall_iff, implies_true]

private theorem tail_upper {n : ℕ} (hx : x ∈ tail n) (h : rel x y) : y ∈ tail n := by
  intro i hi
  subst y
  cases x with
  | r j => exact (hx j rfl).trans h
  | _ => contradiction

private theorem tail_open (n : ℕ) : IsOpen (tail n) :=
  ⟨fun _ hx _ h ↦ tail_upper hx h, fun _ ↦ ⟨n, by simp [tail]⟩⟩

private theorem tail_sub {W : Set Point} (hw : W ∈ 𝓝 p) : ∃ n, tail n ⊆ W := by
  obtain ⟨U, hu, ho, hp⟩ := mem_nhds_iff.mp hw
  obtain ⟨n, hn⟩ := ho.2 hp
  refine ⟨n, fun x hx ↦ hu ?_⟩
  cases x with
  | r i => exact ho.1 _ hn _ (hx i rfl)
  | _ => exact ho.1 _ hp _ trivial

private def shift : Point → Point
  | r n => r (n - 1)
  | x => x

private def cross : Point → Point
  | r n => c n
  | x => x

private theorem shift_cont : Continuous shift := by
  apply continuous_def.mpr
  intro U hu
  refine ⟨fun x hx y h ↦ hu.1 _ hx _ ?_, fun hp ↦ ?_⟩
  · cases x <;> cases y <;> simp [shift, rel] at * <;> omega
  obtain ⟨n, hn⟩ := hu.2 hp
  exact ⟨n + 1, hn⟩

private theorem cross_cont : Continuous cross := by
  apply continuous_def.mpr
  intro U hu
  refine ⟨fun x hx y h ↦ hu.1 _ hx _ ?_, fun hp ↦ ?_⟩
  · cases x <;> cases y <;> simp [cross, rel] at * <;> omega
  exact ⟨0, hu.1 p hp (c 0) trivial⟩

private theorem shift_mem {n : ℕ} (hx : x ∈ tail (n + 1)) : shift x ∈ tail n := by
  intro i hi
  cases x with
  | r j => rw [← r.inj hi]; exact Nat.le_sub_one_of_lt (hx j rfl)
  | _ => contradiction

private theorem cross_mem (n : ℕ) (x : Point) : cross x ∈ tail n := by
  cases x <;> simp [cross, tail]

private theorem shift_cross {n : ℕ} (hx : x ∈ tail (n + 1)) : rel (shift x) (cross x) := by
  cases x with
  | r i => exact Nat.sub_lt ((Nat.zero_le n).trans_lt (hx i rfl)) Nat.one_pos
  | _ => exact rel_self _

/-- The inclusion of the next tail contracts by three specialisation jumps. -/
theorem lc : LocallyContractibleSpace Point := by
  intro x U hu
  by_cases he : x = p
  · subst x
    obtain ⟨n, hn⟩ := tail_sub hu
    have hsub : tail (n + 1) ⊆ U := fun x hx ↦ hn fun i hi ↦
      (Nat.le_succ n).trans (hx i hi)
    refine ⟨_, hsub, (tail_open _).mem_nhds (p_mem _), ⟨⟨p, hn (p_mem n)⟩, ?_⟩⟩
    let s : C(tail (n + 1), U) :=
      ⟨fun y ↦ ⟨shift y.val, hn (shift_mem y.property)⟩,
        (shift_cont.comp continuous_subtypeVal).subtype_mk _⟩
    let t : C(tail (n + 1), U) :=
      ⟨fun y ↦ ⟨cross y.val, hn (cross_mem n y)⟩,
        (cross_cont.comp continuous_subtypeVal).subtype_mk _⟩
    have hs : (ContinuousMap.inclusion hsub).Homotopic s :=
      SpecializationContractions.homotopic_of_specializes fun y ↦
        (subtype_specializes_iff _ _).mpr (spec_iff.mpr (by
          change rel (shift y.val) y.val
          cases y.val <;> simp [rel, shift]))
    have ht : t.Homotopic s :=
      SpecializationContractions.homotopic_of_specializes fun y ↦
        (subtype_specializes_iff _ _).mpr (spec_iff.mpr (shift_cross y.property))
    refine (hs.trans ht.symm).trans (SpecializationContractions.homotopic_of_specializes ?_)
    intro y
    exact (subtype_specializes_iff _ _).mpr (spec_iff.mpr (show rel p (cross y.val) by
      cases y.val <;> trivial))
  let A := {y | rel x y}
  have ha : IsOpen A := by
    refine ⟨fun _ hx _ h ↦ rel_trans hx h, fun hp ↦ ?_⟩
    cases x <;> contradiction
  have hx : x ∈ A := rel_self _
  have hi : A ⊆ U := by
    obtain ⟨W, hw, ho, h⟩ := mem_nhds_iff.mp hu
    exact fun _ hy ↦ hw (ho.1 _ h _ hy)
  have : ContractibleSpace A := SpecializationContractions.contractible_of_extremum
    ⟨x, hx⟩ (.inl fun y ↦ (subtype_specializes_iff _ _).mpr (spec_iff.mpr y.property))
  exact ⟨A, hi, ha.mem_nhds hx, (id_nullhomotopic A).comp_right (ContinuousMap.inclusion hi)⟩


open TwoTops

/-- Labels for the two lower points of the pseudocircle. -/
abbrev Label := Multiplicative (ZMod 2)

private def other : Label := Multiplicative.ofAdd 1

private theorem other_ne : other ≠ 1 := fun h ↦ one_ne_zero
  (show (1 : ZMod 2) = 0 from congrArg Multiplicative.toAdd h)

private def branch (n : ℕ) : TwoTops Label → Point
  | a => tip n false
  | b => tip n true
  | TwoTops.lower s => if s = 1 then p else r n

private theorem continuous_branch (n : ℕ) : Continuous (branch n) := by
  apply continuous_def.mpr
  intro U hu s hs
  change (if s = 1 then p else r n) ∈ U at hs
  split at hs
  · exact ⟨hu.1 _ hs (tip n false) trivial, hu.1 _ hs (tip n true) trivial⟩
  exact ⟨hu.1 _ hs (tip n false) le_rfl, hu.1 _ hs (tip n true) le_rfl⟩

private def collapse (n : ℕ) : Point → TwoTops Label
  | p => lower 1
  | r m => if m = n then lower other else a
  | c m => if m ≤ n then lower 1 else a
  | tip m d => if m = n ∧ d = true then b else a

private theorem retract (n : ℕ) : Function.LeftInverse (collapse n) (branch n) := by
  rintro (_ | _ | i)
  · simp only [collapse, branch, Bool.false_eq_true, and_false, ↓reduceIte]
  · simp only [collapse, branch, and_self, ↓reduceIte]
  have hi : i = 1 ∨ i = other :=
    ((show ∀ t : ZMod 2, t = 0 ∨ t = 1 by decide) i.toAdd).imp
      (fun h ↦ Multiplicative.toAdd.injective h)
      (fun h ↦ Multiplicative.toAdd.injective h)
  rcases hi with rfl | rfl <;> simp [branch, collapse, other_ne]

private theorem collapse_upper {n : ℕ} {U : Set (TwoTops Label)} (hu : IsOpen U)
    (hx : x ∈ tail n) (h : rel x y) (he : collapse n x ∈ U) : collapse n y ∈ U := by
  have h₁ : TwoTops.lower (1 : Label) ∈ U → a ∈ U ∧ b ∈ U := hu 1
  have h₂ : TwoTops.lower other ∈ U → a ∈ U ∧ b ∈ U := hu other
  cases x <;> cases y <;> simp [rel, collapse, tail] at h he hx ⊢ <;> grind

private theorem continuous_collapse {n : ℕ} {W : Set Point} (hw : W ⊆ tail n) :
    Continuous (fun x : W ↦ collapse n x.val) := by
  apply continuous_def.mpr
  intro U hu
  have ho : IsOpen (tail n ∩ collapse n ⁻¹' U) := by
    refine ⟨fun x hx y hy ↦ ⟨tail_upper hx.1 hy, collapse_upper hu hx.1 hy hx.2⟩, fun hp ↦ ?_⟩
    have ha := (hu 1 hp.2).1
    exact ⟨n + 1, by simp [tail], by simpa [collapse] using ha⟩
  convert ho.preimage (continuous_subtypeVal (p := fun x ↦ x ∈ W)) using 1
  ext x
  exact ⟨fun h ↦ ⟨hw x.property, h⟩, fun h ↦ h.2⟩

/-- Each neighbourhood of the limit point retracts onto a pseudocircle. -/
theorem circle_retract {W : Set Point} (hw : W ∈ 𝓝 p) :
    ∃ i : C(TwoTops Label, W), ∃ q : C(W, TwoTops Label), Function.LeftInverse q i := by
  classical
  obtain ⟨m, hm⟩ := tail_sub hw
  have hex : ∃ n, r n ∈ W := ⟨m, hm (by simp [tail])⟩
  let n := Nat.find hex
  have hs : W ⊆ tail n := by
    intro x hx i hi
    subst x
    exact Nat.find_min' hex hx
  have hi (s : TwoTops Label) : branch n s ∈ W := by
    cases s with
    | a | b => exact hm (by simp [branch, tail])
    | lower s =>
      simp only [branch]
      split
      · exact mem_of_mem_nhds hw
      exact Nat.find_spec hex
  exact ⟨⟨fun s ↦ ⟨_, hi s⟩, (continuous_branch n).subtype_mk hi⟩,
    ⟨_, continuous_collapse hs⟩, retract n⟩

/-- The limit point has no simply connected neighbourhood. -/
theorem not_weak : ¬LocalHomotopy.WeakLocalSimple Point := by
  intro h
  obtain ⟨W, hw, hs⟩ := h p
  obtain ⟨i, q, he⟩ := circle_retract hw
  have : Subsingleton (FundamentalGroup (TwoTops Label) a) := by
    apply LocalHomotopy.subsingleton_of_loops
    intro γ
    exact LocalHomotopy.contract_section i q he a univ
      (fun _ _ ↦ SimplyConnectedSpace.paths_homotopic _ _) γ (fun _ ↦ trivial)
  obtain ⟨f, hf⟩ := TwoTops.quotient (G := Label)
  exact not_subsingleton Label hf.subsingleton

/-- The two minimal points witness compactness. -/
theorem compact : CompactSpace Point := by
  classical
  refine ⟨isCompact_iff_finite_subcover.mpr fun U hu hcov ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ p))
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov (mem_univ (r 0)))
  refine ⟨{i, j}, fun x _ ↦ ?_⟩
  cases x with
  | r k => exact mem_biUnion (by simp : j ∈ ({i, j} : Finset _)) ((hu j).1 _ hj _ (Nat.zero_le k))
  | _ => exact mem_biUnion (by simp : i ∈ ({i, j} : Finset _)) ((hu i).1 _ hi _ trivial)

end TopologyByExample.DescendingCircles

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.CofiniteSigns
section _Consolidated_005

/-!
# Torsion in a hyperconnected space

An inclusion of a union of path components induces split injections in
singular homology. Adjoining a countable dense cofinite subspace to the
antipodal quotient of the nonzero sign triples gives a hyperconnected
Noetherian space with torsion in integral homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Convexity CategoryTheory

universe u

namespace TopologyByExample.ComponentInclusion

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

noncomputable section

variable (R : Type) [CommRing R] (r : Y → X)
    (hr : ∀ (n : ℕ) (s : C(StdSimplex ℝ (Fin (n + 1)), Y)), Continuous (r ∘ s))

private def push (n : ℕ) : ConcreteChain R Y n →ₗ[R] ConcreteChain R X n :=
  Finsupp.lmapDomain R R (fun s ↦ (⟨r ∘ s, hr n s⟩ : C(StdSimplex ℝ (Fin (n + 1)), X)))

private theorem commute (n : ℕ) :
    (concreteBoundary R X n).comp (push R r hr (n + 1)) =
      (push R r hr n).comp (concreteBoundary R Y n) := by
  apply Finsupp.lhom_ext'
  intro s
  apply LinearMap.ext
  intro t
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, push, Finsupp.lmapDomain_apply,
    Finsupp.mapDomain_single, concreteBoundary_single, map_sum, map_smul]
  rfl

private def retraction :
    concreteSingularChainComplex R Y ⟶ concreteSingularChainComplex R X where
  f n := ModuleCat.ofHom (push R r hr n)
  comm' i j hij := by
    change j + 1 = i at hij
    subst hij
    rw [concreteSingularChainComplex_d_succ, concreteSingularChainComplex_d_succ]
    apply ModuleCat.hom_ext
    exact commute R r hr j

include hr in
private theorem splits (i : C(X, Y)) (hi : Function.LeftInverse r i) :
    concreteSingularChainMap R i ≫ retraction R r hr = 𝟙 _ := by
  apply HomologicalComplex.Hom.ext
  funext n
  rw [HomologicalComplex.comp_f, HomologicalComplex.id_f]
  apply ModuleCat.hom_ext
  change (push R r hr n).comp (concreteMapChain R i n) = LinearMap.id
  apply Finsupp.lhom_ext'
  intro s
  apply LinearMap.ext
  intro t
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, push, concreteMapChain_single,
    Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, LinearMap.id_apply]
  exact congrArg (fun z ↦ Finsupp.single z t) (ContinuousMap.ext (fun x ↦ hi (s x)))

include hr in
/-- A left inverse continuous on singular simplices induces a left inverse on homology. -/
theorem split_of_simplexwise (i : C(X, Y)) (hi : Function.LeftInverse r i) (n : ℕ) :
    ∃ p : SingularHomology R Y n ⟶ SingularHomology R X n, singularHomologyMap R i n ≫ p = 𝟙 _ := by
  refine ⟨(singularHomologyIsoConcrete R Y n).hom ≫
    HomologicalComplex.homologyMap (retraction R r hr) n ≫
    (singularHomologyIsoConcrete R X n).inv, ?_⟩
  rw [← Category.assoc, singularHomologyMap, singularHomologyIsoConcrete_naturality,
    Category.assoc, ← Category.assoc (HomologicalComplex.homologyMap _ _),
    ← HomologicalComplex.homologyMap_comp, splits R r hr i hi, HomologicalComplex.homologyMap_id,
    Category.id_comp, Iso.hom_inv_id]

end

/-- A nonempty union of path components is a direct summand on singular homology. -/
theorem split_of_components [Nonempty X] (R : Type) [CommRing R] (i : C(X, Y))
    (hi : IsEmbedding i) (hc : ∀ x y, Joined (i x) y → y ∈ range i) (n : ℕ) :
    ∃ p : SingularHomology R Y n ⟶ SingularHomology R X n, singularHomologyMap R i n ≫ p = 𝟙 _ := by
  classical
  let a := Classical.choice (inferInstance : Nonempty X)
  let r (y : Y) := if y ∈ range i then Function.invFun i y else a
  have hri : Function.LeftInverse r i := by
    intro x
    exact (ite_eq_left (mem_range_self _)).trans (Function.leftInverse_invFun hi.injective x)
  apply split_of_simplexwise R r _ i hri
  intro k s
  by_cases h : ∃ t, s t ∈ range i
  · obtain ⟨t, x, hx⟩ := h
    apply hi.isInducing.continuous_iff.mpr
    have he : i ∘ r ∘ s = s := by
      funext u
      have hu : s u ∈ range i :=
        hc x _ (hx.symm ▸ (PathConnectedSpace.joined t u).map s.continuous)
      simp only [Function.comp_apply, r, ite_eq_left hu]
      exact Function.invFun_eq hu
    exact he.symm ▸ s.continuous
  push Not at h
  have he : r ∘ s = fun _ ↦ a := by
    funext t
    exact ite_eq_right (h t)
  rw [he]
  exact continuous_const

/-- Torsion-free integral homology passes to any nonempty union of path components. -/
theorem torsionFree_of_components [Nonempty X] [h : TorsionFreeHomologySpace Y] (i : C(X, Y))
    (hi : IsEmbedding i) (hc : ∀ x y, Joined (i x) y → y ∈ range i) :
    TorsionFreeHomologySpace X := by
  refine ⟨fun n x m hm hx ↦ ?_⟩
  obtain ⟨p, hp⟩ := split_of_components ℤ i hi hc n
  have hz : singularHomologyMap ℤ i n x = 0 :=
    h.out n _ m hm (by rw [← map_nsmul, hx, map_zero])
  have he : p (singularHomologyMap ℤ i n x) = x :=
    congrArg (fun f ↦ (f : SingularHomology ℤ X n ⟶ SingularHomology ℤ X n) x) hp
  rw [hz, map_zero] at he
  exact he.symm

end TopologyByExample.ComponentInclusion

namespace TopologyByExample.CofiniteSigns

/-- The antipodal sign quotient with an extra countable dense cofinite subset. -/
inductive Space
  /-- An orbit of nonzero sign triples. -/
  | old (x : SignTriples.Space)
  /-- A point of the dense cofinite subset. -/
  | extra (n : ℕ)

open Space

instance : Nonempty Space := ⟨extra 0⟩

instance : Infinite Space := Infinite.of_injective extra (by simp [Function.Injective])

instance : Countable Space := by
  have := SignTriples.finite
  apply Function.Surjective.countable (f := Sum.elim old extra)
  rintro (x | n)
  · exact ⟨.inl x, rfl⟩
  exact ⟨.inr n, rfl⟩

/-- The new points form an infinite subset. -/
theorem notFinite : ¬Finite Space := fun _ ↦ _root_.not_finite Space

instance : TopologicalSpace Space where
  IsOpen U := (U.Nonempty → Uᶜ.Finite) ∧ IsOpen (old ⁻¹' U)
  isOpen_univ := by simp only [univ_nonempty, compl_univ, finite_empty, imp_self, preimage_univ,
      isOpen_univ, and_self]
  isOpen_inter U V hu hv := by
    refine ⟨fun h ↦ ?_, hu.2.inter hv.2⟩
    rw [compl_inter]
    exact (hu.1 h.left).union (hv.1 h.right)
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨x, U, hU, hx⟩
      exact ((hs _ hU).1 ⟨x, hx⟩).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hU))
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ (hs _ hU).2

private theorem continuous_from_cofinite : Continuous (@CofiniteTopology.of Space).symm := by
  apply continuous_def.mpr
  intro U hU
  refine CofiniteTopology.isOpen_iff.mpr fun ⟨x, hx⟩ ↦ ?_
  exact (hU.1 ⟨_, hx⟩).preimage (CofiniteTopology.of.symm.injective.injOn)

/-- The space is Noetherian. -/
theorem noetherian : NoetherianSpace Space :=
  noetherianSpace_of_surjective _ continuous_from_cofinite CofiniteTopology.of.symm.surjective

/-- The space is hyperconnected. -/
theorem hyperconnected : PreirreducibleSpace Space := by
  have ho : IsPreirreducible (univ : Set (CofiniteTopology Space)) :=
    PreirreducibleSpace.isPreirreducible_univ
  have h := ho.image _ continuous_from_cofinite.continuousOn
  rw [image_univ, CofiniteTopology.of.symm.surjective.range_eq] at h
  exact ⟨h⟩

private theorem finite_of_extra {s : Set Space} (h : (extra ⁻¹' s).Finite) : s.Finite := by
  have := SignTriples.finite
  refine ((finite_range old).union (h.image extra)).subset ?_
  rintro (x | n) hx
  · exact .inl ⟨x, rfl⟩
  exact .inr ⟨n, hx, rfl⟩

private theorem embedding : IsEmbedding old := by
  refine ⟨⟨TopologicalSpace.ext ?_⟩, fun _ _ h ↦ old.inj h⟩
  funext U
  apply propext
  rw [isOpen_induced_iff]
  constructor
  · intro hU
    let V := old '' U ∪ range extra
    have he : old ⁻¹' V = U := by
      ext x
      simp only [preimage_union, mem_union, mem_preimage, mem_image, old.injEq, exists_eq_right,
          mem_range, reduceCtorEq, exists_const, or_false, V]
    refine ⟨V, ⟨fun _ ↦ finite_of_extra ?_, he.symm ▸ hU⟩, he⟩
    simp only [compl_sup, preimage_inter, preimage_compl, preimage_range, compl_univ, empty_subset,
        inf_of_le_right, finite_empty, V]
  rintro ⟨V, hV, rfl⟩
  exact hV.2

private def label : Space → CofiniteTopology ℕ
  | old _ => CofiniteTopology.of 0
  | extra n => CofiniteTopology.of (n + 1)

private theorem continuous_label : Continuous label := by
  apply continuous_def.mpr
  intro U hU
  constructor
  · rintro ⟨x, hx⟩
    have hf := CofiniteTopology.isOpen_iff.mp hU ⟨label x, hx⟩
    have hi : Function.Injective (label ∘ extra) := by
      intro n m h
      exact Nat.succ.inj (CofiniteTopology.of.injective h)
    have : ((label ∘ extra) ⁻¹' Uᶜ).Finite := hf.preimage hi.injOn
    exact finite_of_extra this
  exact (continuous_const (y := CofiniteTopology.of 0)).isOpen_preimage _ hU

private theorem components (x : SignTriples.Space) (y : Space) (h : Joined (old x) y) :
    y ∈ range old := by
  have he := TotallyPathDisconnectedSpace.eq_of_joined _ _ (h.map continuous_label)
  cases y with
  | old z => exact ⟨z, rfl⟩
  | extra n => exact (Nat.succ_ne_zero n (CofiniteTopology.of.injective he.symm)).elim

/-- The old subspace is embedded and saturated by path components. -/
theorem inclusion : IsEmbedding old ∧ ∀ x y, Joined (old x) y → y ∈ range old :=
  ⟨embedding, components⟩

/-- The integral homology of the old subspace contributes torsion. -/
theorem not_torsionFreeHomology : ¬TorsionFreeHomologySpace Space := by
  have := SignTriples.nonempty
  intro h
  exact SignTriples.not_torsionFreeHomology
    (ComponentInclusion.torsionFree_of_components ⟨old, embedding.continuous⟩ embedding components)

end TopologyByExample.CofiniteSigns

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.EulerComponents
section _Consolidated_006

/-!
# Euler characteristic and the openness of components

Finite-dimensional rational homology in degree zero implies that all
connected components are open. A countably infinite product example of
Euler characteristic zero has a path component which is not open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Convexity CategoryTheory

universe u

namespace TopologyByExample.EulerComponents

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous bijection whose inverse is continuous on all singular simplices
induces homology isomorphisms in every degree. -/
theorem homology_iso (R : Type) [CommRing R] (i : C(X, Y)) (r : Y → X)
    (hi : Function.LeftInverse r i) (hi' : Function.RightInverse r i)
    (hr : ∀ (n : ℕ) (s : C(StdSimplex ℝ (Fin (n + 1)), Y)), Continuous (r ∘ s)) (n : ℕ) :
    Nonempty (SingularHomology R X n ≃ₗ[R] SingularHomology R Y n) := by
  let g := ComponentInclusion.retraction R r hr
  have hg : g ≫ concreteSingularChainMap R i = 𝟙 _ := by
    apply HomologicalComplex.Hom.ext
    funext k
    rw [HomologicalComplex.comp_f, HomologicalComplex.id_f]
    apply ModuleCat.hom_ext
    change (concreteMapChain R i k).comp (ComponentInclusion.push R r hr k) = LinearMap.id
    apply Finsupp.lhom_ext'
    intro s
    apply LinearMap.ext
    intro t
    simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, ComponentInclusion.push,
      Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, concreteMapChain_single,
      LinearMap.id_apply]
    exact congrArg (fun z ↦ Finsupp.single z t) (ContinuousMap.ext (fun x ↦ hi' (s x)))
  let e : concreteSingularChainComplex R X ≅ concreteSingularChainComplex R Y :=
    ⟨concreteSingularChainMap R i, g, ComponentInclusion.splits R r hr i hi, hg⟩
  exact ⟨(singularHomologyIsoConcrete R X n ≪≫ HomologicalComplex.homologyMapIso e n ≪≫
    (singularHomologyIsoConcrete R Y n).symm).toLinearEquiv⟩

/-- Finite-dimensionality of the zeroth rational homology gives finitely
many path components. -/
theorem finite_components [h : EulerCharacteristicZeroSpace X] : Finite (ZerothHomotopy X) := by
  obtain ⟨_, _, hf, _⟩ := h
  have := hf 0
  exact (Module.finite_finsupp_self_iff.mp
    (Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℚ X))).resolve_left (not_subsingleton ℚ)

/-- Euler characteristic zero forces openness of all connected components. -/
theorem openComponents [EulerCharacteristicZeroSpace X] : LocalHomotopy.OpenComponents X := by
  have := finite_components (X := X)
  have : Finite (ConnectedComponents X) :=
    Finite.of_surjective _ ZerothHomotopy.toConnectedComponents_surjective
  exact LocalHomotopy.components_iff.mpr fun x ↦
    (SatH.isClopen_connectedComponent_of_finite x).isOpen

section Products

variable {A : Type*} {B : Type*} [TopologicalSpace A] [TopologicalSpace B]

private theorem paths_of_product [Nonempty A] (h : LocalHomotopy.OpenPathComponents (A × B)) :
    LocalHomotopy.OpenPathComponents B := by
  let x := Classical.choice (inferInstance : Nonempty A)
  let f : C(B, A × B) := ⟨fun y ↦ (x, y), continuous_const.prodMk continuous_id⟩
  refine LocalHomotopy.paths_iff.mpr fun y ↦ ?_
  have he : pathComponent y = f ⁻¹' pathComponent (f y) :=
    Set.ext fun _ ↦ ⟨fun h ↦ Joined.map h f.continuous, fun h ↦ Joined.map h continuous_snd⟩
  rw [he]
  exact (LocalHomotopy.paths_iff.mp h (f y)).preimage f.continuous

/-- A nonempty product has open path components exactly when both factors do. -/
theorem paths_product_iff [Nonempty A] [Nonempty B] :
    LocalHomotopy.OpenPathComponents (A × B) ↔
      LocalHomotopy.OpenPathComponents A ∧ LocalHomotopy.OpenPathComponents B := by
  constructor
  · intro h
    have hs := (LocalHomotopy.OpenPathComponents.congr (Homeomorph.prodComm A B)).mp h
    exact ⟨paths_of_product hs, paths_of_product h⟩
  rintro ⟨ha, hb⟩
  apply LocalHomotopy.paths_iff.mpr
  rintro ⟨a, b⟩
  rw [pathComponent_prod]
  exact (LocalHomotopy.paths_iff.mp ha a).prod (LocalHomotopy.paths_iff.mp hb b)

end Products

open CofinitePoint

private def join (Y : Type u) [TopologicalSpace Y] (X : Type u) [TopologicalSpace X] :
    C(((X × Y) ⊕ X), X × CofinitePoint Y) :=
  ⟨Sum.elim (fun p ↦ (p.1, base p.2)) (fun x ↦ (x, point)),
    continuous_sum_dom.mpr ⟨continuous_fst.prodMk (openEmbedding.continuous.comp continuous_snd),
      continuous_id.prodMk continuous_const⟩⟩

private def separate (Y : Type u) (X : Type u) : X × CofinitePoint Y → ((X × Y) ⊕ X)
  | (x, base y) => Sum.inl (x, y)
  | (x, point) => Sum.inr x

private theorem continuous_separate (hp : pathComponent (point : CofinitePoint Y) = {point})
    {Z : Type*} [TopologicalSpace Z] [PathConnectedSpace Z] (s : C(Z, X × CofinitePoint Y)) :
    Continuous (separate Y X ∘ s) := by
  by_cases h : ∃ z, (s z).2 = point
  · obtain ⟨z, hz⟩ := h
    have he : separate Y X ∘ s = fun t ↦ Sum.inr (s t).1 := by
      funext t
      have ht : (s t).2 ∈ pathComponent (s z).2 :=
        (PathConnectedSpace.joined z t).map (continuous_snd.comp s.continuous)
      rw [hz, hp] at ht
      change (s t).2 = point at ht
      change separate Y X ((s t).1, (s t).2) = _
      rw [ht]
      rfl
    rw [he]
    exact continuous_inr.comp (continuous_fst.comp s.continuous)
  push Not at h
  have hh (t : Z) : ∃ y, base y = (s t).2 := by
    cases he : (s t).2 with
    | point => exact (h t he).elim
    | base y => exact ⟨y, rfl⟩
  choose f hf using hh
  have hc : Continuous f := openEmbedding.isEmbedding.isInducing.continuous_iff.mpr
    ((show base ∘ f = fun t ↦ (s t).2 from funext hf).symm ▸ continuous_snd.comp s.continuous)
  have he : separate Y X ∘ s = fun t ↦ Sum.inl ((s t).1, f t) := by
    funext t
    change separate Y X ((s t).1, (s t).2) = _
    rw [← hf t]
    rfl
  rw [he]
  exact continuous_inl.comp ((continuous_fst.comp s.continuous).prodMk hc)

/-- Multiplication by a cofinite-point extension with two contractible path
components preserves Euler characteristic zero when the base is contractible. -/
theorem product_zero [ContractibleSpace Y] [EulerCharacteristicZeroSpace X]
    (hp : pathComponent (point : CofinitePoint Y) = {point}) :
    EulerCharacteristicZeroSpace (X × CofinitePoint Y) := by
  have h0 : EulerCharacteristicZeroSpace ((X × Y) ⊕ X) :=
    CWComplexes.sum_eulerZero
      (CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_right.mpr inferInstance)
      inferInstance
  have e (n : ℕ) : Nonempty (SingularHomology ℚ ((X × Y) ⊕ X) n ≃ₗ[ℚ]
      SingularHomology ℚ (X × CofinitePoint Y) n) := by
    apply homology_iso ℚ (join Y X) (separate Y X) _ _ (fun _ ↦ continuous_separate hp)
    · rintro (⟨x, y⟩ | x) <;> rfl
    rintro ⟨x, _ | y⟩ <;> rfl
  obtain ⟨N, hvan, hfin, hsum⟩ := h0
  refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hvan n hn
    exact (e n).some.symm.toEquiv.subsingleton
  · have := hfin n
    exact Module.Finite.equiv (e n).some
  convert hsum using 2 with n _
  rw [(e n).some.finrank_eq]

section Point

variable [T1Space X]

private def punctured (X : Type u) : Set (CofinitePoint (OpenExtension X)) :=
  {base OpenExtension.point}ᶜ

private theorem omit_points (s : Set (CofinitePoint (OpenExtension X))) (hs : s.Finite)
    (hq : base OpenExtension.point ∈ s) : IsOpen sᶜ := by
  refine ⟨⟨?_, fun h ↦ (h hq).elim⟩,
    fun _ ↦ by simpa only [compl_compl] using hs⟩
  have hi : Function.Injective (base ∘ (OpenExtension.some : X → OpenExtension X)) :=
    openEmbedding.injective.comp OpenExtension.some_injective
  exact (hs.preimage hi.injOn).isClosed.isOpen_compl

private theorem t1_punctured : T1Space (punctured X) := by
  constructor
  intro x
  let F : Set (CofinitePoint (OpenExtension X)) := {base OpenExtension.point, x.val}
  have hc : IsClosed F := isOpen_compl_iff.mp (omit_points F (by unfold F; simp) (by simp [F]))
  have he : ({x} : Set (punctured X)) = Subtype.val ⁻¹' F := by
    ext y
    have hn : y.val ≠ base OpenExtension.point := y.property
    simp only [mem_singleton_iff, Subtype.ext_iff, mem_preimage, mem_insert_iff, hn, false_or, F]
  rw [he]
  exact hc.preimage continuous_subtypeVal

variable [Countable X]

/-- In the cofinite-point extension of the open extension of a countable T₁
space the final point is a path component. -/
theorem singleton_component :
    pathComponent (point : CofinitePoint (OpenExtension X)) = {point} := by
  have := t1_punctured (X := X)
  have : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hq : IsOpen (punctured X) := omit_points _ (finite_singleton _) rfl
  have hc : IsClosed ({point} : Set (CofinitePoint (OpenExtension X))) := by
    apply isOpen_compl_iff.mp
    refine ⟨?_, by simp⟩
    have he : base ⁻¹' ({point}ᶜ : Set (CofinitePoint (OpenExtension X))) = univ := by
      ext
      simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff, reduceCtorEq,
          not_false_eq_true, mem_univ]
    rw [he]
    exact isOpen_univ
  refine Subset.antisymm ?_ (singleton_subset_iff.mpr (mem_pathComponent_self _))
  rintro y ⟨γ⟩
  let S := γ ⁻¹' {point}
  have ho : IsOpen S := by
    apply isOpen_iff_mem_nhds.mpr
    intro t ht
    have he : γ t = point := ht
    have hn : γ t ∈ punctured X := by simp only [punctured, he, mem_compl_iff, mem_singleton_iff,
        reduceCtorEq, not_false_eq_true]
    obtain ⟨U, ⟨hu, htu, hp⟩, hh⟩ := (isOpen_isPathConnected_basis t).mem_iff.mp
      ((hq.preimage γ.continuous).mem_nhds hn)
    have := isPathConnected_iff_pathConnectedSpace.mp hp
    let f : C(U, punctured X) := ⟨fun z ↦ ⟨γ z, hh z.property⟩,
      (γ.continuous.comp continuous_subtypeVal).subtype_mk _⟩
    refine Filter.mem_of_superset (hu.mem_nhds htu) fun z hz ↦ ?_
    have equ := TotallyPathDisconnectedSpace.eq_of_joined _ _
      ((PathConnectedSpace.joined (⟨z, hz⟩ : U) ⟨t, htu⟩).map f.continuous)
    exact (congrArg Subtype.val equ).trans he
  have hall := (show IsClopen S from ⟨hc.preimage γ.continuous, ho⟩).eq_univ
    ⟨0, show γ 0 = point from γ.source⟩
  have : γ 1 = point := (hall.symm ▸ mem_univ 1 : (1 : unitInterval) ∈ S)
  exact γ.target.symm.trans this

/-- The singleton path component at the final point is not open if the
initial space is infinite. -/
theorem not_open_paths [Infinite X] :
    ¬LocalHomotopy.OpenPathComponents (CofinitePoint (OpenExtension X)) := by
  intro h
  have ho := LocalHomotopy.paths_iff.mp h point
  rw [singleton_component] at ho
  have hi : Function.Injective (base ∘ (OpenExtension.some : X → OpenExtension X)) :=
    openEmbedding.injective.comp OpenExtension.some_injective
  have hf := (ho.2 rfl).preimage hi.injOn
  exact infinite_univ (α := X) (hf.subset (by intro x _; exact nofun))

end Point

/-- The product with the pseudocircle has zero Euler characteristic. -/
theorem eulerZero : EulerCharacteristicZeroSpace
    (Pseudocircle × CofinitePoint (OpenExtension (CofiniteTopology ℕ))) := by
  have := Pseudocircle.eulerZero
  have := GapTransfers.contractibleSpace_openExtension (X := CofiniteTopology ℕ)
  exact product_zero singleton_component

/-- There are countably infinitely many points in this product. -/
theorem countablyInfinite :
    Cardinal.mk (Pseudocircle × CofinitePoint (OpenExtension (CofiniteTopology ℕ))) =
      Cardinal.aleph0 := by
  have hi : Function.Injective
      (base ∘ (OpenExtension.some : CofiniteTopology ℕ → OpenExtension (CofiniteTopology ℕ))) :=
    openEmbedding.injective.comp OpenExtension.some_injective
  have := Infinite.of_injective _ hi
  exact Cardinal.mk_eq_aleph0 _

end TopologyByExample.EulerComponents

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.IncidenceBases
section _Consolidated_007

/-!
# Bases in incidence spaces and their disjoint sums

The countability of the underlying group makes even the collection
of all opens countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence

variable {G : Type*} [Group G] (S : Set G)

/-- A proper closed set is a finite union of blocks and singletons. -/
theorem closed_code {U : Set (Point S)} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ I : Finset G, ∃ D : Finset (Point S), Uᶜ = (⋃ i ∈ I, block S i) ∪ D := by
  classical
  obtain ⟨K, hK, he⟩ := (isOpen_iff.mp ho).1 hu
  let L := {i ∈ K | block S i ⊆ Uᶜ}
  have hl : L.Finite := hK.subset fun _ hx ↦ hx.1
  have hf (i) (hi : i ∈ K \ L) : (block S i \ U).Finite := by
    have hn : ¬block S i ⊆ Uᶜ := fun h ↦ hi.2 ⟨hi.1, h⟩
    obtain ⟨x, hx, hux⟩ := not_subset.mp hn
    exact (isOpen_iff.mp ho).2 i x (notMem_compl_iff.mp hux) hx
  have hd : (Uᶜ \ ⋃ i ∈ L, block S i).Finite := by
    refine (he.union ((show (K \ L).Finite from hK.sdiff).biUnion hf)).subset ?_
    rintro x ⟨hx, hn⟩
    by_cases h : x ∈ ⋃ i ∈ K, block S i
    · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp h
      exact Or.inr (mem_iUnion₂.mpr ⟨i, ⟨hi, fun hL ↦ hn (mem_iUnion₂.mpr ⟨i, hL, hxi⟩)⟩,
        hxi, hx⟩)
    · exact Or.inl ⟨hx, h⟩
  refine ⟨hl.toFinset, hd.toFinset, ?_⟩
  simp only [Finite.mem_toFinset, Finite.coe_toFinset]
  have hs : (⋃ i ∈ L, block S i) ⊆ Uᶜ := iUnion₂_subset fun _ hi ↦ hi.2
  exact (union_sdiff_cancel hs).symm

/-- Countable incidence spaces have only countably many open subsets. -/
theorem second [Countable G] : SecondCountableTopology (Point S) := by
  classical
  let f (p : Finset G × Finset (Point S)) :=
    ((⋃ i ∈ p.1, block S i) ∪ (p.2 : Set (Point S)))ᶜ
  refine isTopologicalBasis_opens.secondCountableTopology
    (((countable_range f).insert ∅).mono ?_)
  intro U hU
  rcases U.eq_empty_or_nonempty with h | h
  · exact Or.inl h
  obtain ⟨I, D, he⟩ := closed_code S hU h
  exact Or.inr ⟨(I, D), (congrArg (fun s ↦ sᶜ) he).symm.trans (compl_compl U)⟩

namespace Periodic

variable (F : System)

/-- Compact summands give a paracompact sum. -/
theorem para : ParacompactSpace F.total := by
  let (i : F.I) : NoetherianSpace (F.piece i) := noetherian
  exact inferInstanceAs (ParacompactSpace (Σ i, F.piece i))

/-- The summands are open and second countable. -/
theorem first [∀ i, Countable (F.G i)] : FirstCountableTopology F.total := by
  let (i : F.I) : SecondCountableTopology (F.piece i) := second _
  constructor
  intro x
  rw [Sigma.nhds_eq]
  infer_instance

attribute [local instance] multCountable

/-- Countably many second countable summands. -/
theorem sequenceSecond : SecondCountableTopology Y := by
  let (i : ℕ) : SecondCountableTopology (X i) := second _
  exact inferInstanceAs (SecondCountableTopology (Σ i, X i))

/-- The basis of compact open neighbourhoods inside single summands. -/
theorem basis : PrespectralSpace F.total where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
    rintro ⟨i, x⟩ U hx hU
    let V := Sigma.mk i ⁻¹' U
    have hc : IsCompact V := noetherianSpace_iff_isCompact.mp noetherian _
    exact ⟨_, ⟨isOpenMap_sigmaMk V (hU.preimage continuous_sigmaMk),
      hc.image continuous_sigmaMk⟩, ⟨x, hx, rfl⟩, image_preimage_subset _ _⟩

/-- Each summand is a compact clopen neighbourhood of its points. -/
theorem relativelyCompact : LocallyRelativelyCompactSpace F.total where
  exists_isOpen_isCompact_closure := by
    rintro ⟨i, x⟩
    let : NoetherianSpace (F.piece i) := noetherian
    exact ⟨_, isOpen_range_sigmaMk, ⟨x, rfl⟩, by
      rw [isClosed_range_sigmaMk.closure_eq]
      exact isCompact_range continuous_sigmaMk⟩

/-- Each nonempty open subset inside a summand is hyperconnected. -/
theorem lc : LocallyConnectedSpace F.total := by
  apply locallyConnectedSpace_iff_isTopologicalBasis_isOpen_isPreconnected.mpr
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
  rintro ⟨i, x⟩ U hx hU
  let := F.hyper i
  let V := Sigma.mk i ⁻¹' U
  have ho : IsOpen V := hU.preimage continuous_sigmaMk
  have hp : IsPreconnected V := by
    have hi := PreirreducibleSpace.isPreirreducible_univ.subset_irreducible
      (show V.Nonempty from ⟨x, hx⟩) ho Subset.rfl (subset_univ V)
    exact hi.2.isPreconnected
  exact ⟨_, ⟨isOpenMap_sigmaMk V ho, hp.image _ continuous_sigmaMk.continuousOn⟩,
    ⟨x, hx, rfl⟩, image_preimage_subset _ _⟩

/-- The closure of an open set fills every summand that it meets. -/
theorem ed : ExtremallyDisconnected F.total where
  open_closure U hU := by
    rw [isOpen_sigma_iff]
    intro i
    let := F.hyper i
    rw [isOpenMap_sigmaMk.preimage_closure_eq_closure_preimage continuous_sigmaMk]
    rcases (Sigma.mk i ⁻¹' U).eq_empty_or_nonempty with h | h
    · rw [h, closure_empty]
      exact isOpen_empty
    · rw [((hU.preimage continuous_sigmaMk).dense h).closure_eq]
      exact isOpen_univ

/-- Each summand is a nondegenerate compact connected subset. -/
theorem notPunctiform : ¬ PunctiformSpace F.total := by
  intro h
  obtain ⟨i⟩ := (inferInstance : Nonempty F.I)
  let := F.hyper i
  let : NoetherianSpace (F.piece i) := noetherian
  obtain ⟨x, y, hn⟩ := exists_pair_ne (F.piece i)
  have hs := h.out (range (Sigma.mk (β := F.piece) i)) (isCompact_range continuous_sigmaMk)
    (isPreconnected_range continuous_sigmaMk)
  exact hn (sigma_mk_injective (hs ⟨x, rfl⟩ ⟨y, rfl⟩))

/-- Each Boolean summand has countable neighbourhood bases. -/
theorem spectrumFirst : FirstCountableTopology spectrum.total := by
  let : ∀ i, Countable (spectrum.G i) := fun _ ↦ inferInstanceAs (Countable (V 2))
  exact first spectrum

/-- A countable deletion misses a nontrivial connected summand. -/
theorem noDispersion [Uncountable F.I] : ¬ HasCountableDispersionSet F.total := by
  intro h
  obtain ⟨D, hd, ht⟩ := h.exists_set
  obtain ⟨i, hi⟩ : ∃ i, i ∉ Sigma.fst '' D := by
    by_contra! he
    have hh := hd.image Sigma.fst
    rw [eq_univ_of_forall he] at hh
    exact not_countable (countable_univ_iff.mp hh)
  let := F.hyper i
  obtain ⟨x, y, hn⟩ := exists_pair_ne (F.piece i)
  have hm : range (Sigma.mk (β := F.piece) i) ⊆ Dᶜ := by
    rintro _ ⟨z, rfl⟩ hz
    exact hi ⟨_, hz, rfl⟩
  have hs := ht _ hm (isPreconnected_range continuous_sigmaMk)
  exact hn (sigma_mk_injective (hs ⟨x, rfl⟩ ⟨y, rfl⟩))

open Cardinal

/-- The identity elements, one in each open summand. -/
def sectionPoint (i : F.I) : F.total := ⟨i, ⟨1⟩⟩

/-- The identity section is closed and discrete. -/
theorem sectionClosed :
    IsClosed (range (sectionPoint F)) ∧ IsDiscrete (range (sectionPoint F)) := by
  constructor
  · rw [isClosed_sigma_iff]
    intro i
    have he : Sigma.mk i ⁻¹' range (sectionPoint F) = {(⟨1⟩ : F.piece i)} := by
      ext x
      constructor
      · rintro ⟨j, hj⟩
        have hji : j = i := congrArg Sigma.fst hj
        subst j
        exact (sigma_mk_injective (β := F.piece) (i := i) hj).symm
      · rintro rfl
        exact ⟨i, rfl⟩
    rw [he]
    exact isClosed_singleton
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨i, rfl⟩
    refine ⟨range (Sigma.mk (β := F.piece) i), isOpen_range_sigmaMk, ?_⟩
    ext z
    constructor
    · rintro ⟨⟨x, rfl⟩, ⟨j, he⟩⟩
      have hji : j = i := congrArg Sigma.fst he
      subst j
      exact he.symm
    · rintro rfl
      exact ⟨⟨_, rfl⟩, ⟨_, rfl⟩⟩

/-- No countable set meets all the Boolean components. -/
theorem spectrumNoDispersion : ¬ HasCountableDispersionSet spectrum.total := by
  have hu : Uncountable (ℕ → Bool) := by
    constructor
    intro h
    obtain ⟨e, he⟩ := exists_surjective_nat (ℕ → Bool)
    obtain ⟨k, hk⟩ := he (fun n ↦ !(e n n))
    have hx := congrFun hk k
    simp only [Bool.eq_not_self] at hx
  let : Uncountable spectrum.I := hu
  exact noDispersion spectrum

end Periodic

end TopologyByExample.Spaces.Incidence

end
end _Consolidated_007

-- Source: TopologyByExample.Spaces.RadialCubes
section _Consolidated_008

/-!
# Pseudoradiality of Sierpiński powers and large Cantor cubes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample

open RadialMore

/-- In a weak Hausdorff space an embedded copy of βℕ is closed. -/
theorem not_pseudo_of_beta {X : Type*} [TopologicalSpace X] [WeakHausdorffSpace X]
    [h : ContainsBetaNat X] : ¬Pseudo X := by
  intro hp
  obtain ⟨f, hf⟩ := h.out
  have := Pseudo.of_closedEmbedding (show IsClosedEmbedding f from
    ⟨hf, WeakHausdorffSpace.isClosed_range hf.continuous⟩)
  have := StoneCechNaturals.extremallyDisconnected
  have := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := Ultrafilter ℕ)
  have := countableSetsClosed_of_pseudo (X := Ultrafilter ℕ)
  have := anticompact_of_countableSetsClosed (X := Ultrafilter ℕ)
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective pure Ultrafilter.pure_injective
  exact infinite_univ (AnticompactSpace.finite_of_isCompact (univ : Set (Ultrafilter ℕ))
    isCompact_univ)

/-- A chain closed family containing every finite part of x contains x. -/
private theorem finite_parts {I : Type*} {A : Set (I → Prop)} (ha : ChainClosed A)
    (x : I → Prop) (hfin : ∀ F : Finset I, (fun i ↦ i ∈ F ∧ x i) ∈ A) : x ∈ A := by
  classical
  let : LinearOrder I := linearOrderOfSTO WellOrderingRel
  let : WellFoundedLT I := IsWellOrder.wf (r := WellOrderingRel)
  let P (s : Set I) := ∀ F : Finset I, (fun i ↦ (i ∈ s ∨ i ∈ F) ∧ x i) ∈ A
  have step (s : Set I) (ih : ∀ i ∈ s, P (Iio i)) : P s := by
    intro F
    rcases s.eq_empty_or_nonempty with rfl | hs
    · simpa only [mem_empty_iff_false, false_or] using hfin F
    have := hs.to_subtype
    let g (j : s) := fun i ↦ (i < j.val ∨ i ∈ insert j.val F) ∧ x i
    refine ha.mem (f := g) (fun j ↦ ih j.val j.property (insert j.val F)) ?_
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_nhds_Prop.mpr fun hi ↦ ?_
    rcases hi with ⟨hi | hi, hx⟩
    · filter_upwards [eventually_ge_atTop (⟨i, hi⟩ : s)] with j hj
      exact ⟨(show i ≤ j.val from hj).lt_or_eq.imp_right
        (fun he ↦ Finset.mem_insert.mpr (.inl he)), hx⟩
    · exact Eventually.of_forall fun _ ↦ ⟨.inr (Finset.mem_insert_of_mem hi), hx⟩
  have all (i : I) : P (Iio i) :=
    wellFounded_lt.induction i (fun j ih ↦ step _ fun k hk ↦ ih k hk)
  simpa only [mem_univ, Finset.notMem_empty, or_false, true_and] using step univ (fun i _ ↦ all i) ∅

/-- Every power of the Sierpiński space is pseudoradial. -/
theorem pseudo_sierpinski_power (I : Type*) : Pseudo (I → Prop) := by
  classical
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ finite_parts ha x fun F ↦ ?_⟩
  let U := ⋂ i ∈ (↑F : Set I), {z : I → Prop | x i → z i}
  have ho : IsOpen U := by
    refine F.finite_toSet.isOpen_biInter fun i _ ↦ ?_
    by_cases hi : x i
    · simpa [hi] using (continuous_Prop.mp (continuous_apply i : Continuous fun z : I → Prop ↦ z i))
    · simp only [hi, IsEmpty.forall_iff, ofPred_true, isOpen_univ]
  obtain ⟨y, hy, hya⟩ := mem_closure_iff.mp hx U ho (mem_iInter₂.mpr fun _ _ ↦ id)
  refine ha.mem (f := fun _ : ℕ ↦ y) (fun _ ↦ hya) ?_
  refine tendsto_pi_nhds.mpr fun i ↦ tendsto_nhds_Prop.mpr fun hi ↦ ?_
  exact Eventually.of_forall fun _ ↦ mem_iInter₂.mp hy i hi.1 hi.2

/-- The power indexed by subsets of the naturals is pseudoradial. -/
theorem SierpinskiPower.pseudoradial : Pseudo SierpinskiPower.Space :=
  pseudo_sierpinski_power _

namespace LargeCantorCube

/-- A Cantor cube on the double power set of the real line. -/
abbrev Space := Set (Set ℝ) → Bool

/-- The identity witnesses dyadicity. -/
theorem dyadic : DyadicSpace Space :=
  ⟨⟨inferInstance, inferInstance, Or.inr ⟨Set (Set ℝ), id, continuous_id, Function.surjective_id⟩⟩⟩

/-- The cardinality exceeds the double power of the continuum. -/
theorem size : #Space = 2 ^ ((2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠)) := by
  rw [Space, mk_arrow, lift_id, lift_id, mk_bool, mk_set, mk_set, mk_real]

/-- The cardinality exceeds the power of the continuum. -/
theorem not_card_le_two_pow_continuum : ¬#Space ≤ (2 : Cardinal.{0}) ^ 𝔠 := by
  rw [size, not_le]
  exact (cantor _).trans (cantor _)

/-- Pospíšil's bound rules out any dense subset of size at most continuum. -/
theorem large_density : ¬Cardinals.density Space ≤ 𝔠 := by
  intro h
  have hle := (Cardinals.mk_le_card Space).trans (Cardinals.card_le_two_pow_two_pow_density Space)
  rw [size] at hle
  exact (cantor _).not_ge (hle.trans
    (power_le_power_left two_ne_zero (power_le_power_left two_ne_zero h)))

end LargeCantorCube

end TopologyByExample

end
end _Consolidated_008

-- Source: TopologyByExample.Spaces.ThreeColourHomotopy
section _Consolidated_009

/-!
# Arbitrarily small essential loops in the three-colour graph

Maps from locally path connected spaces see the incidence topology away from
the common limit. A projection at each vertex then detects a circuit in the
pseudocircle. The circuits give distinct characters with values in a finite
group and witness failure of semilocal simple connectedness at the common limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample

namespace ThreeColourGraph

open Space

private def strip (i : ℕ) : Set Space :=
  {x | match x with
    | limit => False
    | vertex k => k % 3 = i
    | edge _ _ => True}

private theorem strip_open (i : ℕ) : IsOpen (strip i) := by
  refine op.mpr ⟨fun _ b ↦ Eventually.of_forall fun _ ↦ trivial, fun j h ↦ ?_,
    fun _ _ _ ↦ trivial⟩
  rcases h with h | ⟨n, hn⟩
  · exact False.elim h
  change (3 * n + j.val) % 3 = i at hn
  exact Eventually.of_forall fun m ↦ (show (3 * m + j.val) % 3 = i from by omega)

private def label (i : ℕ) : Space → ℕ
  | limit => 0
  | vertex k => k
  | edge k b => if k % 3 = i then k else target k b

private theorem label_cont (i : ℕ) :
    ContinuousOn (CofiniteTopology.of ∘ label i) (strip i) := by
  rw [continuousOn_open_iff (strip_open i)]
  intro U hu
  refine op.mpr ⟨?_, ?_, ?_⟩
  · rintro ⟨x, -, hx⟩ b
    have hf := (CofiniteTopology.isOpen_iff.mp hu ⟨_, hx⟩).preimage
      CofiniteTopology.of.injective.injOn
    obtain ⟨N, hN⟩ := hf.bddAbove
    filter_upwards [eventually_gt_atTop N] with k hk
    refine ⟨trivial, ?_⟩
    by_contra hn
    have h := hN (a := label i (edge k b)) hn
    simp only [label, target] at h
    split at h <;> omega
  · rintro j (hl | ⟨n, hn, hx⟩)
    · exact False.elim hl.1
    have hf := (CofiniteTopology.isOpen_iff.mp hu ⟨_, hx⟩).preimage
      CofiniteTopology.of.injective.injOn
    obtain ⟨N, hN⟩ := hf.bddAbove
    filter_upwards [eventually_gt_atTop N] with m hm
    change (3 * n + j.val) % 3 = i at hn
    refine ⟨(show (3 * m + j.val) % 3 = i from by omega), ?_⟩
    by_contra hn
    have := hN (a := 3 * m + j.val) hn
    omega
  · rintro k b (⟨hk, hx⟩ | ⟨hk, hx⟩)
    · change k % 3 = i at hk
      exact ⟨trivial, by simpa only [mem_preimage, comp_apply, label, hk, ↓reduceIte] using hx⟩
    change target k b % 3 = i at hk
    have h : k % 3 ≠ i := by unfold target at hk; omega
    exact ⟨trivial, by simpa only [mem_preimage, comp_apply, label, h, ↓reduceIte] using hx⟩

private theorem edges_open : IsOpen (range (fun p : ℕ × Bool ↦ edge p.1 p.2)) := by
  refine op.mpr ⟨?_, ?_, ?_⟩ <;> simp

private theorem edges_cont :
    ContinuousOn (CofiniteTopology.of : Space → CofiniteTopology Space)
      (range (fun p : ℕ × Bool ↦ edge p.1 p.2)) := by
  rw [continuousOn_open_iff edges_open]
  intro U hu
  refine op.mpr ⟨?_, by simp, by simp⟩
  rintro ⟨x, -, hx⟩ b
  have hf := (CofiniteTopology.isOpen_iff.mp hu ⟨_, hx⟩).preimage
    (CofiniteTopology.of.injective.comp (show Injective (fun k ↦ edge k b) from
      fun _ _ h ↦ (edge.inj h).1)).injOn
  obtain ⟨N, hN⟩ := hf.bddAbove
  filter_upwards [eventually_gt_atTop N] with k hk
  exact ⟨⟨(k, b), rfl⟩, by_contra fun h ↦ hk.not_ge (hN (a := k) h)⟩

variable {Z : Type*} [TopologicalSpace Z] [LocallyPathConnectedSpace Z]

private theorem constant_local {Y : Type*} [TopologicalSpace Y]
    [TotallyPathDisconnectedSpace Y] {f : Z → Space} (hf : Continuous f)
    {z : Z} {S : Set Space} (ho : IsOpen S) (hz : f z ∈ S) {g : Space → Y}
    (hg : ContinuousOn g S) : ∀ᶠ w in 𝓝 z, g (f w) = g (f z) := by
  let W := f ⁻¹' S
  have hw : IsOpen W := ho.preimage hf
  filter_upwards [(hw.pathComponentIn z).mem_nhds (mem_pathComponentIn_self (show z ∈ W from hz))]
    with w h
  have hj : JoinedIn W z w := h
  exact (TotallyPathDisconnectedSpace.eq_of_joined _ _
    (hj.map (hg.comp hf.continuousOn fun _ h ↦ h)).joined).symm

/-- Away from the common limit, maps from locally path connected spaces
locally take values in the incidence star of the image point. -/
theorem local_star {f : Z → Space} (hf : Continuous f)
    {z : Z} (hz : f z ≠ limit) : ∀ᶠ w in 𝓝 z, f z ∈ down (f w) := by
  cases he : f z with
  | limit => exact (hz he).elim
  | edge k b =>
    have h := constant_local hf edges_open ⟨(k, b), he.symm⟩ edges_cont
    filter_upwards [h] with w hw
    rw [CofiniteTopology.of.injective hw, he]
    simp only [down, mem_insert_iff, reduceCtorEq, mem_singleton_iff, or_self, or_false]
  | vertex k =>
    have hz' : f z ∈ strip (k % 3) := by rw [he]; rfl
    have h := constant_local hf (strip_open _) hz' (label_cont _)
    filter_upwards [h, hf.continuousAt.preimage_mem_nhds ((strip_open _).mem_nhds hz')] with w hw hm
    have hh := CofiniteTopology.of.injective hw
    simp only [he, label] at hh
    change f w ∈ strip (k % 3) at hm
    cases e : f w with
    | limit => exact False.elim (by rw [e] at hm; exact hm)
    | vertex l =>
      rw [e] at hh
      simp only [down, show l = k from hh, mem_singleton_iff]
    | edge l b =>
      rw [e] at hh
      change (if l % 3 = k % 3 then l else target l b) = k at hh
      split at hh <;> simp [down, hh, eq_comm]

open Pseudocircle

/-- A pseudocircle projection centred at vertex k. Its two incoming
edges and the edge of length one use the first upper point. -/
def view (k : ℕ) : Space → Pseudocircle
  | limit => a₀
  | vertex j => if j = k then a₁ else a₀
  | edge j b =>
    if j = k then (if b then b₁ else b₀)
    else if target j b = k then b₀ else a₀

private theorem view_mono (k : ℕ) {x y : Space} (h : x ∈ down y) :
    view k x ≤ view k y := by
  cases y with
  | limit => exact le_of_eq (congrArg (view k) (show x = limit from h))
  | vertex j => exact le_of_eq (congrArg (view k) (show x = vertex j from h))
  | edge j b =>
    simp only [down, mem_insert_iff, mem_singleton_iff] at h
    rcases h with rfl | rfl | rfl
    · exact le_rfl
    all_goals
      simp only [view]
      split_ifs <;> first | exact le_rfl | decide

private theorem view_limit (k : ℕ) {U : Set Pseudocircle} (hu : a₀ ∈ U) :
    view k ⁻¹' U ∈ 𝓝 limit := by
  let F := ⋃ m ∈ Iic k, {vertex m, edge m false, edge m true}
  let D := ⋃ x ∈ F, down x
  have hf : F.Finite := (finite_Iic k).biUnion fun m _ ↦ by simp only [finite_insert,
      finite_singleton]
  have ho : IsClosed D := hf.isClosed_biUnion fun _ _ ↦ closed _
  have hz : limit ∉ D := by simp [D, F, down]
  filter_upwards [ho.isOpen_compl.mem_nhds hz] with x hx
  apply show view k x = a₀ → x ∈ view k ⁻¹' U from fun h ↦ by simpa only [mem_preimage, h] using hu
  cases x with
  | limit => rfl
  | vertex j =>
    have hj : j ≠ k := by
      rintro rfl
      exact hx (mem_iUnion₂.mpr ⟨vertex j, by simp [F], by simp [down]⟩)
    simp only [view, hj, ↓reduceIte]
  | edge j b =>
    have hj : k < j := by
      by_contra! h
      exact hx (mem_iUnion₂.mpr ⟨edge j b, by cases b <;> simp [F, h], by simp [down]⟩)
    simp only [view, hj.ne', ↓reduceIte, show target j b ≠ k from by unfold target; omega]

/-- Pseudocircle projections are continuous after every map from a locally
path connected domain. -/
theorem view_cont (k : ℕ) {f : Z → Space} (hf : Continuous f) :
    Continuous (view k ∘ f) := by
  rw [continuous_iff_continuousAt]
  intro z
  rw [ContinuousAt, tendsto_def]
  intro U hu
  obtain ⟨V, hv, ho, hz⟩ := mem_nhds_iff.mp hu
  by_cases he : f z = limit
  · change view k (f z) ∈ V at hz
    rw [he] at hz
    have h := view_limit k (hv hz)
    rw [← he] at h
    exact hf.continuousAt.preimage_mem_nhds h
  filter_upwards [local_star hf he] with w hw
  exact hv (Pseudocircle.isOpen_iff.mp ho (view_mono k hw) hz)

local instance : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace

private abbrev Q {Y : Type*} [TopologicalSpace Y] (x y : Y) := Path.Homotopic.Quotient x y

private def imagePath (k : ℕ) {x y : Space} (p : Path x y) :
    Path (view k x) (view k y) where
  toFun := view k ∘ p
  continuous_toFun := view_cont k p.continuous
  source' := by simp only [comp_apply, Path.source]
  target' := by simp only [comp_apply, Path.target]

private def imageClass (k : ℕ) {x y : Space} (p : Q x y) :
    Q (view k x) (view k y) := by
  refine Quotient.lift (fun q ↦ Path.Homotopic.Quotient.mk (imagePath k q)) ?_ p
  rintro q r ⟨H⟩
  apply Path.Homotopic.Quotient.eq.mpr
  exact ⟨{
    toFun := view k ∘ H
    continuous_toFun := view_cont k H.continuous
    map_zero_left := fun t ↦ congrArg (view k) (H.apply_zero t)
    map_one_left := fun t ↦ congrArg (view k) (H.apply_one t)
    prop' := fun s t ht ↦ congrArg (view k) (H.prop' s t ht)
  }⟩

open Path.Homotopic.Quotient

private theorem image_trans (k : ℕ) {x y z : Space} (p : Q x y) (q : Q y z) :
    imageClass k (p.trans q) = (imageClass k p).trans (imageClass k q) := by
  induction p using Path.Homotopic.Quotient.ind
  induction q using Path.Homotopic.Quotient.ind
  rename_i p q
  apply congrArg Path.Homotopic.Quotient.mk
  ext t
  change view k ((p.trans q) t) = ((imagePath k p).trans (imagePath k q)) t
  rw [Path.trans_apply, Path.trans_apply]
  split <;> rfl

private theorem image_symm (k : ℕ) {x y : Space} (p : Q x y) :
    imageClass k p.symm = (imageClass k p).symm := by
  induction p using Path.Homotopic.Quotient.ind
  rfl

private def imageGroup (k : ℕ) :
    FundamentalGroup Space limit →* FundamentalGroup Pseudocircle a₀ where
  toFun g := FundamentalGroup.fromPath (imageClass k g.toPath)
  map_one' := rfl
  map_mul' _ _ := congrArg FundamentalGroup.fromPath (image_trans k _ _)

private def jump {x y : Space} (h : x ∈ down y) : Path x y :=
  ((ThreeColourGraph.spec.mpr h).joinedIn (F := ({x, y} : Set Space))
    (by simp) (by simp)).symm.somePath

private theorem jump_mem {x y : Space} (h : x ∈ down y) {U : Set Space} (hx : x ∈ U)
    (hy : y ∈ U) (t : I) : jump h t ∈ U := by
  have hm := ((ThreeColourGraph.spec.mpr h).joinedIn (F := ({x, y} : Set Space))
    (by simp) (by simp)).symm.somePath_mem t
  exact (show ({x, y} : Set Space) ⊆ U from insert_subset hx (singleton_subset_iff.mpr hy)) hm

open AlexandrovLoops

private theorem image_jump (k : ℕ) {x y : Space} (h : x ∈ down y) :
    imageClass k (Path.Homotopic.Quotient.mk (jump h)) =
      step (Pseudocircle.spec (view_mono k h)) := by
  refine AlexandrovLoops.unique _ (imagePath k (jump h)) ?_
  intro t
  apply Pseudocircle.spec
  exact view_mono k (jump_mem h (U := {z | x ∈ down z})
    (by cases x <;> simp [down]) h t)

private def circuit : Q a₀ a₀ :=
  (((step (Pseudocircle.spec (show a₀ ≤ b₀ by decide))).trans
    (step (Pseudocircle.spec (show a₁ ≤ b₀ by decide))).symm).trans
      (step (Pseudocircle.spec (show a₁ ≤ b₁ by decide)))).trans
        (step (Pseudocircle.spec (show a₀ ≤ b₁ by decide))).symm

private theorem generator : Subgroup.zpowers (FundamentalGroup.fromPath circuit) = ⊤ := by
  let s (y : Pseudocircle) (_ : Nonempty (Q a₀ y)) := Pseudocircle.tree y
  apply AlexandrovLoops.generate s
  intro y z hy h
  have hz : y ≤ z := h.mem_open (Pseudocircle.isOpen_iff.mpr (IsUpperSet.Ici y)) self_mem_Ici
  rcases Pseudocircle.le_def.mp hz with rfl | hlow
  · unfold AlexandrovLoops.edge
    rw [AlexandrovLoops.step_self, trans_refl, trans_symm]
    exact (Subgroup.zpowers _).one_mem
  cases y <;> cases z <;> simp [Pseudocircle.IsLow] at hlow
  · change FundamentalGroup.fromPath
      (((Path.Homotopic.Quotient.refl a₀).trans (step h)).trans (step h).symm) ∈ _
    rw [refl_trans, trans_symm]
    exact (Subgroup.zpowers _).one_mem
  · change FundamentalGroup.fromPath
      (((Path.Homotopic.Quotient.refl a₀).trans (step h)).trans (step h).symm) ∈ _
    rw [refl_trans, trans_symm]
    exact (Subgroup.zpowers _).one_mem
  · let q := step (Pseudocircle.spec (show a₀ ≤ b₀ by decide))
    change FundamentalGroup.fromPath (((q.trans (step h).symm).trans (step h)).trans q.symm) ∈ _
    rw [trans_assoc q, symm_trans, trans_refl, trans_symm]
    exact (Subgroup.zpowers _).one_mem
  exact Subgroup.mem_zpowers _

private abbrev C₂ := Multiplicative (ZMod 2)

private theorem character : ∃ χ : FundamentalGroup Pseudocircle a₀ →* C₂,
    χ (FundamentalGroup.fromPath circuit) ≠ 1 := by
  let e := (Pseudocircle.fundamentalGroup a₀).some
  let χ := (AddMonoidHom.toMultiplicative (Int.castAddHom (ZMod 2))).comp e.toMonoidHom
  refine ⟨χ, fun h ↦ ?_⟩
  have hker : ⊤ ≤ χ.ker := generator ▸ (Subgroup.zpowers_le.mpr h)
  have he := hker (Subgroup.mem_top (e.symm (Multiplicative.ofAdd 1)))
  change χ (e.symm (Multiplicative.ofAdd 1)) = 1 at he
  simp only [MulEquiv.toMonoidHom_eq_coe, MonoidHom.coe_comp, AddMonoidHom.coe_toMultiplicative,
      Int.coe_castAddHom, MonoidHom.coe_ofClass, comp_apply, MulEquiv.apply_symm_apply,
      toAdd_ofAdd, Int.cast_one, ofAdd_eq_one, one_ne_zero, χ] at he

private theorem finite_characters {G : Type} [Group G] (h : Group.FG G) :
    Finite (G →* C₂) := by
  obtain ⟨A, hA, φ, hs⟩ := Group.fg_iff_exists_freeGroup_hom_surjective_finite.mp h
  refine Finite.of_injective (fun χ : G →* C₂ ↦ fun a ↦ χ (φ (FreeGroup.of a))) ?_
  intro χ ψ hχ
  have he : χ.comp φ = ψ.comp φ := FreeGroup.ext_hom _ _ (congrFun hχ)
  ext g
  obtain ⟨a, rfl⟩ := hs g
  exact DFunLike.congr_fun he a

private def leg (k m : ℕ) (b : Bool) (h : target k b = m) : Path (vertex k) (vertex m) :=
  (jump (show vertex k ∈ down (edge k b) by simp [down])).trans
    (jump (show vertex m ∈ down (edge k b) by simp [down, h])).symm

private def square (k : ℕ) : Path (vertex (k + 1)) (vertex (k + 1)) :=
  (((leg k (k + 1) false rfl).symm.trans (leg k (k + 4) true rfl)).trans
    (leg (k + 4) (k + 5) false rfl)).trans (leg (k + 1) (k + 5) true rfl).symm

private def tour {a b c d e f g i : Pseudocircle} (ha : b ⤳ a) (hb : b ⤳ c)
    (hc : d ⤳ c) (hd : d ⤳ e) (he : f ⤳ e) (hf : f ⤳ g) (hg : i ⤳ g) (hi : i ⤳ a) :
    Q a a :=
  (step ha).trans ((step hb).symm.trans ((step hc).trans ((step hd).symm.trans
    ((step he).trans ((step hf).symm.trans ((step hg).trans (step hi).symm))))))

private theorem tour_main {a b c d e f g i : Pseudocircle} (ha : b ⤳ a) (hb : b ⤳ c)
    (hc : d ⤳ c) (hd : d ⤳ e) (he : f ⤳ e) (hf : f ⤳ g) (hg : i ⤳ g) (hi : i ⤳ a)
    (ea : a = a₀) (eb : b = b₀) (ec : c = a₁) (ed : d = b₁) (ee : e = a₀)
    (ef : f = a₀) (eg : g = a₀) (ei : i = a₀) :
    tour ha hb hc hd he hf hg hi = circuit.cast ea ea := by
  subst a b c d e f g i
  simp only [tour, step_self, trans_symm, trans_refl, circuit, trans_assoc, cast_rfl_rfl]

private theorem tour_zero {a b c d e f g i : Pseudocircle} (ha : b ⤳ a) (hb : b ⤳ c)
    (hc : d ⤳ c) (hd : d ⤳ e) (he : f ⤳ e) (hf : f ⤳ g) (hg : i ⤳ g) (hi : i ⤳ a)
    (ea : a = a₀) (eb : b = a₀) (ec : c = a₀) (ed : d = a₀) (ee : e = a₀)
    (ef : f = a₀) (eg : g = a₀) (ei : i = a₀) :
    tour ha hb hc hd he hf hg hi = Path.Homotopic.Quotient.refl a := by
  subst a b c d e f g i
  simp only [tour, step_self, trans_symm, trans_refl]

private theorem square_image (k : ℕ) :
    imageClass k (Path.Homotopic.Quotient.mk (square k)) =
      circuit.cast (by simp [view]) (by simp [view]) := by
  simp only [square, leg, Path.trans_symm, Path.symm_symm, mk_trans, mk_symm, trans_assoc,
    image_trans, image_jump, image_symm]
  apply tour_main <;> simp [view, target] <;> omega

private theorem other_image (k j : ℕ) (h : k ≠ j) (h₁ : k ≠ j + 1)
    (h₄ : k ≠ j + 4) (h₅ : k ≠ j + 5) :
    imageClass k (Path.Homotopic.Quotient.mk (square j)) =
      Path.Homotopic.Quotient.refl (view k (vertex (j + 1))) := by
  simp only [square, leg, Path.trans_symm, Path.symm_symm, mk_trans, mk_symm, trans_assoc,
    image_trans, image_jump, image_symm]
  apply tour_zero <;>
    simp only [view, Bool.false_eq_true, ↓reduceIte, target, Bool.toNat_false, mul_zero,
      add_zero, ite_eq_right_iff, reduceCtorEq, imp_false, Bool.toNat_true, mul_one] <;>
    (try split_ifs) <;> first | rfl | omega

private def walk (k : ℕ) (x : ℝ) : Space :=
  if x = (⌊x⌋₊ : ℝ) then vertex (k + ⌊x⌋₊) else edge (k + ⌊x⌋₊) false

private theorem walk_cont (k : ℕ) : ContinuousOn (walk k) (Ici 0) := by
  intro x hx
  change 0 ≤ x at hx
  rw [ContinuousWithinAt, tendsto_def]
  intro U hu
  obtain ⟨V, hv, ho, hx'⟩ := mem_nhds_iff.mp hu
  let n := ⌊x⌋₊
  have hlow : (n : ℝ) ≤ x := Nat.floor_le hx
  have hhigh : x < (n : ℝ) + 1 := Nat.lt_floor_add_one _
  by_cases he : x = (n : ℝ)
  · have hm : vertex (k + n) ∈ V := by
      change walk k x ∈ V at hx'
      rw [walk, ite_eq_left he] at hx'
      exact hx'
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
      (Ioo_mem_nhds (show (n : ℝ) - 1 < x by linarith) hhigh)] with y hy hy'
    apply hv
    have hl : (⌊y⌋₊ : ℝ) ≤ y := Nat.floor_le hy
    have hh := Nat.lt_floor_add_one y
    have ha : ⌊y⌋₊ ≤ n := by
      have hh' : (⌊y⌋₊ : ℝ) < (n : ℝ) + 1 := hl.trans_lt hy'.2
      exact Nat.le_of_lt_succ (by exact_mod_cast hh')
    have hb : n ≤ ⌊y⌋₊ + 1 := by
      have hh' : (n : ℝ) < (⌊y⌋₊ : ℝ) + 1 + 1 := by linarith [hy'.1]
      exact Nat.le_of_lt_succ (by exact_mod_cast hh')
    unfold walk
    split
    next h =>
      have h1 : n < ⌊y⌋₊ + 1 := by
        have : (n : ℝ) < (⌊y⌋₊ : ℝ) + 1 := by linarith [hy'.1]
        exact_mod_cast this
      rwa [show ⌊y⌋₊ = n from by omega]
    apply (op.mp ho).2.2
    rcases Nat.eq_or_lt_of_le ha with h | h
    · exact .inl (h.symm ▸ hm)
    right
    rwa [show target (k + ⌊y⌋₊) false = k + n from by simp [target]; omega]
  have ht := lt_of_le_of_ne hlow (Ne.symm he)
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
    (Ioo_mem_nhds ht hhigh)] with y hy hy'
  have hf : ⌊y⌋₊ = n := (Nat.floor_eq_iff hy).mpr ⟨hy'.1.le, hy'.2⟩
  apply hv
  change walk k x ∈ V at hx'
  rw [walk, ite_eq_right he] at hx'
  rw [walk, hf, ite_eq_right hy'.1.ne']
  exact hx'

private def arrival (k : ℕ) (t : I) : Space :=
  if t = 0 then limit else walk k ((t.val)⁻¹ - 1)

private theorem tail {U : Set Space} (ho : IsOpen U) (hu : limit ∈ U) :
    ∃ N, ∀ k ≥ N, vertex k ∈ U ∧ ∀ b, edge k b ∈ U := by
  obtain ⟨m₀,h₀⟩ := eventually_atTop.mp ((op.mp ho).2.1 0 (.inl hu))
  obtain ⟨m₁,h₁⟩ := eventually_atTop.mp ((op.mp ho).2.1 1 (.inl hu))
  obtain ⟨m₂,h₂⟩ := eventually_atTop.mp ((op.mp ho).2.1 2 (.inl hu))
  refine ⟨3 * (m₀ + m₁ + m₂), fun k hk ↦ ?_⟩
  have h : vertex k ∈ U := by
    rcases (show k % 3 = 0 ∨ k % 3 = 1 ∨ k % 3 = 2 by omega) with h|h|h
    · convert h₀ (k / 3) (by omega) using 2
      change k = 3 * (k / 3) + 0
      omega
    · convert h₁ (k / 3) (by omega) using 2
      change k = 3 * (k / 3) + 1
      omega
    convert h₂ (k / 3) (by omega) using 2
    change k = 3 * (k / 3) + 2
    omega
  exact ⟨h, fun b ↦ (op.mp ho).2.2 k b (.inl h)⟩

private theorem arrival_cont (k : ℕ) : Continuous (arrival k) := by
  rw [continuous_iff_continuousAt]
  intro t
  have hp (s : I) (hs : s ≠ 0) : 0 < s.val := by
    exact lt_of_le_of_ne s.property.1 (Ne.symm (fun he ↦ hs (Subtype.ext he)))
  by_cases ht : t = 0
  · subst t
    rw [ContinuousAt, tendsto_def]
    intro U hu
    obtain ⟨V, hv, ho, h⟩ := mem_nhds_iff.mp hu
    obtain ⟨N, hn⟩ := tail ho (by simpa only [arrival, ↓reduceIte] using h)
    have he : ∀ᶠ s : I in 𝓝 0, s.val < ((N : ℝ) + 1)⁻¹ :=
      continuous_subtypeVal.continuousAt.eventually
        (gt_mem_nhds (show ((0 : I) : ℝ) < ((N : ℝ) + 1)⁻¹ by
          simp only [Icc.coe_zero, inv_pos]; positivity))
    filter_upwards [he] with s hs
    apply hv
    rw [arrival]
    split
    · simpa only [arrival, ↓reduceIte] using h
    next hs' =>
      have h1 : (N : ℝ) + 1 < s.val⁻¹ :=
        (lt_inv_comm₀ (hp s hs') (by positivity)).mp hs
      have h2 : N ≤ ⌊s.val⁻¹ - 1⌋₊ := Nat.le_floor (by linarith)
      have hh := hn (k + ⌊s.val⁻¹ - 1⌋₊) (by omega)
      unfold walk
      split
      · exact hh.1
      exact hh.2 _
  have he : ∀ᶠ s in 𝓝 t, s ≠ 0 := isOpen_ne.mem_nhds ht
  have hm (s : I) (hs : s ≠ 0) : s.val⁻¹ - 1 ∈ Ici (0 : ℝ) :=
    sub_nonneg.mpr (one_le_inv₀ (hp s hs) |>.mpr s.property.2)
  have hc : ContinuousAt (fun s : I ↦ s.val⁻¹ - 1) t :=
    (continuous_subtypeVal.continuousAt.inv₀ (hp t ht).ne').sub continuousAt_const
  have hct : ContinuousAt (walk k ∘ fun s : I ↦ s.val⁻¹ - 1) t :=
    Tendsto.comp (walk_cont k _ (hm t ht)) (tendsto_nhdsWithin_iff.mpr ⟨hc, he.mono hm⟩)
  refine hct.congr_of_eventuallyEq ?_
  exact he.mono fun s hs ↦ by simp only [arrival, hs, ↓reduceIte, comp_apply]

private def approach (k : ℕ) : Path limit (vertex k) where
  toFun := arrival k
  continuous_toFun := arrival_cont k
  source' := by simp only [arrival, ↓reduceIte]
  target' := by simp only [arrival, one_ne_zero, ↓reduceIte, walk, Icc.coe_one, inv_one, sub_self,
      Nat.floor_zero, CharP.cast_eq_zero, add_zero]

private def loop (k : ℕ) : Path limit limit :=
  ((approach (k + 1)).trans (square k)).trans (approach (k + 1)).symm

private theorem main_value (χ : FundamentalGroup Pseudocircle a₀ →* C₂)
    {a : Pseudocircle} (h : a = a₀) (r : Q a₀ a) :
    χ (FundamentalGroup.fromPath ((r.trans (circuit.cast h h)).trans r.symm)) =
      χ (FundamentalGroup.fromPath circuit) := by
  subst a
  let g := FundamentalGroup.fromPath r
  change χ (g⁻¹ * (FundamentalGroup.fromPath circuit * g)) = _
  rw [map_mul, map_mul, map_inv]
  simp only [mul_comm, mul_inv_cancel_comm]

private def elem (k : ℕ) : FundamentalGroup Space limit :=
  FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk (loop k))

private theorem loop_value (χ : FundamentalGroup Pseudocircle a₀ →* C₂)
    (k : ℕ) : χ (imageGroup k (elem k)) = χ (FundamentalGroup.fromPath circuit) := by
  change χ (FundamentalGroup.fromPath (imageClass k (Path.Homotopic.Quotient.mk (loop k)))) = _
  rw [loop, mk_trans, mk_trans, mk_symm, image_trans, image_trans, image_symm, square_image]
  exact main_value χ _ _

private theorem other_value (k j : ℕ) (h : k ≠ j) (h₁ : k ≠ j + 1) (h₄ : k ≠ j + 4)
    (h₅ : k ≠ j + 5) : imageGroup k (elem j) = 1 := by
  change FundamentalGroup.fromPath (imageClass k (Path.Homotopic.Quotient.mk (loop j))) = _
  rw [loop, mk_trans, mk_trans, mk_symm, image_trans, image_trans, image_symm,
    other_image k j h h₁ h₄ h₅, trans_refl, trans_symm]
  rfl

/-- The graph has infinitely many distinct characters on the fundamental
group at the common limit with values in a cyclic group of order two. -/
theorem characters : Infinite (FundamentalGroup Space limit →* Multiplicative (ZMod 2)) := by
  obtain ⟨χ, hχ⟩ := character
  apply Infinite.of_injective (fun n : ℕ ↦ χ.comp (imageGroup (6 * n)))
  intro n m h
  by_contra he
  have hv := DFunLike.congr_fun h (elem (6 * n))
  simp only [MonoidHom.comp_apply, loop_value,
    other_value (6 * m) (6 * n) (by omega) (by omega) (by omega) (by omega), map_one] at hv
  exact hχ hv

/-- The fundamental group at the common limit is not finitely generated. -/
theorem not_fg : ¬ FinitelyGeneratedFundamentalGroupSpace Space := by
  intro h
  have := characters
  have := finite_characters (h.out limit)
  exact _root_.not_finite (FundamentalGroup Space limit →* C₂)

private theorem jump_subset {x y : Space} {h : x ∈ down y} {U : Set Space} (hx : x ∈ U)
    (hy : y ∈ U) : range (jump h) ⊆ U :=
  range_subset_iff.mpr (jump_mem h hx hy)

private theorem leg_subset {N k m : ℕ} {b : Bool} {h : target k b = m} {U : Set Space}
    (ht : ∀ n ≥ N, vertex n ∈ U ∧ ∀ b, edge n b ∈ U) (hk : N ≤ k) (hm : N ≤ m) :
    range (leg k m b h) ⊆ U := by
  rw [leg, Path.trans_range, Path.symm_range]
  exact union_subset (jump_subset (ht k hk).1 ((ht k hk).2 b))
    (jump_subset (ht m hm).1 ((ht k hk).2 b))

private theorem loop_small {U : Set Space} (hu : U ∈ 𝓝 limit) :
    ∃ k, ∀ t, loop k t ∈ U := by
  obtain ⟨V, hv, ho, hw⟩ := mem_nhds_iff.mp hu
  obtain ⟨k, hk⟩ := tail ho hw
  have ha : range (approach (k + 1)) ⊆ V := by
    apply range_subset_iff.mpr
    intro t
    change arrival (k + 1) t ∈ V
    rw [arrival]
    split
    · exact hw
    unfold walk
    split
    · exact (hk _ (by omega)).1
    exact (hk _ (by omega)).2 _
  have hs : range (square k) ⊆ V := by
    simp only [square, Path.trans_range, Path.symm_range, union_subset_iff]
    exact ⟨⟨⟨leg_subset hk le_rfl (by omega), leg_subset hk le_rfl (by omega)⟩,
      leg_subset hk (by omega) (by omega)⟩, leg_subset hk (by omega) (by omega)⟩
  refine ⟨k, range_subset_iff.mp (Subset.trans ?_ hv)⟩
  rw [loop, Path.trans_range, Path.trans_range, Path.symm_range]
  exact union_subset (union_subset ha hs) ha

/-- Every neighbourhood of the common limit contains an essential based loop. -/
theorem not_semiSimple : ¬ LocalHomotopy.SemiSimple Space := by
  intro h
  obtain ⟨U, hu, hc⟩ := h limit
  obtain ⟨k, hk⟩ := loop_small hu
  have he : elem k = 1 := congrArg FundamentalGroup.fromPath
    (Path.Homotopic.Quotient.eq.mpr (hc (loop k) hk))
  obtain ⟨χ, hχ⟩ := character
  exact hχ ((loop_value χ k).symm.trans (by rw [he, map_one, map_one]))

end ThreeColourGraph

end TopologyByExample

end
end _Consolidated_009

-- Source: TopologyByExample.Spaces.TwoPoleExtension
section _Consolidated_010

/-!
# The two-pole extension

Two open extensions of a space glued along the original space form a
cover by two contractible open sets. The Mayer–Vietoris sequence shifts
positive homology up by one degree. Applied twice to the cofinite naturals
this gives a simply connected space with infinitely generated second homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- The union of two open extensions with their original subspaces identified. -/
inductive TwoPoleExtension (X : Type*)
  /-- An original point. -/
  | base (x : X)
  /-- One of the two new points. -/
  | pole (b : Bool)

namespace TwoPoleExtension

variable {X Y : Type*}

instance : Nonempty (TwoPoleExtension X) := ⟨pole true⟩

instance : Nontrivial (TwoPoleExtension X) := ⟨pole true, pole false, by simp⟩

instance [Countable X] : Countable (TwoPoleExtension X) := by
  apply Function.Surjective.countable (f := Sum.elim base pole)
  rintro (x | b)
  · exact ⟨.inl x, rfl⟩
  exact ⟨.inr b, rfl⟩

instance [Infinite X] : Infinite (TwoPoleExtension X) :=
  Infinite.of_injective base (fun _ _ h ↦ base.inj h)

variable [TopologicalSpace X] [TopologicalSpace Y]

instance : TopologicalSpace (TwoPoleExtension X) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ ∀ b, pole b ∈ U → ∀ x, base x ∈ U
  isOpen_univ := by simp
  isOpen_inter U V hu hv :=
    ⟨hu.1.inter hv.1, fun b hb x ↦ ⟨hu.2 b hb.1 x, hv.2 b hb.2 x⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hs _ hU).1
    rintro b ⟨U, hU, hb⟩ x
    exact ⟨U, hU, (hs _ hU).2 b hb x⟩

/-- The original space embeds as an open subspace. -/
theorem openEmbedding : IsOpenEmbedding (base : X → TwoPoleExtension X) := by
  have hi : Function.Injective (base : X → TwoPoleExtension X) := fun _ _ h ↦ base.inj h
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) hi
    fun U hU ↦ ⟨?_, by simp⟩
  rwa [preimage_image_eq _ hi]

private def extend (f : X → Y) : TwoPoleExtension X → TwoPoleExtension Y
  | base x => base (f x)
  | pole b => pole b

private theorem continuous_extend (f : C(X, Y)) : Continuous (extend f) :=
  continuous_def.mpr fun _ hu ↦
    ⟨hu.1.preimage f.continuous, fun b hb x ↦ hu.2 b hb (f x)⟩

/-- A homeomorphism extends by matching the two poles. -/
def congr (e : X ≃ₜ Y) : TwoPoleExtension X ≃ₜ TwoPoleExtension Y where
  toFun := extend e
  invFun := extend e.symm
  left_inv := by rintro (x | b) <;> simp [extend]
  right_inv := by rintro (y | b) <;> simp [extend]
  continuous_toFun := continuous_extend e.toContinuousMap
  continuous_invFun := continuous_extend e.symm.toContinuousMap

private def patch (X : Type*) (b : Bool) : Set (TwoPoleExtension X) := {pole (!b)}ᶜ

private theorem open_patch (b : Bool) : IsOpen (patch X b) := by
  refine ⟨?_, by simp [patch]⟩
  have he : base ⁻¹' patch X b = univ := by ext; simp only [patch, preimage_compl, mem_compl_iff,
      mem_preimage, mem_singleton_iff, reduceCtorEq, not_false_eq_true, mem_univ]
  rw [he]
  exact isOpen_univ

omit [TopologicalSpace X] in
private theorem cover : patch X false ∪ patch X true = univ := by
  ext x
  cases x with
  | pole b => cases b <;> simp [patch]
  | base => simp only [patch, Bool.not_false, Bool.not_true, mem_union, mem_compl_iff,
      mem_singleton_iff, reduceCtorEq, not_false_eq_true, or_self, mem_univ]

omit [TopologicalSpace X] in
private theorem overlap : patch X false ∩ patch X true = range base := by
  ext x
  cases x with
  | pole b => cases b <;> simp [patch]
  | base => simp only [patch, Bool.not_false, Bool.not_true, mem_inter_iff, mem_compl_iff,
      mem_singleton_iff, reduceCtorEq, not_false_eq_true, and_self, mem_range, base.injEq,
      exists_eq]

private theorem contractible_patch (b : Bool) : ContractibleSpace (patch X b) := by
  let p : patch X b := ⟨pole b, by cases b <;> simp [patch]⟩
  refine SpecializationContractions.contractible_of_extremum p (.inl fun x ↦ ?_)
  apply (subtype_specializes_iff _ _).mpr
  rcases x with ⟨x | c, hx⟩
  · exact specializes_iff_forall_open.mpr fun U hU hp ↦ hU.2 b hp x
  have : c = b := by cases c <;> cases b <;> simp_all [patch]
  subst c
  exact specializes_rfl

/-- The two poles can be joined through any point of the nonempty original space. -/
theorem pathConnected [Nonempty X] : PathPreconnectedSpace (TwoPoleExtension X) := by
  have hp (b) : IsPathConnected (patch X b) := by
    have := contractible_patch (X := X) b
    exact isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  have hn : (patch X false ∩ patch X true).Nonempty := by
    rw [overlap]
    exact range_nonempty _
  have : PathConnectedSpace (TwoPoleExtension X) :=
    pathConnectedSpace_iff_univ.mpr ((cover (X := X)) ▸ (hp false).union (hp true) hn)
  exact inferInstance

/-- A path connected nonempty original space gives a simply connected extension. -/
theorem simplyConnected [Nonempty X] [PathPreconnectedSpace X] :
    SimplyConnectedSpace (TwoPoleExtension X) := by
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  have : PathConnectedSpace (patch X false ∩ patch X true : Set _) := by
    rw [overlap]
    exact isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_range openEmbedding.continuous)
  have := contractible_patch (X := X) false
  have := contractible_patch (X := X) true
  have : SimplyConnectedSpace (patch X false) := SimplyConnectedSpace.ofContractible _
  have : SimplyConnectedSpace (patch X true) := SimplyConnectedSpace.ofContractible _
  exact CWManifolds.simplyConnected_of_open_simplyConnected_cover
    (open_patch false) (open_patch true) cover

/-- Mayer–Vietoris shifts all positive singular homology up one degree. -/
theorem shifted (R : Type) [CommRing R] (X : Type*) [TopologicalSpace X]
    (n : ℕ) (hn : 1 ≤ n) :
    Nonempty (SingularHomology R (TwoPoleExtension X) (n + 1) ≃ₗ[R] SingularHomology R X n) := by
  have := contractible_patch (X := X) false
  have := contractible_patch (X := X) true
  let e := mayerVietorisIsoOfContractibleCover R (open_patch (X := X) false) (open_patch true)
    cover hn
  have he : Nonempty ((patch X false ∩ patch X true : Set _) ≃ₜ X) := by
    rw [overlap]
    exact ⟨openEmbedding.isEmbedding.toHomeomorph.symm⟩
  exact ⟨e.trans (homotopyEquivSingularHomologyEquiv R he.some.toHomotopyEquiv n)⟩

/-- Every open cover admits a subcover of at most two members, one per pole. -/
theorem pair_subcover {ι : Type*} (U : ι → Set (TwoPoleExtension X))
    (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ i j, U i ∪ U j = univ := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ (pole true) : pole true ∈ ⋃ i, U i)
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ (pole false) : pole false ∈ ⋃ i, U i)
  refine ⟨i, j, eq_univ_of_forall ?_⟩
  rintro (x | _ | _)
  · exact Or.inl ((ho i).2 true hi x)
  · exact Or.inr hj
  exact Or.inl hi

/-- The two poles force compactness, irrespective of the original space. -/
theorem compact : CompactSpace (TwoPoleExtension X) := by
  classical
  refine ⟨isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_⟩
  obtain ⟨i, j, h⟩ := pair_subcover U ho (eq_univ_of_univ_subset hc)
  exact ⟨{i, j}, by simp [h]⟩

/-- The covering dimension is always at most one. -/
theorem dimension : DimAtMostOneSpace (TwoPoleExtension X) := by
  classical
  refine ⟨fun m U ho hc ↦ ?_⟩
  obtain ⟨i, j, h⟩ := pair_subcover U ho hc
  let V (k : Fin m) := if k = i ∨ k = j then U k else ∅
  refine ⟨V, fun k ↦ ?_, fun k ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · unfold V
    split <;> [exact ho k; exact isOpen_empty]
  · unfold V
    split <;> simp
  · rcases (h.symm ▸ mem_univ x : x ∈ U i ∪ U j) with hi | hj
    · exact mem_iUnion.mpr ⟨i, by simpa only [true_or, ↓reduceIte, V] using hi⟩
    exact mem_iUnion.mpr ⟨j, by simpa only [or_true, ↓reduceIte, V] using hj⟩
  have hs : {k | x ∈ V k} ⊆ {i, j} := by
    intro k hk
    by_contra hn
    exact (show x ∉ V k from by simp [V, show ¬(k = i ∨ k = j) from hn]) hk
  apply (ncard_le_ncard hs).trans
  by_cases he : i = j
  · simp only [he, mem_singleton_iff, insert_eq_of_mem, ncard_singleton, Nat.reduceAdd,
      Nat.one_le_ofNat]
  rw [ncard_pair he]

/-- Torsion in integral homology persists when the poles are adjoined. -/
theorem torsionFree (h : TorsionFreeHomologySpace (TwoPoleExtension X)) :
    TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  cases n with
  | zero =>
    let e := singularHomologyZeroEquivFinsupp ℤ X
    apply e.injective
    have hm : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
    rw [map_zero]
    ext i
    simpa only [Finsupp.coe_zero, Pi.zero_apply, Finsupp.coe_smul, Pi.smul_apply, Int.nsmul_eq_mul,
        mul_eq_zero, Int.natCast_eq_zero, hk,
        false_or] using congrArg (fun v : ZerothHomotopy X →₀ ℤ ↦ v i) hm
  | succ n =>
    let e := (shifted ℤ X (n + 1) (by omega)).some.symm
    apply e.injective
    rw [map_zero]
    exact h.out _ _ k hk (by rw [← map_nsmul, hx, map_zero])

/-- Adding another pair of poles to the cofinite suspension gives infinitely
generated second homology. -/
theorem not_moduleFinite :
    ¬Module.Finite ℤ (SingularHomology ℤ (TwoPoleExtension CofiniteSuspension.Space) 2) := by
  intro h
  exact CofiniteSuspension.not_moduleFinite
    (Module.Finite.equiv (shifted ℤ CofiniteSuspension.Space 1 le_rfl).some)

/-- The extension of the cofinite suspension has infinitely generated homology. -/
theorem not_fg :
    ¬FinitelyGeneratedHomologySpace (TwoPoleExtension CofiniteSuspension.Space) :=
  fun h ↦ not_moduleFinite (h.fg 2)

end TopologyByExample.TwoPoleExtension

end
end _Consolidated_010
