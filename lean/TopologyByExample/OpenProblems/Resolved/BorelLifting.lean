/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.TowerCH
import TopologyByExample.Theorems.Consolidated.TbeOp1003
import Mathlib.MeasureTheory.MeasurableSpace.Card
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# A Borel lifting of the measure algebra

Under the continuum hypothesis one can choose a Borel representative in every class of Borel sets of
reals modulo null sets so that the choice is a homomorphism of Boolean algebras. The representatives
are chosen by a recursion of length `ω₁`. At every stage only countably many sets have been treated,
so the constraints on the next representative are given by a countable union and a countable
intersection of Borel sets.

This is a theorem of J. von Neumann and M. H. Stone, *The determination of representative elements
in the residual classes of a Boolean algebra*, Fund. Math. 25 (1935), 353–378.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter MeasureTheory

namespace TopologyByExample.OpenProblems.Resolved.BorelLifting

variable {ι : Type*}

/-- The intersection of finitely many members of a family and complements of members. -/
def cell (A : ι → Set ℝ) (s : Finset (ι × Bool)) : Set ℝ :=
  {x | ∀ p ∈ s, (x ∈ A p.1 ↔ p.2 = true)}

/-- Membership in a cell is given by finitely many conditions. -/
theorem mem_cell {A : ι → Set ℝ} {s : Finset (ι × Bool)} {x : ℝ} :
    x ∈ cell A s ↔ ∀ p ∈ s, (x ∈ A p.1 ↔ p.2 = true) := Iff.rfl

/-- A cell depends only on the sets whose indices occur. -/
theorem cell_congr {A B : ι → Set ℝ} {s : Finset (ι × Bool)} (h : ∀ p ∈ s, A p.1 = B p.1) :
    cell A s = cell B s := by
  ext x
  exact forall₂_congr fun p hp ↦ by rw [h p hp]

/-- Cells of Borel sets are Borel. -/
theorem measurableSet_cell {A : ι → Set ℝ} {s : Finset (ι × Bool)}
    (h : ∀ p ∈ s, MeasurableSet (A p.1)) : MeasurableSet (cell A s) := by
  have : cell A s = ⋂ p ∈ s, {x | x ∈ A p.1 ↔ p.2 = true} := by
    ext x
    simp [cell]
  rw [this]
  exact s.measurableSet_biInter fun p hp ↦ (h p hp).iff (MeasurableSet.const _)

/-- Cells of families that agree modulo null sets agree modulo null sets. -/
theorem cell_ae_eq {A B : ι → Set ℝ} {s : Finset (ι × Bool)}
    (h : ∀ p ∈ s, A p.1 =ᵐ[volume] B p.1) : cell A s =ᵐ[volume] cell B s := by
  have : ∀ᵐ x ∂volume, ∀ p ∈ s, (x ∈ A p.1 ↔ x ∈ B p.1) :=
    (Finset.eventually_all s).mpr fun p hp ↦ eventuallyEqSet_iff.mp (h p hp)
  refine eventuallyEqSet_iff.mpr (this.mono fun x hx ↦ ?_)
  exact forall₂_congr fun p hp ↦ by rw [hx p hp]

/-- Replacing a set by one that agrees with it almost everywhere keeps null intersections. -/
theorem null_inter_of_ae_eq {B C D : Set ℝ} (h : B =ᵐ[volume] C) (h0 : volume (C ∩ D) = 0) :
    volume (B ∩ D) = 0 := by
  rw [measure_eq_zero_iff_ae_notMem] at h0 ⊢
  filter_upwards [eventuallyEqSet_iff.mp h, h0] with x h1 h2 h3
  exact h2 ⟨h1.mp h3.1, h3.2⟩

variable [LinearOrder ι]

