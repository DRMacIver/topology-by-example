/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalLimits
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Order.Separable

/-!
# Small diagonals on Lindelöf linearly ordered spaces

In the absence of a countable set meeting every nonempty half-open
interval, choose successive intervals avoiding the earlier left endpoints.
A small diagonal and the Lindelöf property yield an uncountable increasing
sequence of left endpoints, contradicting convergence at an accumulation point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.SmallDiagonal

variable {X : Type*} [TopologicalSpace X] [LindelofSpace X]

private theorem exists_cluster {s : Set OmegaOne} (hu : ¬ s.Countable) (f : OmegaOne → X) :
    ∃ x : X, ∀ U ∈ 𝓝 x, ¬ (s ∩ f ⁻¹' U).Countable := by
  by_contra! hn
  choose U hU hc using hn
  obtain ⟨t, ht, he⟩ := LindelofSpace.elim_nhds_subcover U hU
  apply hu
  refine (ht.biUnion fun x _ ↦ hc x).mono fun i hi ↦ ?_
  obtain ⟨x, hx, h⟩ := mem_iUnion₂.mp (show f i ∈ ⋃ x ∈ t, U x by rw [he]; trivial)
  exact mem_iUnion₂.mpr ⟨x, hx, hi, h⟩

section LinearOrder

variable [LinearOrder X] [OrderTopology X]

/-- In a Lindelöf linearly ordered space with small diagonal, an increasing
sequence of type ω₁ would converge along the cocountable filter. -/
theorem countable_of_strictMonoOn (h : SmallDiagonal X)
    {s : Set OmegaOne} {f : OmegaOne → X} (hm : StrictMonoOn f s) : s.Countable := by
  by_contra hu
  obtain ⟨x, hx⟩ := exists_cluster hu f
  apply hu
  apply countable_coe_iff.mp
  refine countable_of_tendsto h (f := fun i : s ↦ f i.val) (x := x) ?_ hm.injOn.injective
  intro U hU
  obtain ⟨V, ⟨⟨hv, hcv⟩, hxv⟩, hvu⟩ := (nhds_basis_isOpen_ordConnected x).mem_iff.mp hU
  have hh := hx V (hv.mem_nhds hxv)
  obtain ⟨i, hi, hiv⟩ := ne_empty_iff_nonempty.mp
    (show s ∩ f ⁻¹' V ≠ ∅ from fun he ↦ hh (he ▸ countable_empty))
  apply mem_cocountable.mpr
  apply ((OmegaOne.countable_Iic i).preimage (Subtype.val_injective (p := (· ∈ s)))).mono
  intro j hj
  by_contra hji
  obtain ⟨k, ⟨hk, hkv⟩, hjk⟩ := not_subset.mp (show ¬ s ∩ f ⁻¹' V ⊆ Iic j.val from
    fun hs ↦ hh ((OmegaOne.countable_Iic _).mono hs))
  exact hj (hvu (hcv.out hiv hkv ⟨(hm hi j.property (lt_of_not_ge hji)).le,
    (hm j.property hk (lt_of_not_ge hjk)).le⟩))

omit [TopologicalSpace X] [LindelofSpace X] [OrderTopology X] in
private theorem select_pairs
    (hn : ¬ ∃ D : Set X, D.Countable ∧ ∀ a b : X, a < b → ∃ d ∈ D, d ∈ Ico a b) :
    ∃ q : OmegaOne → X × X, (∀ i, (q i).1 < (q i).2) ∧
      ∀ i j, i < j → (q i).1 ∉ Ico (q j).1 (q j).2 := by
  push Not at hn
  have step (j : OmegaOne) (old : ∀ i, i < j → X × X) :
      ∃ p : X × X, p.1 < p.2 ∧ ∀ i (hi : i < j), (old i hi).1 ∉ Ico p.1 p.2 := by
    have := (OmegaOne.countable_Iio j).to_subtype
    obtain ⟨a, b, hab, hh⟩ := hn _ (countable_range fun i : Iio j ↦ (old i.val i.property).1)
    exact ⟨(a, b), hab, fun i hi ↦ hh _ ⟨⟨i, hi⟩, rfl⟩⟩
  let q : OmegaOne → X × X := wellFounded_lt.fix fun j old ↦ (step j old).choose
  have hq (j : OmegaOne) : (q j).1 < (q j).2 ∧ ∀ i < j, (q i).1 ∉ Ico (q j).1 (q j).2 := by
    have he : q j = (step j (fun i _ ↦ q i)).choose := by
      dsimp only [q]
      rw [WellFounded.fix_eq]
    rw [he]
    exact (step j (fun i _ ↦ q i)).choose_spec
  exact ⟨q, fun i ↦ (hq i).1, fun i j ↦ (hq j).2 i⟩

/-- There is a countable set meeting all nonempty intervals closed on the left. -/
theorem meets_Ico (h : SmallDiagonal X) :
    ∃ D : Set X, D.Countable ∧ ∀ a b : X, a < b → ∃ d ∈ D, d ∈ Ico a b := by
  by_contra hn
  obtain ⟨q, hq, he⟩ := select_pairs hn
  have hinj : Function.Injective q := by
    have hne (i j) (hij : i < j) : q i ≠ q j :=
      fun eq ↦ he i j hij (eq.symm ▸ left_mem_Ico.mpr (hq j))
    intro i j eq
    exact le_antisymm (le_of_not_gt fun hg ↦ hne _ _ hg eq.symm)
      (le_of_not_gt fun hg ↦ hne _ _ hg eq)
  have hu : ¬ (range q).Countable := fun hc ↦ not_countable_univ (α := OmegaOne)
    ((hc.preimage hinj).mono fun i _ ↦ (show q i ∈ range q from mem_range_self i))
  obtain ⟨T, ht, htu, ho⟩ := iff_on.mp h (range q) (by
    rintro _ ⟨i, rfl⟩
    exact (hq i).ne) hu
  have hT : ¬ (q ⁻¹' T).Countable := fun hc ↦ htu ((hc.image q).mono fun p hp ↦ by
    obtain ⟨i, rfl⟩ := ht hp
    exact ⟨i, hp, rfl⟩)
  obtain ⟨x, hx⟩ := exists_cluster hT fun i ↦ (q i).1
  obtain ⟨A, B, ha, hb, hxa, hxb, hs⟩ := isOpen_prod_iff.mp isClosed_closure.isOpen_compl
    x x (show (x, x) ∈ (closure T)ᶜ from fun hm ↦ ho hm rfl)
  obtain ⟨V, hv, hcv, hxv, hvu⟩ := exists_isOpen_ordConnected_mem_subset (ha.inter hb) ⟨hxa, hxb⟩
  apply hx V (hv.mem_nhds hxv)
  refine countable_of_strictMonoOn h (f := fun i ↦ (q i).1) ?_
  intro i hi j hj hij
  by_contra! hji
  have hle : (q j).2 ≤ (q i).1 := le_of_not_gt fun hlt ↦ he _ _ hij ⟨hji, hlt⟩
  exact hs (show q j ∈ A ×ˢ B from
    ⟨(hvu hj.2).1, (hvu (hcv.out hj.2 hi.2 ⟨(hq j).le, hle⟩)).2⟩) (subset_closure hj.1)

end LinearOrder

/-- Half-open intervals in both orientations supply a countable subbase. -/
theorem secondCountable_of_orderable (ho : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
    (h : SmallDiagonal X) : SecondCountableTopology X := by
  obtain ⟨_, _⟩ := ho
  obtain ⟨D, hd, hD⟩ := meets_Ico h
  let : LindelofSpace Xᵒᵈ := inferInstanceAs (LindelofSpace X)
  obtain ⟨E, he, hE⟩ := meets_Ico (X := Xᵒᵈ) h
  let F : Set X := E
  have hf : F.Countable := he
  have hF (a b : X) (h : b < a) : ∃ d ∈ F, d ≤ a ∧ b < d := hE a b h
  refine ⟨⟨Ioi '' D ∪ Iio '' F, (hd.image _).union (hf.image _), ?_⟩⟩
  refine (OrderTopology.topology_eq_generate_intervals (α := X)).trans ?_
  refine le_antisymm (generateFrom_anti ?_) (le_generateFrom ?_)
  · simp only [union_subset_iff, image_subset_iff]
    exact ⟨fun a _ ↦ ⟨a, .inl rfl⟩, fun a _ ↦ ⟨a, .inr rfl⟩⟩
  rintro _ ⟨a, rfl | rfl⟩
  · have hu : Ioi a = ⋃ d ∈ D ∩ Ici a, Ioi d := by
      ext b
      exact ⟨fun hab ↦ by
        obtain ⟨d, hd, h₁, h₂⟩ := hD a b hab
        exact mem_iUnion₂.mpr ⟨d, ⟨hd, h₁⟩, h₂⟩, fun hb ↦ by
        obtain ⟨d, hd, h⟩ := mem_iUnion₂.mp hb
        exact lt_of_le_of_lt hd.2 h⟩
    rw [hu]
    let _ := generateFrom (Ioi '' D ∪ Iio '' F)
    exact isOpen_iUnion fun d ↦ isOpen_iUnion fun hd ↦ .basic _ <| .inl <| mem_image_of_mem _ hd.1
  · have hu : Iio a = ⋃ d ∈ F ∩ Iic a, Iio d := by
      ext b
      exact ⟨fun hab ↦ by
        obtain ⟨d, hd, h₁, h₂⟩ := hF a b hab
        exact mem_iUnion₂.mpr ⟨d, ⟨hd, h₁⟩, h₂⟩, fun hb ↦ by
        obtain ⟨d, hd, h⟩ := mem_iUnion₂.mp hb
        exact lt_of_lt_of_le h hd.2⟩
    rw [hu]
    let _ := generateFrom (Ioi '' D ∪ Iio '' F)
    exact isOpen_iUnion fun d ↦ isOpen_iUnion fun hd ↦ .basic _ <| .inr <| mem_image_of_mem _ hd.1

end TopologyByExample.SmallDiagonal

