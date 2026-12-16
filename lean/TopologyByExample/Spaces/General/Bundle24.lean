/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Fintype.Pi
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.Tactic.Linarith
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Piecewise
public import TopologyByExample.Operators.ConsolidatedPart01
import TopologyByExample.Operators.Sum
import all TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle06
public import TopologyByExample.Spaces.DomainTheory.Bundle04
public import TopologyByExample.Spaces.General.Bundle17
public import TopologyByExample.Spaces.General.Bundle20
public import TopologyByExample.Spaces.GroupsAndActions.Bundle03
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle09
public import TopologyByExample.Spaces.Polish.Bundle05
public import TopologyByExample.Spaces.Polish.Bundle06
public import TopologyByExample.Spaces.Polish.Bundle07
public import TopologyByExample.Spaces.Polish.Bundle13
public import TopologyByExample.Spaces.Polish.Bundle14
public import TopologyByExample.Spaces.RealAndMetric.Bundle02
public import TopologyByExample.Spaces.SetTheoretic.Bundle02
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle04
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.General.Bundle07
import all TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.General.Bundle18
import all TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle19
import TopologyByExample.Theorems.General.Bundle20
import TopologyByExample.Theorems.HomeomorphismGroups.Bundle02
public import TopologyByExample.Theorems.Polish.Bundle03
public import TopologyByExample.Theorems.Polish.Bundle09
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle04
import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Spaces.General.Bundle24`

Consolidated from 16 module(s) to reduce build overhead.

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

-- Source: TopologyByExample.Spaces.ArclessDecomposableProperties
section _Consolidated_003

/-!
# Properties of the arcless hereditarily decomposable continuum

The actual compact metric inverse limit contains no arc, is decomposable,
and is neither locally connected nor biconnected. These results complete
the basic topological profile of the constructed representative.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SineInsertionConstruction

/-- The constructed continuum is second countable. -/
theorem secondCountableTopology : SecondCountableTopology Space := by
  let := metrizableSpaceMetric Space
  infer_instance

/-- No continuous map of an interval into the construction is injective. -/
theorem no_arc : ¬∃ f : C(unitInterval, Space), Function.Injective f := by
  let : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by norm_num⟩)
  rintro ⟨f, hf⟩
  exact zero_ne_one (hf (eq_of_joined ((PathConnectedSpace.joined 0 1).map f.continuous)))

/-- The constructed nondegenerate continuum is not indecomposable. -/
theorem not_indecomposable : ¬IndecomposableSpace Space := by
  intro hI
  let f : Space → (univ : Set Space) := fun x ↦ ⟨x, mem_univ x⟩
  have hf : Continuous f := continuous_id.subtype_mk _
  have hfs : Function.Surjective f := fun y ↦ ⟨y.val, rfl⟩
  have hfm : HasConnectedFibers f := by
    intro y
    have he : f ⁻¹' {y} = {y.val} := by
      ext z
      simp [f, Subtype.ext_iff]
    rw [he]
    exact isPreconnected_singleton
  have hsub := hereditarilyDecomposableSpace univ isCompact_univ isPreconnected_univ
    (hI.of_surjective_monotone hf hfs hfm)
  exact not_subsingleton Space ⟨fun x y ↦ hsub (mem_univ x) (mem_univ y)⟩

/-- There is an actual cover by two proper subcontinua. -/
theorem exists_decomposition : ∃ A B : Set Space,
    IsCompact A ∧ IsPreconnected A ∧ IsCompact B ∧ IsPreconnected B ∧
      A ∪ B = univ ∧ A ≠ univ ∧ B ≠ univ := by
  have h := not_indecomposable
  unfold IndecomposableSpace at h
  push Not at h
  exact h

/-- The nondegenerate arcless continuum is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace Space := by
  intro h
  let := metrizableSpaceMetric Space
  let : LocallyConnectedSpace Space := h
  let : LocallyPathConnectedSpace Space := LocallyConnectedPaths.locallyPathConnectedSpace
  let : PathConnectedSpace Space := PathConnectedSpace.of_locallyPathConnectedSpace
  obtain ⟨x, y, hxy⟩ := exists_pair_ne Space
  exact hxy (eq_of_joined (PathConnectedSpace.joined x y))

/-- Every nondegenerate compact metric continuum fails biconnectedness. -/
theorem not_biconnected : ¬BiconnectedSpace Space := by
  let := metrizableSpaceMetric Space
  exact not_biconnected_of_compact_metric

end TopologyByExample.SineInsertionConstruction

end
end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.ChenLocalization
section _Consolidated_004

/-!
# Finite localization for a non-sober Scott dcpo

We adapt Appendix A of Yuxu Chen's *A non-sober core-compact meet-continuous
dcpo*. Rapid growth of the finite alphabets lets us use blocks of fixed length.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.Chen

/-- The next alphabet encodes the whole powerset of the preceding alphabet. -/
def size : ℕ → ℕ
  | 0 => 2
  | n+1 => 2 ^ size n + 2 ^ ((n + 2) ^ 2)

/-- The finite alphabet at position j. -/
abbrev Letter (j : ℕ) := Fin (size j)

/-- Sets of omitted letters. -/
abbrev Mask := ∀ j : ℕ, Finset (Letter j)

private theorem large (j : ℕ) : 2 ^ ((j + 1)^2) ≤ size j := by
  cases j with
  | zero => decide
  | succ j => exact Nat.le_add_left _ _

private theorem tall (j : ℕ) : j * 2 ^ j < size j := by
  have hl := Nat.lt_two_pow_self (n := j)
  calc
    _ < 2 ^ j * 2 ^ j := Nat.mul_lt_mul_of_pos_right hl (by positivity)
    _ = 2 ^ (j + j) := (pow_add _ _ _).symm
    _ ≤ 2 ^ ((j + 1)^2) := Nat.pow_le_pow_right (by decide) (by nlinarith)
    _ ≤ _ := large _

/-- The uncompressed width bound. -/
def Narrow (A : Mask) : Prop := ∀ j, (A j).card ≤ 2 ^ j

/-- Localization of every point by a family of narrow masks. -/
def Covers (S : Set Mask) : Prop :=
  (∀ A ∈ S, Narrow A) ∧ ∀ x : ∀ j, Letter j, ∃ A ∈ S, ∀ᶠ j in atTop, x j ∈ A j

/-- The localization cardinal for these alphabets. -/
def κ : Cardinal.{0} := sInf {k | ∃ S : Set Mask, Covers S ∧ #S = k}

private theorem chosen : ∃ S : Set Mask, Covers S ∧ #S = κ := by
  change κ ∈ {k | ∃ S : Set Mask, Covers S ∧ #S = k}
  refine csInf_mem ⟨_, range (fun x : ∀ j, Letter j ↦ fun j ↦ ({x j} : Finset _)),
    ⟨?_, ?_⟩, rfl⟩
  · rintro _ ⟨x, rfl⟩ j
    simp only [Finset.card_singleton]
    exact Nat.one_le_two_pow
  · exact fun x ↦ ⟨_, mem_range_self x, Eventually.of_forall fun _ ↦ Finset.mem_singleton_self _⟩


private def zeroLetter (j : ℕ) : Letter j := ⟨0, (Nat.zero_le _).trans_lt (tall j)⟩

/-- The cardinal of the recursion is uncountable. -/
theorem large_κ : ℵ₀ < κ := by
  obtain ⟨S, hs, hc⟩ := chosen
  rw [← hc]
  by_contra! h
  obtain ⟨A, ha, _⟩ := hs.2 zeroLetter
  obtain ⟨s, rfl⟩ := (le_aleph0_iff_set_countable.mp h).exists_eq_range ⟨A, ha⟩
  have avoid (j : ℕ) : ∃ l : Letter j, l ∉ (Finset.range j).biUnion fun i ↦ s i j := by
    have hle := Finset.card_biUnion_le_card_mul (Finset.range j) (fun i ↦ s i j)
      (2 ^ j) fun i _ ↦ hs.1 _ (mem_range_self i) j
    rw [Finset.card_range] at hle
    obtain ⟨l, _, hl⟩ := Finset.exists_mem_notMem_of_card_lt_card
      (t := (Finset.univ : Finset (Letter j)))
      (by simpa [Letter] using hle.trans_lt (tall j))
    exact ⟨l, hl⟩
  choose x hx using avoid
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hs.2 x
  obtain ⟨j, hj, hij⟩ := (hi.and (eventually_gt_atTop i)).exists
  exact hx j (Finset.mem_biUnion.mpr ⟨i, Finset.mem_range.mpr hij, hj⟩)

/-- The stages of the construction. -/
abbrev Stage := κ.ord.ToType

/-- The initial ordinal has the required cardinality. -/
theorem card_stage : #Stage = κ := mk_ord_toType _

/-- A smaller family misses a tail choice. -/
theorem escape {H : Set Mask} (hc : #H < κ) (hw : ∀ A ∈ H, ∀ j, (A j).card ≤ 2 ^ j) :
    ∃ f : ∀ j, Letter j, ∀ A ∈ H, ∃ᶠ j in atTop, f j ∉ A j := by
  by_contra! h
  exact hc.not_ge (csInf_le' (s := {k | ∃ S : Set Mask, Covers S ∧ #S = k})
    ⟨H, ⟨hw, h⟩, rfl⟩)

private theorem enum : ∃ S : Stage → Mask, (∀ i, Narrow (S i)) ∧
    ∀ x : ∀ j, Letter j, ∃ i, ∀ᶠ j in atTop, x j ∈ S i j := by
  obtain ⟨F, hf, hc⟩ := chosen
  let e := Classical.choice (Cardinal.eq.mp (card_stage.trans hc.symm))
  refine ⟨fun i ↦ (e i).val, fun i ↦ hf.1 _ (e i).property, fun x ↦ ?_⟩
  obtain ⟨A, ha, he⟩ := hf.2 x
  obtain ⟨i, hi⟩ := e.surjective ⟨A, ha⟩
  exact ⟨i, by simpa only [hi]⟩

private def code (j : ℕ) : Finset (Letter j) ↪ Letter (j + 1) :=
  Classical.choice (Function.Embedding.nonempty_of_card_le (by
    rw [Fintype.card_finset, Fintype.card_fin, Fintype.card_fin]
    exact Nat.le_add_right _ _))

private def pre {α β : Type} (e : α ↪ β) (F : Finset β) :=
  F.preimage e e.injective.injOn

private theorem pre_card {α β : Type} (e : α ↪ β) (F : Finset β) :
    (pre e F).card ≤ F.card :=
  Finset.card_le_card_of_injOn e (fun _ h ↦ Finset.mem_preimage.mp h) e.injective.injOn


private def first (a : Stage) : ∀ j, Finset (Finset (Letter j)) :=
  fun j ↦ pre (code j) (enum.choose a (j + 1))

private theorem first_width (a : Stage) (j : ℕ) : (first a j).card ≤ 2 ^ (j+1) :=
  (pre_card _ _).trans (enum.choose_spec.1 a _)

private theorem first_hits (x : Mask) :
    ∃ a, ∀ᶠ j in atTop, x j ∈ first a j := by
  let f : ∀ j, Letter j
    | 0 => zeroLetter 0
    | j+1 => code j (x j)
  obtain ⟨a, ha⟩ := enum.choose_spec.2 f
  obtain ⟨n, hn⟩ := eventually_atTop.mp ha
  exact ⟨a, eventually_atTop.mpr ⟨n, fun j hj ↦
    (Finset.mem_preimage (hf := (code j).injective.injOn)).mpr (hn (j+1) (by omega))⟩⟩

private abbrev Block (m i : ℕ) (a : Stage) :=
  ∀ r : Fin m, ↥(first a (m * i+r.val))

private def blockCode (m i : ℕ) (a : Stage) (hi : m * m ≤ i) :
    Block m i a ↪ Letter i := by
  apply Classical.choice
  apply Function.Embedding.nonempty_of_card_le
  rw [Fintype.card_pi, Fintype.card_fin]
  calc
    _ ≤ ∏ _r : Fin m, 2 ^ (m * (i+1)) := by
      apply Finset.prod_le_prod
      intro r _
      rw [Fintype.card_coe]
      exact (first_width _ _).trans (Nat.pow_le_pow_right (by decide)
        (by rw [Nat.mul_add, Nat.mul_one]; omega))
    _ = 2 ^ (m * (i+1) * m) := by
      rw [Finset.prod_const, Finset.card_univ, Fintype.card_fin, ← pow_mul]
    _ ≤ 2 ^ ((i+1)^2) := by
      apply Nat.pow_le_pow_right (by decide)
      nlinarith [Nat.mul_le_mul_right (i + 1) hi]
    _ ≤ _ := large _


private def project {m i : ℕ} {a : Stage} (j : ℕ) (hm : 0 < m) (he : i = j / m)
    (v : Block m i a) : Finset (Letter j) :=
  let r : Fin m := ⟨j % m, Nat.mod_lt j hm⟩
  let eq : m * i+r.val = j := he.symm ▸ Nat.div_add_mod j m
  eq ▸ (v r).val

private def compress (m : ℕ) (hm : 0 < m) (a b : Stage) (j : ℕ) :
    Finset (Finset (Letter j)) :=
  if h : m * m ≤ j / m then
    (pre (blockCode m (j / m) a h) (enum.choose b (j / m))).image
      (project j hm rfl)
  else ∅

private theorem compress_width (m : ℕ) (hm : 0 < m) (a b : Stage) (j : ℕ) :
    (compress m hm a b j).card ≤ 2 ^ (j / m) := by
  unfold compress
  split
  · exact Finset.card_image_le.trans ((pre_card _ _).trans (enum.choose_spec.1 b _))
  · simp

private theorem compress_hits (m : ℕ) (hm : 0 < m) (x : Mask) :
    ∃ a b, ∀ᶠ j in atTop, x j ∈ compress m hm a b j := by
  obtain ⟨a, ha⟩ := first_hits x
  obtain ⟨n, hn⟩ := eventually_atTop.mp ha
  let v (i : ℕ) (hi : n ≤ i) : Block m i a :=
    fun r ↦ ⟨x _, hn _ (hi.trans ((Nat.le_mul_of_pos_left i hm).trans (Nat.le_add_right _ _)))⟩
  let f (i : ℕ) : Letter i :=
    if h : m * m ≤ i ∧ n ≤ i then blockCode m i a h.1 (v i h.2) else zeroLetter i
  obtain ⟨b, hb⟩ := enum.choose_spec.2 f
  obtain ⟨l, hl⟩ := eventually_atTop.mp hb
  refine ⟨a, b, eventually_atTop.mpr ⟨(m * m + n + l) * m, fun j hj ↦ ?_⟩⟩
  have hdiv := (Nat.le_div_iff_mul_le hm).mpr hj
  have hi : m * m ≤ j / m ∧ n ≤ j / m := by omega
  have hcode := hl (j / m) (by omega)
  change f _ ∈ _ at hcode
  rw [show f (j / m) = _ from dite_eq_left hi] at hcode
  rw [compress, dite_eq_left hi.1]
  refine Finset.mem_image.mpr ⟨v _ hi.2, ?_, ?_⟩
  · rw [pre, Finset.mem_preimage]
    exact hcode
  · have cast_x {l k : ℕ} (h : l = k) : (h ▸ x l : Finset (Letter k)) = x k := by
      subst l; rfl
    exact cast_x (Nat.div_add_mod j m)

/-- We can localize arbitrary sequences of subsets with a reduced width exponent. -/
theorem localization (m : ℕ) (hm : 0 < m) :
    ∃ F : Stage → ∀ j, Finset (Finset (Letter j)),
      (∀ a j, (F a j).card ≤ 2 ^ (j / m)) ∧ ∀ x : Mask, ∃ a, ∀ᶠ j in atTop, x j ∈ F a j := by
  let e : Stage ≃ Stage × Stage := Classical.choice (Cardinal.eq.mp (by
    simp only [mk_prod, lift_id, card_stage, Cardinal.mul_eq_self large_κ.le]))
  refine ⟨fun a ↦ compress m hm (e a).1 (e a).2, fun _ ↦ compress_width _ _ _ _, fun x ↦ ?_⟩
  obtain ⟨a, b, hab⟩ := compress_hits m hm x
  obtain ⟨i, hi⟩ := e.surjective (a,b)
  exact ⟨i, by simpa only [hi]⟩

end TopologyByExample.Chen

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.ChenCapacity
section _Consolidated_005

/-!
# Height bounds and a cofinal family of masks

The number of letters that may be omitted decreases as height increases.
A small drop in height allows a union of several masks on the tail.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.Chen

/-- One plus the allowed number of omitted letters. -/
def cap (t : ℝ) (j : ℕ) : ℕ := 2 ^ ⌊(1 - t) * j⌋₊

/-- Compatibility of omissions with a positive height. -/
def Fits (t : ℝ) (A : Mask) : Prop := ∀ j, (A j).card < cap t j


/-- Lower heights permit more omissions. -/
theorem cap_anti {s t : ℝ} (hst : s ≤ t) (j : ℕ) : cap t j ≤ cap s j :=
  Nat.pow_le_pow_right (by decide)
    (Nat.floor_mono (mul_le_mul_of_nonneg_right (sub_le_sub_left hst _) (by positivity)))

/-- Even the highest level permits the empty mask. -/
theorem cap_pos (t : ℝ) (j : ℕ) : 0 < cap t j := by unfold cap; positivity

/-- The bound at any nonnegative height fits the localization width. -/
theorem cap_le {t : ℝ} (ht : 0 ≤ t) (j : ℕ) : cap t j ≤ 2 ^ j := by
  simpa [cap] using cap_anti ht j

/-- A positive height gap absorbs an exponential factor with a smaller exponent. -/
theorem gap {s t : ℝ} (hst : s < t) (ht : t ≤ 1) :
    ∃ m : ℕ, 0 < m ∧ ∀ j, 2 ^ (j / m) * cap t j ≤ cap s j := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.mpr hst)
  refine ⟨n + 1, Nat.succ_pos _, fun j ↦ ?_⟩
  unfold cap
  rw [← pow_add]
  apply Nat.pow_le_pow_right (by decide)
  apply Nat.le_floor
  have hdiv : (↑(j / (n + 1)) : ℝ) ≤ ↑j * (1 / (↑n + 1)) := by
    simpa [div_eq_mul_inv] using (Nat.cast_div_le (α := ℝ) (m := j) (n := n+1))
  rw [Nat.cast_add]
  refine (add_le_add (hdiv.trans (mul_le_mul_of_nonneg_left hn.le (Nat.cast_nonneg _)))
    (Nat.floor_le (mul_nonneg (sub_nonneg.mpr ht) (Nat.cast_nonneg j)))).trans ?_
  exact le_of_eq (by ring)

/-- On a tail, a drop in height at least doubles the capacity. -/
theorem double {s t : ℝ} (hst : s < t) (ht : t ≤ 1) :
    ∀ᶠ j in atTop, 2 * cap t j ≤ cap s j := by
  obtain ⟨m, hm, h⟩ := gap hst ht
  filter_upwards [eventually_ge_atTop m] with j hj
  apply le_trans _ (h j)
  apply Nat.mul_le_mul_right
  have h1 : 1 ≤ j / m := (Nat.le_div_iff_mul_le hm).mpr (by simpa)
  simpa using Nat.pow_le_pow_right (n := 2) (by decide) h1

/-- Bound the size of a union of a bounded family of masks. -/
theorem union_lt {α : Type} {S : Finset α} {j c n : ℕ}
    (A : α → Finset (Letter j)) (hc : 0 < c) (hn : 0 < n)
    (hs : S.card ≤ n) (ha : ∀ i ∈ S, (A i).card < c) :
    (S.biUnion A).card < n * c := by
  have h := Finset.card_biUnion_le_card_mul S A (c - 1) (fun i hi ↦ by
    have := ha i hi
    omega)
  exact lt_of_le_of_lt (h.trans (Nat.mul_le_mul_right _ hs))
    (Nat.mul_lt_mul_of_pos_left (by omega) hn)

/-- A small collection of masks suffices after a fixed drop in height. -/
theorem cofinal {s t : ℝ} (hst : s < t) (ht : t ≤ 1) :
    ∃ R : Stage → Mask, (∀ a, Fits s (R a)) ∧
      ∀ A, Fits t A → ∃ a, ∀ᶠ j in atTop, A j ⊆ R a j := by
  obtain ⟨m, hm, hg⟩ := gap hst ht
  obtain ⟨F, hw, hf⟩ := localization m hm
  let B := fun a j ↦ (F a j).filter fun E ↦ E.card < cap t j
  refine ⟨fun a j ↦ (B a j).biUnion id, fun a j ↦ ?_, fun A hA ↦ ?_⟩
  · apply lt_of_lt_of_le _ (hg j)
    apply union_lt id (cap_pos _ _) (by positivity)
    · exact (Finset.card_filter_le _ _).trans (hw a j)
    · exact fun E he ↦ (Finset.mem_filter.mp he).2
  · obtain ⟨a, ha⟩ := hf A
    refine ⟨a, ?_⟩
    filter_upwards [ha] with j hj
    exact fun l hl ↦ Finset.mem_biUnion.mpr ⟨A j, Finset.mem_filter.mpr ⟨hj, hA j⟩, hl⟩

/-- The data indexing a reference mask. -/
abbrev Key := ℚ × ℚ × Stage

/-- The mask covering a family of configurations from below in the order. -/
def refMask (b : Key) : Mask :=
  if h : (b.1 : ℝ) < b.2.1 ∧ (b.2.1 : ℝ) ≤ 1 then (cofinal h.1 h.2).choose b.2.2
  else fun _ ↦ ∅

/-- For any prescribed loss of height one reference covers the original tail. -/
theorem reference {s t : ℝ} (hst : s < t) (ht : t ≤ 1) {A : Mask} (hA : Fits t A) :
    ∃ b, Fits s (refMask b) ∧ ∀ᶠ j in atTop, A j ⊆ refMask b j := by
  obtain ⟨u, hsu, hut⟩ := exists_rat_btwn hst
  obtain ⟨v, huv, hvt⟩ := exists_rat_btwn hut
  have hv := hvt.le.trans ht
  obtain ⟨a, ha⟩ := (cofinal huv hv).choose_spec.2 A fun j ↦
    (hA j).trans_le (cap_anti hvt.le j)
  have he : refMask (u,v,a) = (cofinal huv hv).choose a := by
    simp [refMask, huv, hv]
  refine ⟨(u,v,a), ?_⟩
  rw [he]
  exact ⟨fun j ↦ ((cofinal huv hv).choose_spec.1 a j).trans_le (cap_anti hsu.le j), ha⟩


/-- One reference can absorb successive masks on increasingly late tails. -/
theorem diagonal {s t : ℝ} (hst : s < t) (ht : t ≤ 1) :
    ∃ m : ℕ, 0 < m ∧ ∀ A : ℕ → Mask, (∀ i, Fits t (A i)) →
      ∃ b, Fits s (refMask b) ∧
        ∀ᶠ j in atTop, ∀ i, m * i ≤ j → A i j ⊆ refMask b j := by
  obtain ⟨u, hsu, hut⟩ := exists_between hst
  obtain ⟨m, hm, hg⟩ := gap hut ht
  refine ⟨m, hm, fun A hA ↦ ?_⟩
  let B : Mask := fun j ↦ (Finset.range (j / m + 1)).biUnion fun i ↦ A i j
  have hb : Fits u B := by
    intro j
    apply lt_of_lt_of_le _ (hg j)
    apply union_lt (fun i ↦ A i j) (cap_pos _ _) (by positivity)
    · rw [Finset.card_range]
      exact Nat.lt_two_pow_self
    · exact fun i _ ↦ hA i j
  obtain ⟨b, hfit, he⟩ := reference hsu (hut.le.trans ht) hb
  refine ⟨b, hfit, ?_⟩
  filter_upwards [he] with j hj
  intro i hi l hl
  have hij := (Nat.le_div_iff_mul_le hm).mpr (Nat.mul_comm m i ▸ hi)
  exact hj (Finset.mem_biUnion.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le hij), hl⟩)

end TopologyByExample.Chen

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.ChenInsertion
section _Consolidated_006

/-!
# Adding individual points and chains

We adapt the two insertions of Lemma 6.1 in Yuxu Chen's
*A non-sober core-compact meet-continuous dcpo*. At a new stage,
a single choice of letters will exclude all earlier positive points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.Chen

/-- Height zero allows all masks. Other heights have bounded omissions. -/
@[ext] structure Point where
  /-- Height. -/
  h : ℝ
  /-- The letters omitted at each coordinate. -/
  A : Mask
  /-- Height is nonnegative. -/
  low : 0 ≤ h
  /-- No point has height one. -/
  high : h < 1
  /-- Capacity is respected at positive heights. -/
  fits : 0 < h → Fits h A

instance : PartialOrder Point where
  le p q := p.h ≤ q.h ∧ ∀ j, q.A j ⊆ p.A j
  le_refl _ := ⟨le_rfl, fun _ ↦ Finset.Subset.refl _⟩
  le_trans _ _ _ hp hq := ⟨hp.1.trans hq.1, fun j ↦ (hq.2 j).trans (hp.2 j)⟩
  le_antisymm p q hp hq :=
    Point.ext (hp.1.antisymm hq.1) (funext fun j ↦ (hp.2 j).antisymm (hq.2 j) |>.symm)

/-- A point of the full zero layer. -/
def floorPt (A : Mask) : Point := ⟨0, A, le_rfl, zero_lt_one, fun h ↦ (lt_irrefl _ h).elim⟩

/-- A finite initial sequence of masks. -/
abbrev Word := Σ n : ℕ, ∀ j : Fin n, Finset (Letter j.val)

/-- Initial word of a mask. -/
def initWord (A : Mask) (n : ℕ) : Word := ⟨n, fun j ↦ A j.val⟩

/-- A chain converging coordinatewise, eventually matching each finite prefix. -/
structure Approaches (s : ℕ → Point) (p : Point) : Prop where
  /-- Increasing order. -/
  mono : Monotone s
  /-- Upper bound. -/
  le : ∀ n, s n ≤ p
  /-- The heights converge from below. -/
  height : ∀ t < p.h, ∀ᶠ n in atTop, t < (s n).h
  /-- Each coordinate stabilizes. -/
  coord : ∀ j, ∀ᶠ n in atTop, (s n).A j = p.A j

/-- The cut determines where the prefix gives way to the enlarged tail. -/
def Tracks (s : ℕ → Point) (p : Point) (b : Key) : Prop :=
  Approaches s p ∧ ∀ n, (s n).h < p.h ∧ ∃ k ≥ n,
    (∀ j < k, (s n).A j = p.A j) ∧ ∀ j ≥ k, refMask b j ⊆ (s n).A j

/-- Data used to request points and chains. -/
abbrev Request := (ℚ × Word × Key) ⊕ (Stage × ℕ × Key)


/-- A legal request for a single point with the given prefix. -/
def Legal (t : ℝ) (w : Word) (b : Key) : Prop :=
  0 < t ∧ t < 1 ∧ (∀ i : Fin w.1, (w.2 i).card < cap t i.val) ∧
    ∀ j ≥ w.1, (refMask b j).card + 1 < cap t j

/-- A point fulfilling a prefix request. -/
def Matches (p : Point) (t : ℝ) (w : Word) (b : Key) : Prop :=
  p.h = t ∧ (∀ i : Fin w.1, p.A i.val = w.2 i) ∧ ∀ j ≥ w.1, refMask b j ⊆ p.A j

/-- The letters of the escape function are omitted throughout a tail. -/
def Omits (f : ∀ j, Letter j) (p : Point) : Prop := ∀ᶠ j in atTop, f j ∈ p.A j

/-- An admissible singleton request can always be served. -/
theorem seed_for (f : ∀ j, Letter j) {t : ℝ} {w : Word} {b : Key} (h : Legal t w b) :
    ∃ p : Point, Matches p t w b ∧ Omits f p := by
  let A : Mask := fun j ↦ if hj : j < w.1 then w.2 ⟨j, hj⟩ else insert (f j) (refMask b j)
  have ha : Fits t A := by
    intro j
    dsimp [A]
    split
    · exact h.2.2.1 _
    · rename_i hj
      exact (Finset.card_insert_le _ _).trans_lt (h.2.2.2 _ (le_of_not_gt hj))
  refine ⟨⟨t, A, h.1.le, h.2.1, fun _ ↦ ha⟩, ⟨rfl, ?_, ?_⟩, ?_⟩
  · intro i
    simp [A, i.isLt]
  · intro j hj
    change refMask b j ⊆ A j
    simp only [A, hj.not_gt, ↓reduceDIte]
    exact Finset.subset_insert _ _
  · filter_upwards [eventually_ge_atTop w.1] with j hj
    simp [A, hj.not_gt]

/-- Every reference fitting the target height can be added to the tails of a
chain approximating the target point. -/
theorem chain_for (f : ∀ j, Letter j) {p : Point} (hp : 0 < p.h)
    {b : Key} (hb : Fits p.h (refMask b)) :
    ∃ s, Tracks s p b ∧ ∀ n, Omits f (s n) := by
  obtain ⟨u, hu, hr, ht⟩ := exists_seq_strictMono_tendsto' hp
  have hgap (n : ℕ) := eventually_atTop.mp (double (hr n).2 p.high.le)
  choose l hl using hgap
  let k := fun n ↦ max n ((Finset.range (n + 1)).sup l)
  have hk : Monotone k := by
    intro n m h
    exact max_le_max h (Finset.sup_mono (Finset.range_mono (Nat.succ_le_succ h)))
  have hnk (n) : n ≤ k n := le_max_left _ _
  let tail : Mask := fun j ↦ insert (f j) (p.A j ∪ refMask b j)
  let A := fun n j ↦ if j < k n then p.A j else tail j
  have ha (n : ℕ) : Fits (u n) (A n) := by
    intro j
    dsimp [A]
    split
    · exact (p.fits hp j).trans_le (cap_anti (hr n).2.le j)
    · rename_i hj
      have hlk : l n ≤ k n := le_trans (Finset.le_sup (f := l) (Finset.mem_range.mpr
        (Nat.lt_succ_self n))) (le_max_right _ _)
      have hcap := hl n j (hlk.trans (le_of_not_gt hj))
      have h1 := p.fits hp j
      have h2 := hb j
      have h3 := Finset.card_union_le (p.A j) (refMask b j)
      exact lt_of_le_of_lt (Finset.card_insert_le _ _) (by omega)
  let s : ℕ → Point := fun n ↦ ⟨u n, A n, (hr n).1.le,
    (hr n).2.trans p.high, fun _ ↦ ha n⟩
  have hs (j) : p.A j ⊆ tail j :=
    Finset.Subset.trans Finset.subset_union_left (Finset.subset_insert _ _)
  refine ⟨s, ⟨⟨?_, ?_, (tendsto_order.mp ht).1, ?_⟩, ?_⟩, ?_⟩
  · intro n m h
    refine ⟨hu.monotone h, fun j ↦ ?_⟩
    change A m j ⊆ A n j
    have := hk h
    dsimp [A]
    split_ifs <;> first | exact Finset.Subset.refl _ | exact hs j | omega
  · intro n
    refine ⟨(hr n).2.le, fun j ↦ ?_⟩
    change p.A j ⊆ A n j
    dsimp [A]
    split <;> first | exact Finset.Subset.refl _ | exact hs j
  · intro j
    filter_upwards [eventually_gt_atTop j] with n hn
    simp [s, A, hn.trans_le (hnk n)]
  · intro n
    refine ⟨(hr n).2, k n, hnk n, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · simp [s, A, hj]
    · change refMask b j ⊆ A n j
      simp only [A, hj.not_gt, ↓reduceIte]
      exact Finset.Subset.trans Finset.subset_union_right (Finset.subset_insert _ _)
  · intro n
    filter_upwards [eventually_ge_atTop (k n)] with j hj
    simp [s, A, hj.not_gt, tail]

end TopologyByExample.Chen

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.ChenSelection
section _Consolidated_007

/-!
# Selection of a sub-dcpo

The recursion follows Section 6 of Yuxu Chen's *A non-sober core-compact
meet-continuous dcpo*. Each request occurs cofinally often. All new points
omit the letters of an escape function on a tail, unless the stage is empty
and represented by a point at height zero.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.Chen

private theorem initial (a : Stage) : #(Iio a) < κ := by
  have he : Cardinal.ord #Stage = typeLT Stage := by
    rw [card_stage, Ordinal.type_toType]
  simpa only [card_stage] using Cardinal.mk_Iio_lt a he

private theorem closed_initial (a : Stage) : #(Iic a) < κ := by
  have he : Iic a = insert a (Iio a) := by
    ext b
    change b ≤ a ↔ b = a ∨ b < a
    exact le_iff_eq_or_lt
  rw [he, mk_insert (by simp : a ∉ Iio a)]
  exact Cardinal.add_lt_of_lt large_κ.le (initial a) (one_lt_aleph0.trans large_κ)

private def schedule : Stage ≃ Request × Stage := by
  have hk := large_κ.le
  have hr : #ℚ ≤ κ := mk_le_aleph0.trans hk
  have hw : #Word ≤ κ := mk_le_aleph0.trans hk
  refine Classical.choice (Cardinal.eq.mp ?_)
  simp only [Request, Key, mk_prod, mk_sum, lift_id, card_stage, mk_nat,
    Cardinal.mul_eq_self hk, Cardinal.add_eq_self hk,
    Cardinal.mul_eq_right hk hr (mk_ne_zero _), Cardinal.mul_eq_right hk hw (mk_ne_zero _),
    Cardinal.mul_eq_right hk hk aleph0_ne_zero]

private theorem later (t : Request) (b : Stage) :
    ∃ a, b < a ∧ (schedule a).1 = t := by
  by_contra! h
  have he (i : Stage) : schedule.symm (t, i) ≤ b := by
    by_contra! hlt
    exact h _ hlt (by simp)
  let f : Stage → Iic b := fun i ↦ ⟨_, he i⟩
  have hi : Function.Injective f := by
    intro i j hij
    exact (Prod.mk.inj (schedule.symm.injective (congrArg Subtype.val hij))).2
  exact (closed_initial b).not_ge (card_stage.ge.trans (mk_le_of_injective hi))

private abbrev History (a : Stage) := ∀ b : Stage, b < a → ℕ → Point

private def Earlier {a : Stage} (old : History a) (q : Point) :=
  ∀ b (h : b < a) m, 0 < (old b h m).h → ¬old b h m ≤ q

private theorem escape_old {a : Stage} (old : History a) :
    ∃ f, ∀ p, Omits f p → Earlier old p := by
  let M := fun i : Iio a × ℕ ↦ old i.1 i.1.property i.2
  let H := {i | 0 < (M i).h}
  have hc : #(H) < κ := by
    apply (mk_set_le H).trans_lt
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact Cardinal.mul_lt_of_lt large_κ.le (initial a) large_κ
  let F := fun i : H ↦ (M i.val).A
  have hfit : ∀ A ∈ range F, ∀ j, (A j).card ≤ 2 ^ j := by
    rintro _ ⟨i, rfl⟩ j
    exact ((M i.val).fits i.property j).le.trans (cap_le (M i.val).low j)
  obtain ⟨f, hf⟩ := escape (mk_range_le.trans_lt hc) hfit
  refine ⟨f, fun p hp b h m hb hle ↦ ?_⟩
  let i : H := ⟨(⟨b,h⟩,m), hb⟩
  obtain ⟨j, hj, hmem⟩ := ((hf _ (mem_range_self i)).and_eventually hp).exists
  exact hj (hle.2 j hmem)

private structure Good (a : Stage) (old : History a) (s : ℕ → Point) : Prop where
  reverse : ∀ n, Earlier old (s n)
  shape : (∀ n, s n = s 0) ∨ ∃ b, ∃ h : b < a, ∃ m, Approaches s (old b h m)
  seed : ∀ (t : ℚ) w b, (schedule a).1 = .inl (t,w,b) → Legal t w b → Matches (s 0) t w b
  chain : ∀ c (h : c < a) m b, (schedule a).1 = .inr (c,m,b) →
    0 < (old c h m).h → Fits (old c h m).h (refMask b) → Tracks s (old c h m) b

private theorem good_exists (a : Stage) (old : History a) : ∃ s, Good a old s := by
  obtain ⟨f, hf⟩ := escape_old old
  have fallback : ∃ s : ℕ → Point, (∀ n, Earlier old (s n)) ∧ ∀ n, s n = s 0 := by
    refine ⟨fun _ ↦ floorPt (fun _ ↦ ∅), fun _ b h m hb hle ↦ ?_, fun _ ↦ rfl⟩
    exact hb.not_ge hle.1
  rcases he : (schedule a).1 with ⟨t,w,b⟩|⟨c,m,b⟩
  · by_cases h : Legal t w b
    · obtain ⟨p, hp, ho⟩ := seed_for f h
      refine ⟨fun _ ↦ p, fun _ ↦ hf p ho, Or.inl fun _ ↦ rfl, ?_, ?_⟩
      · simpa [he] using (fun _ : Legal t w b ↦ hp)
      · simp [he]
    · obtain ⟨s, hs, hs'⟩ := fallback
      exact ⟨s, hs, Or.inl hs', by simp [he, h], by simp [he]⟩
  · by_cases h : ∃ h : c < a, 0 < (old c h m).h ∧ Fits (old c h m).h (refMask b)
    · obtain ⟨h, hp, hb⟩ := h
      obtain ⟨s, ht, ho⟩ := chain_for f hp hb
      refine ⟨s, fun n ↦ hf _ (ho n), Or.inr ⟨c,h,m,ht.1⟩, by simp [he], ?_⟩
      rintro i hi j d hd _ _
      rw [he] at hd
      simp only [Sum.inr.injEq, Prod.mk.injEq] at hd
      obtain ⟨rfl, rfl, rfl⟩ := hd
      exact ht
    · obtain ⟨s, hs, hs'⟩ := fallback
      refine ⟨s, hs, Or.inl hs', by simp [he], ?_⟩
      rintro i hi j d hd hp hb
      rw [he] at hd
      simp only [Sum.inr.injEq, Prod.mk.injEq] at hd
      obtain ⟨rfl, rfl, rfl⟩ := hd
      exact (h ⟨hi,hp,hb⟩).elim


private def rows : Stage → ℕ → Point := wellFounded_lt.fix
  (fun a old ↦ (good_exists a old).choose)

private theorem good (a : Stage) : Good a (fun b _ ↦ rows b) (rows a) := by
  conv_rhs => rw [rows, WellFounded.fix_eq]
  exact (good_exists _ _).choose_spec

/-- The stage constraints used in the order and topology arguments. -/
structure Selected (P : Stage → ℕ → Point) : Prop where
  /-- An earlier positive point is never below a later point. -/
  rank : ∀ a b n m, 0 < (P a n).h → P a n ≤ P b m → b ≤ a
  /-- Each stage is constant or converges to an earlier point. -/
  shape : ∀ a, (∀ n, P a n = P a 0) ∨ ∃ b m, Approaches (P a) (P b m)
  /-- Every legal prefix request occurs. -/
  seed : ∀ (t : ℚ) w b, Legal t w b → ∃ a, Matches (P a 0) t w b
  /-- Every positive point can be reached along chains accommodating any fitting reference. -/
  chain : ∀ c m b, 0 < (P c m).h → Fits (P c m).h (refMask b) →
    ∃ a, Tracks (P a) (P c m) b

/-- The stage recursion realizes the selection requirements. -/
theorem selection : ∃ P, Selected P := by
  refine ⟨rows, ?_, ?_, ?_, ?_⟩
  · exact fun a b n m ha hle ↦ le_of_not_gt fun h ↦ (good b).reverse m a h n ha hle
  · intro a
    rcases (good a).shape with h|⟨b, _, m, he⟩
    · exact Or.inl h
    · exact Or.inr ⟨b,m,he⟩
  · intro t w b h
    have hne : Nonempty Stage := Cardinal.mk_ne_zero_iff.mp
      (card_stage.symm ▸ (aleph0_pos.trans large_κ).ne')
    obtain ⟨a, _, ha⟩ := later (.inl (t,w,b)) (Classical.choice hne)
    exact ⟨a, (good a).seed t w b ha h⟩
  · intro c m b hp hb
    obtain ⟨a, h, ha⟩ := later (.inr (c,m,b)) c
    exact ⟨a, (good a).chain c h m b ha hp hb⟩

end TopologyByExample.Chen

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.ChenTopology
section _Consolidated_008

/-!
# The topology of the selected points

An open neighbourhood imposes a strict lower bound on height and restricts
a finite number of sets of omitted letters. A directed set with a positive
point has a cofinal part in a single stage, as in Proposition 6.2 of Yuxu
Chen's *A non-sober core-compact meet-continuous dcpo*.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology TopologicalSpace

namespace TopologyByExample

open Chen

/-- The zero layer together with the selected positive points. -/
@[ext] structure ChenDcpo where
  /-- The point in the ambient height and mask order. -/
  val : Point
  /-- A positive point must have been selected by the recursion. -/
  mem : val.h = 0 ∨ ∃ a n, val = selection.choose a n

namespace ChenDcpo

/-- The natural order inherited from the height and mask order. -/
instance : PartialOrder ChenDcpo := PartialOrder.lift val (fun _ _ h ↦ ChenDcpo.ext h)

/-- The point at a selected position. -/
def pt (a : Stage) (n : ℕ) : ChenDcpo := ⟨selection.choose a n, Or.inr ⟨a,n,rfl⟩⟩

/-- Every mask occurs at height zero. -/
def ground (A : Mask) : ChenDcpo := ⟨floorPt A, Or.inl rfl⟩

instance : Nonempty ChenDcpo := ⟨ground fun _ ↦ ∅⟩

/-- The basic neighbourhoods used to define the topology. -/
def cyl (t : ℝ) (A : Mask) (n : ℕ) :=
  {x : ChenDcpo | t < x.val.h ∧ ∀ j < n, x.val.A j ⊆ A j}

instance : TopologicalSpace ChenDcpo where
  IsOpen U := ∀ x ∈ U, ∃ t < x.val.h, ∃ n, cyl t x.val.A n ⊆ U
  isOpen_univ x _ := ⟨-1, by linarith [x.val.low], 0, subset_univ _⟩
  isOpen_inter _ _ h1 h2 x hx := by
    obtain ⟨u, hu, n, hn⟩ := h1 x hx.1
    obtain ⟨v, hv, m, hm⟩ := h2 x hx.2
    refine ⟨max u v, max_lt hu hv, max n m, fun y hy ↦ ⟨hn ?_, hm ?_⟩⟩
    · exact ⟨lt_of_le_of_lt (le_max_left _ _) hy.1,
        fun j hj ↦ hy.2 j (hj.trans_le (le_max_left _ _))⟩
    · exact ⟨lt_of_le_of_lt (le_max_right _ _) hy.1,
        fun j hj ↦ hy.2 j (hj.trans_le (le_max_right _ _))⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨s, hs, hx⟩ := hx
    obtain ⟨t, ht, n, hn⟩ := h s hs x hx
    exact ⟨t, ht, n, hn.trans (subset_sUnion_of_mem hs)⟩

/-- Cylinders are open. -/
theorem open_cyl (t : ℝ) (A : Mask) (n : ℕ) : IsOpen (cyl t A n) :=
  fun _ hx ↦ ⟨t, hx.1, n, fun _ hy ↦
    ⟨hy.1, fun j hj ↦ (hy.2 j hj).trans (hx.2 j hj)⟩⟩

/-- Specialisation gives exactly the order used in the construction. -/
theorem spec_iff {x y : ChenDcpo} : SpecLE x y ↔ x ≤ y := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h
    have hc (t) (ht : t < x.val.h) (n) :=
      h _ (open_cyl t x.val.A n) ⟨ht, fun _ _ ↦ Finset.Subset.refl _⟩
    refine ⟨le_of_not_gt fun ht ↦ (lt_irrefl _ (hc _ ht 0).1), fun j ↦ ?_⟩
    exact (hc (-1) (by linarith [x.val.low]) (j+1)).2 j (Nat.lt_succ_self _)
  · intro h U ho hx
    obtain ⟨t, ht, n, hn⟩ := ho x hx
    exact hn ⟨ht.trans_le h.1, fun j _ ↦ h.2 j⟩

instance : T0Space ChenDcpo := by
  apply (t0Space_iff_or_notMem_closure _).mpr
  intro x y hne
  exact or_iff_not_imp_left.mpr fun h hy ↦
    hne (le_antisymm (spec_iff.mp (not_not.mp h)) (spec_iff.mp hy))

instance : SecondCountableTopology ChenDcpo := by
  let B := fun d : ℚ × Word ↦ {x : ChenDcpo | (d.1 : ℝ) < x.val.h ∧
    ∀ i : Fin d.2.1, x.val.A i.val ⊆ d.2.2 i}
  refine IsTopologicalBasis.secondCountableTopology ?_ (countable_range B)
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨d, rfl⟩ x hx
    exact ⟨_, hx.1, d.2.1, fun _ hy ↦
      ⟨hy.1, fun i ↦ (hy.2 i.val i.isLt).trans (hx.2 i)⟩⟩
  · intro x U hx ho
    obtain ⟨t, ht, n, hn⟩ := ho x hx
    obtain ⟨r, hr, hr'⟩ := exists_rat_btwn ht
    exact ⟨_, mem_range_self (f := B) (r, initWord x.val.A n),
      ⟨hr', fun _ ↦ Finset.Subset.refl _⟩,
      fun _ hy ↦ hn ⟨hr.trans hy.1, fun j hj ↦ hy.2 ⟨j,hj⟩⟩⟩

/-- A point in the closure dominating a set is already its specialisation supremum. -/
theorem lub_of_closure {D : Set ChenDcpo} {x : ChenDcpo} (hx : x ∈ closure D)
    (h : ∀ y ∈ D, y ≤ x) : IsSpecLUB D x := by
  refine ⟨fun y hy ↦ spec_iff.mpr (h y hy), fun z hz ↦ ?_⟩
  exact closure_minimal (show D ⊆ closure {z} from fun y hy ↦ hz y hy) isClosed_closure hx


/-- The order approximation at a stage implies topological convergence. -/
theorem tendsto_pt {a : Stage} {x : ChenDcpo}
    (ha : Approaches (selection.choose a) x.val) : Tendsto (pt a) atTop (𝓝 x) := by
  apply tendsto_nhds.mpr
  intro U ho hx
  obtain ⟨t, ht, n, hn⟩ := ho x hx
  have he : ∀ᶠ m in atTop, ∀ j ∈ Finset.range n, (selection.choose a m).A j = x.val.A j :=
    (eventually_all_finset _).mpr fun j _ ↦ ha.coord j
  filter_upwards [he, ha.height t ht] with m hm htm
  exact hn ⟨htm, fun j hj ↦ (hm j (Finset.mem_range.mpr hj)).subset⟩

private theorem stage_limit (a : Stage) (S : Set ℕ) (hs : S.Nonempty) :
    ∃ x ∈ closure (pt a '' S), ∀ n ∈ S, pt a n ≤ x := by
  obtain ⟨i, hi⟩ := hs
  rcases selection.choose_spec.shape a with h|⟨b, m, h⟩
  · refine ⟨pt a i, subset_closure (mem_image_of_mem _ hi), fun n _ ↦ ?_⟩
    change selection.choose a n ≤ selection.choose a i
    rw [h n, h i]
  by_cases hb : BddAbove S
  · exact ⟨pt a (sSup S), subset_closure (mem_image_of_mem _ (Nat.sSup_mem ⟨i, hi⟩ hb)),
      fun n hn ↦ h.mono (le_csSup hb hn)⟩
  refine ⟨pt b m, mem_closure_iff.mpr ?_, fun n _ ↦ h.le n⟩
  intro U ho hu
  obtain ⟨k, hk⟩ := eventually_atTop.mp
    ((tendsto_pt (a := a) (x := pt b m) h).eventually (ho.eventually_mem hu))
  obtain ⟨n, hn, hkn⟩ := not_bddAbove_iff.mp hb k
  exact ⟨pt a n, hk n hkn.le, mem_image_of_mem _ hn⟩

private theorem positive_limit (D : Set ChenDcpo) (hd : DirectedOn SpecLE D)
    (hp : ∃ x ∈ D, 0 < x.val.h) : ∃ x ∈ closure D, ∀ y ∈ D, y ≤ x := by
  let A := {a | ∃ n, pt a n ∈ D ∧ 0 < (pt a n).val.h}
  have ha : A.Nonempty := by
    obtain ⟨x, hx, hpos⟩ := hp
    obtain ⟨a,n,he⟩ := x.mem.resolve_left hpos.ne'
    obtain rfl := ChenDcpo.ext (x := x) (y := pt a n) he
    exact ⟨a, n, hx, hpos⟩
  obtain ⟨a, ⟨i, hi, hip⟩, hmin⟩ := wellFounded_lt.has_min A ha
  let S := {n | pt a n ∈ D}
  obtain ⟨x, hx, hle⟩ := stage_limit a S ⟨i, hi⟩
  refine ⟨x, closure_mono (image_subset_iff.mpr subset_rfl) hx, fun y hy ↦ ?_⟩
  obtain ⟨z, hz, haz, hyz⟩ := hd _ hi _ hy
  have hpos := hip.trans_le (spec_iff.mp haz).1
  obtain ⟨b,m,he⟩ := z.mem.resolve_left hpos.ne'
  obtain rfl := ChenDcpo.ext (x := z) (y := pt b m) he
  have hba : b ≤ a := selection.choose_spec.rank a b i m hip (spec_iff.mp haz)
  have hbe := hba.antisymm (le_of_not_gt (hmin b ⟨m, hz, hpos⟩))
  subst b
  exact (spec_iff.mp hyz).trans (hle m hz)

private theorem ground_limit (D : Set ChenDcpo) (hn : D.Nonempty)
    (hd : DirectedOn SpecLE D) (hz : ∀ x ∈ D, x.val.h = 0) :
    ∃ x ∈ closure D, ∀ y ∈ D, y ≤ x := by
  classical
  obtain ⟨d, hd'⟩ := hn
  have minimize (j : ℕ) : ∃ z ∈ D, ∀ y ∈ D, z.val.A j ⊆ y.val.A j := by
    have he : ∃ n : ℕ, ∃ z ∈ D, (z.val.A j).card = n := ⟨_,d,hd',rfl⟩
    obtain ⟨z, hz, hcard⟩ := Nat.find_spec he
    refine ⟨z, hz, fun y hy ↦ ?_⟩
    obtain ⟨w, hw, hzw, hyw⟩ := hd z hz y hy
    have hle : (z.val.A j).card ≤ (w.val.A j).card :=
      hcard.le.trans (Nat.find_min' he ⟨w, hw, rfl⟩)
    rw [← Finset.eq_of_subset_of_card_le ((spec_iff.mp hzw).2 j) hle]
    exact (spec_iff.mp hyw).2 j
  choose z hm hsub using minimize
  let A : Mask := fun j ↦ (z j).val.A j
  refine ⟨ground A, mem_closure_iff.mpr ?_, fun y hy ↦
    ⟨(hz y hy).le, fun j ↦ hsub j y hy⟩⟩
  intro U ho hu
  obtain ⟨t, ht, n, hn⟩ := ho _ hu
  suffices ∃ y ∈ D, ∀ j < n, y.val.A j ⊆ A j by
    obtain ⟨y, hy, h⟩ := this
    exact ⟨y, hn ⟨lt_of_lt_of_le ht y.val.low, h⟩, hy⟩
  clear hn
  induction n with
  | zero => exact ⟨d, hd', fun _ hj ↦ (Nat.not_lt_zero _ hj).elim⟩
  | succ n ih =>
    obtain ⟨y, hy, h⟩ := ih
    obtain ⟨w, hw, hyw, hzw⟩ := hd y hy _ (hm n)
    refine ⟨w, hw, fun j hj ↦ ?_⟩
    rcases (Nat.lt_succ_iff.mp hj).eq_or_lt with rfl|hl
    · exact (spec_iff.mp hzw).2 _
    · exact ((spec_iff.mp hyw).2 j).trans (h j hl)

instance : DSpace ChenDcpo where
  t0 := inferInstance
  exists_lub_and_mem_closure D hn hd := by
    have h : ∃ x ∈ closure D, ∀ y ∈ D, y ≤ x := by
      by_cases hp : ∃ x ∈ D, 0 < x.val.h
      · exact positive_limit D hd hp
      · push Not at hp
        exact ground_limit D hn hd fun x hx ↦ (hp x hx).antisymm x.val.low
    obtain ⟨x, hx, hle⟩ := h
    exact ⟨x, lub_of_closure hx hle, hx⟩

end ChenDcpo

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.CollapsedSpine
section _Consolidated_009

/-!
# A compact sequentially discrete KC space which is not Hausdorff

Collapse the spine `Y × {p}` in `Y × K` and take the one-point compactification.
For the concrete example, `Y` is the punctured Stone–Čech remainder obtained by
removing a weak P-point and `K` is the space of ultrafilters on the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CollapsedSpine

variable {Y K : Type*} (y₀ : Y) (p : K)

/-- The quotient of `Y × K` collapsing `Y × {p}` to the representative `(y₀,p)`. -/
@[ext]
structure Space where
  /-- The first coordinate, normalised to `y₀` on the spine. -/
  base : Y
  /-- The second coordinate. -/
  height : K
  /-- The fibre over `p` is a singleton. -/
  spine : height = p → base = y₀

open Classical in
/-- The quotient map. -/
def collapse (z : Y × K) : Space y₀ p :=
  ⟨if z.2 = p then y₀ else z.1, z.2, fun h ↦ ite_eq_left h⟩

/-- The collapsed point. -/
def apex : Space y₀ p := ⟨y₀, p, fun _ ↦ rfl⟩

@[simp] theorem collapse_spine (y : Y) : collapse y₀ p (y, p) = apex y₀ p := by
  ext <;> simp [collapse, apex]

@[simp] theorem collapse_coords (z : Space y₀ p) : collapse y₀ p (z.base, z.height) = z := by
  ext
  · simp only [collapse]
    split
    · exact (z.spine ‹_›).symm
    · rfl
  · rfl

variable [TopologicalSpace Y] [TopologicalSpace K]

instance : TopologicalSpace (Space y₀ p) :=
  TopologicalSpace.coinduced (collapse y₀ p) inferInstance

/-- The collapse is continuous by the quotient topology. -/
theorem continuous_collapse : Continuous (collapse y₀ p) := continuous_coinduced_rng

/-- The height projection descends to the quotient. -/
theorem continuous_height : Continuous (Space.height : Space y₀ p → K) :=
  continuous_coinduced_dom.mpr continuous_snd

variable [TotallySeparatedSpace K]

/-- Away from `p`, a clopen neighbourhood of the specified height allows us to
recover the first coordinate by a continuous map on the entire quotient. -/
theorem exists_retraction (b : K) (hb : b ≠ p) :
    ∃ r : Space y₀ p → Y, Continuous r ∧ ∀ z, z.height = b → r z = z.base := by
  classical
  obtain ⟨U, hU, hbU, hpU⟩ := exists_isClopen_of_totally_separated hb
  refine ⟨fun z ↦ if z.height ∈ U then z.base else y₀, ?_, fun z hz ↦ ite_eq_left (hz ▸ hbU)⟩
  apply continuous_coinduced_dom.mpr
  have he : (fun z : Space y₀ p ↦ if z.height ∈ U then z.base else y₀) ∘ collapse y₀ p =
      fun z : Y × K ↦ if z.2 ∈ U then z.1 else y₀ := by
    funext z
    by_cases h : z.2 = p
    · simp [collapse, h, show p ∉ U from hpU]
    · simp [collapse, h]
  rw [he]
  apply Continuous.if _ continuous_fst continuous_const
  intro z hz
  exact ((hU.preimage (continuous_snd (X := Y))).frontier_eq.subset hz).elim

variable [T2Space Y] [T2Space K]

instance : T2Space (Space y₀ p) where
  t2 x z h := by
    by_cases he : x.height = z.height
    · have hn : x.height ≠ p := fun hp ↦ h (Space.ext
        ((x.spine hp).trans (z.spine (he.symm.trans hp)).symm) he)
      obtain ⟨r, hr, hrb⟩ := exists_retraction y₀ p x.height hn
      apply separated_by_continuous hr
      rw [hrb x rfl, hrb z he.symm]
      exact fun h' ↦ h (Space.ext h' he)
    · exact separated_by_continuous (continuous_height y₀ p) he

instance [SequentiallyDiscreteSpace Y] [SequentiallyDiscreteSpace K] :
    SequentiallyDiscreteSpace (Space y₀ p) where
  eventually_eq_of_tendsto u z hu := by
    have he := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      (((continuous_height y₀ p).tendsto z).comp hu)
    by_cases hp : z.height = p
    · filter_upwards [he] with n hn
      exact Space.ext (((u n).spine (hn.trans hp)).trans (z.spine hp).symm) hn
    · obtain ⟨r, hr, hrb⟩ := exists_retraction y₀ p z.height hp
      have hr' := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
        ((hr.tendsto z).comp hu)
      filter_upwards [he, hr'] with n hn hn'
      exact Space.ext (((hrb _ hn).symm.trans hn').trans (hrb _ rfl)) hn

variable [CompactSpace K]

/-- If countable subsets of the base have compact closure, the same holds on the quotient. -/
theorem omegaBounded (hb : ∀ s : Set Y, s.Countable → IsCompact (closure s))
    (s : Set (Space y₀ p)) (hs : s.Countable) : IsCompact (closure s) := by
  have hc := ((hb _ (hs.image Space.base)).prod (isCompact_univ (X := K))).image
    (continuous_collapse y₀ p)
  refine hc.of_isClosed_subset isClosed_closure (closure_minimal ?_ hc.isClosed)
  intro z hz
  exact ⟨(z.base, z.height), ⟨subset_closure (mem_image_of_mem _ hz), trivial⟩,
    collapse_coords _ _ z⟩

variable [CountablyCompactSpace Y]

omit [T2Space Y] [T2Space K] [CompactSpace K] in
/-- A compact neighbourhood of the apex would project along countably many slices
to a finite compact cover of the base. -/
theorem not_weaklyLocallyCompactSpace (hn : ¬CompactSpace Y)
    (b : ℕ → K) (hb : ∀ n, b n ≠ p) (hp : p ∈ closure (range b)) :
    ¬WeaklyLocallyCompactSpace (Space y₀ p) := by
  intro h
  obtain ⟨A, hA, ha⟩ := exists_compact_mem_nhds (apex y₀ p)
  let U (n : ℕ) := {y : Y | collapse y₀ p (y, b n) ∈ interior A}
  have ho (n : ℕ) : IsOpen (U n) :=
    isOpen_interior.preimage ((continuous_collapse y₀ p).comp
      (continuous_id.prodMk continuous_const))
  have hcov : univ ⊆ ⋃ n, U n := by
    intro y _
    have ht : Continuous (fun k ↦ collapse y₀ p (y, k)) :=
      (continuous_collapse y₀ p).comp (continuous_const.prodMk continuous_id)
    have hm : collapse y₀ p (y, p) ∈ interior A := by
      rw [collapse_spine]
      exact mem_interior_iff_mem_nhds.mpr ha
    obtain ⟨k, hk, n, rfl⟩ := mem_closure_iff.mp hp _
      (isOpen_interior.preimage ht) hm
    exact mem_iUnion.mpr ⟨n, hk⟩
  obtain ⟨t, ht⟩ := CountablyCompactSpace.isCountablyCompact_univ.elim_finite_subcover ho hcov
  choose r hr he using fun n ↦ exists_retraction y₀ p (b n) (hb n)
  have heq : univ = ⋃ n ∈ t, r n '' A := by
    refine Subset.antisymm (ht.trans ?_) (subset_univ _)
    refine iUnion₂_mono fun n _ y hy ↦ ⟨collapse y₀ p (y, b n), interior_subset hy, ?_⟩
    rw [he n _ rfl]
    simp [collapse, hb n]
  apply hn
  rw [← isCompact_univ_iff, heq]
  exact t.isCompact_biUnion fun n _ ↦ hA.image (hr n)

omit [T2Space Y] [T2Space K] [CompactSpace K] in
/-- The compactification is not Hausdorff, by failure of local compactness at the apex. -/
theorem not_t2Space_onePoint (hn : ¬CompactSpace Y)
    (b : ℕ → K) (hb : ∀ n, b n ≠ p) (hp : p ∈ closure (range b)) :
    ¬T2Space (OnePoint (Space y₀ p)) :=
  fun _ ↦ not_weaklyLocallyCompactSpace y₀ p hn b hb hp
    weaklyLocallyCompactSpace_of_t2Space_onePoint

variable [LocallyCompactSpace Y]

omit [CountablyCompactSpace Y] in
/-- The quotient topology is compactly generated, so the compactification is KC. -/
theorem kcSpace_onePoint : KCSpace (OnePoint (Space y₀ p)) := by
  have : CompactlyGeneratedSpace (Space y₀ p) :=
    compactlyGeneratedSpace_of_coinduced (continuous_collapse y₀ p) rfl
  have : KCSpace (Space y₀ p) := kcSpace_of_t2Space
  exact kcSpace_onePoint_of_compactlyGeneratedSpace

/-- Each sequence visits some compact part of the quotient infinitely often, so the point
at infinity adds no nontrivial convergent sequences. -/
theorem sequentiallyDiscreteSpace_onePoint [SequentiallyDiscreteSpace Y]
    [SequentiallyDiscreteSpace K] : SequentiallyDiscreteSpace (OnePoint (Space y₀ p)) := by
  apply sequentiallyDiscreteSpace_onePoint_of_frequently_mem_compact
  intro v
  obtain ⟨y, _, hy⟩ := isCountablyCompact_iff_seq_clusterPt.mp
    CountablyCompactSpace.isCountablyCompact_univ (Space.base ∘ v)
    (.of_forall fun _ ↦ trivial)
  obtain ⟨A, hA, ha⟩ := exists_compact_mem_nhds y
  have hc := (hA.prod (isCompact_univ (X := K))).image (continuous_collapse y₀ p)
  refine ⟨_, hc.isClosed, hc, (mapClusterPt_iff_frequently.mp hy A ha).mono ?_⟩
  intro n hn
  exact ⟨((v n).base, (v n).height), ⟨hn, trivial⟩, collapse_coords _ _ _⟩

/-- A representative of the collapsed fibre in the punctured remainder. -/
def chosen : WeakPPointDeletion := Classical.arbitrary _

/-- The quotient using the punctured remainder and the Stone–Čech space of the naturals. -/
abbrev QuotientSpace := Space chosen DoubleUltrafilter.point

/-- The compact KC example. -/
abbrev Compactification := OnePoint QuotientSpace

/-- The deleted point from the base prevents local compactness at the apex. -/
theorem not_weaklyLocallyCompact : ¬WeaklyLocallyCompactSpace QuotientSpace :=
  not_weaklyLocallyCompactSpace _ _ WeakPPointDeletion.not_compactSpace pure
    (fun n he ↦ DoubleUltrafilter.point_notMem_range_pure ⟨n, he⟩) (denseRange_pure _)

/-- Countable sets in the quotient have compact closure. -/
theorem omegaBounded_quotient (s : Set QuotientSpace) (hs : s.Countable) :
    IsCompact (closure s) :=
  omegaBounded _ _ WeakPPointDeletion.omegaBounded s hs

/-- The example is compact. -/
theorem compactSpace : CompactSpace Compactification := inferInstance

/-- Every compact subset of the example is closed. -/
theorem kcSpace : KCSpace Compactification := kcSpace_onePoint _ _

/-- The example fails the Hausdorff property. -/
theorem not_t2Space : ¬T2Space Compactification :=
  fun _ ↦ not_weaklyLocallyCompact weaklyLocallyCompactSpace_of_t2Space_onePoint

/-- Every convergent sequence is eventually equal to its limit. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace Compactification := by
  have := StoneCechNaturals.extremallyDisconnected
  have : SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
    SequentiallyDiscreteSpace.of_extremallyDisconnected
  exact sequentiallyDiscreteSpace_onePoint_of_omegaBounded omegaBounded_quotient

/-- Infinity is in the closure of the quotient but not of any countable part of it. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Compactification :=
  not_countablyTightSpace_onePoint_of_omegaBounded omegaBounded_quotient
    fun _ ↦ not_weaklyLocallyCompact inferInstance

end TopologyByExample.CollapsedSpine

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.ContactExtras
section _Consolidated_010

/-!
# Adding isolated points to a connected translation space

A homeomorphism of this sum preserves the unique nontrivial component.
The two summands therefore act independently, including for the question
of whether the compact-open topology makes the group operations continuous.

The original sum arguments were written by Codex (OpenAI GPT-6.3 Astra) and generalized
by Codex (OpenAI GPT-6), both under the direction of Evgenii Pavlov.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.Spaces.ContactGraph

open HomeoGroups
open Incidence (Model)

/-- Properties of a translation space with an additional discrete summand. -/
structure Extra (M : Model) (B : Type) [TopologicalSpace (V M Empty)]
    [TopologicalSpace B] : Prop where
  countable : CountableHomeomorphismGroup (V M Empty ⊕ B)
  orbits : FinitelyManyOrbitsSpace (V M Empty ⊕ B)
  comm : AbelianHomeomorphismGroup (V M Empty) ↔ AbelianHomeomorphismGroup (V M Empty ⊕ B)
  torsion : TorsionHomeomorphismGroup (V M Empty) ↔ TorsionHomeomorphismGroup (V M Empty ⊕ B)
  cog : CompactOpenHomeoGroup (V M Empty) ↔ CompactOpenHomeoGroup (V M Empty ⊕ B)
  fixed : HomeomorphismFixedPointProperty B ↔ HomeomorphismFixedPointProperty (V M Empty ⊕ B)
  haus : T2Space (V M Empty ⊕ B)
  disconnected : ¬ PreconnectedSpace (V M Empty ⊕ B)
  nonmetric : ¬ MetrizableSpace (V M Empty ⊕ B)
  not_open : ¬ OpenOrbitsSpace (V M Empty ⊕ B)

/-- Adding one or two isolated points preserves the group properties under study.
The connected summand has a fixed-point-free translation, so the fixed-point
property of the sum is decided by the isolated points. -/
theorem extra {M : Model} [TopologicalSpace (V M Empty)] (r : Realized M Empty)
    {B : Type} [TopologicalSpace B] [DiscreteTopology B] [Nonempty B] [Finite B]
    (hb : AbelianHomeomorphismGroup B) : Extra M B := by
  have : Nontrivial (V M Empty) := ⟨.pt 1, .leaf 1, by simp⟩
  have := r.conn
  have := r.haus
  have := r.countable
  have := r.orbits
  have : Countable (V M Empty) := vertices_countable
  have : FiniteHomeomorphismGroup B := finite_finiteHomeomorphismGroup
  have : CountableHomeomorphismGroup B := finiteHomeomorphismGroup_countableHomeomorphismGroup
  have : TorsionHomeomorphismGroup B := finiteHomeomorphismGroup_torsionHomeomorphismGroup
  have : CompactOpenHomeoGroup B := discrete_compactOpenHomeoGroup
  have : FinitelyManyOrbitsSpace B := finite_finitelyManyOrbits
  have hi := sum_preserves_inl_of_connected_nontrivial_totallyDisconnected (X := V M Empty) (Y := B)
  refine ⟨sum_countableHomeo_of_inv hi, sum_finitelyManyOrbits,
    ⟨fun _ ↦ sum_abelian_of_inv hi, fun _ ↦ (sum_abelian_reflects (Y := B)).1⟩,
    ⟨fun _ ↦ sum_torsion_of_inv hi, fun _ ↦ (sum_torsion_reflects (Y := B)).1⟩,
    ⟨fun _ ↦ sum_compactOpenHomeoGroup_of_inv hi,
      fun _ ↦ sum_compactOpenHomeoGroup_reflects_left (Y := B)⟩,
    ⟨fun _ ↦ sum_hfpp_of_right_of_inv hi,
      fun h ↦ by_contra fun hn ↦ sum_not_hfpp_of_both r.free hn h⟩,
    inferInstance, not_preconnectedSpace_sum, ?_,
    fun _ ↦ r.not_open (sum_openOrbits_reflects_of_inv hi).1⟩
  intro h
  have := (metrizableSpace_sum_iff.mp h).1
  have : StronglyConnectedSpace (V M Empty) :=
    stronglyConnectedSpace_of_preconnectedSpace_of_countable
  exact not_subsingleton (V M Empty)
    subsingleton_of_stronglyConnectedSpace_of_functionallyHausdorffSpace

/-- One isolated point supplies a fixed point. -/
theorem unitFixed : HomeomorphismFixedPointProperty Unit :=
  ⟨fun _ ↦ ⟨(), Subsingleton.elim _ _⟩⟩

/-- A pair of isolated points admits a fixed-point-free swap. -/
theorem boolFree : ¬HomeomorphismFixedPointProperty Bool :=
  fun _ ↦ not_subsingleton Bool discrete_hfpp_subsingleton

end TopologyByExample.Spaces.ContactGraph

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.CountableDeletionApex
section _Consolidated_011

/-!
# A sequentially discrete space with a dispersion point

Refine the lower limit topology on the real line by allowing countable deletions
from basic intervals. Adjoin one point whose neighborhoods have countable complement.
Every neighborhood of this point is dense, yet the complementary rays still separate
any pair of real points. Countable sets are closed, forcing convergent sequences to
stabilize.

## Main results

* `CountableDeletionApex.hasDispersionPoint`: the added point is a dispersion point.
* `CountableDeletionApex.sequentiallyDiscreteSpace`, `anticompactSpace`,
  `hereditarilyLindelofSpace`, `fixedPointProperty`.
* `CountableDeletionApex.not_countablyMetacompactSpace`, `not_radialSpace`,
  `not_semiregularSpace`, `not_separableSpace`, `not_homogeneousSpace`, `not_rigidSpace`.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The real line with one additional point: real points have half-open intervals with
countably many points deleted as neighbourhoods, and neighbourhoods of the added point
have countable complement. -/
def CountableDeletionApex : Type := Option ℝ

namespace CountableDeletionApex

/-- The inclusion of the real points. -/
def e : ℝ → CountableDeletionApex := Option.some

/-- The dispersion point. -/
def p : CountableDeletionApex := Option.none

/-- Distinct real numbers give distinct points. -/
theorem e_injective : Function.Injective e := Option.some_injective ℝ

/-- The added point is outside the real line. -/
theorem e_ne_p (x : ℝ) : e x ≠ p := Option.some_ne_none x

/-- There is a point other than the dispersion point. -/
instance nontrivial : Nontrivial CountableDeletionApex := ⟨⟨e 0, p, e_ne_p 0⟩⟩

/-- Every point is either the dispersion point or an ordinary real point. -/
theorem eq_p_or_exists (z : CountableDeletionApex) : z = p ∨ ∃ x, z = e x := by
  cases z with
  | none => exact .inl rfl
  | some x => exact .inr ⟨x, rfl⟩

/-- Real points admit intervals with countable exceptions. Neighborhoods of the
extra point must have countable complement. -/
instance : TopologicalSpace CountableDeletionApex where
  IsOpen U := (p ∈ U → Uᶜ.Countable) ∧
    ∀ x, e x ∈ U → ∃ b > x, (Ico x b \ (e ⁻¹' U)).Countable
  isOpen_univ := ⟨fun _ ↦ by simp, fun x _ ↦ ⟨x + 1, lt_add_one x, by simp⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun hp ↦ ?_, fun x hx ↦ ?_⟩
    · rw [compl_inter]
      exact (hU.1 hp.1).union (hV.1 hp.2)
    · obtain ⟨a, ha, hA⟩ := hU.2 x hx.1
      obtain ⟨b, hb, hB⟩ := hV.2 x hx.2
      refine ⟨min a b, lt_min ha hb, (hA.union hB).mono ?_⟩
      rintro y ⟨⟨hy, hy'⟩, hyn⟩
      obtain ⟨hya, hyb⟩ := lt_min_iff.mp hy'
      by_cases hu : e y ∈ U
      · exact Or.inr ⟨⟨hy, hyb⟩, fun hv ↦ hyn ⟨hu, hv⟩⟩
      · exact Or.inl ⟨⟨hy, hya⟩, hu⟩
  isOpen_sUnion S hS := by
    refine ⟨fun ⟨U, hU, hp⟩ ↦ ((hS U hU).1 hp).mono
      (compl_subset_compl.mpr (subset_sUnion_of_mem hU)), ?_⟩
    rintro x ⟨U, hU, hx⟩
    obtain ⟨b, hb, hc⟩ := (hS U hU).2 x hx
    refine ⟨b, hb, hc.mono ?_⟩
    exact fun _ h ↦ ⟨h.1, fun hy ↦ h.2 ⟨U, hU, hy⟩⟩

/-- An arbitrary countable set can be deleted from the entire space. -/
instance countableSetsClosed : CountableSetsClosed CountableDeletionApex where
  out A hA := by
    refine isOpen_compl_iff.mp ⟨fun _ ↦ by rwa [compl_compl], fun x _ ↦ ?_⟩
    refine ⟨x + 1, lt_add_one x, (hA.preimage e_injective).mono ?_⟩
    exact fun _ h ↦ not_not.mp h.2

/-- Singletons are closed. -/
instance t1Space : T1Space CountableDeletionApex where
  t1 x := CountableSetsClosed.out _ (countable_singleton x)

/-- Every compact subspace is finite. -/
instance anticompactSpace : AnticompactSpace CountableDeletionApex where
  finite_of_isCompact _ h := CountableSetsClosed.finite h.isCountablyCompact

/-- Every convergent sequence stabilizes at its limit. -/
instance sequentiallyDiscreteSpace : SequentiallyDiscreteSpace CountableDeletionApex :=
  AnticompactSpace.sequentiallyDiscreteSpace

/-- No nonempty open patch at a real point is countable. -/
theorem not_countable_of_mem {U : Set CountableDeletionApex} (hU : IsOpen U) {x : ℝ}
    (hx : e x ∈ U) :
    ¬ U.Countable := by
  intro h
  obtain ⟨b, hb, hc⟩ := hU.2 x hx
  obtain ⟨y, hy, hny⟩ := ((hc.union (h.preimage e_injective)).dense_compl ℝ).inter_open_nonempty
    (Ioo x b) isOpen_Ioo (nonempty_Ioo.mpr hb)
  exact hny (or_iff_not_imp_right.mpr fun hn ↦ ⟨⟨hy.1.le, hy.2⟩, hn⟩)

/-- Every neighborhood of the added point meets every nonempty open set. -/
theorem dense_of_mem_nhds_p (U : Set CountableDeletionApex) (hU : U ∈ 𝓝 p) : Dense U := by
  obtain ⟨V, hVU, hV, hp⟩ := mem_nhds_iff.mp hU
  refine dense_iff_inter_open.mpr fun W hW ⟨z, hz⟩ ↦ ?_
  rcases eq_p_or_exists z with rfl | ⟨x, rfl⟩
  · exact ⟨p, hz, hVU hp⟩
  · by_contra hn
    have hc : Vᶜ.Countable := hV.1 hp
    refine not_countable_of_mem hW hz (hc.mono ?_)
    exact fun y hy hv ↦ hn ⟨y, hy, hVU hv⟩

/-- Every continuous real function is constant. -/
instance stronglyConnectedSpace : StronglyConnectedSpace CountableDeletionApex where
  apply_eq_apply f x y :=
    (apply_eq_of_forall_mem_nhds_dense dense_of_mem_nhds_p f.continuous x).trans
      (apply_eq_of_forall_mem_nhds_dense dense_of_mem_nhds_p f.continuous y).symm

/-- The identity map prevents the space from being Hausdorff. -/
theorem not_t2Space : ¬ T2Space CountableDeletionApex := fun _ ↦
  e_ne_p 0 (apply_eq_of_forall_mem_nhds_dense dense_of_mem_nhds_p continuous_id (e 0))

/-- Ordinary lower-limit open sets remain open as sets of real points. -/
theorem isOpen_image {S : Set ℝ} (h : ∀ x ∈ S, ∃ b > x, Ico x b ⊆ S) :
    IsOpen (e '' S) := by
  refine ⟨fun ⟨x, _, hx⟩ ↦ (e_ne_p x hx).elim, fun x hx ↦ ?_⟩
  have hx' : x ∈ e ⁻¹' (e '' S) := hx
  rw [e_injective.preimage_image] at hx'
  obtain ⟨b, hb, hsub⟩ := h x hx'
  exact ⟨b, hb, by rw [e_injective.preimage_image, sdiff_eq_empty.mpr hsub]; simp⟩

/-- Complementary rays separate the real points. -/
theorem isTotallySeparated_compl_p : IsTotallySeparated ({p}ᶜ : Set CountableDeletionApex) := by
  have sep (x y : ℝ) (hxy : x < y) :
      ∃ U V : Set CountableDeletionApex, IsOpen U ∧ IsOpen V ∧ e x ∈ U ∧ e y ∈ V ∧
        {p}ᶜ ⊆ U ∪ V ∧ Disjoint U V := by
    refine ⟨e '' Iio y, e '' Ici y, isOpen_image fun a ha ↦ ?_,
      isOpen_image fun a ha ↦ ?_, mem_image_of_mem _ hxy, mem_image_of_mem _ le_rfl, ?_, ?_⟩
    · exact ⟨y, ha, fun _ h ↦ h.2⟩
    · exact ⟨a + 1, lt_add_one a, fun _ h ↦ le_trans ha h.1⟩
    · intro z hz
      rcases eq_p_or_exists z with rfl | ⟨a, rfl⟩
      · exact (hz rfl).elim
      exact (lt_or_ge a y).imp (mem_image_of_mem e) (mem_image_of_mem e)
    · apply disjoint_image_of_injective e_injective
      exact disjoint_left.mpr fun _ ha hb ↦ not_lt.mpr hb ha
  intro a ha b hb hne
  obtain ⟨x, rfl⟩ := (eq_p_or_exists a).resolve_left ha
  obtain ⟨y, rfl⟩ := (eq_p_or_exists b).resolve_left hb
  rcases lt_or_gt_of_ne (show x ≠ y from fun h ↦ hne (congrArg e h)) with h | h
  · exact sep x y h
  obtain ⟨U, V, hu, hv, hy, hx, hcov, hd⟩ := sep y x h
  exact ⟨V, U, hv, hu, hx, hy, by rwa [union_comm], hd.symm⟩

/-- Removing the added point from this connected space leaves a totally separated space. -/
instance hasDispersionPoint : HasDispersionPoint CountableDeletionApex where
  exists_point := ⟨p, isTotallySeparated_compl_p.isTotallyDisconnected⟩

/-- The space has cardinality continuum. -/
theorem cardinal : Cardinal.mk CountableDeletionApex = Cardinal.continuum := by
  rw [CountableDeletionApex, Cardinal.mk_option, Cardinal.mk_real,
    Cardinal.add_one_eq Cardinal.aleph0_lt_continuum.le]

/-- The complement of one real point accumulates at that point. -/
theorem mem_closure_compl (x : ℝ) : e x ∈ closure ({e x}ᶜ : Set CountableDeletionApex) := by
  refine mem_closure_iff.mpr fun U hU hx ↦ ?_
  by_contra hn
  refine not_countable_of_mem hU hx ((countable_singleton (e x)).mono ?_)
  exact fun y hy ↦ by_contra fun h ↦ hn ⟨y, hy, h⟩

/-- Countable sets cannot witness a new closure point. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace CountableDeletionApex := by
  intro h
  obtain ⟨C, hC, hc, hz⟩ := h.out _ _ (mem_closure_compl 0)
  rw [(CountableSetsClosed.out C hc).closure_eq] at hz
  exact hC hz rfl

/-- No countable subset is dense. -/
theorem not_separableSpace : ¬ SeparableSpace CountableDeletionApex := by
  intro h
  obtain ⟨A, hc, hd⟩ := exists_countable_dense CountableDeletionApex
  have heq := (CountableSetsClosed.out A hc).closure_eq.symm.trans hd.closure_eq
  exact not_countable_of_mem isOpen_univ (mem_univ (e 0)) (heq ▸ hc)

/-- A connected neighborhood inside the puncture would isolate a real point. -/
theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace CountableDeletionApex := by
  intro h
  obtain ⟨V, hV, hVo, hx, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h
    (e 0) {p}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds (e_ne_p 0))
  exact not_countable_of_mem hVo hx
    (isTotallySeparated_compl_p.isTotallyDisconnected _ hV hc.isPreconnected).countable

/-- No proper regular open neighborhood exists at the extra point. -/
theorem not_semiregularSpace : ¬ SemiregularSpace CountableDeletionApex :=
  not_semiregularSpace_of_forall_mem_nhds_dense dense_of_mem_nhds_p
    (isClosed_singleton.isOpen_compl.mem_nhds (e_ne_p 0).symm)
    (fun h ↦ (show e 0 ∈ ({e 0}ᶜ : Set CountableDeletionApex) by rw [h]; trivial) rfl)

/-- The zero point is a countable intersection of open half-open intervals. -/
theorem isGδ_zero : IsGδ ({e 0} : Set CountableDeletionApex) := by
  let Q := {q : ℚ // 0 < (q : ℝ)}
  let U (q : Q) := e '' Ico (0 : ℝ) q.val
  have ho (q : Q) : IsOpen (U q) := isOpen_image fun x hx ↦
    ⟨q.val, hx.2, fun _ h ↦ ⟨hx.1.trans h.1, h.2⟩⟩
  suffices h : ({e 0} : Set CountableDeletionApex) = ⋂ q : Q, U q by
    rw [h]
    exact IsGδ.iInter_of_isOpen ho
  refine Subset.antisymm (singleton_subset_iff.mpr (mem_iInter.mpr fun q ↦
    mem_image_of_mem _ ⟨le_rfl, q.property⟩)) ?_
  intro z hz
  obtain ⟨x, hx, rfl⟩ := mem_iInter.mp hz (⟨1, by simp⟩ : Q)
  suffices x = 0 by rw [this]; rfl
  by_contra h
  obtain ⟨q, hq, hqx⟩ := exists_rat_btwn (lt_of_le_of_ne hx.1 (Ne.symm h))
  obtain ⟨y, hy, he⟩ := mem_iInter.mp hz (⟨q, hq⟩ : Q)
  exact lt_asymm hqx (e_injective he ▸ hy.2)

/-- The nonopen singleton of zero rules out the P-space property. -/
theorem not_pSpace : ¬ PSpace CountableDeletionApex := fun h ↦
  not_countable_of_mem (h.isOpen_of_isGδ _ isGδ_zero) (mem_singleton _) (countable_singleton _)

/-- A continuous map moving the dispersion point has singleton image. -/
theorem constant_of_move {f : CountableDeletionApex → CountableDeletionApex} (hf : Continuous f)
    (hp : f p ≠ p) (x : CountableDeletionApex) :
    f x = f p := by
  by_contra hx
  obtain ⟨z, hz, hz'⟩ := (dense_of_mem_nhds_p _
    ((isClosed_singleton.isOpen_compl.preimage hf).mem_nhds
      (show p ∈ f ⁻¹' {p}ᶜ from hp))).inter_open_nonempty _
        (isClosed_singleton.isOpen_compl.preimage hf) ⟨x, show f x ≠ f p from hx⟩
  obtain ⟨U, V, hU, hV, hzu, hpv, _, hd⟩ := isTotallySeparated_compl_p
    (show f z ∈ ({p}ᶜ : Set CountableDeletionApex) from hz') hp hz
  obtain ⟨w, hw, hw'⟩ := (dense_of_mem_nhds_p _ ((hV.preimage hf).mem_nhds hpv)).inter_open_nonempty
    _ (hU.preimage hf) ⟨z, hzu⟩
  exact disjoint_left.mp hd hw hw'

/-- Every continuous self-map has a fixed point. -/
instance fixedPointProperty : FixedPointProperty CountableDeletionApex where
  out f hf := by
    by_cases hp : f p = p
    · exact ⟨p, hp⟩
    exact ⟨f p, constant_of_move hf hp _⟩

/-- A homeomorphism cannot be constant and must therefore fix the added point. -/
theorem not_homogeneousSpace : ¬ HomogeneousSpace CountableDeletionApex := by
  intro h
  obtain ⟨f, hf⟩ := h.out p (e 0)
  exact e_ne_p 0 (f.injective (constant_of_move f.continuous (hf ▸ e_ne_p 0) (e 0)))

/-- There are two disjoint nonempty open subsets in the puncture. -/
theorem not_preirreducibleSpace : ¬ PreirreducibleSpace CountableDeletionApex := by
  intro h
  have hne : e 0 ≠ e 1 := e_injective.ne zero_ne_one
  obtain ⟨U, V, hU, hV, hu, hv, _, hd⟩ := isTotallySeparated_compl_p
    (e_ne_p 0) (e_ne_p 1) hne
  obtain ⟨_, _, ha, hb⟩ := h.isPreirreducible_univ U V hU hV
    ⟨_, mem_univ _, hu⟩ ⟨_, mem_univ _, hv⟩
  exact disjoint_left.mp hd ha hb

/-- Countable subsets have no accumulation points. -/
theorem not_limitPointCompact :
    ¬ (∀ s : Set CountableDeletionApex, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  let f : ℕ → CountableDeletionApex := fun n ↦ e n
  have hi : Function.Injective f := e_injective.comp Nat.cast_injective
  obtain ⟨x, hx⟩ := h _ (infinite_range_of_injective hi)
  have hcl := mem_closure_iff_nhdsWithin_neBot.mpr (accPt_principal_iff_nhdsWithin.mp hx)
  rw [(CountableSetsClosed.out _ ((countable_range f).mono sdiff_subset)).closure_eq] at hcl
  exact hcl.2 rfl

/-- Thresholds for the countably many open sets defining the singleton of zero
would be bounded, since their range is closed and avoids zero. -/
theorem not_radialSpace : ¬ RadialSpace CountableDeletionApex := by
  intro h
  obtain ⟨S, _, _, _, hs, ht⟩ := h.out _ _ (mem_closure_compl 0)
  obtain ⟨U, ho, he⟩ := isGδ_zero.eq_iInter_nat
  have hx : e 0 ∈ ⋂ n, U n := he ▸ mem_singleton _
  choose a ha using fun n ↦ eventually_atTop.mp
    (ht.eventually ((ho n).mem_nhds (mem_iInter.mp hx n)))
  let A := range fun n ↦ (a n : CountableDeletionApex)
  have hn : e 0 ∈ Aᶜ := by
    rintro ⟨n, hne⟩
    exact hs (a n).property hne
  obtain ⟨b, hb⟩ := eventually_atTop.mp
    (ht.eventually ((CountableSetsClosed.out A (countable_range _)).isOpen_compl.mem_nhds hn))
  have hle (n : ℕ) : a n ≤ b := le_of_not_ge fun hba ↦ hb (a n) hba ⟨n, rfl⟩
  have hmem : (b : CountableDeletionApex) ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦ ha n b (hle n)
  rw [← he] at hmem
  exact hs b.property hmem

/-- The ordinary lower-limit intervals admit a countable subcover of the real
points of any given subset. Their countable exceptions can then be covered separately. -/
instance hereditarilyLindelofSpace : HereditarilyLindelofSpace CountableDeletionApex where
  isHereditarilyLindelof_univ s _ := by
    refine isLindelof_of_countable_subcover fun {ι} U hU hcov ↦ ?_
    let R := e ⁻¹' s
    choose i hi using fun x : R ↦ mem_iUnion.mp (hcov (show e x ∈ s from x.property))
    choose b hb hc using fun x : R ↦ (hU (i x)).2 x (hi x)
    let V (x : R) : Set SorgenfreyLine := Ico (SorgenfreyLine.toReal.symm x)
      (SorgenfreyLine.toReal.symm (b x))
    obtain ⟨J, hJ, hcover⟩ := SorgenfreyLine.exists_countable_biUnion_eq V
      fun _ ↦ SorgenfreyLine.isOpen_Ico _ _
    let T := s \ ⋃ x ∈ J, U (i x)
    have hT : T.Countable := by
      refine (((hJ.biUnion fun x _ ↦ hc x).image e).insert p).mono ?_
      rintro z ⟨hz, hn⟩
      rcases eq_p_or_exists z with rfl | ⟨y, rfl⟩
      · exact Or.inl rfl
      have hm : SorgenfreyLine.toReal.symm y ∈ ⋃ x, V x :=
        mem_iUnion.mpr ⟨⟨y, hz⟩, left_mem_Ico.mpr (hb ⟨y, hz⟩)⟩
      rw [← hcover] at hm
      obtain ⟨x, hx, hy⟩ := mem_iUnion₂.mp hm
      exact Or.inr ⟨y, mem_iUnion₂.mpr ⟨x, hx, hy, fun h ↦ hn (mem_iUnion₂.mpr
        ⟨x, hx, h⟩)⟩, rfl⟩
    have := hT.to_subtype
    choose j hj using fun z : T ↦ mem_iUnion.mp (hcov z.property.1)
    refine ⟨i '' J ∪ range j, (hJ.image _).union (countable_range _), fun z hz ↦ ?_⟩
    by_cases h : z ∈ ⋃ x ∈ J, U (i x)
    · obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp h
      exact mem_iUnion₂.mpr ⟨i x, Or.inl (mem_image_of_mem _ hx), hzx⟩
    · let y : T := ⟨z, hz, h⟩
      exact mem_iUnion₂.mpr ⟨j y, Or.inr (mem_range_self y), hj y⟩

open CountableComplementExtension in
/-- Rational tails are closed and decrease to the empty set. Every open superset
of a tail has dense interior when viewed in the countable complement extension.
The Baire property of that extension obstructs countable metacompactness. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace CountableDeletionApex := by
  let g := e ∘ toReal
  have hg : Function.Injective g := e_injective.comp toReal.injective
  let F (n : ℕ) := g '' rationalTail n
  have hfc (n : ℕ) : IsClosed (F n) := CountableSetsClosed.out _ (by
    unfold F rationalTail
    exact ((Set.to_countable _).image _).image _)
  have hfm : Antitone F := fun _ _ h ↦ image_mono (antitone_rationalTail h)
  have hfe : ⋂ n, F n = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_
    obtain ⟨x, _, rfl⟩ := mem_iInter.mp hz 0
    have hx : x ∈ ⋂ n, rationalTail n := mem_iInter.mpr fun n ↦ by
      have hx' : x ∈ g ⁻¹' (g '' rationalTail n) := mem_iInter.mp hz n
      rwa [hg.preimage_image] at hx'
    rw [iInter_rationalTail] at hx
    exact hx
  let : BaireSpace CountableComplementExtension := CountableComplementExtension.baireSpace
  apply not_countablyMetacompactSpace_of_dense_interiors g F hfc hfm hfe
  intro n W hW hFW
  refine dense_iff_inter_open.mpr fun V hV ⟨z, hz⟩ ↦ ?_
  obtain ⟨O, hO, D, hD, rfl⟩ := CountableComplementExtension.isOpen_iff.mp hV
  obtain ⟨_, hx, x, hxt, rfl⟩ := (dense_image_rationalTail n).inter_open_nonempty O hO
    ⟨toReal z, hz.1⟩
  obtain ⟨b, hb, hc⟩ := hW.2 (toReal x) (hFW (mem_image_of_mem g hxt))
  let E := Ico (toReal x) b \ (e ⁻¹' W)
  have hxcl : toReal x ∈ closure (Ioo (toReal x) b) := by
    rw [closure_Ioo hb.ne]
    exact left_mem_Icc.mpr hb.le
  obtain ⟨y, ⟨hyO, hyb⟩, hy⟩ := ((hD.union hc).dense_compl ℝ).inter_open_nonempty
    (O ∩ Ioo (toReal x) b) (hO.inter isOpen_Ioo) (mem_closure_iff.mp hxcl O hO hx)
  refine ⟨toReal.symm y, ?_, mem_interior_iff_mem_nhds.mpr ?_⟩
  · simpa using (show y ∈ O \ D from ⟨hyO, fun h ↦ hy (Or.inl h)⟩)
  refine mem_of_superset ((isOpen_preimage_diff (U := Ioo (toReal x) b) (C := E)
    isOpen_Ioo hc).mem_nhds ?_) ?_
  · simpa using (show y ∈ Ioo (toReal x) b \ E from ⟨hyb, fun h ↦ hy (Or.inr h)⟩)
  exact fun _ h ↦ by_contra fun hn ↦ h.2 ⟨⟨h.1.1.le, h.1.2⟩, hn⟩

/-- Translate every real point by the same amount and fix the extra point. -/
def shift (t : ℝ) : CountableDeletionApex ≃ CountableDeletionApex := (Equiv.addRight t).optionCongr

/-- Translation preserves all interval and countable-complement neighborhoods. -/
theorem continuous_shift (t : ℝ) : Continuous (shift t) := by
  refine continuous_def.mpr fun U hU ↦ ⟨fun hp ↦ ?_, fun x hx ↦ ?_⟩
  · exact (show Uᶜ.Countable from hU.1 hp).preimage (shift t).injective
  obtain ⟨b, hb, hc⟩ := hU.2 (x + t) hx
  refine ⟨b - t, lt_sub_iff_add_lt.mpr hb, (hc.preimage (Equiv.addRight t).injective).mono ?_⟩
  rintro y ⟨⟨hx', hy⟩, hn⟩
  exact ⟨⟨add_le_add_left hx' t, lt_sub_iff_add_lt.mp hy⟩, hn⟩

/-- Translation by one is a nonidentity homeomorphism. -/
theorem not_rigidSpace : ¬ RigidSpace CountableDeletionApex := by
  let f : CountableDeletionApex ≃ₜ CountableDeletionApex :=
    ⟨shift 1, continuous_shift 1, continuous_shift (-1)⟩
  intro h
  have he : e (0 + 1) = e 0 := DFunLike.congr_fun (h.out f) (e 0)
  exact (lt_add_one (0 : ℝ)).ne' (e_injective he)

end CountableDeletionApex

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.DoorPairs
section _Consolidated_012

/-!
# Compact subsets and quasicomponents of door spaces

Compact subsets of door spaces contain only finitely many nonisolated points,
and pairwise intersections of compact subsets are compact even without saturation.
A free ultrafilter with two limits gives a door space with disconnected quasicomponents.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem finite_isolated {K : Set X} (hk : IsCompact K)
    (ho : ∀ x ∈ K, IsOpen ({x} : Set X)) : K.Finite :=
  hk.finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨{x}, ho x hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩)

/-- A space is well-filtered if each compact set contains only finitely many
nonisolated points. -/
theorem wellFiltered_of_finite_nonisolated_compacts
    (h : ∀ K : Set X, IsCompact K → (K ∩ {x | ¬IsOpen ({x} : Set X)}).Finite) :
    WellFilteredSpace X := by
  constructor
  rintro 𝒦 ⟨K, hK⟩ hd hk U hu hU
  have avoid (F : Set X) (hf : F.Finite) (A : Set X) (ha : A ∈ 𝒦) :
      ∃ B ∈ 𝒦, B ⊆ A ∧ B ∩ F ⊆ U := by
    induction F, hf using Set.Finite.induction_on with
    | empty => exact ⟨A, ha, subset_rfl, by simp⟩
    | @insert x F _ _ ih =>
      obtain ⟨B, hb, hab, hs⟩ := ih
      by_cases hx : x ∈ U
      · exact ⟨B, hb, hab, fun y hy ↦ hy.2.elim (fun e ↦ e.symm ▸ hx)
          (fun h ↦ hs ⟨hy.1, h⟩)⟩
      obtain ⟨C, hc, hn⟩ : ∃ C ∈ 𝒦, x ∉ C := by
        by_contra! hh
        exact hx (hU (mem_sInter.mpr hh))
      obtain ⟨D, hd', h1, h2⟩ := hd _ hb _ hc
      refine ⟨D, hd', h1.trans hab, fun y hy ↦ ?_⟩
      rcases hy.2 with e | h
      · exact (hn (e ▸ h2 hy.1)).elim
      exact hs ⟨h1 hy.1, h⟩
  obtain ⟨B, hb, hs, hav⟩ := avoid _ (h K (hk K hK).1) K hK
  have hf : (B ∩ Uᶜ).Finite := finite_isolated ((hk B hb).1.inter_right hu.isClosed_compl)
    fun _ hx ↦ by_contra fun hn ↦ hx.2 (hav ⟨hx.1, hs hx.1, hn⟩)
  obtain ⟨C, hc, hs', hav'⟩ := avoid _ hf B hb
  exact ⟨C, hc, fun _ hx ↦ by_contra fun hn ↦ hn (hav' ⟨hx, hs' hx, hn⟩)⟩

namespace DoorSpace

variable [DoorSpace X]

/-- Every singleton of a door space is locally closed. -/
theorem td : TDSpace X :=
  ⟨fun x ↦ (out {x}).elim IsOpen.isLocallyClosed IsClosed.isLocallyClosed⟩

private theorem finite_away {K A : Set X} (hk : IsCompact K) (ha : A ⊆ K)
    (hd : ∀ x ∈ A, ¬IsOpen ({x} : Set X))
    {V : Set X} (hv : IsOpen V) {y : X} (hy : y ∈ V) (hn : ¬IsOpen ({y} : Set X))
    (hdis : Disjoint A V) : A.Finite := by
  have hclosed (S : Set X) (hs : S ⊆ A) : IsClosed S := by
    rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact isClosed_empty
    exact (out S).resolve_left fun ho ↦
      not_separated (hd x (hs hx)) hn ho hv hx hy (hdis.mono_left hs)
  have hc : IsCompact A := by
    have := hk.inter_right (hclosed A subset_rfl)
    rwa [inter_eq_self_of_subset_right ha] at this
  exact hc.finite (isDiscrete_iff_forall_mem_exists_isClosed.mpr fun S hs ↦
    ⟨S, hclosed S hs, inter_eq_self_of_subset_left hs⟩)

/-- A compact subset of a door space contains at most finitely many nonisolated points. -/
theorem finite_nonisolated (K : Set X) (hk : IsCompact K) :
    (K ∩ {x | ¬IsOpen ({x} : Set X)}).Finite := by
  by_contra hn
  obtain ⟨A, ha, hi, hj⟩ := exists_infinite_subset_infinite_sdiff hn
  rcases out A with ho | hc
  · obtain ⟨y, hy⟩ := hi.nonempty
    exact hj (finite_away hk (sdiff_subset.trans inter_subset_left)
      (fun _ hx ↦ hx.1.2) ho hy (ha hy).2 disjoint_sdiff_left)
  obtain ⟨y, hy⟩ := hj.nonempty
  exact hi (finite_away hk (ha.trans inter_subset_left) (fun _ hx ↦ (ha hx).2)
    hc.isOpen_compl hy.2 hy.1.2 disjoint_compl_right)

/-- The finiteness of the nonisolated part of each compact set gives well-filteredness. -/
theorem wellFiltered : WellFilteredSpace X :=
  wellFiltered_of_finite_nonisolated_compacts finite_nonisolated

private theorem finite_overlap {K L : Set X} (hk : IsCompact K) (hl : IsCompact L)
    (ho : ∀ x ∈ K ∩ L, IsOpen ({x} : Set X)) : (K ∩ L).Finite := by
  by_contra hn
  obtain ⟨A, ha, hi, hj⟩ := exists_infinite_subset_infinite_sdiff hn
  let S := A ∪ (K ∩ {x | ¬IsOpen ({x} : Set X)})
  rcases out S with hop | hcl
  · have hf : (K ∩ Sᶜ).Finite := finite_isolated (hk.inter_right hop.isClosed_compl)
      fun _ hx ↦ by_contra fun hn ↦ hx.2 (.inr ⟨hx.1, hn⟩)
    apply hj
    refine hf.subset fun x hx ↦ ⟨hx.1.1, ?_⟩
    rintro (h | h)
    · exact hx.2 h
    exact h.2 (ho _ hx.1)
  have hf : (L ∩ S).Finite := finite_isolated (hl.inter_right hcl) fun x hx ↦ by
    rcases hx.2 with h | h
    · exact ho _ (ha h)
    exact ho _ ⟨h.1, hx.1⟩
  exact hi (hf.subset fun _ hx ↦ ⟨(ha hx).2, .inl hx⟩)

/-- In a door space the intersection of any two compact subsets is compact. -/
theorem compact_inter {K L : Set X} (hk : IsCompact K) (hl : IsCompact L) :
    IsCompact (K ∩ L) := by
  classical
  apply isCompact_iff_finite_subcover.mpr
  intro ι U ho hcover
  let F := (K ∩ L) ∩ {x | ¬IsOpen ({x} : Set X)}
  have hf : F.Finite := (finite_nonisolated _ hk).subset fun _ hx ↦ ⟨hx.1.1, hx.2⟩
  obtain ⟨s, hs⟩ := hf.isCompact.elim_finite_subcover U ho (inter_subset_left.trans hcover)
  let V := ⋃ i ∈ s, U i
  have hv : IsOpen V := isOpen_biUnion fun i _ ↦ ho i
  have hr := finite_overlap (hk.inter_right hv.isClosed_compl) (hl.inter_right hv.isClosed_compl)
    (fun _ hx ↦ by_contra fun hn ↦ hx.1.2 (hs ⟨⟨hx.1.1, hx.2.1⟩, hn⟩))
  obtain ⟨t, ht⟩ := hr.isCompact.elim_finite_subcover U ho fun _ hx ↦ hcover ⟨hx.1.1, hx.2.1⟩
  refine ⟨s ∪ t, fun x hx ↦ ?_⟩
  by_cases h : x ∈ V
  · obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hm⟩
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (ht ⟨⟨hx.1, h⟩, hx.2, h⟩)
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hm⟩

/-- In particular, the saturated compact subsets are closed under binary intersection. -/
theorem coherent : CoherentSpace X := ⟨fun _ _ hk _ hl _ ↦ compact_inter hk hl⟩

end DoorSpace

/-- An ultrafilter decides between every set and its complement. -/
theorem UniformUltrafilterOmegaOne.door : DoorSpace UniformUltrafilterOmegaOne := by
  constructor
  intro A
  rcases ultra.mem_or_compl_mem A with h | h
  · exact .inl (isOpen_iff.mpr (.inl h))
  exact .inr (isOpen_compl_iff.mp (isOpen_iff.mpr (.inl h)))

/-- In an ultranormal space disjoint components give a clopen separator. -/
theorem UltranormalSpace.connectedQuasicomponents [UltranormalSpace X] :
    ConnectedQuasicomponents X := by
  constructor
  intro x y hy
  have hn : connectedComponent x ≠ connectedComponent y := fun he ↦
    hy (he.symm ▸ mem_connectedComponent)
  obtain ⟨U, hu, h1, h2⟩ := UltranormalSpace.out _ _ isClosed_connectedComponent
    isClosed_connectedComponent (connectedComponent_disjoint hn)
  exact ⟨U, hu, h1 mem_connectedComponent, h2 mem_connectedComponent⟩

namespace TwinUltrafilterLimits

/-- Two limit points added to a discrete sequence. -/
def Space := ℕ ⊕ Bool

/-- The isolated points. -/
def point (n : ℕ) : Space := Sum.inl n

/-- Both limits have the same trace filter on the isolated points. -/
def limit (b : Bool) : Space := Sum.inr b

instance : TopologicalSpace Space where
  IsOpen U := ∀ b, limit b ∈ U → point ⁻¹' U ∈ hyperfilter ℕ
  isOpen_univ := fun _ _ ↦ univ_mem
  isOpen_inter _ _ hu hv := fun b h ↦ inter_mem (hu b h.1) (hv b h.2)
  isOpen_sUnion U hu := by
    rintro b ⟨V, hv, hx⟩
    exact mem_of_superset (hu _ hv b hx) (preimage_mono (subset_sUnion_of_mem hv))

instance : Nontrivial Space := ⟨limit false, limit true, fun h ↦ Bool.false_ne_true (Sum.inr.inj h)⟩

private theorem apart (n : ℕ) (b : Bool) : limit b ≠ point n := by
  intro he
  cases he

private theorem isolated (n : ℕ) : IsClopen ({point n} : Set Space) := by
  refine ⟨?_, fun b hb ↦ (apart n b hb).elim⟩
  apply isOpen_compl_iff.mp
  intro _ _
  apply hyperfilter_le_cofinite
  exact (eventually_cofinite_ne n).mono fun _ h e ↦ h (Sum.inl.inj e)

instance : T1Space Space := by
  constructor
  rintro (n | b)
  · exact (isolated n).1
  apply isOpen_compl_iff.mp
  intro _ _
  exact mem_of_superset univ_mem fun n _ h ↦ apart n b (Eq.symm h)

/-- Either a set or its complement has large trace on the isolated points. -/
theorem door : DoorSpace Space := by
  constructor
  intro A
  rcases (hyperfilter ℕ).mem_or_compl_mem (point ⁻¹' A) with h | h
  · exact .inl (fun _ _ ↦ h)
  exact .inr (isOpen_compl_iff.mp (fun _ _ ↦ h))

/-- The two limits lie in distinct components but admit no clopen separator. -/
theorem not_connectedQuasicomponents : ¬ ConnectedQuasicomponents Space := by
  intro h
  have hn : limit true ∉ connectedComponent (limit false) := by
    intro he
    have hd : limit false ≠ limit true := fun e ↦ Bool.false_ne_true (Sum.inr.inj e)
    obtain ⟨z, hz, hp, hq⟩ := isPreconnected_connectedComponent _
      _ (isClosed_singleton (x := limit true)).isOpen_compl
        (isClosed_singleton (x := limit false)).isOpen_compl
      (fun x _ ↦ (em (x = limit false)).elim
        (fun e ↦ Or.inl (fun ex ↦ hd (e.symm.trans ex))) Or.inr)
      ⟨_, mem_connectedComponent, hd⟩ ⟨_, he, Ne.symm hd⟩
    rcases z with n | (_ | _)
    · exact (isolated n).compl.connectedComponent_subset (apart n false) hz rfl
    · exact hq rfl
    exact hp rfl
  obtain ⟨U, hu, hx, hy⟩ := ConnectedQuasicomponents.out hn
  exact Ultrafilter.compl_mem_iff_notMem.mp
    (show (point ⁻¹' U)ᶜ ∈ hyperfilter ℕ from hu.1.isOpen_compl true hy) (hu.2 false hx)

end TwinUltrafilterLimits

end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.ExtensionCardinality
section _Consolidated_013

/-!
# Cardinalities of natural number extensions and related spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample.ExtensionCardinality

private theorem sum_nat {A : Type} (ha : #A = 𝔠) : #(A ⊕ ℕ) = 𝔠 := by
  rw [mk_sum, lift_id, lift_id, ha, mk_nat, Cardinal.add_eq_left aleph0_le_continuum
    aleph0_le_continuum]

private theorem double {A : Type} (ha : #A = 𝔠) : #(A × WithTopology Bool ⊤) = 𝔠 := by
  have hb : #(WithTopology Bool ⊤) = 2 := by
    rw [mk_congr (WithTopology.equiv _ _), mk_bool]
  rw [mk_prod, lift_id, lift_id, ha, hb,
    Cardinal.mul_eq_left aleph0_le_continuum (by
      simpa using (natCast_le_aleph0 (n := 2)).trans aleph0_le_continuum) two_ne_zero]

/-- The open-natural extension of the double Bernstein set has size continuum. -/
theorem open_bernstein : #OpenNatBernsteinIndiscrete = 𝔠 :=
  sum_nat (double BernsteinPlane.cardinal_carrier)

/-- The open-natural extension of the double Cantor space has size continuum. -/
theorem open_cantor : #OpenNatCantorIndiscrete = 𝔠 :=
  sum_nat (double (A := ℕ → Bool) (by simp))

/-- The reverse-natural extension of the Bernstein set has size continuum. -/
theorem reverse_bernstein : #ReverseNatExtensionBernstein = 𝔠 :=
  sum_nat BernsteinPlane.cardinal_carrier

/-- The reverse-natural extension of Cantor space has size continuum. -/
theorem reverse_cantor : #ReverseNatExtensionCantor = 𝔠 :=
  sum_nat (A := ℕ → Bool) (by simp)

/-- The reverse-natural extension contains all countable ordinals. -/
theorem reverse_ordinal : ¬ Countable ReverseNatExtensionOmegaOne := fun _ ↦
  not_countable (ReverseNatExtension.inl_injective.countable : Countable OmegaOne)

/-- Countable ordinals inject into the Khalimsky summand. -/
theorem open_khalimsky : ¬ Countable OpenNatKhalimskyOmegaOne := fun _ ↦
  not_countable ((OpenNatExtension.inl_injective.comp
    KhalimskyOmegaOne.ofOrd_injective).countable : Countable OmegaOne)

/-- A horizontal edge of the plank contains all countable ordinals. -/
theorem open_plank : ¬ Countable OpenNatTychonoffPlank := by
  intro h
  have hi : Function.Injective (fun x : OmegaOne ↦
      (OpenNatExtension.inl ((x : OnePoint OmegaOne), ((0 : ℕ) : OnePoint ℕ)) :
        OpenNatTychonoffPlank)) := by
    intro x y he
    exact OnePoint.coe_injective (congrArg Prod.fst (OpenNatExtension.inl_injective he))
  exact not_countable (hi.countable : Countable OmegaOne)

open HewittBernsteinTPD

/-- The modification leaves the ordinary points unchanged. -/
theorem modified : #KModifiedHewittBernsteinTPD.Space = 𝔠 := by
  let e : KModifiedHewittBernsteinTPD.Space ≃ Point :=
    ⟨fun x ↦ x.toBase.toPoint, fun x ↦ ⟨⟨x⟩⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  exact (mk_congr e).trans cardinal_point

/-- Splitting the origin adds only one point to the ordinary point set. -/
theorem split : #SplitOriginHewittBernsteinTPD.Space = 𝔠 := by
  classical
  let e : SplitOriginHewittBernsteinTPD.Space ≃ Option HewittBernsteinTPD.Space := {
    toFun := fun
      | .old z => some z.val
      | .posOrigin => some ⟨basePt⟩
      | .negOrigin => none
    invFun := fun
      | none => .negOrigin
      | some z => if h : z = ⟨basePt⟩ then .posOrigin else .old ⟨z, h⟩
    left_inv := by
      rintro (z | _ | _)
      · simp [z.property]
      · simp
      · rfl
    right_inv := by
      rintro (_ | z)
      · rfl
      · by_cases h : z = ⟨basePt⟩ <;> simp [h]
  }
  let f : HewittBernsteinTPD.Space ≃ Point :=
    ⟨fun x ↦ x.toPoint, fun x ↦ ⟨x⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_option, mk_congr f, cardinal_point]
  exact Cardinal.add_eq_left aleph0_le_continuum (one_le_aleph0.trans aleph0_le_continuum)

open Spaces.RationalIntervalsUpperSetSpace

/-- Both endpoints are rational and determine the interval. -/
theorem rational_intervals : Countable Interval :=
  Function.Injective.countable (f := fun x : Interval ↦ (x.l, x.r))
    (fun _ _ he ↦ endpoints (congrArg Prod.fst he) (congrArg Prod.snd he))

end TopologyByExample.ExtensionCardinality

end

end _Consolidated_013

-- Source: TopologyByExample.Spaces.FewMapsLimits
section _Consolidated_014

/-!
# Countably many continuous self-maps and disconnected quasicomponents

A variant of the independent bit argument for Kannan ultrafilters gives
a countable family of hyperconnected spaces with only constant continuous
maps between different members. Attach two limits to a sequence of such
spaces using incompatible conditions on the traces of neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.FewMapsLimits

open Kannan

/-! ## A simultaneous separation property for countably many ultrafilters

The induction below adapts the one in KannanUltrafilters. At each step
impose the opposite setting of the bit on *all* other filters.
-/

private def Separate (q : Task) (f : ℕ → Filter D) : Prop :=
  ∃ B : Set D, (∀ k ≠ q.1, B ∈ f k) ∧ (q.2.2 ⁻¹' B)ᶜ ∈ f q.1

private theorem advance {S : Set Bit} (f : ℕ → Filter D) (h : ∀ i, Reserve (f i) S) (hs : #S < 𝔠)
    (q : Task) : ∃ v : Stage, v.base ≤ f ∧ Separate q v.base ∧
      ∀ i, Reserve (v.base i) (S ∪ ↑v.spent) := by
  classical
  obtain ⟨i, _, g⟩ := q
  obtain ⟨r, hr⟩ : ∃ r : Bit, r ∉ S := by
    by_contra! he
    rw [eq_univ_of_forall he, mk_univ, Bit, mk_set, mk_nat] at hs
    exact lt_irrefl _ hs
  obtain ⟨t, ht⟩ := (h i).decide (g ⁻¹' {d | read r d})
  obtain ⟨B, hb, ha⟩ : ∃ B : Set D, (∀ k, Reserve (f k ⊓ 𝓟 B) (insert r S)) ∧
      Reserve (f i ⊓ 𝓟 (g ⁻¹' B)ᶜ) (S ∪ ↑t) := by
    rcases ht with ht | ht
    · exact ⟨{d | ¬read r d}, fun k ↦ by simpa using (h k).force hr False,
        by simpa [preimage, compl_ofPred] using ht⟩
    · exact ⟨{d | read r d}, fun k ↦ by simpa using (h k).force hr True, ht⟩
  let u k := if k = i then f k ⊓ 𝓟 (g ⁻¹' B)ᶜ else f k ⊓ 𝓟 B
  refine ⟨⟨u, insert r t⟩, ?_, ⟨B, ?_, ?_⟩, ?_⟩
  · intro k
    change u k ≤ f k
    unfold u
    split <;> exact inf_le_left
  · intro k hk
    change B ∈ u k
    rw [show u k = _ from ite_eq_right hk]
    exact mem_inf_of_right (mem_principal_self _)
  · change _ ∈ u i
    simp only [u, ite_true]
    exact mem_inf_of_right (mem_principal_self _)
  · intro k
    change Reserve (u k) (S ∪ ↑(insert r t : Finset Bit))
    rw [Finset.coe_insert]
    by_cases hk : k = i
    · subst k
      simp only [u, ite_true]
      exact ha.weaken (by grind)
    simp only [u, ite_eq_right hk]
    exact (hb k).weaken (by grind)

private def used {ι : Type} (v : ι → Stage) : Set Bit :=
  ⋃ i, ((v i).spent : Set Bit)

private def limit {ι : Type} (v : ι → Stage) (n : ℕ) : Filter D :=
  rows ⊓ ⨅ i, (v i).base n

private theorem limit_le {ι : Type} (v : ι → Stage) (i : ι) : limit v ≤ (v i).base :=
  fun _ ↦ inf_le_of_right_le (iInf_le _ i)

private theorem limit_reserve {ι : Type} [LinearOrder ι] (v : ι → Stage)
    (hm : Antitone fun i ↦ (v i).base)
    (hl : ∀ i n, (v i).base n ≤ rows)
    (hr : ∀ i n, Reserve ((v i).base n) (used v)) (n : ℕ) :
    Reserve (limit v n) (used v) := by
  rcases isEmpty_or_nonempty ι with he | he
  · simpa [limit] using rows_reserve.weaken (empty_subset (used v))
  intro t ht b U hu
  have hd : Directed (· ≥ ·) (fun i ↦ (v i).base n) := fun i j ↦
    ⟨max i j, hm (le_max_left _ _) n, hm (le_max_right _ _) n⟩
  obtain ⟨A, ha, B, hb, rfl⟩ := mem_inf_iff.mp hu
  obtain ⟨i, hi⟩ := (mem_iInf_of_directed hd B).mp hb
  exact hr i n t ht b _ (inter_mem ((hl i n) ha) hi)

private theorem small_used {ι : Type} (v : ι → Stage) (h : #ι < 𝔠) : #(used v) < 𝔠 := by
  apply (mk_iUnion_le (fun i ↦ ((v i).spent : Set Bit))).trans_lt
  exact mul_lt_of_lt aleph0_le_continuum h
    ((ciSup_le' fun _ ↦ mk_le_aleph0).trans_lt aleph0_lt_continuum)

private theorem task_size : #Task = 𝔠 := by
  have hd : #D = ℵ₀ := mk_eq_aleph0 _
  simp only [Kannan.Task, mk_prod, mk_arrow, lift_id, hd, mk_nat, aleph0_power_aleph0,
    mul_eq_right aleph0_le_continuum aleph0_le_continuum aleph0_ne_zero]

private def Good (q : Task) {ι : Type} (v : ι → Stage) (w : Stage) : Prop :=
  w.base ≤ limit v ∧ Separate q w.base ∧ ∀ n, Reserve (w.base n) (used v ∪ ↑w.spent)

private noncomputable def nextStage (q : Task) {ι : Type} (v : ι → Stage) : Stage :=
  have : Nonempty Stage := ⟨⟨fun _ ↦ rows, ∅⟩⟩
  Classical.epsilon (Good q v)

variable {α : Type} [LinearOrder α] [WellFoundedLT α] (e : α ≃ Task)

private noncomputable def stages : α → Stage :=
  wellFounded_lt.fix fun (q : α) (g : ∀ r, r < q → Stage) ↦
    nextStage (e q) (fun i : Iio q ↦ g i i.property)

private theorem good_stages (he : (#α).ord = Ordinal.type (α := α) (· < ·))
    (q : α) : Good (e q) (fun r : Iio q ↦ stages e r) (stages e q) := by
  induction q using WellFoundedLT.induction with
  | ind q ih =>
    let v := fun i : Iio q ↦ stages e i
    have hm : Antitone fun i ↦ (v i).base := by
      intro i j hij
      rcases hij.eq_or_lt with rfl | hl
      · exact le_rfl
      exact (ih j j.property).1.trans (limit_le (fun k : Iio (j : α) ↦ stages e k) ⟨i, hl⟩)
    have hr : ∀ n, Reserve (limit v n) (used v) := by
      apply limit_reserve v hm (fun i n ↦ ((ih i i.property).1 n).trans inf_le_left)
      intro i n
      apply ((ih i i.property).2.2 n).weaken
      intro r h
      rcases h with h | h
      · obtain ⟨j, hj⟩ := mem_iUnion.mp h
        exact mem_iUnion.mpr ⟨⟨j, lt_trans (mem_Iio.mp j.property) (mem_Iio.mp i.property)⟩, hj⟩
      exact mem_iUnion.mpr ⟨i, h⟩
    have hs := small_used v ((mk_Iio_lt q he).trans_eq ((mk_congr e).trans task_size))
    have eq : stages e q = nextStage (e q) v := by
      rw [stages, WellFounded.fix_eq]
      rfl
    rw [eq]
    exact Classical.epsilon_spec (show ∃ w, Good (e q) v w from advance (limit v) hr hs (e q))

include e in
private theorem final_base (he : (#α).ord = Ordinal.type (α := α) (· < ·)) :
    ∃ f : ℕ → Filter D, (∀ n, f n ≤ rows) ∧ (∀ n, (f n).NeBot) ∧ ∀ q, Separate q f := by
  have hg := good_stages e he
  have hm : Antitone fun i ↦ (stages e i).base := by
    intro i j hij
    rcases hij.eq_or_lt with rfl | h
    · exact le_rfl
    exact (hg j).1.trans (limit_le (fun k : Iio j ↦ stages e k) ⟨i, h⟩)
  have hr : ∀ n, Reserve (limit (stages e) n) (used (stages e)) := by
    apply limit_reserve _ hm (fun i n ↦ ((hg i).1 n).trans inf_le_left)
    intro i n
    apply ((hg i).2.2 n).weaken
    intro r h
    rcases h with h | h
    · obtain ⟨j, hj⟩ := mem_iUnion.mp h
      exact mem_iUnion.mpr ⟨j, hj⟩
    exact mem_iUnion.mpr ⟨i, h⟩
  refine ⟨limit (stages e), fun _ ↦ inf_le_left, ?_, ?_⟩
  · intro n
    rw [Filter.neBot_iff]
    intro h
    obtain ⟨_, hd, _⟩ := hr n ∅ (by simp) (fun _ ↦ False) ∅ (by rw [h]; simp)
    exact hd
  · intro q
    obtain ⟨i, rfl⟩ := e.surjective q
    obtain ⟨B, hb, ha⟩ := (hg i).2.1
    exact ⟨B, fun k hk ↦ limit_le (stages e) i _ (hb k hk), limit_le (stages e) i _ ha⟩

/-- For each map out of a given ultrafilter there is a single test set
large for every other ultrafilter but small for the image. -/
theorem simultaneous :
    ∃ u : ℕ → Ultrafilter D, (∀ n, (u n : Filter D) ≤ rows) ∧
      ∀ i (g : D → D), ∃ B : Set D, (∀ j ≠ i, B ∈ u j) ∧ (g ⁻¹' B)ᶜ ∈ u i := by
  obtain ⟨l, hw, he⟩ := exists_ord_eq_type_lt Task
  obtain ⟨f, hf, hn, hm⟩ := @final_base Task l hw (Equiv.refl _) he
  refine ⟨fun n ↦ Ultrafilter.of (f n), fun n ↦ (Ultrafilter.of_le _).trans (hf n), ?_⟩
  intro i g
  obtain ⟨B, hb, ha⟩ := hm (i, 0, g)
  exact ⟨B, fun j hj ↦ Ultrafilter.of_le _ (hb j hj), Ultrafilter.of_le _ ha⟩

/-- Labels of the points in the family. -/
def label := reindex (ℕ × ℕ) ℕ

/-- A point can also be read as a parent and a letter. -/
def splitPoint := reindex ℕ (ℕ × D)

/-- The children at a given point. -/
def child (x : ℕ) (d : D) : ℕ := splitPoint.symm (x, d)

/-- Ultrafilter of the point x in block i. -/
def u (i x : ℕ) := simultaneous.choose (label (i, x))

private theorem child_inj (x : ℕ) : Function.Injective (child x) :=
  fun _ _ h ↦ (Prod.mk.inj (splitPoint.symm.injective h)).2

private theorem free (i x : ℕ) : (u i x : Filter D) ≤ cofinite := by
  intro A hA
  apply simultaneous.choose_spec.1
  apply mem_bind.mpr
  refine ⟨univ, univ_mem, fun n _ ↦ ?_⟩
  exact (show Function.Injective (fun z : Aux ↦ (n, (0 : Fin 3), z)) by
    intro a b he; simpa using he).tendsto_cofinite hA

private theorem avoid (i x : ℕ) (s : Set ℕ) (hs : s.Finite) :
    ∀ᶠ d in (u i x : Filter D), child x d ∉ s :=
  ((child_inj x).tendsto_cofinite.mono_left (free i x)).eventually hs.compl_mem_cofinite

/-! ## The blocks -/

/-- A set contains enough children of x in block i. -/
def Large (i : ℕ) (V : Set ℕ) (x : ℕ) : Prop :=
  ∀ᶠ d in (u i x : Filter D), child x d ∈ V

/-- Relative openness in the ith block. -/
structure BlockOpen (i : ℕ) (V : Set ℕ) : Prop where
  /-- All included points have many children in the set. -/
  inside : ∀ x ∈ V, Large i V x
  /-- The same holds at almost all points for nonempty opens. -/
  many : V.Nonempty → ∀ᶠ x in cofinite, Large i V x

variable {i j : ℕ} {U V : Set ℕ}

/-- Block opens are stable under intersections. -/
theorem BlockOpen.inter (hu : BlockOpen i U) (hv : BlockOpen i V) :
    BlockOpen i (U ∩ V) := by
  refine ⟨fun x hx ↦ (hu.inside x hx.1).and (hv.inside x hx.2), ?_⟩
  rintro ⟨x, hx, hx'⟩
  filter_upwards [hu.many ⟨x, hx⟩, hv.many ⟨x, hx'⟩] with y hy hy'
  exact hy.and hy'

private theorem singleton_compl (i x : ℕ) : BlockOpen i {x}ᶜ :=
  ⟨fun y _ ↦ avoid i y _ (finite_singleton x),
    fun _ ↦ Eventually.of_forall fun y ↦ avoid i y _ (finite_singleton x)⟩

private theorem meet (hu : BlockOpen i U) (hv : BlockOpen i V)
    (hu' : U.Nonempty) (hv' : V.Nonempty) : (U ∩ V).Nonempty := by
  obtain ⟨x, h, h'⟩ := ((hu.many hu').and (hv.many hv')).exists
  obtain ⟨d, hd⟩ := (h.and h').exists
  exact ⟨_, hd⟩

private theorem point_test {f : ℕ → ℕ}
    (hf : ∀ V, BlockOpen j V → BlockOpen i (f ⁻¹' V))
    (x : ℕ) (h : (i, x) ≠ (j, f x)) :
    ∀ᶠ d in (u i x : Filter D), f (child x d) = f x := by
  let g (d : D) := (splitPoint (f (child x d))).2
  obtain ⟨B, hb, ha⟩ := simultaneous.choose_spec.2 (label (i, x)) g
  let V : Set ℕ := {y | y = f x ∨
    ((j, y) ≠ (i, x) ∧ (j, (splitPoint y).1) ≠ (i, x) ∧ (splitPoint y).2 ∈ B)}
  have hl (y : ℕ) (hy : (j, y) ≠ (i, x)) : Large j V y := by
    have h' : B ∈ (u j y : Filter D) := hb _ (fun he ↦ hy (label.injective he))
    filter_upwards [h', avoid j y _ (finite_singleton x)] with d hd hn
    refine .inr ⟨fun eq ↦ hn (congrArg Prod.snd eq), ?_⟩
    simpa only [child, Equiv.apply_symm_apply] using And.intro hy hd
  have hv : BlockOpen j V := by
    constructor
    · rintro y (rfl | h')
      · exact hl _ h.symm
      exact hl y h'.1
    intro _
    filter_upwards [(finite_singleton x).compl_mem_cofinite] with y hy
    exact hl y fun eq ↦ hy (congrArg Prod.snd eq)
  have ht := (hf V hv).inside x (.inl rfl)
  have ha' : (g ⁻¹' B)ᶜ ∈ (u i x : Filter D) := ha
  filter_upwards [ht, ha'] with d hd hn
  exact hd.resolve_right fun h' ↦ hn h'.2.2

/-- Every continuous map between blocks is constant unless it is the
identity on one block. -/
theorem classify_blocks {f : ℕ → ℕ}
    (hf : ∀ V, BlockOpen j V → BlockOpen i (f ⁻¹' V)) :
    (∃ t, ∀ x, f x = t) ∨ (i = j ∧ f = id) := by
  by_cases h : ∀ x, (i, x) = (j, f x)
  · exact .inr ⟨congrArg Prod.fst (h 0), funext fun x ↦ (congrArg Prod.snd (h x)).symm⟩
  push Not at h
  obtain ⟨x, hx⟩ := h
  refine .inl ⟨f x, ?_⟩
  intro z
  by_contra hz
  have he := (hf _ (singleton_compl j (f x))).many ⟨z, hz⟩
  obtain ⟨d, hd, hn, hl⟩ := ((point_test hf x hx).and
    ((avoid i x _ (finite_singleton (f x))).and
      (((child_inj x).tendsto_cofinite.mono_left (free i x)).eventually he))).exists
  have hm : (i, child x d) ≠ (j, f (child x d)) :=
    fun eq ↦ hn ((congrArg Prod.snd eq).trans hd)
  obtain ⟨a, ha, ha'⟩ := ((point_test hf _ hm).and hl).exists
  exact ha' (ha.trans hd)

/-! ## The two limiting points -/

/-- A distinguished block 0 with the first limit, the other blocks, and a second limit. -/
inductive Space
  | b (i : ℕ) (x : ℕ)
  | q


open Space

instance : Countable Space := by
  let f : Space → Option (ℕ × ℕ)
    | b i x => some (i, x)
    | q => none
  exact Function.Injective.countable (f := f) (by
    intro x y; cases x <;> cases y <;> simp [f])

/-- First limit. -/
def p : Space := b 0 0

instance : Nontrivial Space := ⟨q, p, by simp [p]⟩

/-- Membership of a neighbourhood at one of the two limits forces
eventual largeness at the corresponding point of each block. -/
def Tail (U : Set Space) (r : ℕ) : Prop :=
  ∀ᶠ n in atTop, Large (n+1) (b (n+1) ⁻¹' U) r

/-- Topology obtained by imposing the two additional neighbourhood conditions. -/
structure Open (U : Set Space) : Prop where
  /-- Each block has its prescribed relative topology. -/
  block : ∀ i, BlockOpen i (b i ⁻¹' U)
  /-- First limit uses point zero in each block. -/
  first : p ∈ U → Tail U 0
  /-- Second limit uses point one in each block. -/
  second : q ∈ U → Tail U 1

/-- Each tail condition is stable under intersection. -/
theorem Tail.inter {A B : Set Space} {r : ℕ} (h : Tail A r) (k : Tail B r) :
    Tail (A ∩ B) r :=
  (h.and k).mono fun _ e ↦ e.1.and e.2

/-- Each tail condition passes to supersets. -/
theorem Tail.mono {A B : Set Space} {r : ℕ} (h : Tail A r) (k : A ⊆ B) :
    Tail B r :=
  Filter.Eventually.mono h fun _ e ↦ e.mono fun _ he ↦ k he

instance : TopologicalSpace Space where
  IsOpen := Open
  isOpen_univ := by
    have hl (i x : ℕ) : Large i (b i ⁻¹' univ) x := Eventually.of_forall fun _ ↦ trivial
    exact ⟨fun i ↦ ⟨fun x _ ↦ hl i x, fun _ ↦ Eventually.of_forall (hl i)⟩,
      fun _ ↦ Eventually.of_forall fun _ ↦ hl _ _, fun _ ↦ Eventually.of_forall fun _ ↦ hl _ _⟩
  isOpen_inter _ _ hu hv :=
    ⟨fun i ↦ (hu.block i).inter (hv.block i), fun h ↦ (hu.first h.1).inter (hv.first h.2),
      fun h ↦ (hu.second h.1).inter (hv.second h.2)⟩
  isOpen_sUnion S hs := by
    constructor
    · intro i
      constructor
      · rintro x ⟨A, ha, hx⟩
        exact ((hs _ ha).block i |>.inside x hx).mono fun _ he ↦ mem_sUnion_of_mem he ha
      rintro ⟨x, A, ha, hx⟩
      filter_upwards [((hs _ ha).block i).many ⟨x, hx⟩] with y hy
      exact hy.mono fun _ he ↦ mem_sUnion_of_mem he ha
    · rintro ⟨A, ha, hx⟩
      exact ((hs _ ha).first hx).mono (subset_sUnion_of_mem ha)
    rintro ⟨A, ha, hx⟩
    exact ((hs _ ha).second hx).mono (subset_sUnion_of_mem ha)

private theorem op {W : Set Space} : IsOpen W ↔ Open W := Iff.rfl

private theorem large_all (x : ℕ) (h : ∀ y, y ∈ U) : Large i U x :=
  Eventually.of_forall fun _ ↦ h _

private theorem opens_of_all (h : ∀ y, y ∈ U) : BlockOpen i U :=
  ⟨fun x _ ↦ large_all x h, fun _ ↦ Eventually.of_forall fun x ↦ large_all x h⟩

private theorem opens_of_none (h : ∀ y, y ∉ U) : BlockOpen i U :=
  ⟨fun x hx ↦ (h x hx).elim, fun ⟨x, hx⟩ ↦ (h x hx).elim⟩

private theorem restrict_open (h : BlockOpen i U) :
    IsOpen {z | ∀ x, z = b i x → x ∈ U} := by
  have ht (r : ℕ) : Tail {z | ∀ x, z = b i x → x ∈ U} r := by
    filter_upwards [eventually_gt_atTop i] with n hn
    exact large_all _ (by simp; omega)
  refine op.mpr ⟨fun j ↦ ?_, fun _ ↦ ht _, fun _ ↦ ht _⟩
  by_cases he : j = i
  · subst j; simpa using h
  exact opens_of_all (by simp [he])

private theorem clopen (n : ℕ) : IsClopen (range (b (n+1))) := by
  refine ⟨isOpen_compl_iff.mp ?_, op.mpr ⟨?_, by simp [p], by simp⟩⟩
  · have h := restrict_open (i := n+1) (U := ∅) (opens_of_none (by simp))
    rwa [show (range (b (n+1)))ᶜ = {z | ∀ x, z = b (n+1) x → x ∈ (∅ : Set ℕ)} by
      ext; simp [eq_comm]]
  intro i
  by_cases h : i = n+1
  · subst i; exact opens_of_all fun _ ↦ mem_range_self _
  exact opens_of_none (by simp [Ne.symm h])

private theorem complement_open {A : Set Space}
    (h : ∀ i x, Large i (b i ⁻¹' Aᶜ) x) : IsOpen Aᶜ :=
  op.mpr ⟨fun i ↦ ⟨fun x _ ↦ h i x, fun _ ↦ Eventually.of_forall (h i)⟩,
    fun _ ↦ Eventually.of_forall fun _ ↦ h _ _, fun _ ↦ Eventually.of_forall fun _ ↦ h _ _⟩

private theorem b_inj (i : ℕ) : Function.Injective (b i) := fun _ _ he ↦ (b.inj he).2

instance : T1Space Space := by
  constructor
  intro z
  apply isOpen_compl_iff.mp
  exact complement_open fun i x ↦
    avoid i x _ ((finite_singleton z).preimage (b_inj i).injOn)

/-- Infinite sets contain an infinite closed subset consisting of sparse traces. -/
theorem thin {A : Set Space} (ha : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ IsClosed B := by
  by_cases h : ∀ i x, Large i (b i ⁻¹' Aᶜ) x
  · exact ⟨A, subset_rfl, ha, isOpen_compl_iff.mp (complement_open h)⟩
  push Not at h
  obtain ⟨i, x, hx⟩ := h
  let g := b i ∘ child x
  have hg := (b_inj i).comp (child_inj x)
  have hs : (g ⁻¹' A).Infinite := by
    intro hs
    exact hx (free i x hs.compl_mem_cofinite)
  let t := hs.natEmbedding _
  let w (n : ℕ) : D := (t n).val
  have hw : Function.Injective w := Subtype.val_injective.comp t.injective
  let C (r : ℕ) := range fun n ↦ w (2*n+r)
  have hd : Disjoint (C 0) (C 1) := by
    rintro S h0 h1 d h
    obtain ⟨m, e⟩ := h0 h
    obtain ⟨n, e'⟩ := h1 h
    have := hw (e.trans e'.symm)
    omega
  obtain ⟨r, hr⟩ : ∃ r, (C r)ᶜ ∈ (u i x : Filter D) := by
    by_cases he : C 0 ∈ (u i x : Filter D)
    · exact ⟨1, mem_of_superset he (disjoint_left.mp hd)⟩
    exact ⟨0, Ultrafilter.compl_mem_iff_notMem.mpr he⟩
  refine ⟨g '' C r, ?_, ?_, isOpen_compl_iff.mp (complement_open ?_)⟩
  · rintro _ ⟨d, ⟨n, rfl⟩, rfl⟩
    exact (t _).property
  · exact (infinite_range_of_injective fun _ _ he ↦ by have := hw he; omega).image hg.injOn
  intro j y
  have aux (d : D) (hd : b j (child y d) ∈ g '' C r) : j = i ∧ y = x ∧ d ∈ C r := by
    obtain ⟨e, he, he'⟩ := hd
    obtain ⟨h1, h2⟩ := b.inj he'
    obtain ⟨h3, h4⟩ := Prod.mk.inj (splitPoint.symm.injective h2)
    exact ⟨h1.symm, h3.symm, h4 ▸ he⟩
  by_cases e : j = i ∧ y = x
  · rcases e with ⟨rfl, rfl⟩
    exact (show ∀ᶠ d in (u j y : Filter D), d ∉ C r from hr).mono
      fun d hd h ↦ hd (aux d h).2.2
  exact Eventually.of_forall fun d hd ↦ e ⟨(aux d hd).1, (aux d hd).2.1⟩

/-- Every convergent sequence of distinct points would have an infinite
closed subsequence avoiding its limit. -/
theorem not_sequence : ¬ HasNontrivialConvergentSequence Space := by
  intro h
  obtain ⟨f, z, hi, ht⟩ := h.out
  obtain ⟨B, hs, hb, hc⟩ := thin
    ((infinite_range_of_injective hi).sdiff (finite_singleton z))
  have hz : z ∈ Bᶜ := fun h ↦ (hs h).2 rfl
  obtain ⟨m, hm⟩ := eventually_atTop.1 (ht.eventually (hc.isOpen_compl.mem_nhds hz))
  apply hb
  apply ((finite_Iio m).image f).subset
  intro y hy
  obtain ⟨n, hn⟩ := (hs hy).1
  exact ⟨n, lt_of_not_ge fun he ↦ hm n he (hn.symm ▸ hy), hn⟩

private theorem block_cases {f : Space → Space} (hf : Continuous f) (i : ℕ) :
    (∀ x, f (b i x) = b i x) ∨ ∃ z, ∀ x, f (b i x) = z := by
  have hits (A B : Set Space) (ha : IsOpen A) (hb : IsOpen B)
      (hm : ∃ x, f (b i x) ∈ A) (hn : ∃ y, f (b i y) ∈ B) : (A ∩ B).Nonempty := by
    obtain ⟨x, hx, hx'⟩ := meet ((op.mp (ha.preimage hf)).block i)
      ((op.mp (hb.preimage hf)).block i) hm hn
    exact ⟨f (b i x), hx, hx'⟩
  have alt : (∃ j, ∀ x, ∃ y, f (b i x) = b j y) ∨ (∀ x, f (b i x) = q) := by
    by_cases h : ∃ n x, f (b i x) ∈ range (b (n+1))
    · obtain ⟨n, x, hx⟩ := h
      left
      refine ⟨n+1, fun y ↦ ?_⟩
      by_cases hy : f (b i y) ∈ range (b (n+1))
      · obtain ⟨z, hz⟩ := hy
        exact ⟨z, hz.symm⟩
      obtain ⟨_, ha, hb⟩ := hits _ _ (clopen n).isOpen (clopen n).isClosed.isOpen_compl
        ⟨x, hx⟩ ⟨y, hy⟩
      exact (hb ha).elim
    push Not at h
    have he (x) : f (b i x) = q ∨ ∃ y, f (b i x) = b 0 y := by
      cases e : f (b i x) with
      | q => exact .inl rfl
      | b j y =>
        cases j with
        | zero => exact .inr ⟨y, rfl⟩
        | succ n => exact (h n x ⟨_, e.symm⟩).elim
    by_cases hq : ∃ x, f (b i x) = q
    · obtain ⟨x, hx⟩ := hq
      right
      intro y
      by_contra hy
      have h0 := restrict_open (i := 0) (U := ∅) (opens_of_none (by simp))
      obtain ⟨w, hw, hw'⟩ := meet ((op.mp (h0.preimage hf)).block i)
        ((op.mp (isOpen_compl_singleton (x := q) |>.preimage hf)).block i)
        ⟨x, by simp [hx]⟩ ⟨y, hy⟩
      obtain ⟨t, ht⟩ := (he w).resolve_left hw'
      exact hw t ht
    exact .inl ⟨0, fun x ↦ (he x).resolve_left fun eq ↦ hq ⟨x, eq⟩⟩
  rcases alt with ⟨j, hj⟩ | hj
  · choose g hg using hj
    have hcont (V : Set ℕ) (hv : BlockOpen j V) : BlockOpen i (g ⁻¹' V) := by
      have he := (op.mp ((restrict_open hv).preimage hf)).block i
      convert he using 1
      ext x
      simp [hg]
    rcases classify_blocks hcont with ⟨z, hz⟩ | ⟨rfl, rfl⟩
    · exact .inr ⟨b j z, fun x ↦ by rw [hg, hz]⟩
    exact .inl hg
  exact .inr ⟨q, hj⟩

private def exceptChildren (r : ℕ) : Set ℕ := {x | x ≠ r ∧ (splitPoint x).1 ≠ r}

private theorem large_exceptChildren {x r : ℕ} (h : x ≠ r) : Large i (exceptChildren r) x := by
  filter_upwards [avoid i x _ (finite_singleton r)] with d hd
  exact ⟨hd, by simpa [child]⟩

private theorem exceptChildren_open (i r : ℕ) : BlockOpen i (exceptChildren r) := by
  refine ⟨fun _ h ↦ large_exceptChildren h.1, fun _ ↦ ?_⟩
  filter_upwards [(finite_singleton r).compl_mem_cofinite] with x hx
  exact large_exceptChildren hx

private theorem not_large_exceptChildren (i r : ℕ) : ¬Large i (exceptChildren r) r := by
  intro h
  obtain ⟨d, _, hn⟩ := h.exists
  simp [child] at hn

private def sides (r : ℕ) : Set Space :=
  {z | match z with
    | q => r = 0
    | b 0 _ => r = 1
    | b (_+1) x => x ∈ exceptChildren r}

private theorem sides_open (r : ℕ) : IsOpen (sides r) := by
  apply op.mpr
  constructor
  · rintro (_ | n)
    · by_cases h : r = 1
      · exact opens_of_all fun _ ↦ h
      exact opens_of_none fun _ ↦ h
    exact exceptChildren_open _ _
  · intro h
    change r = 1 at h
    subst r
    exact Eventually.of_forall fun _ ↦ large_exceptChildren zero_ne_one
  intro h
  change r = 0 at h
  subst r
  exact Eventually.of_forall fun _ ↦ large_exceptChildren one_ne_zero

private theorem tests (z : Space) : ∃ U : Set Space, IsOpen U ∧ z ∈ U ∧
    ∃ r ∈ ({0, 1} : Set ℕ), ∀ᶠ n in atTop, ¬Large (n+1) (b (n+1) ⁻¹' U) r := by
  match z with
  | q => exact ⟨sides 0, sides_open _, rfl, 0, by simp,
      Eventually.of_forall fun _ ↦ not_large_exceptChildren _ _⟩
  | b 0 _ => exact ⟨sides 1, sides_open _, rfl, 1, by simp,
      Eventually.of_forall fun _ ↦ not_large_exceptChildren _ _⟩
  | b (m+1) x =>
    refine ⟨_, (clopen m).isOpen, mem_range_self x, 0, by simp, ?_⟩
    filter_upwards [eventually_gt_atTop m] with n hn hl
    obtain ⟨d, y, hy⟩ := hl.exists
    exact hn.ne (Nat.succ.inj (b.inj hy).1)

private theorem tail_at {U : Set Space} (hu : IsOpen U) {r : ℕ}
    (hr : r ∈ ({0, 1} : Set ℕ)) (hx : (if r = 0 then p else q) ∈ U) : Tail U r := by
  rcases hr with rfl | hr
  · exact (op.mp hu).first hx
  change r = 1 at hr
  subst r
  exact (op.mp hu).second hx

private theorem eventual_constant_values {f : Space → Space} (hf : Continuous f) {r : ℕ}
    (hr : r ∈ ({0, 1} : Set ℕ)) :
    ∀ᶠ n in atTop, ∀ z, (∀ x, f (b (n+1) x) = z) → z = f (if r = 0 then p else q) := by
  let a := f (if r = 0 then p else q)
  let A : Set Space := {z | z ≠ a ∧ ∃ n, ∀ x, f (b (n+1) x) = z}
  have aux {B : Set Space} (hs : B ⊆ A) (hc : IsClosed B) :
      ∀ᶠ n in atTop, ∀ z ∈ B, ¬∀ x, f (b (n+1) x) = z := by
    have hm : a ∈ Bᶜ := fun h ↦ (hs h).1 rfl
    filter_upwards [tail_at (hc.isOpen_compl.preimage hf) hr hm] with n hn z hz he
    obtain ⟨d, hd⟩ := hn.exists
    exact hd ((he _).symm ▸ hz)
  have ha : A.Finite := by
    by_contra h
    obtain ⟨B, hs, hb, hc⟩ := thin (show A.Infinite from h)
    obtain ⟨m, hm⟩ := eventually_atTop.1 (aux hs hc)
    apply hb
    apply ((finite_Iio m).image (fun n ↦ f (b (n+1) 0))).subset
    intro z hz
    obtain ⟨n, hn⟩ := (hs hz).2
    exact ⟨n, lt_of_not_ge fun h ↦ hm n h z hz hn, hn _⟩
  filter_upwards [aux (B := A) subset_rfl ha.isClosed] with n hn z hz
  exact by_contra fun h ↦ hn z ⟨h, n, hz⟩ hz

private theorem eventually_uniform {f : Space → Space} (hf : Continuous f) :
    (∀ᶠ n in atTop, ∀ x, f (b (n+1) x) = b (n+1) x) ∨
    (∀ᶠ n in atTop, ∀ x, f (b (n+1) x) = f p) := by
  have hp : ∀ᶠ n in atTop, ∀ z, (∀ x, f (b (n+1) x) = z) → z = f p :=
    eventual_constant_values hf (r := 0) (by simp)
  by_cases he : f p = f q
  · right
    obtain ⟨U, hu, hz, r, hr, ht⟩ := tests (f p)
    have hm : (if r = 0 then p else q) ∈ f ⁻¹' U := by split <;> simp_all
    filter_upwards [hp, ht, tail_at (hu.preimage hf) hr hm] with n hn hbad hlarge
    rcases block_cases hf (n+1) with hid | ⟨z, hz⟩
    · exact (hbad (hlarge.mono fun d h ↦ show b (n+1) (child r d) ∈ U from
        (hid _) ▸ (show f (b (n+1) (child r d)) ∈ U from h))).elim
    exact fun x ↦ (hz x).trans (hn z hz)
  left
  have hq : ∀ᶠ n in atTop, ∀ z, (∀ x, f (b (n+1) x) = z) → z = f q :=
    eventual_constant_values hf (r := 1) (by simp)
  filter_upwards [hp, hq] with n hn hn'
  rcases block_cases hf (n+1) with hid | ⟨z, hz⟩
  · exact hid
  exact (he ((hn z hz).symm.trans (hn' z hz))).elim

private def decode (v : Option Space) (z : Space) : Space := v.getD z

/-- Countably many finite descriptions suffice for all self-maps. -/
theorem countableMaps : CountableEndomorphisms Space := by
  let Code := Σ m : ℕ, Space × Option Space × (Fin m → Option Space)
  let applyCode : Code → Space → Space := fun ⟨m, z, a, t⟩ y ↦
    match y with
    | q => z
    | b i x => decode (if h : i < m then t ⟨i,h⟩ else a) (b i x)
  have hex (f : C(Space, Space)) : ∃ c, (f : Space → Space) = applyCode c := by
    have hp (i : ℕ) : ∃ a, ∀ x, f (b i x) = decode a (b i x) := by
      rcases block_cases f.continuous i with h | ⟨z, hz⟩
      · exact ⟨none, h⟩
      exact ⟨some z, hz⟩
    choose t ht using hp
    obtain ⟨a, n, hn⟩ : ∃ a, ∃ n, ∀ m ≥ n, ∀ x, f (b (m+1) x) = decode a (b (m+1) x) := by
      rcases eventually_uniform f.continuous with h | h
      · exact ⟨none, eventually_atTop.1 h⟩
      exact ⟨some (f p), eventually_atTop.1 h⟩
    refine ⟨⟨n+1, f q, a, fun i ↦ t i⟩, ?_⟩
    funext y
    cases y with
    | q => rfl
    | b i x =>
      by_cases hi : i < n+1
      · simpa [applyCode, hi] using ht i x
      cases i with
      | zero => omega
      | succ m => simpa [applyCode, hi] using hn m (by omega) x
  choose code hc using hex
  refine ⟨Function.Injective.countable (f := code) fun f g h ↦ DFunLike.coe_injective ?_⟩
  rw [hc, hc, h]

/-! ## Quasicomponents and cozero sets -/

private theorem separate : q ∉ connectedComponent p := by
  intro h
  have h0 := restrict_open (i := 0) (U := ∅) (opens_of_none (by simp))
  obtain ⟨y, hy, hy', hy''⟩ := isPreconnected_connectedComponent (x := p)
    _ {q}ᶜ h0 isOpen_compl_singleton
    (fun z _ ↦ by by_cases hz : z = q <;> simp [hz]) ⟨q, h, by simp⟩
    ⟨p, mem_connectedComponent, by simp [p]⟩
  match y with
  | q => exact hy'' rfl
  | b 0 x => exact hy' x rfl
  | b (n+1) x =>
    exact ((clopen n).compl.connectedComponent_subset
      (show p ∈ (range (b (n+1)))ᶜ by simp [p]) hy) (mem_range_self _)

/-- The two limits belong to different components but have the same clopen neighbourhoods. -/
theorem not_connectedQuasicomponents : ¬ ConnectedQuasicomponents Space := by
  intro h
  obtain ⟨U, hu, hp, hq⟩ := h.out separate
  obtain ⟨n, hn, hn'⟩ := (((op.mp hu.isOpen).first hp).and
    ((op.mp hu.compl.isOpen).second hq)).exists
  obtain ⟨d, hd⟩ := hn.exists
  obtain ⟨e, he⟩ := hn'.exists
  obtain ⟨x, hx, hx'⟩ := meet ((op.mp hu.isOpen).block (n+1))
    ((op.mp hu.compl.isOpen).block (n+1)) ⟨_, hd⟩ ⟨_, he⟩
  exact hx' hx

/-- Union of the positive blocks picked out by a sequence of indices. -/
def part (g : ℕ → ℕ) := ⋃ n, range (b (g n + 1))

/-- Any such union is cozero. -/
theorem cozero_part (g : ℕ → ℕ) : IsCozero (part g) := by
  rw [part, ← sUnion_range]
  refine isCozero_sUnion (countable_range _) ?_
  rintro _ ⟨n, rfl⟩
  exact clopen_zero (clopen (g n)).compl

private theorem accum_part (g : ℕ → ℕ) (hg : Tendsto g atTop atTop) :
    p ∈ closure (part g) := by
  refine mem_closure_iff.mpr fun U hu hp ↦ ?_
  obtain ⟨n, hn⟩ := (hg.eventually ((op.mp hu).first hp)).exists
  obtain ⟨d, hd⟩ := hn.exists
  exact ⟨_, hd, mem_iUnion.mpr ⟨n, mem_range_self _⟩⟩

/-- Even and odd subfamilies have a common accumulation point. -/
theorem not_fSpace : ¬ FSpace Space := by
  intro h
  let r (n : ℕ) := 2 * n
  let s (n : ℕ) := 2 * n + 1
  obtain ⟨f, hf⟩ := cozero_repr (cozero_part r)
  obtain ⟨g, hg⟩ := cozero_repr (cozero_part s)
  have hd := h.out f g
  rw [hf, hg] at hd
  apply disjoint_left.mp (hd ?_) (accum_part r ?_) (accum_part s ?_)
  · refine disjoint_left.mpr fun z h1 h2 ↦ ?_
    obtain ⟨n, x, e⟩ := mem_iUnion.mp h1
    obtain ⟨m, y, e'⟩ := mem_iUnion.mp h2
    have he := (b.inj (e.trans e'.symm)).1
    unfold r s at he
    omega
  · exact tendsto_atTop_mono (fun n ↦ show n ≤ r n by unfold r; omega) tendsto_id
  · exact tendsto_atTop_mono (fun n ↦ show n ≤ s n by unfold s; omega) tendsto_id

private theorem interior_zero : IsOpen (b 0 '' ({0} : Set ℕ)ᶜ) := by
  refine op.mpr ⟨?_, by simp [p], by simp⟩
  rintro (_ | i)
  · rw [(b_inj 0).preimage_image]
    exact singleton_compl _ _
  exact opens_of_none (by simp)

/-- A cozero set avoiding every positive block also misses the open part
of the zeroth block. -/
theorem not_cozeroComplemented : ¬ CozeroComplementedSpace Space := by
  intro h
  obtain ⟨V, hv, hd, hden⟩ := h.out _ (cozero_part id)
  obtain ⟨z, ⟨x, _, rfl⟩, hz⟩ := mem_closure_iff.mp (hden (b 0 1)) _
    interior_zero (mem_image_of_mem _ (by simp))
  have hn : b 0 x ∈ V := hz.resolve_left (by simp [part])
  have hp : p ∉ V := by
    intro hp
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (accum_part id tendsto_id) _ hv.isOpen hp
    exact disjoint_left.mp hd hy' hy
  obtain ⟨f, hf⟩ := cozero_repr hv
  rw [← hf] at hn hp
  have hx : f (b 0 x) ≠ f p := by
    change f (b 0 x) ≠ 0 at hn
    change ¬ f p ≠ 0 at hp
    exact (not_not.mp hp).symm ▸ hn
  obtain ⟨U, W, hu, hw, hx, hp', hdisj⟩ := t2_separation hx
  obtain ⟨y, hy, hy'⟩ := meet ((op.mp (hu.preimage f.continuous)).block 0)
    ((op.mp (hw.preimage f.continuous)).block 0) ⟨x, hx⟩ ⟨0, hp'⟩
  exact disjoint_left.mp hdisj hy hy'

end TopologyByExample.FewMapsLimits

end

end _Consolidated_014

-- Source: TopologyByExample.Spaces.MarkedWordSpace
section _Consolidated_015

/-!
# A submetrizable pseudonormal space that is not countably metacompact

Nyikos asks for such a space in Classic Problem VII, Related Problem (1), part D,
in E. Pearl (ed.), *Problems from Topology Proceedings* (2003), p. 82 (PDF page 88).

Take infinite words on an alphabet of size κ = ℵω. Some letters are markers, each
with a natural number as tag and an arbitrary letter as payload. A word containing
every tag is isolated. From these words we decode a list of other words by reading
the payloads at the first occurrences of the tags, using a pairing function.

A remaining word x has a neighborhood which, besides x, contains just the isolated
words that agree with x on a prescribed finite prefix, list x, and avoid listing a
prescribed countable set of other words. These exclusions give pseudonormality.
The initial-segment requirement gives submetrizability.

The words missing a tag form a closed discrete set. Filter them by the first missing
tag. To defeat proposed open enlargements of these tails, choose a word at each
level while writing the isolated word that will belong to every enlargement. The
inequality κ < κ^ℵ₀ leaves room after any prescribed prefix to avoid conflicts with
previous choices and keep every prefix available for future choices.

## Main declarations

* `TopologyByExample.MarkedWordSpace`: the space of marked words.
* `TopologyByExample.MarkedWordSpace.instSubmetrizableSpace`,
  `TopologyByExample.MarkedWordSpace.instPseudonormalSpace`: it is submetrizable and pseudonormal.
* `TopologyByExample.MarkedWordSpace.not_countablyMetacompactSpace`: it is not countably
  metacompact.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Cardinal Set Function
open scoped Ordinal

namespace TopologyByExample.MarkedWordSpace

private abbrev κ : Cardinal.{0} := ℵ_ ω
/-- The alphabet `ℕ × κ`, where `κ = ℵ_ω`; its size is `κ`. -/
abbrev Letter := ℕ × (ℵ_ ω : Cardinal.{0}).ord.ToType

/-- Infinite words on the alphabet `Letter`. -/
abbrev Word := ℕ → Letter

private theorem infκ : ℵ₀ ≤ κ := aleph0_le_aleph _
private theorem uncountκ : ℵ₀ < κ := aleph0_lt_aleph.mpr Ordinal.omega0_pos

private theorem union_small {ι : Type} (U : ι → Set Word) (hi : #ι ≤ κ)
    (hu : ∀ i, #(U i) ≤ κ) : #(⋃ i, U i) ≤ κ := by
  exact (mk_iUnion_le U).trans ((mul_le_mul' hi (ciSup_le' hu)).trans_eq (mul_eq_self infκ))

private theorem remove_small {R S : Set Word} (hr : κ < #R) (hs : #S ≤ κ) :
    κ < #↥(R \ S) := by
  by_contra! h
  have hsub : R ⊆ (R \ S) ∪ S := by grind
  exact hr.not_ge ((mk_le_mk_of_subset hsub).trans
    ((mk_union_le _ _).trans ((add_le_add h hs).trans_eq (add_eq_self infκ))))

private def mark (n : ℕ) (v : Letter) : Letter := (Nat.pair n v.1 + 1, v.2)

private theorem mark_inj {i j : ℕ} {u v : Letter} (he : mark i u = mark j v) :
    i = j ∧ u = v := by
  have hp : Nat.pair i u.1 = Nat.pair j v.1 := Nat.succ.inj (congrArg Prod.fst he)
  have hp' := congrArg Nat.unpair hp
  rw [Nat.unpair_pair, Nat.unpair_pair] at hp'
  have hs := congrArg Prod.snd he
  exact ⟨congrArg Prod.fst hp', Prod.ext (congrArg Prod.snd hp') hs⟩

private def tag (x : Word) (n : ℕ) := ∃ i v, x i = mark n v
private def upper (x : Word) := ∃ n, ¬ tag x n

private def read (x : Word) (n : ℕ) : Letter := by
  classical
  exact if h : tag x n then
    (Nat.find_spec (show ∃ i, ∃ v, x i = mark n v from h)).choose else x 0

private theorem read_eq {x : Word} {n k : ℕ} {v : Letter} (he : x k = mark n v)
    (hprev : ∀ i < k, ∀ w, x i ≠ mark n w) : read x n = v := by
  classical
  have ht : tag x n := ⟨k, v, he⟩
  unfold read
  rw [dite_eq_left ht]
  have h : ∃ i, ∃ w, x i = mark n w := ht
  have hk : Nat.find h = k := by
    apply le_antisymm (Nat.find_min' h ⟨v, he⟩)
    by_contra! hlt
    obtain ⟨w, hw⟩ := Nat.find_spec h
    exact hprev _ hlt w hw
  have hv := (Nat.find_spec h).choose_spec
  exact (mark_inj (hv.symm.trans ((congrArg x hk).trans he))).2

private def decoded (d : Word) (i : ℕ) : Word := fun j ↦ read d (Nat.pair i j)

private def near (x : Word) (k : ℕ) (E : Set Word) (d : Word) : Prop :=
  ¬ upper d ∧ (∀ i < k, d i = x i) ∧ x ∈ range (decoded d) ∧ Disjoint (range (decoded d)) E

/-- The topology of the space of marked words, on the type of words: a set is open when every
incomplete word in it has a basic neighbourhood inside it. -/
@[instance_reducible] def space : TopologicalSpace Word where
  IsOpen U := ∀ x ∈ U, upper x → ∃ k E, E.Countable ∧ x ∉ E ∧ ∀ d, near x k E d → d ∈ U
  isOpen_univ x _ _ := ⟨0, ∅, countable_empty, notMem_empty _, fun _ _ ↦ trivial⟩
  isOpen_inter U V hu hv := by
    rintro x ⟨hx, hy⟩ h
    obtain ⟨k, E, he, hxe, hU⟩ := hu x hx h
    obtain ⟨l, F, hf, hxf, hV⟩ := hv x hy h
    refine ⟨max k l, E ∪ F, he.union hf, fun he ↦ he.elim hxe hxf, ?_⟩
    rintro d ⟨hd, ha, hr, hn⟩
    exact ⟨hU d ⟨hd, fun i hi ↦ ha i (hi.trans_le (le_max_left _ _)), hr,
        hn.mono_right subset_union_left⟩,
      hV d ⟨hd, fun i hi ↦ ha i (hi.trans_le (le_max_right _ _)), hr,
        hn.mono_right subset_union_right⟩⟩
  isOpen_sUnion S hS := by
    intro x hx h
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨k, E, he, hxe, hU⟩ := hS U hu x hxu h
    exact ⟨k, E, he, hxe, fun d hd ↦ mem_sUnion_of_mem (hU d hd) hu⟩

private theorem submetric : @SubmetrizableSpace Word space := by
  let _ : TopologicalSpace Letter := ⊥
  let _ : DiscreteTopology Letter := ⟨rfl⟩
  refine @SubmetrizableSpace.mk Word space
    ⟨(inferInstance : TopologicalSpace Word), ?_, inferInstance⟩
  intro U hu x hx _
  obtain ⟨s, V, hV, hs⟩ := isOpen_pi_iff.mp hu x hx
  obtain ⟨k, hk⟩ := s.finite_toSet.bddAbove
  refine ⟨k + 1, ∅, countable_empty, notMem_empty _, ?_⟩
  intro d hd
  apply hs
  intro i hi
  rw [hd.2.1 i (Nat.lt_succ_of_le (hk hi))]
  exact (hV i hi).2

/-- Enlarge C only by isolated words listing a member of C. At each point outside C,
we can exclude all those words by a single countable restriction. -/
private theorem separate (C K : Set Word) (hc : @IsClosed Word space C)
    (hk : @IsClosed Word space K) (hcount : C.Countable) (hdisj : Disjoint C K) :
    ∃ U V : Set Word, @IsOpen Word space U ∧ @IsOpen Word space V ∧
      C ⊆ U ∧ K ⊆ V ∧ Disjoint U V := by
  let : TopologicalSpace Word := space
  let U : Set Word := C ∪ {d | ¬ upper d ∧ d ∉ K ∧ (range (decoded d) ∩ C).Nonempty}
  refine ⟨U, Uᶜ, ?_, ?_, subset_union_left, ?_, disjoint_compl_right⟩
  · intro x hx hu
    have hxc : x ∈ C := hx.resolve_right fun h ↦ h.1 hu
    obtain ⟨k, E, he, hxe, hk'⟩ := hk.isOpen_compl x (disjoint_left.mp hdisj hxc) hu
    exact ⟨k, E, he, hxe, fun d hd ↦ Or.inr ⟨hd.1, hk' d hd, x, hd.2.2.1, hxc⟩⟩
  · intro x hx hu
    have hxc : x ∉ C := fun h ↦ hx (Or.inl h)
    obtain ⟨k, E, he, _, hc'⟩ := hc.isOpen_compl x hxc hu
    refine ⟨k, E ∪ C, he.union hcount, ?_, ?_⟩
    · exact fun h ↦ h.elim (by assumption) hxc
    · rintro d ⟨hd, ha, hr, hn⟩ (hdc | ⟨_, _, y, hy, hyc⟩)
      · exact hc' d ⟨hd, ha, hr, hn.mono_right subset_union_left⟩ hdc
      · exact disjoint_left.mp hn hy (Or.inr hyc)
  · rintro x hx (h | h)
    · exact disjoint_left.mp hdisj h hx
    · exact h.2.1 hx

private def starts (p : List Letter) (x : Word) := ∀ i (hi : i < p.length), x i = p[i]

private def pool (p : List Letter) : Set Word :=
  {x | starts p x ∧ ∀ i ≥ p.length, (x i).1 = 0}

/-- After a fixed prefix, arbitrary unmarked tails already give κ^ℵ₀ choices. -/
private theorem pool_large (p : List Letter) : κ < #(pool p) := by
  let f (g : ℕ → κ.ord.ToType) (i : ℕ) : Letter :=
    if h : i < p.length then p[i] else (0, g (i - p.length))
  have hf (g : ℕ → κ.ord.ToType) : f g ∈ pool p :=
    ⟨fun i hi ↦ by simp [f, hi], fun i hi ↦ by simp [f, not_lt.mpr hi]⟩
  let F (g : ℕ → κ.ord.ToType) : pool p := ⟨f g, hf g⟩
  have hinj : Injective F := by
    intro g h he
    funext i
    have eq : f g (p.length + i) = f h (p.length + i) :=
      congrFun (congrArg Subtype.val he) _
    simpa [f] using eq
  refine lt_of_lt_of_le ?_ (mk_le_of_injective hinj)
  rw [mk_arrow, mk_nat, mk_ord_toType]
  have h := lt_power_cof_ord infκ
  simpa only [κ, ord_aleph, Ordinal.cof_omega Ordinal.isSuccLimit_omega0,
    Ordinal.cof_omega0, lift_id] using h

private def bad (E : Word → Set Word) (R : Set Word) : Set Word :=
  {z | #↥{x ∈ R | z ∉ E x} ≤ κ}

/-- An uncountable list of bad words would give an uncountable forbidden set at one
point, since even ℵ₁ exceptional sets together have size at most κ. -/
private theorem bad_countable {E : Word → Set Word} (he : ∀ x, (E x).Countable)
    {R : Set Word} (hr : κ < #R) : (bad E R).Countable := by
  by_contra hn
  have hle : ℵ₁ ≤ #(bad E R) := aleph_one_le_iff.mpr
    (lt_of_not_ge (mt le_aleph0_iff_set_countable.mp hn))
  let I := (ℵ₁ : Cardinal.{0}).ord.ToType
  have hi : #I = ℵ₁ := mk_ord_toType _
  obtain ⟨e⟩ := (le_def I (bad E R)).mp (hi.le.trans hle)
  let S (i : I) := {x ∈ R | (e i).val ∉ E x}
  have hs := union_small S (hi.le.trans (aleph_one_le_iff.mpr uncountκ))
    (fun i ↦ (e i).property)
  obtain ⟨x, hx, hout⟩ := not_subset.mp (show ¬ R ⊆ ⋃ i, S i from
    fun h ↦ hr.not_ge ((mk_le_mk_of_subset h).trans hs))
  have hall (i : I) : (e i).val ∈ E x := by
    by_contra h
    exact hout (mem_iUnion.mpr ⟨i, hx, h⟩)
  let j (i : I) : E x := ⟨(e i).val, hall i⟩
  have hj : Injective j := by
    intro a b h
    have eq := congrArg Subtype.val h
    exact e.injective (Subtype.ext eq)
  exact aleph0_lt_aleph_one.not_ge
    (hi.ge.trans ((mk_le_of_injective hj).trans (le_aleph0_iff_set_countable.mpr (he x))))

private def compatible (E : Word → Set Word) (x y : Word) := x ∉ E y ∧ y ∉ E x

private def viable (E : Word → Set Word) (n : ℕ) (r : ℕ → Word) (p : List Letter) :=
  {x ∈ pool p | ∀ i < n, compatible E x (r i)}

private structure Stage (E : Word → Set Word) (n : ℕ) where
  p : List Letter
  r : ℕ → Word
  large : ∀ q, κ < #(viable E n r q)

/-- There are at most κ prefixes. Avoid their bad words simultaneously, then
remove the chosen word's countable exclusion list from each remaining pool. -/
private theorem pick {E : Word → Set Word} (he : ∀ x, (E x).Countable)
    {n : ℕ} (s : Stage E n) :
    ∃ x ∈ viable E n s.r s.p, ∀ q, κ < #(viable E (n + 1) (update s.r n x) q) := by
  let B (q : List Letter) := bad E (viable E n s.r q)
  have hp : #(List Letter) ≤ κ := by
    apply (mk_list_le_max _).trans
    refine max_le infκ ?_
    rw [Letter, mk_prod, mk_nat, mk_ord_toType, lift_id, lift_id]
    exact (mul_le_mul' infκ le_rfl).trans_eq (mul_eq_self infκ)
  have hb := union_small B hp fun q ↦
    (le_aleph0_iff_set_countable.mpr (bad_countable he (s.large q))).trans infκ
  obtain ⟨x, hx, hout⟩ := not_subset.mp (show ¬ viable E n s.r s.p ⊆ ⋃ q, B q from
    fun h ↦ (s.large _).not_ge ((mk_le_mk_of_subset h).trans hb))
  refine ⟨x, hx, fun q ↦ ?_⟩
  have hq : κ < #↥{y ∈ viable E n s.r q | x ∉ E y} :=
    lt_of_not_ge fun h ↦ hout (mem_iUnion.mpr ⟨q, h⟩)
  apply lt_of_lt_of_le (remove_small hq ((le_aleph0_iff_set_countable.mpr (he x)).trans infκ))
  apply mk_le_mk_of_subset
  rintro y ⟨⟨⟨hy, ha⟩, hxy⟩, hyx⟩
  refine ⟨hy, fun i hi ↦ ?_⟩
  rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with hl | rfl
  · rw [update_of_ne hl.ne]
    exact ha i hl
  · rw [update_self]
    exact ⟨hyx, hxy⟩

private def put (x : Word) (k n : ℕ) (v : Letter) :=
  List.ofFn fun i : Fin (k + 1) ↦ if i.val < k then x i else mark n v

private theorem put_length (x : Word) (k n : ℕ) (v : Letter) :
    (put x k n v).length = k + 1 := List.length_ofFn

private theorem put_spec {x : Word} {k n : ℕ} {v : Letter} {z : Word}
    (h : starts (put x k n v) z) :
    (∀ i < k, z i = x i) ∧ z k = mark n v := by
  constructor
  · intro i hi
    have hi' : i < (put x k n v).length := by rw [put_length]; omega
    simpa only [put, List.getElem_ofFn, ite_eq_left hi] using h i hi'
  · have hk : k < (put x k n v).length := by rw [put_length]; omega
    simpa only [put, List.getElem_ofFn, lt_self_iff_false, ite_false] using h k hk

private theorem exists_choices (L : Word → ℕ) (E : Word → Set Word)
    (he : ∀ x, (E x).Countable) (hx : ∀ x, x ∉ E x) :
    ∃ (x : ℕ → Word) (d : Word), ¬ upper d ∧
      (∀ n, ¬ tag (x n) n ∧ (∀ i < n, tag (x n) i)) ∧
      (∀ n, near (x n) (L (x n)) (E (x n)) d) := by
  classical
  have : Nonempty κ.ord.ToType := mk_ne_zero_iff.mp (by
    rw [mk_ord_toType]
    exact (aleph0_pos.trans_le infκ).ne')
  let init : Stage E 0 :=
    ⟨[], fun _ _ ↦ (0, Classical.arbitrary _), fun q ↦
      (pool_large q).trans_le (mk_le_mk_of_subset fun _ h ↦ ⟨h, by simp⟩)⟩
  let xOf {n} (s : Stage E n) := (pick he s).choose
  let kOf {n} (s : Stage E n) := max s.p.length (L (xOf s))
  -- Agree with the chosen word through the required prefix. Then write the next
  -- payload, which depends only on a word that has already been chosen.
  let next {n} (s : Stage E n) : Stage E (n + 1) :=
    let r := update s.r n (xOf s)
    ⟨put (xOf s) (kOf s) n (r (Nat.unpair n).1 (Nat.unpair n).2), r,
      (pick he s).choose_spec.2⟩
  let s (n : ℕ) : Stage E n := Nat.rec init (fun _ ↦ next) n
  let x (n : ℕ) := xOf (s n)
  let k (n : ℕ) := kOf (s n)
  have hpool (n : ℕ) : x n ∈ pool (s n).p := (pick he (s n)).choose_spec.1.1
  have hupdate (n : ℕ) : (s (n + 1)).r = update (s n).r n (x n) := rfl
  have hprior (i n : ℕ) (hi : i < n) : (s n).r i = x i := by
    induction n with
    | zero => omega
    | succ n ih =>
      rw [hupdate]
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with hl | rfl
      · rw [update_of_ne hl.ne, ih hl]
      · rw [update_self]
  have haway (i n : ℕ) (hi : i < n) : compatible E (x n) (x i) := by
    rw [← hprior i n hi]
    exact (pick he (s n)).choose_spec.1.2 i hi
  have hfree (n i : ℕ) : x i ∉ E (x n) := by
    rcases lt_trichotomy i n with h | rfl | h
    · exact (haway i n h).2
    · exact hx _
    · exact (haway n i h).1
  have hlen (n : ℕ) : (s (n + 1)).p.length = k n + 1 := put_length _ _ _ _
  have hle (n : ℕ) : (s n).p.length ≤ k n := le_max_left _ _
  have hgrow : StrictMono k := strictMono_nat_of_lt_succ (fun n ↦ by
    have h := hle (n + 1)
    rw [hlen] at h
    exact h)
  have hstep (n : ℕ) : (∀ i < k n, x (n + 1) i = x n i) ∧
      x (n + 1) (k n) = mark n (x (Nat.unpair n).1 (Nat.unpair n).2) := by
    have hu : (Nat.unpair n).1 ≤ n := by
      simpa using Nat.left_le_pair (Nat.unpair n).1 (Nat.unpair n).2
    rw [← hprior (Nat.unpair n).1 (n + 1) (Nat.lt_succ_of_le hu)]
    exact put_spec (x := x n) (k := k n) (hpool (n + 1)).1
  -- The chosen word has no markers beyond those already written into the prefix.
  have hno (n : ℕ) : ∀ m ≥ n, ¬ tag (x n) m := by
    induction n with
    | zero =>
      rintro m _ ⟨i, v, hv⟩
      have h := (hpool 0).2 i (Nat.zero_le _)
      rw [hv] at h
      exact Nat.succ_ne_zero _ h
    | succ n ih =>
      rintro m hm ⟨i, v, hv⟩
      rcases lt_trichotomy i (k n) with hl | rfl | hg
      · exact ih m (by omega) ⟨i, v, ((hstep n).1 i hl).symm.trans hv⟩
      · have heq := (mark_inj ((hstep n).2.symm.trans hv)).1
        omega
      · have h := (hpool (n + 1)).2 i (by rw [hlen]; omega)
        rw [hv] at h
        exact Nat.succ_ne_zero _ h
  have hagree (m n : ℕ) (hm : m ≤ n) (i : ℕ) (hi : i < k m) : x n i = x m i := by
    induction n, hm using Nat.le_induction with
    | base => rfl
    | succ n hn ih => exact ((hstep n).1 i (hi.trans_le (hgrow.monotone hn))).trans ih
  -- Every position i has stabilized by stage i + 1.
  let d : Word := fun i ↦ x (i + 1) i
  have hd (n i : ℕ) (hi : i < k n) : d i = x n i := by
    have hi' := (Nat.lt_succ_self i).trans_le (hgrow.id_le (i + 1))
    rcases le_total n (i + 1) with h | h
    · exact hagree n _ h i hi
    · exact (hagree _ n h i hi').symm
  have hmark (n : ℕ) : d (k n) = mark n (x (Nat.unpair n).1 (Nat.unpair n).2) :=
    (hd (n + 1) _ (hgrow (Nat.lt_succ_self n))).trans (hstep n).2
  have hread (n : ℕ) : read d n = x (Nat.unpair n).1 (Nat.unpair n).2 := by
    apply read_eq (hmark n)
    intro i hi v hv
    exact hno n n le_rfl ⟨i, v, (hd n i hi).symm.trans hv⟩
  have hdecode : decoded d = x := by
    funext i j
    simpa only [Nat.unpair_pair, decoded] using hread (Nat.pair i j)
  have hd' : ¬ upper d := by
    rintro ⟨n, hn⟩
    exact hn ⟨k n, _, hmark n⟩
  refine ⟨x, d, hd', ?_, ?_⟩
  · intro n
    refine ⟨hno n n le_rfl, fun i hi ↦ ⟨k i, x (Nat.unpair i).1 (Nat.unpair i).2, ?_⟩⟩
    exact (hd n _ (hgrow hi)).symm.trans (hmark i)
  · intro n
    have hl : L (x n) ≤ k n := le_max_right _ _
    refine ⟨hd', fun i hi ↦ hd n i (hi.trans_le hl), ?_, ?_⟩
    · rw [hdecode]
      exact mem_range_self _
    · rw [hdecode]
      exact disjoint_left.mpr (by rintro _ ⟨i, rfl⟩; exact hfree n i)

private theorem fails : ¬ @CountablyMetacompactSpace Word space := by
  classical
  let : TopologicalSpace Word := space
  intro h
  let F (n : ℕ) : Set Word := {x | upper x ∧ ∀ i < n, tag x i}
  have hc (n : ℕ) : IsClosed (F n) := by
    apply isOpen_compl_iff.mp
    intro x _ _
    exact ⟨0, ∅, countable_empty, notMem_empty _, fun d hd hmem ↦ hd.1 hmem.1⟩
  have hm : Antitone F := fun _ _ h _ hx ↦
    ⟨hx.1, fun i hi ↦ hx.2 i (hi.trans_le h)⟩
  have hn : ⋂ n, F n = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨n, hh⟩ := (mem_iInter.mp hx 0).1
    exact hh ((mem_iInter.mp hx (n + 1)).2 n (Nat.lt_succ_self _))
  obtain ⟨U, ho, hsub, hempty⟩ := exists_open_supersets_of_countablyMetacompactSpace F hc hm hn
  have hex (x : Word) : ∃ k E, (E : Set Word).Countable ∧ x ∉ E ∧
      ∀ n, x ∈ F n → ¬ tag x n → ∀ d, near x k E d → d ∈ U n := by
    by_cases hx : upper x
    · have h' : ∃ n, ¬ tag x n := hx
      let j := Nat.find h'
      have hj : x ∈ F j :=
        ⟨hx, fun i hi ↦ by_contra fun hi' ↦ (Nat.find_min h' hi) hi'⟩
      obtain ⟨k, E, he, hxe, hh⟩ := ho j x (hsub j hj) hx
      refine ⟨k, E, he, hxe, ?_⟩
      intro n hxn hn
      have heq : j = n := le_antisymm (Nat.find_min' h' hn)
        (le_of_not_gt fun h ↦ Nat.find_spec h' (hxn.2 j h))
      exact heq ▸ hh
    · exact ⟨0, ∅, countable_empty, notMem_empty _, fun _ h ↦ absurd h.1 hx⟩
  choose L E he hx hu using hex
  obtain ⟨x, d, _, hlevel, hnear⟩ := exists_choices L E he hx
  have hd : d ∈ ⋂ n, U n := by
    refine mem_iInter.mpr fun n ↦ ?_
    have hl := hlevel n
    exact hu (x n) n ⟨⟨n, hl.1⟩, hl.2⟩ hl.1 d (hnear n)
  exact notMem_empty d (hempty ▸ hd)

end MarkedWordSpace

/-- The space of marked words: infinite words `ℕ → ℕ × κ` on an alphabet of size `κ = ℵ_ω`.
A word in which every tag `n` occurs as a marker is isolated; every other word `x` has as basic
neighbourhoods the sets consisting of `x` and the isolated words that agree with `x` on a given
finite prefix, list `x` among their decoded words, and list no word of a given countable set
avoiding `x`. It is submetrizable and pseudonormal but not countably metacompact. -/
@[expose] def MarkedWordSpace : Type := MarkedWordSpace.Word

namespace MarkedWordSpace

instance : TopologicalSpace MarkedWordSpace := space

/-- The space of marked words is submetrizable: its topology refines the product topology of
`ℕ → ℕ × κ` with the discrete alphabet. -/
instance instSubmetrizableSpace : SubmetrizableSpace MarkedWordSpace := submetric

/-- The space of marked words is pseudonormal: a countable closed set and a disjoint closed set
have disjoint neighbourhoods. -/
instance instPseudonormalSpace : PseudonormalSpace MarkedWordSpace :=
  ⟨@fun s t hs hsc htc hd ↦ separate s t hsc htc hs hd⟩

/-- The space of marked words is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace MarkedWordSpace := fails

end TopologyByExample.MarkedWordSpace

end

end _Consolidated_015

-- Source: TopologyByExample.Spaces.OscillatoryGraph
section _Consolidated_016

/-!
# A connected punctiform Polish graph

The sum of positive summable rational oscillations has a connected Gδ graph
in the plane. Every compact connected subset is a singleton. Projection to
the real line is a continuous bijection, and every point is a cut point.
The graph is not biconnected: its portions over disjoint open intervals
are disjoint nontrivial connected subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OscillatoryGraph

/-- The graph of the uniformly convergent series of rational oscillations. -/
def graph : Set (ℝ × ℝ) := univ.graphOn oscillation

/-- The oscillatory graph with its subspace topology in the plane. -/
abbrev Space := graph

/-- The graph point with specified horizontal coordinate. -/
def point (x : ℝ) : Space := ⟨(x, oscillation x), ⟨x, mem_univ x, rfl⟩⟩

/-- Horizontal projection from the graph to the real line. -/
def projection (p : Space) : ℝ := p.val.1

/-- The value of a graph point at its horizontal coordinate. -/
theorem point_projection (p : Space) : point (projection p) = p := by
  apply Subtype.ext
  exact Prod.ext rfl (mem_graphOn.mp p.property).2

/-- Projection recovers the coordinate used to form a graph point. -/
@[simp] theorem projection_point (x : ℝ) : projection (point x) = x := rfl

/-- Projection is continuous. -/
@[continuity, fun_prop] theorem continuous_projection : Continuous projection :=
  continuous_fst.comp continuous_subtypeVal

/-- Projection is injective. -/
theorem projection_injective : Function.Injective projection := by
  intro p q h
  rw [← point_projection p, ← point_projection q, h]

/-- Projection is surjective onto the whole real line. -/
theorem projection_surjective : Function.Surjective projection := fun x ↦ ⟨point x, rfl⟩

/-- The graph is a Gδ subset of the plane. -/
theorem isGδ_graph : IsGδ graph :=
  isGδ_graph_of_countable_discontinuities oscillation rational
    (fun _ hx ↦ continuousAt_oscillation hx)

instance : PolishSpace Space := isGδ_graph.polishSpace

instance : Nonempty Space := ⟨point 0⟩

instance : Nontrivial Space := by
  refine ⟨point 0, point 1, ?_⟩
  intro h
  have : (0 : ℝ) = 1 := congrArg projection h
  norm_num at this

/-- The graph over any open connected real set is preconnected. -/
theorem isPreconnected_graphOn {s : Set ℝ} (hs : IsOpen s) (hc : IsPreconnected s) :
    IsPreconnected (s.graphOn oscillation) :=
  isPreconnected_graphOn_of_countable_discontinuities oscillation rational
    (fun _ hx ↦ continuousAt_oscillation hx) left_approach right_approach hs hc

/-- The whole oscillatory graph is connected. -/
theorem isConnected_graph : IsConnected graph :=
  ⟨⟨(0, oscillation 0), (point 0).property⟩, isPreconnected_graphOn isOpen_univ isPreconnected_univ⟩

instance : ConnectedSpace Space := isConnected_iff_connectedSpace.mp isConnected_graph

/-- Open connected horizontal intervals give preconnected subsets of the graph. -/
theorem isPreconnected_preimage_projection {s : Set ℝ} (hs : IsOpen s)
    (hc : IsPreconnected s) : IsPreconnected (projection ⁻¹' s) := by
  apply IsInducing.subtypeVal.isPreconnected_image.mp
  have he : Subtype.val '' (projection ⁻¹' s) = s.graphOn oscillation := by
    ext p
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact mem_graphOn.mpr ⟨hz, (mem_graphOn.mp z.property).2⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨point x, hx, rfl⟩
  rw [he]
  exact isPreconnected_graphOn hs hc

/-- No nondegenerate compact connected subset of the plane lies in the graph. -/
theorem subsingleton_of_isCompact_of_isPreconnected_subset_graph {K : Set (ℝ × ℝ)}
    (hK : IsCompact K) (hKc : IsPreconnected K) (hKG : K ⊆ graph) : K.Subsingleton := by
  have hfc := continuousOn_projection_of_isCompact_graph hK hKG
  have hIc := hKc.image Prod.fst continuous_fst.continuousOn
  have hno {a b : ℝ × ℝ} (ha : a ∈ K) (hb : b ∈ K) (hab : a.1 < b.1) : False := by
    obtain ⟨r, har, hrb⟩ := exists_rat_btwn hab
    obtain ⟨n, hn⟩ := rational_surjective r
    have hI : Ioo a.1 b.1 ⊆ Prod.fst '' K :=
      Ioo_subset_Icc_self.trans (hIc.Icc_subset (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))
    have hcn : ContinuousAt oscillation (rational n) :=
      ((hfc.mono hI) (rational n) (by simpa [hn] using And.intro har hrb)).continuousAt
        (isOpen_Ioo.mem_nhds (by simpa [hn] using And.intro har hrb))
    exact not_continuousAt_oscillation_pole n hcn
  intro a ha b hb
  have hab : a.1 = b.1 := le_antisymm
    (not_lt.mp (fun h ↦ hno hb ha h)) (not_lt.mp (fun h ↦ hno ha hb h))
  apply Prod.ext hab
  exact ((mem_graphOn.mp (hKG ha)).2.symm.trans (congrArg oscillation hab)).trans
    (mem_graphOn.mp (hKG hb)).2

/-- Every compact connected subset of the oscillatory graph is a singleton or empty. -/
theorem subsingleton_of_isCompact_of_isPreconnected {K : Set Space} (hK : IsCompact K)
    (hKc : IsPreconnected K) : K.Subsingleton := by
  have hs := subsingleton_of_isCompact_of_isPreconnected_subset_graph
    (hK.image continuous_subtypeVal) (hKc.image Subtype.val continuous_subtypeVal.continuousOn)
    (fun z hz ↦ by obtain ⟨p, _, rfl⟩ := hz; exact p.property)
  intro a ha b hb
  exact Subtype.ext (hs (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))

/-- Every compact subset of the oscillatory graph is totally disconnected. -/
theorem isTotallyDisconnected_of_isCompact {K : Set Space} (hK : IsCompact K) :
    IsTotallyDisconnected K := by
  intro s hsK hsc x hx y hy
  have hclK : closure s ⊆ K := closure_minimal hsK hK.isClosed
  have hclCompact : IsCompact (closure s) := hK.of_isClosed_subset isClosed_closure hclK
  exact subsingleton_of_isCompact_of_isPreconnected hclCompact hsc.closure
    (subset_closure hx) (subset_closure hy)

instance : TotallyPathDisconnectedSpace Space where
  eq_of_joined x y h := by
    obtain ⟨p⟩ := h
    have hs := subsingleton_of_isCompact_of_isPreconnected
      (isCompact_range p.continuous) (isPreconnected_range p.continuous)
    simpa using hs (mem_range_self (0 : unitInterval)) (mem_range_self (1 : unitInterval))

/-- Deleting any graph point disconnects the graph. -/
theorem not_isPreconnected_compl_singleton (p : Space) :
    ¬IsPreconnected ({p}ᶜ : Set Space) := by
  intro hc
  have hi := hc.image projection continuous_projection.continuousOn
  have hm : point (projection p - 1) ∈ ({p}ᶜ : Set Space) := by
    intro h
    have he := congrArg projection h
    simp only [projection_point] at he
    linarith
  have hp : point (projection p + 1) ∈ ({p}ᶜ : Set Space) := by
    intro h
    have he := congrArg projection h
    simp only [projection_point] at he
    linarith
  have hmem : projection p ∈ projection '' ({p}ᶜ : Set Space) :=
    hi.Icc_subset (mem_image_of_mem _ hm) (mem_image_of_mem _ hp) (by
      simp only [projection_point, mem_Icc]
      constructor <;> linarith)
  obtain ⟨z, hz, hzp⟩ := hmem
  exact hz (projection_injective hzp)

/-- Two disjoint open half-graphs witness failure of biconnectedness. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace Space := by
  intro hb
  let : BiconnectedSpace Space := hb
  let A : Set Space := projection ⁻¹' Iio 0
  let B : Set Space := projection ⁻¹' Ioi 0
  have hA : IsPreconnected A := isPreconnected_preimage_projection isOpen_Iio isPreconnected_Iio
  have hB : IsPreconnected B := isPreconnected_preimage_projection isOpen_Ioi isPreconnected_Ioi
  have hd : Disjoint A B := by
    apply disjoint_left.mpr
    intro x hxA hxB
    exact (lt_asymm hxA hxB)
  rcases BiconnectedSpace.subsingleton_or_subsingleton hA hB hd with ha | hb
  · have he := ha (x := point (-1)) (by norm_num [A]) (y := point (-2)) (by norm_num [A])
    have := congrArg projection he
    norm_num at this
  · have he := hb (x := point 1) (by norm_num [B]) (y := point 2) (by norm_num [B])
    have := congrArg projection he
    norm_num at this

/-- The countable set of graph points above the rational poles. -/
def poleSet : Set Space := range (fun n ↦ point (rational n))

/-- There are only countably many rational-pole graph points. -/
theorem countable_poleSet : poleSet.Countable := countable_range _

/-- Removing the graph points above all rational poles leaves a totally disconnected space. -/
theorem isTotallyDisconnected_compl_poleSet : IsTotallyDisconnected poleSetᶜ := by
  intro s hs hc x hx y hy
  have hi := hc.image projection continuous_projection.continuousOn
  have hno {a b : Space} (ha : a ∈ s) (hb : b ∈ s)
      (hab : projection a < projection b) : False := by
    obtain ⟨r, har, hrb⟩ := exists_rat_btwn hab
    obtain ⟨n, hn⟩ := rational_surjective r
    have hmem : rational n ∈ projection '' s :=
      hi.Icc_subset (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
        (by simpa [hn] using And.intro har.le hrb.le)
    obtain ⟨z, hz, he⟩ := hmem
    apply hs hz
    refine ⟨n, projection_injective ?_⟩
    simpa only [projection_point] using he.symm
  apply projection_injective
  exact le_antisymm (not_lt.mp (fun h ↦ hno hy hx h))
    (not_lt.mp (fun h ↦ hno hx hy h))

/-- The graph has a countable dispersion set despite not being biconnected. -/
theorem exists_countable_dispersion_set :
    ∃ D : Set Space, D.Countable ∧ IsTotallyDisconnected Dᶜ :=
  ⟨poleSet, countable_poleSet, isTotallyDisconnected_compl_poleSet⟩

instance : HasCountableDispersionSet Space := ⟨exists_countable_dispersion_set⟩

/-- The oscillatory graph has more than one point. -/
theorem not_subsingleton : ¬Subsingleton Space := by
  intro h
  have he := congrArg projection (h.elim (point 0) (point 1))
  norm_num at he

/-- Projection is a continuous bijection from the oscillatory graph onto the real line. -/
theorem continuous_bijective_projection :
    Continuous projection ∧ Function.Bijective projection :=
  ⟨continuous_projection, projection_injective, projection_surjective⟩

/-- The unbounded continuous first projection witnesses failure of pseudocompactness. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace Space := by
  intro ⟨h⟩
  obtain ⟨⟨b, hb⟩, -⟩ := h ⟨projection, continuous_projection⟩
  have : b + 1 ≤ b := hb ⟨point (b + 1), rfl⟩
  linarith

/-- The continuity points of the sum are exactly the points outside the rational enumeration. -/
theorem continuousAt_oscillation_iff (x : ℝ) :
    ContinuousAt oscillation x ↔ ∀ n, x ≠ rational n := by
  constructor
  · intro h n he
    exact not_continuousAt_oscillation_pole n (he ▸ h)
  · exact continuousAt_oscillation

/-- Every graph point is approached from both horizontal directions by graph points. -/
theorem bilateral_approach (x : ℝ) :
    (∃ u : ℕ → ℝ, (∀ n, u n < x) ∧ Tendsto u atTop (𝓝 x) ∧
      Tendsto (fun n ↦ oscillation (u n)) atTop (𝓝 (oscillation x))) ∧
    (∃ v : ℕ → ℝ, (∀ n, x < v n) ∧ Tendsto v atTop (𝓝 x) ∧
      Tendsto (fun n ↦ oscillation (v n)) atTop (𝓝 (oscillation x))) :=
  ⟨left_approach x, right_approach x⟩

end TopologyByExample.OscillatoryGraph

end

end _Consolidated_016