/-- The representative with index `a` respects all relations with finitely many earlier ones. -/
def Good (A f : ι → Set ℝ) (a : ι) : Prop :=
  ∀ s : Finset (ι × Bool), (∀ p ∈ s, p.1 < a) →
    (volume (cell A s ∩ A a) = 0 → cell f s ∩ f a = ∅) ∧
    (volume (cell A s \ A a) = 0 → cell f s ⊆ f a)

/-- The condition depends only on the representatives up to the given index. -/
theorem Good.congr {A f g : ι → Set ℝ} {a : ι} (h : Good A f a) (hfg : ∀ b ≤ a, f b = g b) :
    Good A g a := by
  intro s hs
  rw [← cell_congr fun p hp ↦ hfg p.1 (hs p hp).le, ← hfg a le_rfl]
  exact h s hs

/-- All null cells are empty for the representatives, if every representative respects the
relations with the earlier ones. -/
theorem cell_eq_empty {A f : ι → Set ℝ} {s : Finset (ι × Bool)} (h : ∀ p ∈ s, Good A f p.1)
    (h0 : volume (cell A s) = 0) : cell f s = ∅ := by
  classical
  rcases s.eq_empty_or_nonempty with rfl | hne
  · simp [cell] at h0
  obtain ⟨p, hp, hmax⟩ := s.exists_max_image Prod.fst hne
  have hlt : ∀ q ∈ s.filter (fun q ↦ q.1 < p.1), q.1 < p.1 :=
    fun q hq ↦ (Finset.mem_filter.mp hq).2
  have hg := h p hp _ hlt
  by_contra hcon
  obtain ⟨y, hy⟩ := ne_empty_iff_nonempty.mp hcon
  have hyp := hy p hp
  -- all entries with the largest index have the same sign
  have hsign (q) (hq : q ∈ s) (hqp : ¬ q.1 < p.1) : q = p := by
    have h1 : q.1 = p.1 := le_antisymm (hmax q hq) (not_lt.mp hqp)
    have h2 := hy q hq
    rw [h1, hyp] at h2
    exact Prod.ext h1 (Bool.eq_iff_iff.mpr h2.symm)
  have hyc : y ∈ cell f (s.filter fun q ↦ q.1 < p.1) :=
    fun q hq ↦ hy q (Finset.filter_subset _ _ hq)
  cases hpb : p.2 with
  | true =>
    have h1 : cell A (s.filter fun q ↦ q.1 < p.1) ∩ A p.1 ⊆ cell A s := fun x hx q hq ↦ by
      by_cases hqp : q.1 < p.1
      · exact hx.1 q (Finset.mem_filter.mpr ⟨hq, hqp⟩)
      · rw [hsign q hq hqp, hpb]
        exact iff_of_true hx.2 rfl
    have h2 := hg.1 (measure_mono_null h1 h0)
    exact h2.le ⟨hyc, hyp.mpr hpb⟩
  | false =>
    have h1 : cell A (s.filter fun q ↦ q.1 < p.1) \ A p.1 ⊆ cell A s := fun x hx q hq ↦ by
      by_cases hqp : q.1 < p.1
      · exact hx.1 q (Finset.mem_filter.mpr ⟨hq, hqp⟩)
      · rw [hsign q hq hqp, hpb]
        exact iff_of_false hx.2 (by simp)
    have h2 := hg.2 (measure_mono_null h1 h0) hyc
    rw [hyp, hpb] at h2
    exact absurd h2 (by simp)

