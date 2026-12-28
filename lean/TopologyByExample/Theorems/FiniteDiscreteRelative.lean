/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Relative compactness in Lindelöf spaces with finite discrete subspaces

Label a point by the first singleton closure containing it. For any open
cover, if a finite number of members cover each label separately, a finite
number cover all labels. Otherwise repeated removal of the least remaining
label yields an infinite discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.NoInfiniteDiscreteSubspace

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- A shrinking process that separates each marked point in both directions
from every later target would produce an infinite discrete subspace. -/
theorem noShrinking [h : NoInfiniteDiscreteSubspace X] (P : Set X → Prop)
    (step : ∀ S, P S → ∃ x ∈ S, ∃ U V T : Set X,
      IsOpen U ∧ IsOpen V ∧ x ∉ U ∧ x ∈ V ∧ T ⊆ (S ∩ U) \ V ∧ P T)
    (S₀ : Set X) : ¬ P S₀ := by
  intro hn
  let Bad := {S : Set X // P S}
  choose x hx U V T hu hv hxu hxv ht hp using fun s : Bad ↦ step _ s.property
  let next : Bad → Bad := fun s ↦ ⟨T s, hp s⟩
  let S : ℕ → Bad := Nat.rec ⟨S₀, hn⟩ fun _ s ↦ next s
  have hs : Antitone (fun n ↦ (S n).val) :=
    antitone_nat_of_succ_le fun i _ hz ↦ (ht (S i) hz).1.1
  let f : ℕ → X := fun n ↦ x (S n)
  have ha {i j : ℕ} (hij : i < j) : f j ∈ U (S i) ∧ f j ∉ V (S i) := by
    have hz : f j ∈ T (S i) := hs hij (hx (S j))
    exact ⟨(ht _ hz).1.2, (ht _ hz).2⟩
  have hd {i j : ℕ} (hij : i < j) : f i ≠ f j := fun he ↦
    hxu (S i) (show f i ∈ U (S i) from he.symm ▸ (ha hij).1)
  have hi : Injective f := fun _ _ he ↦ le_antisymm
    (le_of_not_gt fun h ↦ hd h he.symm) (le_of_not_gt fun h ↦ hd h he)
  refine infinite_range_of_injective hi (h.out _ ?_)
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨n, rfl⟩
  have ho := (hv (S n)).inter ((finite_Iio n).isOpen_biInter
    (f := fun i ↦ U (S i)) (fun i _ ↦ hu (S i)))
  refine ⟨_, ho, Subset.antisymm ?_ (singleton_subset_iff.mpr ?_)⟩
  · rintro _ ⟨⟨hy, hy'⟩, i, rfl⟩
    rcases lt_trichotomy i n with hl | rfl | hg
    · exact (hxu (S i) (mem_iInter₂.mp hy' i hl)).elim
    · rfl
    exact ((ha hg).2 hy).elim
  exact ⟨⟨hxv (S n), mem_iInter₂.mpr fun _ hlt ↦ (ha hlt).1⟩, mem_range_self n⟩

private def Relative (A : Set X) : Prop :=
  ∀ U : Set (Set X), Legal .point U → ∃ V ⊆ U, V.Finite ∧ A ⊆ ⋃₀ V

private def Small (S : Set X) : Prop :=
  ∃ A : ℕ → Set X, (∀ n, Relative (A n)) ∧ ∀ y ∈ S, ∃ n, y ∈ A n

private theorem small_union {S : Set X} (A : ℕ → Set X) (h : ∀ n, Small (A n))
    (hc : ∀ y ∈ S, ∃ n, y ∈ A n) : Small S := by
  choose B hr hb using h
  refine ⟨fun n ↦ B n.unpair.1 n.unpair.2, fun _ ↦ hr _ _, fun y hy ↦ ?_⟩
  obtain ⟨i, hi⟩ := hc y hy
  obtain ⟨j, hj⟩ := hb i y hi
  exact ⟨Nat.pair i j, by simpa using hj⟩

private theorem relative_saturation (x : X) : Relative {y | y ⤳ x} := by
  intro U hU
  obtain ⟨V, hv, hx⟩ := hU.2.2.2 {x} ⟨x, rfl⟩
  refine ⟨{V}, singleton_subset_iff.mpr hv, finite_singleton _, ?_⟩
  rw [sUnion_singleton]
  exact fun _ hy ↦ Specializes.mem_open hy (hU.2.1 V hv) (hx rfl)

private def Label (S : Set X) (x y : X) : Prop :=
  y ∈ S ∧ x ∈ S ∧ x ⤳ y ∧ ∀ z ∈ S, z ⤳ y → ¬ WellOrderingRel z x

private theorem exists_label {S : Set X} {y : X} (hy : y ∈ S) : ∃ x, Label S x y := by
  obtain ⟨x, ⟨hx, he⟩, hm⟩ := WellOrderingRel.isWellOrder.wf.has_min
    {z ∈ S | z ⤳ y} ⟨y, hy, specializes_rfl⟩
  exact ⟨x, hy, hx, he, fun z hz h ↦ hm z ⟨hz, h⟩⟩

variable [NoInfiniteDiscreteSubspace X]

/-- Removing a least label excludes the singleton closure of each point with
that label. Repeat for a fixed open cover if no finite subcover exists. -/
private theorem relative_labels (S : Set X) (A : S → Set X) (hr : ∀ x, Relative (A x)) :
    Relative {y | ∃ x : S, Label S x.val y ∧ y ∈ A x} := by
  intro 𝒰 h𝒰
  let D := {y | ∃ x : S, Label S x.val y ∧ y ∈ A x}
  let P (T : Set X) := T ⊆ D ∧ ¬ ∃ V ⊆ 𝒰, V.Finite ∧ T ⊆ ⋃₀ V
  by_contra hn
  suffices ∀ T, P T → ∃ y ∈ T, ∃ U V W : Set X,
      IsOpen U ∧ IsOpen V ∧ y ∉ U ∧ y ∈ V ∧ W ⊆ (T ∩ U) \ V ∧ P W from
    noShrinking P this D ⟨Subset.rfl, hn⟩
  rintro T ⟨ht, hb⟩
  let L : Set X := {x | ∃ y ∈ T, ∃ h : x ∈ S, Label S x y ∧ y ∈ A ⟨x, h⟩}
  have hl : L.Nonempty := by
    have htne : T.Nonempty := by
      by_contra! he
      exact hb ⟨∅, empty_subset _, finite_empty, he.symm ▸ empty_subset _⟩
    obtain ⟨y, hy⟩ := htne
    obtain ⟨x, hx⟩ := ht hy
    exact ⟨x, y, hy, x.property, hx⟩
  obtain ⟨x, ⟨y, hy, hx, hxy, ha⟩, hm⟩ := WellOrderingRel.isWellOrder.wf.has_min L hl
  obtain ⟨V, hv, hf, hc⟩ := hr ⟨x, hx⟩ 𝒰 h𝒰
  refine ⟨y, hy, (closure {y})ᶜ, ⋃₀ V, T \ ⋃₀ V,
    isClosed_closure.isOpen_compl, isOpen_sUnion fun _ h ↦ h𝒰.2.1 _ (hv h),
    fun h ↦ h (subset_closure (mem_singleton y)), hc ha, ?_, sdiff_subset.trans ht, ?_⟩
  · rintro z ⟨hz, hvz⟩
    refine ⟨⟨hz, fun he ↦ ?_⟩, hvz⟩
    obtain ⟨⟨w, hw⟩, hwz, hmz⟩ := ht hz
    rcases trichotomous_of WellOrderingRel w x with h | rfl | h
    · exact hm w ⟨z, hz, hw, hwz, hmz⟩ h
    · exact hvz (hc hmz)
    · exact hwz.2.2.2 x hx (hxy.2.2.1.trans (specializes_iff_mem_closure.mpr he)) h
  · rintro ⟨W, hw, hfw, hcw⟩
    refine hb ⟨V ∪ W, union_subset hv hw, hf.union hfw, ?_⟩
    rw [sUnion_union]
    exact fun _ hz ↦ or_iff_not_imp_left.mpr fun hn ↦ hcw ⟨hz, hn⟩

private theorem small_of_closures {S : Set X}
    (h : ∀ x ∈ S, Small (S ∩ closure {x})) : Small S := by
  choose A hr hc using fun x : S ↦ h x x.property
  refine ⟨_, fun n ↦ relative_labels S (fun x ↦ A x n) (fun x ↦ hr x n), fun y hy ↦ ?_⟩
  obtain ⟨x, hx⟩ := exists_label hy
  obtain ⟨n, hn⟩ := hc ⟨x, hx.2.1⟩ y ⟨hy, specializes_iff_mem_closure.mp hx.2.2.1⟩
  exact ⟨n, ⟨x, hx.2.1⟩, hx, hn⟩

omit [NoInfiniteDiscreteSubspace X] in
private theorem small_add {S : Set X} (x : X)
    (h : Small {z ∈ S | ¬ z ⤳ x}) : Small S := by
  obtain ⟨A, hr, hc⟩ := h
  let B : ℕ → Set X
    | 0 => {z | z ⤳ x}
    | n + 1 => A n
  refine ⟨B, ?_, fun y hy ↦ ?_⟩
  · rintro (_ | n)
    · exact relative_saturation x
    exact hr n
  · by_cases h : y ⤳ x
    · exact ⟨0, h⟩
    obtain ⟨n, hn⟩ := hc y ⟨hy, h⟩
    exact ⟨n + 1, hn⟩

private theorem split_large [LindelofSpace X] (S : Set X) (h : ¬ Small S) :
    ∃ y ∈ S, ∃ U V T : Set X, IsOpen U ∧ IsOpen V ∧ y ∉ U ∧ y ∈ V ∧
      T ⊆ (S ∩ U) \ V ∧ ¬ Small T := by
  have hs : S.Nonempty := by
    by_contra! he
    refine h ⟨fun _ ↦ ∅, fun _ _ _ ↦ ⟨∅, empty_subset _, finite_empty, empty_subset _⟩, ?_⟩
    simp [he]
  have hx (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ y ∈ S, y ∉ U := by
    by_contra! hn
    refine h ⟨fun _ ↦ {z | z ⤳ x}, fun _ ↦ relative_saturation x, fun y hy ↦ ⟨0, ?_⟩⟩
    exact specializes_iff_forall_open.mpr fun V hv hV ↦ hn V hv hV y hy
  choose U ho hu y hy hm using hx
  obtain ⟨t, ht, hcov⟩ := isLindelof_univ.elim_countable_subcover U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hu x⟩)
  obtain ⟨a, ha⟩ := hs
  obtain ⟨b, hb, _⟩ := mem_iUnion₂.mp (hcov (mem_univ a))
  obtain ⟨f, rfl⟩ := ht.exists_eq_range ⟨b, hb⟩
  have hn : ∃ x, ¬ Small (S ∩ U x) := by
    by_contra! he
    refine h (small_union (fun n ↦ S ∩ U (f n)) (fun _ ↦ he _) fun z hz ↦ ?_)
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_iUnion₂.mp (hcov (mem_univ z))
    exact ⟨i, hz, hi⟩
  obtain ⟨x, hx⟩ := hn
  let T := {z ∈ S ∩ U x | ¬ z ⤳ y x}
  have ht' : ∃ z ∈ T, ¬ Small (T ∩ closure {z}) := by
    by_contra! hc
    exact hx (small_add (y x) (small_of_closures hc))
  obtain ⟨z, hz, hbad⟩ := ht'
  exact ⟨y x, hy x, U x, (closure {z})ᶜ, T ∩ closure {z}, ho x, isClosed_closure.isOpen_compl,
    hm x, fun h ↦ hz.2 (specializes_iff_mem_closure.mpr h),
    fun _ h ↦ ⟨h.1.1, fun hn ↦ hn h.2⟩, hbad⟩

/-- A Lindelöf space whose discrete subspaces are finite is σ-relatively compact. -/
theorem sigmaRelative [LindelofSpace X] : SigmaRelative X := by
  have hs := of_not_not (noShrinking (X := X) (fun S ↦ ¬ Small S) split_large univ)
  obtain ⟨A, hr, hc⟩ := hs
  exact ⟨A, eq_univ_of_forall fun y ↦ mem_iUnion.mpr (hc y (mem_univ _)), hr⟩

end TopologyByExample.NoInfiniteDiscreteSubspace
