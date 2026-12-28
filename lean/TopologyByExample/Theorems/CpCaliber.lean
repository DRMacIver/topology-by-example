/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpTightness
public import TopologyByExample.Theorems.SmallDiagonalTests
import Mathlib.Topology.UrysohnsLemma

/-!
# Caliber of the pointwise function space and the small diagonal

Tkachuk's criterion for compact Hausdorff spaces identifies a small
diagonal with caliber ℵ₁ of the real-valued pointwise function space.
Thin an uncountable family of finite interpolation problems until
distinct coordinates run through sets with disjoint closures, then
solve the remaining problems simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function

universe u

namespace TopologyByExample

/-- Every uncountable indexed family of nonempty open sets has an uncountable
subfamily with a common point. -/
@[expose] def HasAlephOneCaliber (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (ι : Type u) (U : ι → Set X), ¬ Countable ι →
    (∀ i, IsOpen (U i) ∧ (U i).Nonempty) →
      ∃ J : Set ι, ¬ J.Countable ∧ (⋂ i ∈ J, U i).Nonempty

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- Transport caliber along a continuous surjection. -/
theorem HasAlephOneCaliber.image (hc : HasAlephOneCaliber X) {f : X → Y}
    (hf : Continuous f) (hs : Surjective f) : HasAlephOneCaliber Y := by
  intro ι U hu ho
  obtain ⟨J, hj, x, hx⟩ := hc ι (fun i ↦ f ⁻¹' U i) hu
    (fun i ↦ ⟨(ho i).1.preimage hf, (ho i).2.preimage hs⟩)
  exact ⟨J, hj, f x, mem_iInter₂.mpr fun i hi ↦ mem_iInter₂.mp hx i hi⟩

namespace PointwiseFunctionSpace

private theorem finite_prescription {U : Set (PointwiseFunctionSpace X ℝ)}
    (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ c : Σ n : ℕ, Fin n → ℚ, ∃ p : Fin c.1 → X, Injective p ∧
      ∀ g : PointwiseFunctionSpace X ℝ, (∀ j, g.toFun (p j) = c.2 j) → g ∈ U := by
  classical
  obtain ⟨f, hf⟩ := hne
  obtain ⟨s, V, hv, hs⟩ := exists_finset_nhds (ho.mem_nhds hf)
  have he (x : X) : ∃ q : ℚ, (q : ℝ) ∈ V x := by
    obtain ⟨_, ⟨q, rfl⟩, hq⟩ := Rat.denseRange_cast.inter_nhds_nonempty (hv x)
    exact ⟨q, hq⟩
  choose q hq using he
  let e := (Fintype.equivFin s).symm
  refine ⟨⟨_, fun i ↦ q (e i)⟩, fun i ↦ e i,
    Subtype.val_injective.comp e.injective, fun g hg ↦ hs g ?_⟩
  intro x hx
  obtain ⟨i, hi⟩ := e.surjective ⟨x, hx⟩
  have hh : g.toFun (e i) = q (e i) := hg i
  have hm : g.toFun (e i) ∈ V (e i) := hh.symm ▸ hq (e i)
  rw [hi] at hm
  exact hm

private theorem interpolate [NormalSpace X] {n : ℕ} (C : Fin n → Set X)
    (hc : ∀ i, IsClosed (C i)) (hd : Pairwise fun i j ↦ Disjoint (C i) (C j))
    (c : Fin n → ℝ) : ∃ g : PointwiseFunctionSpace X ℝ,
      ∀ i, ∀ x ∈ C i, g.toFun x = c i := by
  classical
  let D (i : Fin n) := ⋃ j ∈ ({i}ᶜ : Set (Fin n)), C j
  have hk (i : Fin n) : IsClosed (D i) :=
    (Set.toFinite _).isClosed_biUnion fun j _ ↦ hc j
  have hr (i : Fin n) : Disjoint (D i) (C i) := by
    refine disjoint_left.mpr fun x hx hx' ↦ ?_
    obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp hx
    exact disjoint_left.mp (hd (show j ≠ i from hj)) hy hx'
  choose f hf hg _ using fun i ↦ exists_continuous_zero_one_of_isClosed (hk i) (hc i) (hr i)
  let g (x : X) := ∑ i, c i * f i x
  have hgc : Continuous g := continuous_finsetSum _ fun i _ ↦
    continuous_const.mul (f i).continuous
  refine ⟨⟨⟨g, hgc⟩⟩, fun i x hx ↦ ?_⟩
  change ∑ j, c j * f j x = c i
  rw [Finset.sum_eq_single i, hg i hx, Pi.one_apply, mul_one]
  · intro j _ hji
    rw [hf j (mem_iUnion₂.mpr ⟨i, hji.symm, hx⟩), Pi.zero_apply, mul_zero]
  simp

variable [CompactSpace X] [T2Space X]

private theorem separate_two (h : SmallDiagonal X) {ι : Type*} {A : Set ι}
    (hu : ¬ A.Countable) (x y : ι → X) (hne : ∀ i, x i ≠ y i) :
    ∃ B ⊆ A, ¬ B.Countable ∧ Disjoint (closure (x '' B)) (closure (y '' B)) := by
  classical
  let p (i : ι) := (x i, y i)
  by_contra! hn
  have hc (K : Set (X × X)) (hk : IsCompact K) (he : K ⊆ (diagonal X)ᶜ) :
      (A ∩ p ⁻¹' K).Countable := by
    choose U hu' ho V hv hv' hd using fun z : K ↦
      exists_open_nhds_disjoint_closure (show z.val.1 ≠ z.val.2 from he z.property)
    let R (z : K) := U z ×ˢ V z
    have hb (z : K) : (A ∩ p ⁻¹' R z).Countable := by
      by_contra hh
      apply hn _ inter_subset_left hh
      exact (hd z).mono
        (closure_mono (image_subset_iff.mpr fun _ ha ↦ ha.2.1))
        (closure_mono (image_subset_iff.mpr fun _ ha ↦ ha.2.2))
    obtain ⟨s, hs⟩ := hk.elim_finite_subcover R (fun z ↦ (ho z).prod (hv' z))
      (fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hz⟩, hu' _, hv _⟩)
    refine (s.countable_toSet.biUnion fun z _ ↦ hb z).mono fun i hi ↦ ?_
    obtain ⟨z, hz, hi'⟩ := mem_iUnion₂.mp (hs hi.2)
    exact mem_iUnion₂.mpr ⟨z, hz, hi.1, hi'⟩
  have hp : ¬ (p '' A).Countable := by
    intro hh
    have hh' : (⋃ z ∈ p '' A, A ∩ p ⁻¹' {z}).Countable := by
      refine hh.biUnion fun z hz ↦ hc {z} isCompact_singleton (singleton_subset_iff.mpr ?_)
      obtain ⟨i, _, rfl⟩ := hz
      exact hne i
    refine hu (hh'.mono fun i hi ↦ ?_)
    exact mem_iUnion₂.mpr ⟨p i, mem_image_of_mem p hi, hi, rfl⟩
  obtain ⟨T, ht, ht', hd⟩ := SmallDiagonal.iff_on.mp h _ (image_subset_iff.mpr
    (show A ⊆ p ⁻¹' (diagonal X)ᶜ from fun i _ ↦ hne i)) hp
  refine ht' (((hc _ isClosed_closure.isCompact hd).image p).mono fun z hz ↦ ?_)
  obtain ⟨i, hi, rfl⟩ := ht hz
  exact ⟨i, ⟨hi, subset_closure hz⟩, rfl⟩

private theorem separate_finitely_many (h : SmallDiagonal X) {ι : Type*}
    (hu : ¬ Countable ι) {n : ℕ} (p : ι → Fin n → X) (hp : ∀ i, Injective (p i)) :
    ∃ B : Set ι, ¬ B.Countable ∧
      Pairwise fun j k ↦ Disjoint (closure ((fun i ↦ p i j) '' B))
        (closure ((fun i ↦ p i k) '' B)) := by
  classical
  let C (A : Set ι) (j : Fin n) := closure ((fun i ↦ p i j) '' A)
  have hm {A B : Set ι} (he : B ⊆ A) (j) : C B j ⊆ C A j := closure_mono (image_mono he)
  have hall (s : Finset (Fin n × Fin n)) :
      ∃ A : Set ι, ¬ A.Countable ∧ ∀ a ∈ s, a.1 ≠ a.2 → Disjoint (C A a.1) (C A a.2) := by
    induction s using Finset.induction_on with
    | empty =>
      exact ⟨univ, fun hh ↦ hu (countable_univ_iff.mp hh), by simp⟩
    | @insert a s _ ih =>
      obtain ⟨A, ha, hh⟩ := ih
      by_cases he : a.1 = a.2
      · refine ⟨A, ha, fun b hbs hne ↦ ?_⟩
        rcases Finset.mem_insert.mp hbs with rfl | hi
        · exact (hne he).elim
        exact hh b hi hne
      obtain ⟨B, hb, hu', hd⟩ := separate_two h ha (fun i ↦ p i a.1) (fun i ↦ p i a.2)
        (fun i e ↦ he (hp i e))
      refine ⟨B, hu', fun b hbs hne ↦ ?_⟩
      rcases Finset.mem_insert.mp hbs with rfl | hi
      · exact hd
      exact (hh _ hi hne).mono (hm hb _) (hm hb _)
  obtain ⟨B, hb, hd⟩ := hall Finset.univ
  exact ⟨B, hb, fun j k hjk ↦ hd (j, k) (Finset.mem_univ _) hjk⟩

/-- A small diagonal permits simultaneous interpolation in uncountably many open sets. -/
theorem caliber_of_smallDiagonal (h : SmallDiagonal X) :
    HasAlephOneCaliber (PointwiseFunctionSpace X ℝ) := by
  classical
  intro ι U hu ho
  let A (c : Σ n : ℕ, Fin n → ℚ) := {i : ι | ∃ p : Fin c.1 → X, Injective p ∧
    ∀ g : PointwiseFunctionSpace X ℝ, (∀ j, g.toFun (p j) = c.2 j) → g ∈ U i}
  obtain ⟨c, hc⟩ : ∃ c, ¬ (A c).Countable := by
    by_contra! hh
    refine hu (countable_univ_iff.mp ((countable_iUnion hh).mono fun i _ ↦ ?_))
    obtain ⟨c, he⟩ := finite_prescription (ho i).1 (ho i).2
    exact mem_iUnion.mpr ⟨c, he⟩
  choose p hp hf using fun i : A c ↦ i.property
  obtain ⟨B, hb, hd⟩ := separate_finitely_many h
    (fun hh ↦ hc (countable_coe_iff.mp hh)) p hp
  obtain ⟨g, hg⟩ := interpolate _ (fun _ ↦ isClosed_closure) hd fun j ↦ (c.2 j : ℝ)
  refine ⟨Subtype.val '' B, fun hh ↦ hb
    (countable_of_injective_of_countable_image Subtype.val_injective.injOn hh), g,
    mem_iInter₂.mpr ?_⟩
  rintro i ⟨j, hj, rfl⟩
  exact hf j g fun k ↦ hg k _ (subset_closure (mem_image_of_mem _ hj))

/-- Test caliber with functions that separate the endpoints of each pair. -/
theorem smallDiagonal_of_caliber (h : HasAlephOneCaliber (PointwiseFunctionSpace X ℝ)) :
    SmallDiagonal X := by
  intro S hu hs
  let U (z : S) := {f : PointwiseFunctionSpace X ℝ |
    f.toFun z.val.1 + 1 / 2 < f.toFun z.val.2}
  have ho (z : S) : IsOpen (U z) ∧ (U z).Nonempty := by
    refine ⟨isOpen_lt ((continuous_eval _).add continuous_const) (continuous_eval _), ?_⟩
    obtain ⟨f, hf, hg, _⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
      isClosed_singleton (disjoint_singleton.mpr (hs _ z.property))
    refine ⟨⟨f⟩, ?_⟩
    change f z.val.1 + 1 / 2 < f z.val.2
    rw [hf (mem_singleton _), hg (mem_singleton _)]
    norm_num
  obtain ⟨J, hj, g, hg⟩ := h S U (fun hh ↦ hu (countable_coe_iff.mp hh)) ho
  let D := {p : X × X | g.toFun p.1 + 1 / 2 ≤ g.toFun p.2}
  have hc : IsClosed D := isClosed_le
    ((g.toContinuousMap.continuous.comp continuous_fst).add continuous_const)
    (g.toContinuousMap.continuous.comp continuous_snd)
  have hd : Subtype.val '' J ⊆ D := by
    rintro z ⟨a, ha, rfl⟩
    exact le_of_lt (show g.toFun a.val.1 + 1 / 2 < g.toFun a.val.2 from mem_iInter₂.mp hg a ha)
  refine ⟨Subtype.val '' J, fun z hz ↦ ?_, fun hh ↦ hj
    (countable_of_injective_of_countable_image Subtype.val_injective.injOn hh), ?_⟩
  · obtain ⟨a, _, rfl⟩ := hz
    exact a.property
  intro z hz he
  have hh : g.toFun z.1 + 1 / 2 ≤ g.toFun z.2 := closure_minimal hd hc hz
  rw [he] at hh
  linarith

/-- Tkachuk's characterization of a small diagonal on a compact Hausdorff space. -/
theorem caliber_iff_smallDiagonal :
    HasAlephOneCaliber (PointwiseFunctionSpace X ℝ) ↔ SmallDiagonal X :=
  ⟨smallDiagonal_of_caliber, caliber_of_smallDiagonal⟩

end PointwiseFunctionSpace

end TopologyByExample
