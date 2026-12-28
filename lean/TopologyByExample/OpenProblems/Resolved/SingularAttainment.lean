/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import Mathlib.SetTheory.Cardinal.Pigeonhole
import Mathlib.SetTheory.Ordinal.FundamentalSequence

/-!
# Attaining cardinal invariants at singular strong limits

The density of the whole space suffices when the hereditary density is a
strong limit. Following the block argument in `ShelahSingular`, for spread
we separate pairs in a discrete block by open
neighborhoods, then make each later block constant on all these tests.
Traces on a small set distinguish those points where the rest of the
blocks accumulate. Discarding them leaves a discrete union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SingularAttainment

private theorem strong {κ : Cardinal.{0}} (hg : Cardinals.GCH.{0}) (hw : ℵ₀ < κ)
    (h : κ.ord.cof < κ) : IsStrongPrelimit κ := by
  have hs : IsSingular κ := ⟨hw.le, h.ne⟩
  intro μ hμ
  refine (power_le_power_left two_ne_zero (le_max_right ℵ₀ μ)).trans_lt ?_
  exact (hg (max ℵ₀ μ) (le_max_left _ _)).trans_lt
    (hs.isSuccLimit.succ_lt (max_lt hw hμ))

/-- TBE-OP-1678 holds under GCH. The whole space has the required density. -/
public theorem density (hg : Cardinals.GCH.{0}) :
    EncyclopediaAndHandbook.HereditaryDensityAttainmentSingularCountableCofHausdorff := by
  intro X _ _ hw hc
  have hl := strong hg hw (hc.trans_lt hw)
  have hup (Y : Set X) : topDensity Y ≤ #X := by
    refine (csInf_le' (s := {κ | ∃ D : Set Y, Dense D ∧ #D = κ})
      ⟨univ, dense_univ, rfl⟩).trans ?_
    exact mk_univ.trans_le (mk_set_le _)
  have hx : topHereditaryDensity X ≤ #X := ciSup_le hup
  have hbd : BddAbove (range (fun Y : Set X ↦ topDensity Y)) :=
    ⟨#X, forall_mem_range.mpr hup⟩
  refine ⟨univ, le_antisymm (le_ciSup hbd _) ?_⟩
  by_contra! h
  obtain ⟨D, hd, hD⟩ := csInf_mem
    (s := {κ | ∃ D : Set (univ : Set X), Dense D ∧ #D = κ}) ⟨_, univ, dense_univ, rfl⟩
  have hd' := (Cardinals.density_le_of_dense hd).trans_lt (max_lt hw (hD.trans_lt h))
  have hv := ((Cardinals.mk_le_card (univ : Set X)).trans
    (Cardinals.card_le_two_pow_two_pow_density _)).trans_lt (hl (hl hd'))
  exact hv.not_ge (hx.trans_eq mk_univ.symm)

private structure Tests (X : Type) [TopologicalSpace X] where
  W : X → X → Set X
  opened : ∀ x y, IsOpen (W x y)
  mem : ∀ x y, x ∈ W x y
  sep : ∀ {x y}, x ≠ y → Disjoint (W x y) (W y x)

variable {X : Type} [TopologicalSpace X]

private theorem has_tests (X : Type) [TopologicalSpace X] [T2Space X] :
    Nonempty (Tests X) := by
  have h (x y : X) : ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧
      (x ≠ y → Disjoint U V) := by
    by_cases h : x = y
    · exact ⟨univ, univ, isOpen_univ, isOpen_univ, trivial, trivial, fun k ↦ (k h).elim⟩
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation h
    exact ⟨U, V, hu, hv, hx, hy, fun _ ↦ hd⟩
  choose U V hu hv hx hy hs using h
  exact ⟨⟨fun x y ↦ U x y ∩ V y x, fun x y ↦ (hu x y).inter (hv y x),
    fun x y ↦ ⟨hx x y, hy y x⟩, fun {_ _} h ↦
      (hs _ _ h).mono inter_subset_left inter_subset_right⟩⟩

variable {I : Type} [LinearOrder I]

private def accumulating (D : I → Set X) (i : I) :=
  D i ∩ closure (⋃ j ≠ i, D j)

private def pattern (t : Tests X) (S : Set X) (x : X) : Set (S × S) :=
  {a | x ∈ t.W a.1 a.2}

private theorem trace_bound (D : I → Set X) (t : Tests X)
    (hn : ∀ i, (D i).Nonempty)
    (hc : ∀ i j, i < j → ∀ x ∈ D j, ∀ y ∈ D j, pattern t (D i) x = pattern t (D i) y)
    (i : I) :
    #(accumulating D i) ≤ 2 ^ ((2 : Cardinal) ^ max ℵ₀ (max #I #(⋃ j < i, D j))) := by
  choose r hr using hn
  let T := (⋃ j < i, D j) ∪ range r
  let F (x : accumulating D i) (z : D i) : Set T :=
    Subtype.val ⁻¹' t.W x z
  have linked (x : accumulating D i) (a b : D i) : (F x a ∩ F x b).Nonempty := by
    obtain ⟨y, ⟨ha, hb⟩, hmem⟩ := mem_closure_iff.mp x.property.2
      (t.W x a ∩ t.W x b) ((t.opened _ _).inter (t.opened _ _)) ⟨t.mem _ _, t.mem _ _⟩
    obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp hmem
    rcases lt_or_gt_of_ne hj with h | h
    · exact ⟨⟨y, Or.inl (mem_iUnion₂.mpr ⟨j, h, hy⟩)⟩, ha, hb⟩
    have he := hc i j h y hy (r j) (hr j)
    have hmem (z : D i) (hz : y ∈ t.W x z) : r j ∈ t.W x z :=
      show ((⟨x.val, x.property.1⟩ : D i), z) ∈ pattern t (D i) (r j) from
        he ▸ (show ((⟨x.val, x.property.1⟩ : D i), z) ∈ pattern t (D i) y from hz)
    exact ⟨⟨r j, Or.inr (mem_range_self _)⟩, hmem a ha, hmem b hb⟩
  have hi : Function.Injective (fun x ↦ range (F x)) := by
    intro x y he
    by_contra h
    let a : D i := ⟨x.val, x.property.1⟩
    let b : D i := ⟨y.val, y.property.1⟩
    have hy : F x b ∈ range (F y) :=
      (show range (F x) = range (F y) from he) ▸ mem_range_self b
    obtain ⟨z, hz⟩ := hy
    obtain ⟨w, hw, hw'⟩ := linked y z a
    rw [hz] at hw
    exact disjoint_left.mp (t.sep (Subtype.coe_ne_coe.mpr h)) hw hw'
  have ht : #T ≤ max ℵ₀ (max #I #(⋃ j < i, D j)) :=
    (mk_union_le _ _).trans (add_le_of_le (le_max_left _ _)
      ((le_max_right _ _).trans (le_max_right _ _))
      (mk_range_le.trans ((le_max_left _ _).trans (le_max_right _ _))))
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_set, mk_set]
  exact power_le_power_left two_ne_zero (power_le_power_left two_ne_zero ht)

private theorem surviving (D : I → Set X) (hd : ∀ i, IsDiscrete (D i)) :
    IsDiscrete (⋃ i, D i \ closure (⋃ j ≠ i, D j)) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  obtain ⟨i, hi, hcl⟩ := mem_iUnion.mp hx
  obtain ⟨V, hv, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd i) x hi
  have hxv : x ∈ V := (show x ∈ V ∩ D i from he.symm ▸ mem_singleton x).1
  refine ⟨V \ closure (⋃ j ≠ i, D j), hv.sdiff isClosed_closure, ?_⟩
  refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨⟨hxv, hcl⟩, hx⟩)
  rintro y ⟨⟨hy, hne⟩, hy'⟩
  obtain ⟨j, hj, _⟩ := mem_iUnion.mp hy'
  by_cases h : j = i
  · exact he ▸ (show y ∈ V ∩ D i from ⟨hy, h ▸ hj⟩)
  exact (hne (subset_closure (mem_iUnion₂.mpr ⟨j, h, hj⟩))).elim

private noncomputable def goal (τ : Cardinal.{0}) (S : Set X) : Cardinal.{0} :=
  2 ^ ((2 : Cardinal) ^ max ℵ₀ (max τ #S))

private abbrev Block (X : Type) [TopologicalSpace X] (κ : Cardinal.{0}) :=
  {D : Set X // IsDiscrete D ∧ #D < κ}

private theorem next_block {κ : Cardinal.{0}} (t : Tests X)
    (hw : ℵ₀ < κ) (hl : IsStrongPrelimit κ)
    (hlarge : ∀ μ < κ, ∃ D : Block X κ, μ < #D.val)
    (τ η : Cardinal.{0}) (hτ : τ < κ) (hη : η < κ)
    {J : Type} (hj : #J < κ.ord.cof) (F : J → Block X κ) :
    ∃ D : Block X κ, η < #D.val ∧ goal τ (⋃ j, (F j).val) < #D.val ∧
      ∀ j, ∀ x ∈ D.val, ∀ y ∈ D.val, pattern t (F j).val x = pattern t (F j).val y := by
  let S := ⋃ j, (F j).val
  let b := max ℵ₀ (max τ #S)
  have hs : #S < κ := by
    refine mk_iUnion_le_sum_mk.trans_lt ((sum_le_mk_mul_iSup _).trans_lt ?_)
    exact mul_lt_of_lt hw.le (hj.trans_le (Ordinal.cof_ord_le _))
      (iSup_lt_of_lt_cof_ord hj fun j ↦ (F j).property.2)
  have hb : b < κ := max_lt hw (max_lt hτ hs)
  have hω : ℵ₀ ≤ b := le_max_left _ _
  have hgoal : goal τ S < κ := hl (hl hb)
  have hpair : #(Set (S × S)) ≤ goal τ S := by
    have hm : #S ≤ b := (le_max_right _ _).trans (le_max_right _ _)
    rw [mk_set, mk_prod, lift_id]
    exact power_le_power_left two_ne_zero
      (((mul_le_mul' hm hm).trans_eq (mul_eq_self hω)).trans (Cardinal.cantor _).le)
  let μ := max η (goal τ S)
  have hμ : ℵ₀ ≤ μ :=
    hω.trans (((Cardinal.cantor b).le.trans (Cardinal.cantor _).le).trans (le_max_right _ _))
  obtain ⟨D, hd⟩ := hlarge μ (max_lt hη hgoal)
  have hr := isRegular_succ hμ
  have htest : #(Set (S × S)) < (Order.succ μ).ord.cof := by
    rw [hr.cof_ord]
    exact (hpair.trans (le_max_right _ _)).trans_lt (Order.lt_succ _)
  obtain ⟨a, A, ha, hcard, hconst⟩ :=
    infinite_pigeonhole_set (fun x : D.val ↦ pattern t S x) (Order.succ μ)
      (Order.succ_le_of_lt hd) hr.aleph0_le htest
  have hm : μ < #A := (Order.lt_succ _).trans_le hcard
  refine ⟨⟨A, D.property.1.mono ha, (mk_le_mk_of_subset ha).trans_lt D.property.2⟩,
    (le_max_left _ _).trans_lt hm, (le_max_right _ _).trans_lt hm, ?_⟩
  intro j x hx y hy
  have he : pattern t S x = pattern t S y := (hconst hx).trans (hconst hy).symm
  ext z
  let inc : (F j).val → S := Set.inclusion (subset_iUnion (fun k ↦ (F k).val) j)
  exact Set.ext_iff.mp he (inc z.1, inc z.2)

/-- The spread of a Hausdorff space is attained at every singular strong limit. -/
public theorem spread [T2Space X] (hw : ℵ₀ < topSpread X)
    (hc : (topSpread X).ord.cof < topSpread X) (hl : IsStrongPrelimit (topSpread X)) :
    ∃ D : Set X, IsDiscrete D ∧ #D = topSpread X := by
  classical
  let κ := topSpread X
  by_contra! hn
  have hsmall (D : Set X) (hd : IsDiscrete D) : #D < κ := by
    have hb : BddAbove {μ | ∃ S : Set X, IsDiscrete S ∧ #S = μ} := by
      refine ⟨#X, ?_⟩
      rintro _ ⟨S, _, rfl⟩
      exact mk_set_le _
    exact lt_of_le_of_ne (le_csSup hb ⟨D, hd, rfl⟩) (hn D hd)
  have hlarge (μ : Cardinal.{0}) (hm : μ < κ) : ∃ D : Block X κ, μ < #D.val := by
    by_contra! h
    apply hm.not_ge
    refine csSup_le ⟨_, ∅, Set.subsingleton_empty.isDiscrete, rfl⟩ ?_
    rintro _ ⟨S, hs, rfl⟩
    exact h ⟨S, hs, hsmall S hs⟩
  obtain ⟨t⟩ := has_tests X
  obtain ⟨f, hf⟩ := Ordinal.exists_isFundamentalSeq (o := κ.ord) rfl
  let J := κ.ord.cof.ord.ToType
  let q (i : J) := (f (Ordinal.ToType.mk.symm i)).val.card
  have hq (i : J) : q i < κ := lt_ord.mp (f _).property
  have hj : #J = κ.ord.cof := mk_ord_toType _
  have hi (i : J) : #(Iio i) < κ.ord.cof := (mk_Iio_lt i (by simp [J])).trans_eq hj
  let stage (i : J) (F : ∀ j : J, j < i → Block X κ) :=
    next_block t hw hl hlarge #J (q i) (hj.trans_lt hc) (hq i) (hi i)
      (fun j ↦ F j.val j.property)
  let pick (i : J) (F : ∀ j : J, j < i → Block X κ) := (stage i F).choose
  let D := wellFounded_lt.fix pick
  let A (i : J) := (D i).val
  have hstep (i : J) :
      q i < #(A i) ∧ goal #J (⋃ j < i, A j) < #(A i) ∧
        ∀ j : Iio i, ∀ x ∈ A i, ∀ y ∈ A i, pattern t (A j) x = pattern t (A j) y := by
    have he : D i = pick i (fun j _ ↦ D j) := WellFounded.fix_eq _ _ i
    have h := (stage i (fun j _ ↦ D j)).choose_spec
    simpa only [A, he, pick, iUnion_coe_set, mem_Iio] using h
  have hne (i : J) : (A i).Nonempty :=
    mk_set_ne_zero_iff.mp (zero_le.trans_lt (hstep i).1).ne'
  have htest (i j : J) (h : i < j) := (hstep j).2.2 ⟨i, h⟩
  have hbound := hsmall _ (surviving A (fun i ↦ (D i).property.1))
  obtain ⟨o, ⟨i, rfl⟩, hle⟩ := hf.isCofinal_range ⟨_, ord_lt_ord.mpr hbound⟩
  let k : J := Ordinal.ToType.mk i
  have hqk : #(⋃ j, A j \ closure (⋃ l ≠ j, A l)) ≤ q k := by
    simpa [q, k] using Ordinal.card_le_card
      (show (#(⋃ j, A j \ closure (⋃ l ≠ j, A l))).ord ≤ (f i).val from hle)
  have hsize := (hstep k).2.1
  have hinf : (A k).Infinite := by
    apply aleph0_le_mk_set.mp
    let μ := max ℵ₀ (max #J #(⋃ j < k, A j))
    exact (le_max_left _ _).trans (((Cardinal.cantor μ).le.trans (Cardinal.cantor _).le).trans
      hsize.le)
  have he : #(A k \ closure (⋃ l ≠ k, A l) : Set X) = #(A k) :=
    mk_sdiff_eq_left' hinf ((trace_bound A t hne htest k).trans_lt hsize)
  have hsub := subset_iUnion (fun j ↦ A j \ closure (⋃ l ≠ j, A l)) k
  exact (hstep k).1.not_ge (he.symm.le.trans ((mk_le_mk_of_subset hsub).trans hqk))

/-- TBE-OP-1677 holds under GCH. -/
public theorem countable_cofinality (hg : Cardinals.GCH.{0}) :
    CardinalInvariantsAndPartitions.SpreadAttainmentSingularCountableCofHausdorff := by
  intro X _ _ hw h
  exact spread hw (h.trans_lt hw) (strong hg hw (h.trans_lt hw))

/-- TBE-OP-2098 holds under GCH. The compactness assumption is unnecessary. -/
public theorem compact (hg : Cardinals.GCH.{0}) :
    CardinalInvariantsAndPartitions.SpreadAttainmentSingularCompactT2 := by
  intro X _ _ _ hw hc
  exact spread hw hc (strong hg hw hc)

/-- TBE-OP-2101 holds under GCH. -/
public theorem uncountable_cofinality (hg : Cardinals.GCH.{0}) :
    EncyclopediaAndHandbook.SpreadAttainmentSingularUncountableCofAboveContinuum := by
  intro X _ _ h _ hc
  have hw := aleph0_lt_continuum.trans h
  exact spread hw hc (strong hg hw hc)

end TopologyByExample.OpenProblems.Resolved.SingularAttainment
