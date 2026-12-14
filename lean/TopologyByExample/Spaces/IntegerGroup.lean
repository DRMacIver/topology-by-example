/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Finsupp.Lex
public import Mathlib.Topology.Algebra.Order.Group
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A meagre linearly ordered group that is a Lindelöf P-space

Take the finitely supported integer functions on the countable ordinals, ordered by
their first differing coordinate. A neighbourhood of a point prescribes its values
on a countable initial segment. This makes the group a P-space. It is meagre because
any bound on the coefficients can be exceeded beyond that segment. Lindelöfness follows
by induction on support size, branching over just the prescribed coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IntegerGroup

/-- The direct sum of `ω₁` copies of the integers with lexicographic order topology. -/
def Space : Type := Lex (OmegaOne →₀ ℤ)

instance : AddCommGroup Space := inferInstanceAs (AddCommGroup (Lex (OmegaOne →₀ ℤ)))

instance : LinearOrder Space := inferInstanceAs (LinearOrder (Lex (OmegaOne →₀ ℤ)))

instance : IsOrderedAddMonoid Space :=
  inferInstanceAs (IsOrderedAddMonoid (Lex (OmegaOne →₀ ℤ)))

instance : Nontrivial Space := inferInstanceAs (Nontrivial (Lex (OmegaOne →₀ ℤ)))

instance : TopologicalSpace Space := Preorder.topology Space

instance : OrderTopology Space := ⟨rfl⟩

/-- The space has the topology of its lexicographic linear order. -/
theorem linearlyOrderable :
    ∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

instance : AdmitsTopologicalGroupStructure Space :=
  ⟨inferInstanceAs (Group (Multiplicative Space)),
    inferInstanceAs (IsTopologicalGroup (Multiplicative Space))⟩

/-- A point viewed as a finitely supported function. -/
def coeff (x : Space) : OmegaOne →₀ ℤ := ofLex x

/-- A finitely supported function viewed as a point. -/
def point (t : OmegaOne →₀ ℤ) : Space := toLex t

/-- Two points are compared at the first coordinate where they differ. -/
theorem lt_iff {x y : Space} :
    x < y ↔ ∃ i, (∀ j < i, coeff x j = coeff y j) ∧ coeff x i < coeff y i :=
  Iff.rfl

/-- The points agreeing with `x` through the coordinate `b`. -/
def cylinder (x : Space) (b : OmegaOne) : Set Space :=
  {y | ∀ i ≤ b, coeff y i = coeff x i}

/-- Fixing a sufficiently long initial segment confines a point to a given neighbourhood. -/
theorem exists_cylinder_subset {x : Space} {U : Set Space} (hU : U ∈ 𝓝 x) :
    ∃ b : OmegaOne, cylinder x b ⊆ U := by
  obtain ⟨l, u, ⟨hl, hu⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hU
  obtain ⟨i, hi, hi'⟩ := lt_iff.mp hl
  obtain ⟨j, hj, hj'⟩ := lt_iff.mp hu
  refine ⟨max i j, fun y hy ↦ hsub ⟨lt_iff.mpr ⟨i, ?_, ?_⟩, lt_iff.mpr ⟨j, ?_, ?_⟩⟩⟩
  · exact fun k hk ↦ (hi k hk).trans (hy k (hk.le.trans (le_max_left _ _))).symm
  · rwa [hy i (le_max_left _ _)]
  · exact fun k hk ↦ (hy k (hk.le.trans (le_max_right _ _))).trans (hj k hk)
  · rwa [hy j (le_max_right _ _)]