/-- A representative for the next set. -/
theorem exists_next {A f : ι → Set ℝ} {a : ι} (hc : (Iio a).Countable)
    (hA : ∀ b, MeasurableSet (A b)) (hf : ∀ b < a, MeasurableSet (f b))
    (hAf : ∀ b < a, f b =ᵐ[volume] A b) (hg : ∀ b < a, Good A f b) :
    ∃ y, MeasurableSet y ∧ y =ᵐ[volume] A a ∧ ∀ s : Finset (ι × Bool), (∀ p ∈ s, p.1 < a) →
      (volume (cell A s ∩ A a) = 0 → cell f s ∩ y = ∅) ∧
      (volume (cell A s \ A a) = 0 → cell f s ⊆ y) := by
  classical
  let S : Set (Finset (ι × Bool)) := {s | ∀ p ∈ s, p.1 < a}
  have hS : S.Countable := by
    have : Countable (Iio a) := hc.to_subtype
    refine (countable_range fun t : Finset (Iio a × Bool) ↦
      t.image fun p ↦ (p.1.val, p.2)).mono fun s hs ↦ ?_
    refine ⟨s.attach.image fun p ↦ (⟨p.val.1, hs p.val p.property⟩, p.val.2), ?_⟩
    ext p
    simp only [Finset.mem_image, Finset.mem_attach, true_and, Subtype.exists]
    constructor
    · rintro ⟨_, ⟨q, hq, rfl⟩, rfl⟩
      exact hq
    · exact fun hp ↦ ⟨_, ⟨p, hp, rfl⟩, rfl⟩
  let S₁ : Set (Finset (ι × Bool)) := {s ∈ S | volume (cell A s \ A a) = 0}
  let S₂ : Set (Finset (ι × Bool)) := {s ∈ S | volume (cell A s ∩ A a) = 0}
  let U : Set ℝ := ⋃ s ∈ S₁, cell f s
  let V : Set ℝ := ⋃ s ∈ S₂, cell f s
  have hm {s} (hs : s ∈ S) : MeasurableSet (cell f s) :=
    measurableSet_cell fun p hp ↦ hf _ (hs p hp)
  have hU : MeasurableSet U :=
    MeasurableSet.biUnion (hS.mono (sep_subset _ _)) fun s hs ↦ hm hs.1
  have hV : MeasurableSet V :=
    MeasurableSet.biUnion (hS.mono (sep_subset _ _)) fun s hs ↦ hm hs.1
  have hUV : Disjoint U V := by
    refine disjoint_left.mpr fun x hxU hxV ↦ ?_
    obtain ⟨s, hs, hx⟩ := mem_iUnion₂.mp hxU
    obtain ⟨t, ht, hx'⟩ := mem_iUnion₂.mp hxV
    have hst : cell f (s ∪ t) = ∅ := by
      refine cell_eq_empty (A := A) (fun p hp ↦ hg _ ?_) ?_
      · exact (Finset.mem_union.mp hp).elim (hs.1 p) (ht.1 p)
      · refine measure_mono_null (t := (cell A s \ A a) ∪ (cell A t ∩ A a)) (fun x hx ↦ ?_)
          (measure_union_null hs.2 ht.2)
        have h1 : x ∈ cell A s := fun p hp ↦ hx p (Finset.mem_union_left _ hp)
        have h2 : x ∈ cell A t := fun p hp ↦ hx p (Finset.mem_union_right _ hp)
        by_cases hxa : x ∈ A a
        · exact Or.inr ⟨h2, hxa⟩
        · exact Or.inl ⟨h1, hxa⟩
    have h3 : x ∈ cell f (s ∪ t) := fun p hp ↦ (Finset.mem_union.mp hp).elim (hx p) (hx' p)
    rw [hst] at h3
    exact h3
  have hcell {s} (hs : s ∈ S) : cell f s =ᵐ[volume] cell A s :=
    cell_ae_eq fun p hp ↦ hAf _ (hs p hp)
  have hU0 : volume (U \ A a) = 0 := by
    have : U \ A a = ⋃ s ∈ S₁, cell f s \ A a := by simp only [U, iUnion_sdiff]
    rw [this]
    refine (measure_biUnion_null_iff (hS.mono (sep_subset _ _))).mpr fun s hs ↦ ?_
    exact null_inter_of_ae_eq (hcell hs.1) (D := (A a)ᶜ) hs.2
  have hV0 : volume (V ∩ A a) = 0 := by
    have : V ∩ A a = ⋃ s ∈ S₂, cell f s ∩ A a := by simp only [V, iUnion_inter]
    rw [this]
    refine (measure_biUnion_null_iff (hS.mono (sep_subset _ _))).mpr fun s hs ↦ ?_
    exact null_inter_of_ae_eq (hcell hs.1) hs.2
  refine ⟨(A a ∪ U) \ V, ((hA a).union hU).diff hV, ?_, fun s hs ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · refine eventuallyEqSet_iff.mpr ?_
    filter_upwards [measure_eq_zero_iff_ae_notMem.mp hU0, measure_eq_zero_iff_ae_notMem.mp hV0]
      with x h1 h2
    exact ⟨fun hx ↦ by_contra fun hxa ↦ h1 ⟨hx.1.resolve_left hxa, hxa⟩,
      fun hx ↦ ⟨Or.inl hx, fun hxv ↦ h2 ⟨hxv, hx⟩⟩⟩
  · refine eq_empty_of_forall_notMem fun x hx ↦ hx.2.2 ?_
    exact mem_biUnion (show s ∈ S₂ from ⟨hs, h⟩) hx.1
  · intro x hx
    have hxU : x ∈ U := mem_biUnion (show s ∈ S₁ from ⟨hs, h⟩) hx
    exact ⟨Or.inr hxU, disjoint_left.mp hUV hxU⟩

/-- A family of Borel sets indexed by the countable ordinals has representatives modulo null sets
that satisfy all finite Boolean relations which hold modulo null sets. -/
theorem exists_representatives (A : OmegaOne → Set ℝ) (hA : ∀ a, MeasurableSet (A a)) :
    ∃ f : OmegaOne → Set ℝ, (∀ a, MeasurableSet (f a)) ∧ (∀ a, f a =ᵐ[volume] A a) ∧
      ∀ s : Finset (OmegaOne × Bool), volume (cell A s) = 0 → cell f s = ∅ := by
  obtain ⟨f, hf⟩ := TowerRecursion.exists_recursion (β := Set ℝ)
    (fun (a : OmegaOne) f ↦ MeasurableSet (f a) ∧ f a =ᵐ[volume] A a ∧ Good A f a)
    (fun a f g hfg h ↦ ⟨hfg a le_rfl ▸ h.1, hfg a le_rfl ▸ h.2.1, h.2.2.congr hfg⟩)
    fun a f h ↦ by
      obtain ⟨y, hy, hya, hyg⟩ := exists_next (OmegaOne.countable_Iio a) hA
        (fun b hb ↦ (h b hb).1) (fun b hb ↦ (h b hb).2.1) fun b hb ↦ (h b hb).2.2
      refine ⟨y, ?_, ?_, fun s hs ↦ ?_⟩
      · rwa [Function.update_self]
      · rwa [Function.update_self]
      · rw [Function.update_self, cell_congr (A := Function.update f a y) (B := f) fun p hp ↦
          Function.update_of_ne (hs p hp).ne _ _]
        exact hyg s hs
  exact ⟨f, fun a ↦ (hf a).1, fun a ↦ (hf a).2.1, fun s ↦ cell_eq_empty fun p _ ↦ (hf p.1).2.2⟩

/-- A set of reals is Lebesgue null if and only if it has measure zero. -/
theorem isLebesgueNull_iff {S : Set ℝ} :
    PearlTopologyProceedings2.IsLebesgueNull S ↔ volume S = 0 := by
  rw [← Solutions.TbeOp1003.isElemNull_iff_volume_eq_zero]
  constructor
  · intro h ε hε
    obtain ⟨a, b, hab, hS, hs⟩ := h (ε / 2) (half_pos hε)
    exact ⟨a, b, hab, hS, fun k ↦ (hs k).trans_lt (half_lt_self hε)⟩
  · intro h ε hε
    obtain ⟨a, b, hab, hS, hs⟩ := h ε hε
    exact ⟨a, b, hab, hS, fun k ↦ (hs k).le⟩

/-- The σ-algebra generated by the open sets consists of the measurable sets. -/
theorem mem_realBorelSets_iff {S : Set ℝ} :
    S ∈ PearlTopologyProceedings2.RealBorelSets ↔ MeasurableSet S := by
  constructor
  · exact fun h ↦ h {A | MeasurableSet A} (fun U hU ↦ hU.measurableSet)
      (fun A hA ↦ show MeasurableSet Aᶜ from hA.compl)
      fun A hA ↦ show MeasurableSet (⋃ n, A n) from MeasurableSet.iUnion hA
  · intro h 𝒮 ho hc hu
    rw [BorelSpace.measurable_eq (α := ℝ)] at h
    change MeasurableSpace.GenerateMeasurable {U : Set ℝ | IsOpen U} S at h
    induction h with
    | basic U hU => exact ho U hU
    | empty => exact ho ∅ isOpen_empty
    | compl A _ hA => exact hc A hA
    | iUnion A _ hA => exact hu A hA

/-- Under the continuum hypothesis the measure algebra of the real line has a Borel lifting. -/
theorem op0994 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ PearlTopologyProceedings2.OxfordHart3OcaImpliesNoBorelLiftingMeasureAlgebra := by
  classical
  obtain ⟨e, he⟩ : ∃ e : OmegaOne → {A : Set ℝ // MeasurableSet A}, Function.Surjective e := by
    have h : Cardinal.mk {A : Set ℝ // MeasurableSet A} ≤ Cardinal.mk OmegaOne := by
      rw [show Cardinal.mk OmegaOne = Cardinal.aleph 1 by simp [OmegaOne], ← hCH]
      have h1 := MeasurableSpace.cardinal_measurableSet_le_continuum
        (s := TopologicalSpace.countableBasis ℝ)
        ((Cardinal.mk_le_aleph0_iff.mpr (TopologicalSpace.countable_countableBasis ℝ)).trans
          Cardinal.aleph0_le_continuum)
      rwa [← (TopologicalSpace.isBasis_countableBasis ℝ).borel_eq_generateFrom,
        ← BorelSpace.measurable_eq (α := ℝ)] at h1
    have : Nonempty {A : Set ℝ // MeasurableSet A} := ⟨∅, .empty⟩
    obtain ⟨g⟩ := h
    exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩
  obtain ⟨f, hf, hfe, hc⟩ := exists_representatives (fun a ↦ (e a).val) fun a ↦ (e a).property
  choose i hi using he
  let L (A : Set ℝ) : Set ℝ := if h : MeasurableSet A then f (i ⟨A, h⟩) else ∅
  have hL {A : Set ℝ} (h : MeasurableSet A) : L A = f (i ⟨A, h⟩) := dite_eq_left h
  -- relations between finitely many sets
  have key (s : Finset ({A : Set ℝ // MeasurableSet A} × Bool))
      (h : volume {x | ∀ p ∈ s, (x ∈ p.1.val ↔ p.2 = true)} = 0) (x : ℝ) :
      ¬ ∀ p ∈ s, (x ∈ L p.1.val ↔ p.2 = true) := by
    intro hx
    have h1 := hc (s.image fun p ↦ (i p.1, p.2)) (by
      refine measure_mono_null (fun x hx ↦ ?_) h
      intro p hp
      have := hx _ (Finset.mem_image_of_mem _ hp)
      simpa only [hi] using this)
    have h2 : x ∈ cell f (s.image fun p ↦ (i p.1, p.2)) := by
      intro q hq
      obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hq
      have := hx p hp
      rwa [hL p.1.property] at this
    rw [h1] at h2
    exact h2
  -- the same for at most three sets
  have key3 {A B C : Set ℝ} (hA : MeasurableSet A) (hB : MeasurableSet B) (hC : MeasurableSet C)
      (a b c : Bool) (h : ∀ᵐ x, ¬ ((x ∈ A ↔ a = true) ∧ (x ∈ B ↔ b = true) ∧ (x ∈ C ↔ c = true)))
      (x : ℝ) : ¬ ((x ∈ L A ↔ a = true) ∧ (x ∈ L B ↔ b = true) ∧ (x ∈ L C ↔ c = true)) := by
    have h1 := key {(⟨A, hA⟩, a), (⟨B, hB⟩, b), (⟨C, hC⟩, c)} (by
      simpa only [Finset.mem_insert, Finset.mem_singleton, forall_eq_or_imp, forall_eq,
        measure_eq_zero_iff_ae_notMem, mem_ofPred_eq] using h) x
    simpa only [Finset.mem_insert, Finset.mem_singleton, forall_eq_or_imp, forall_eq] using h1
  simp only [PearlTopologyProceedings2.OxfordHart3OcaImpliesNoBorelLiftingMeasureAlgebra, not_not,
    mem_realBorelSets_iff, isLebesgueNull_iff]
  refine ⟨L, fun A hA ↦ ?_, fun A hA ↦ ?_, fun A hA B hB h ↦ ?_, ?_, ?_, fun A hA ↦ ?_,
    fun A hA B hB ↦ ?_⟩
  · rw [hL hA]
    exact hf _
  · have h1 := eventuallyEqSet_iff.mp (hfe (i ⟨A, hA⟩))
    rw [measure_eq_zero_iff_ae_notMem]
    filter_upwards [h1] with x hx
    rw [hi] at hx
    rw [hL hA]
    simp only [mem_union, Set.mem_sdiff]
    tauto
  · rw [measure_eq_zero_iff_ae_notMem] at h
    ext x
    have h1 := key3 hA hB hB true false false (h.mono fun x hx ↦ by
      simp only [mem_union, Set.mem_sdiff] at hx; simp; tauto) x
    have h2 := key3 hA hB hB false true true (h.mono fun x hx ↦ by
      simp only [mem_union, Set.mem_sdiff] at hx; simp; tauto) x
    simp only [Bool.false_eq_true, iff_false, iff_true] at h1 h2
    tauto
  · ext x
    have h1 := key3 .empty .empty .empty true true true (.of_forall fun x ↦ by simp) x
    simp only [iff_true] at h1
    simp only [mem_empty_iff_false, iff_false]
    tauto
  · ext x
    have h1 := key3 .univ .univ .univ false false false (.of_forall fun x ↦ by simp) x
    simp only [Bool.false_eq_true, iff_false] at h1
    simp only [mem_univ, iff_true]
    tauto
  · ext x
    have h1 := key3 hA hA.compl hA.compl true true true (.of_forall fun x ↦ by simp) x
    have h2 := key3 hA hA.compl hA.compl false false false (.of_forall fun x ↦ by simp) x
    simp only [Bool.false_eq_true, iff_false, iff_true] at h1 h2
    simp only [mem_compl_iff]
    tauto
  · ext x
    have h1 := key3 hA hB (hA.inter hB) true true false (.of_forall fun x ↦ by
      simp only [mem_inter_iff, Bool.false_eq_true, iff_false, iff_true]; tauto) x
    have h2 := key3 hA hB (hA.inter hB) false true true (.of_forall fun x ↦ by
      simp only [mem_inter_iff, Bool.false_eq_true, iff_false, iff_true]; tauto) x
    have h3 := key3 hA hB (hA.inter hB) false false true (.of_forall fun x ↦ by
      simp only [mem_inter_iff, Bool.false_eq_true, iff_false, iff_true]; tauto) x
    have h4 := key3 hA hB (hA.inter hB) true false true (.of_forall fun x ↦ by
      simp only [mem_inter_iff, Bool.false_eq_true, iff_false, iff_true]; tauto) x
    simp only [Bool.false_eq_true, iff_false, iff_true] at h1 h2 h3 h4
    simp only [mem_inter_iff] at h1 h2 h3 h4 ⊢
    tauto

end TopologyByExample.OpenProblems.Resolved.BorelLifting