/-- If both ends of an interval agree up to `b`, then so does every point in it. -/
private theorem between {l y u : Space} {b : OmegaOne} (hl : l < y) (hu : y < u)
    (h : ∀ i ≤ b, coeff l i = coeff u i) : ∀ i ≤ b, coeff y i = coeff l i := by
  obtain ⟨j, hj, hj'⟩ := lt_iff.mp hl
  obtain ⟨k, hk, hk'⟩ := lt_iff.mp hu
  suffices b < j from fun i hi ↦ (hj i (hi.trans_lt this)).symm
  by_contra! hbj
  rcases lt_trichotomy j k with hjk | he | hkj
  · exact hj'.ne ((h _ hbj).trans (hk j hjk).symm)
  · subst k
    exact (hj'.trans hk').ne (h _ hbj)
  · exact hk'.ne ((hj k hkj).symm.trans (h _ (hkj.le.trans hbj)))

/-- Change a coordinate beyond the prescribed segment in both directions to find a
small open interval. -/
theorem cylinder_mem_nhds (x : Space) (b : OmegaOne) : cylinder x b ∈ 𝓝 x := by
  obtain ⟨i, hi⟩ := exists_gt b
  let y (z : ℤ) := point ((coeff x).update i (coeff x i + z))
  have h (z : ℤ) (j : OmegaOne) (hj : j < i) : coeff (y z) j = coeff x j := by
    simp [y, point, coeff, Finsupp.update_apply, hj.ne]
  have he (z : ℤ) : coeff (y z) i = coeff x i + z := by
    simp [y, point, coeff, Finsupp.update_apply]
  have hl : y (-1) < x := lt_iff.mpr ⟨i, h (-1), by rw [he]; omega⟩
  have hu : x < y 1 := lt_iff.mpr ⟨i, fun j hj ↦ (h 1 j hj).symm, by rw [he]; omega⟩
  refine Filter.mem_of_superset (Ioo_mem_nhds hl hu) ?_
  intro z hz j hj
  have hagree : ∀ k ≤ b, coeff (y (-1)) k = coeff (y 1) k :=
    fun k hk ↦ (h _ k (hk.trans_lt hi)).trans (h _ k (hk.trans_lt hi)).symm
  exact (between hz.1 hz.2 hagree j hj).trans (h _ j (hj.trans_lt hi))

instance : PSpace Space where
  isOpen_of_isGδ U hU := by
    obtain ⟨V, ho, rfl⟩ := hU.eq_iInter_nat
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    choose b hb using fun n ↦ exists_cylinder_subset ((ho n).mem_nhds (mem_iInter.mp hx n))
    obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
    refine Filter.mem_of_superset (cylinder_mem_nhds x c) fun y hy ↦ mem_iInter.mpr ?_
    exact fun n ↦ hb n (fun i hi ↦ hy i (hi.trans (hc (mem_range_self n))))

/-- A fixed upper bound on the coefficients defines a closed nowhere dense set. -/
theorem isNowhereDense_bounded (n : ℕ) : IsNowhereDense {x | ∀ i, coeff x i ≤ (n : ℤ)} := by
  have hclosed : IsClosed {x | ∀ i, coeff x i ≤ (n : ℤ)} := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hx
    obtain ⟨i, hi⟩ := not_forall.mp hx
    refine Filter.mem_of_superset (cylinder_mem_nhds x i) fun y hy h ↦ hi ?_
    rw [← hy i le_rfl]
    exact h i
  apply hclosed.isNowhereDense_iff.mpr
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨b, hb⟩ := exists_cylinder_subset (mem_interior_iff_mem_nhds.mp hx)
  obtain ⟨i, hi⟩ := exists_gt b
  let y := point ((coeff x).update i ((n : ℤ) + 1))
  have hy : y ∈ cylinder x b := by
    intro j hj
    simp [y, point, coeff, Finsupp.update_apply, (hj.trans_lt hi).ne]
  have hy' := hb hy i
  simp [y, point, coeff, Finsupp.update_apply] at hy'

/-- Each point has finite support and hence bounded coefficients. -/
theorem isMeagre_univ : IsMeagre (univ : Set Space) := by
  have he : (⋃ n : ℕ, {x | ∀ i, coeff x i ≤ (n : ℤ)}) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨z, hz⟩ := ((coeff x).support.finite_toSet.image (coeff x)).bddAbove
    obtain ⟨n, hn⟩ := exists_nat_ge z
    refine mem_iUnion.mpr ⟨n, fun i ↦ ?_⟩
    by_cases hi : coeff x i = 0
    · rw [hi]
      exact Int.natCast_nonneg _
    exact (hz (mem_image_of_mem _ (Finsupp.mem_support_iff.mpr hi))).trans hn
  rw [← he]
  exact isMeagre_iUnion fun n ↦ (isNowhereDense_bounded n).isMeagre

/-- The group is of first category. -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set Space) :=
  fun h ↦ h isMeagre_univ

/-- A nonempty meagre space fails the Baire property. -/
theorem not_baireSpace : ¬BaireSpace Space :=
  fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty isMeagre_univ

/-- The order has no isolated points, so the topology cannot be discrete. -/
theorem not_discreteTopology : ¬DiscreteTopology Space :=
  fun _ ↦ not_baireSpace inferInstance

/-- Cover perturbations on at most `n` coordinates using countably many members of an
open cover. Outside a neighbourhood of the centre one of the prescribed coordinates must
change. Choose this coordinate and its new value, then apply the induction hypothesis. -/
private theorem countable_subcover {ι : Type} (U : ι → Set Space) (ho : ∀ i, IsOpen (U i))
    (hcov : univ ⊆ ⋃ i, U i) (n : ℕ) (x : Space) :
    ∃ s : Set ι, s.Countable ∧ ∀ t : OmegaOne →₀ ℤ, t.support.card ≤ n →
      ∃ i ∈ s, x + point t ∈ U i := by
  induction n generalizing x with
  | zero =>
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ x))
    refine ⟨{i}, countable_singleton _, fun t ht ↦ ⟨i, rfl, ?_⟩⟩
    have he : t = 0 :=
      Finsupp.support_eq_empty.mp (Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero ht))
    rw [he, show point 0 = 0 from rfl, add_zero]
    exact hi
  | succ n ih =>
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ x))
    obtain ⟨b, hb⟩ := exists_cylinder_subset ((ho i).mem_nhds hi)
    have : Countable (Iic b) := (OmegaOne.countable_Iic b).to_subtype
    choose s hs h using fun a : Iic b × ℤ ↦ ih (x + point (Finsupp.single a.1.val a.2))
    refine ⟨insert i (⋃ a, s a), (countable_iUnion hs).insert i, fun t ht ↦ ?_⟩
    by_cases hchange : ∃ j ≤ b, t j ≠ 0
    · obtain ⟨j, hj, hne⟩ := hchange
      let a : Iic b × ℤ := (⟨j, hj⟩, t j)
      have hsmall : (t.erase j).support.card ≤ n := by
        rw [Finsupp.support_erase, Finset.card_erase_of_mem (Finsupp.mem_support_iff.mpr hne)]
        omega
      obtain ⟨k, hk, hmem⟩ := h a (t.erase j) hsmall
      refine ⟨k, mem_insert_of_mem i (mem_iUnion.mpr ⟨a, hk⟩), ?_⟩
      rw [add_assoc] at hmem
      change x + point (Finsupp.single j (t j) + t.erase j) ∈ U k at hmem
      rwa [Finsupp.single_add_erase] at hmem
    · refine ⟨i, mem_insert _ _, hb ?_⟩
      intro j hj
      have he : t j = 0 := by_contra fun h ↦ hchange ⟨j, hj, h⟩
      change coeff x j + t j = coeff x j
      rw [he, add_zero]

instance : LindelofSpace Space := by
  refine ⟨isLindelof_iff_countable_subcover.mpr ?_⟩
  intro ι U ho hcov
  choose s hs h using fun n ↦ countable_subcover U ho hcov n 0
  refine ⟨⋃ n, s n, countable_iUnion hs, fun x _ ↦ ?_⟩
  obtain ⟨i, hi, hx⟩ := h _ (coeff x) le_rfl
  rw [zero_add] at hx
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion.mpr ⟨_, hi⟩, hx⟩

end TopologyByExample.IntegerGroup
