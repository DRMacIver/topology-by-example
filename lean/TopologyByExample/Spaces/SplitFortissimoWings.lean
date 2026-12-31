/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CocountableDeletedSquare
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.LocalProperties
public import Mathlib.Analysis.Real.Cardinality

/-!
# A Fortissimo space with two tips and private sequences

Each tip sees all but countably many points of a common discrete set.
Its own convergent sequence allows regular open sets to separate the tips.
The deleted square is Lindelöf despite the size of the discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.SplitFortissimoWings

/-- Each of two tips has its own isolated sequence. -/
inductive Space
  /-- A point of the large discrete set. -/
  | dot (a : Set (Set ℝ))
  /-- An isolated term of one private sequence. -/
  | term (i : Bool) (n : ℕ)
  /-- The limit of the corresponding sequence. -/
  | tip (i : Bool)

open Space

instance : Nontrivial Space := ⟨tip true, tip false, by simp⟩

/-- A neighbourhood of a tip is cocountable and contains a tail of its own sequence. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ i, tip i ∈ U → Uᶜ.Countable ∧ (term i ⁻¹' Uᶜ).Finite
  isOpen_univ := fun _ _ ↦ by simp
  isOpen_inter U V hu hv i hi := by
    rw [compl_inter, preimage_union]
    exact ⟨(hu i hi.1).1.union (hv i hi.2).1, (hu i hi.1).2.union (hv i hi.2).2⟩
  isOpen_sUnion S hs i hi := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hi
    have h := compl_subset_compl.mpr (subset_sUnion_of_mem hu)
    exact ⟨(hs _ hu i hx).1.mono h, (hs _ hu i hx).2.subset (preimage_mono h)⟩

private theorem isolated {x : Space} (h : ∀ i, tip i ≠ x) : IsOpen {x} :=
  fun i hi ↦ (h i hi).elim

instance : T1Space Space where
  t1 x := by
    refine isOpen_compl_iff.mp fun i _ ↦ ?_
    rw [compl_compl]
    exact ⟨countable_singleton _, (finite_singleton _).preimage
      (show Injective (term i) from fun _ _ he ↦ (term.inj he).2).injOn⟩

private def wing (i : Bool) : Set Space := range dot ∪ range (term i) ∪ {tip i}

private theorem open_wing (i : Bool) : IsOpen (wing i) := by
  intro j hj
  have hji : j = i := by simpa [wing] using hj
  subst j
  constructor
  · apply ((countable_range tip).union (countable_range fun p : Bool × ℕ ↦ term p.1 p.2)).mono
    rintro (a | ⟨j, n⟩ | j) hx
    · exact (hx (Or.inl (Or.inl (mem_range_self a)))).elim
    · exact Or.inr ⟨(j, n), rfl⟩
    · exact Or.inl (mem_range_self j)
  · exact finite_empty.subset fun n hn ↦ (hn (Or.inl (Or.inr (mem_range_self n)))).elim

private theorem regular_wing (i : Bool) : IsRegularOpen (wing i) := by
  have ht (j : Bool) (h : j ≠ i) (n : ℕ) : term j n ∉ closure (wing i) := by
    intro hx
    have ho := isolated (x := term j n) (by simp)
    obtain ⟨x, he, hw⟩ := mem_closure_iff.mp hx _ ho (mem_singleton _)
    rw [mem_singleton_iff] at he
    subst x
    simp [wing, h.symm] at hw
  rw [isRegularOpen_iff]
  refine Subset.antisymm ?_ (interior_maximal subset_closure (open_wing i))
  rintro (a | ⟨j, n⟩ | j) hx
  · exact Or.inl (Or.inl (mem_range_self a))
  · by_cases h : j = i
    · subst j
      exact Or.inl (Or.inr (mem_range_self _))
    exact (ht j h n (interior_subset hx)).elim
  · by_cases h : j = i
    · exact Or.inr (congrArg tip h)
    obtain ⟨U, hu, ho, hm⟩ := mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hx)
    obtain ⟨n, hn⟩ := ((ho j hm).2.infinite_compl).nonempty
    exact (ht j h n (hu (not_not.mp hn))).elim

private theorem regular_of_clopen {U : Set Space} (h : IsClopen U) : IsRegularOpen U := by
  rw [isRegularOpen_iff, h.1.closure_eq, h.2.interior_eq]

/-- The private rows prevent the other tip from entering the regularisation. -/
theorem semiHausdorff : SemiHausdorffSpace Space := by
  constructor
  intro x y hxy
  by_cases hx : ∃ i, tip i = x
  · obtain ⟨i, rfl⟩ := hx
    by_cases hy : ∃ j, tip j = y
    · obtain ⟨j, rfl⟩ := hy
      have hij : j ≠ i := fun h ↦ hxy (congrArg tip h.symm)
      exact ⟨_, regular_wing i, Or.inr rfl, by simp [wing, hij]⟩
    have hc : IsClopen {y} := ⟨isClosed_singleton, isolated (not_exists.mp hy)⟩
    exact ⟨_, regular_of_clopen hc.compl, hxy, fun h ↦ h rfl⟩
  exact ⟨_, regular_of_clopen ⟨isClosed_singleton, isolated (not_exists.mp hx)⟩, rfl, hxy.symm⟩

/-- Each tip has only cocountable neighbourhoods. -/
theorem deletedSquare : LindelofDeletedSquare Space :=
  LindelofDeletedSquare.of_two_cocountable_points (show tip false ≠ tip true by simp)
    (fun _ hx ho ↦ (ho _ hx).1) (fun _ hx ho ↦ (ho _ hx).1)

/-- The common discrete part already has size strictly above the double continuum. -/
theorem large : ¬ #Space ≤ 2 ^ 𝔠 := by
  have h := mk_le_of_injective (show Injective dot from fun _ _ he ↦ dot.inj he)
  rw [mk_set, mk_set, mk_real] at h
  exact (lt_of_lt_of_le (cantor _) h).not_ge

private theorem closed_dots {A : Set Space} (ha : A ⊆ range dot) (hc : A.Countable) :
    IsClosed A := by
  refine isOpen_compl_iff.mp fun i _ ↦ ?_
  rw [compl_compl]
  refine ⟨hc, finite_empty.subset fun n hn ↦ ?_⟩
  obtain ⟨a, he⟩ := ha hn
  cases he

private theorem compact_dots {K : Set Space} (hk : IsCompact K) : (K ∩ range dot).Finite := by
  by_contra hi
  obtain ⟨A, ha, hc, hinf⟩ := Set.Infinite.exists_subset_countable_infinite hi
  have hc' := closed_dots (ha.trans inter_subset_right) hc
  refine hinf ((hk.of_isClosed_subset hc' (ha.trans inter_subset_left)).finite
    (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_))
  obtain ⟨a, rfl⟩ := (ha hx).2
  exact ⟨_, isolated (x := dot a) (by simp), inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩

private theorem hausdorff {S : Set Space}
    (hs : ∀ i j : Bool, tip i ∈ S → tip j ∈ S → i ≠ j → (S ∩ range dot).Countable) :
    T2Space S := by
  constructor
  rintro ⟨x, hx⟩ ⟨y, hy⟩ hn
  have hne : x ≠ y := fun e ↦ hn (Subtype.ext e)
  have lift {U V : Set Space} (hu : IsOpen U) (hv : IsOpen V)
      (hxy : x ∈ U) (hyx : y ∈ V) (hd : ∀ z ∈ S, z ∈ U → z ∉ V) :
      ∃ A B : Set S, IsOpen A ∧ IsOpen B ∧ (⟨x, hx⟩ : S) ∈ A ∧
        (⟨y, hy⟩ : S) ∈ B ∧ Disjoint A B :=
    ⟨_, _, hu.preimage continuous_subtypeVal, hv.preimage continuous_subtypeVal, hxy, hyx,
      disjoint_left.mpr fun z ↦ hd z.val z.prop⟩
  by_cases h : ∃ i, tip i = x
  · obtain ⟨i, rfl⟩ := h
    by_cases h' : ∃ j, tip j = y
    · obtain ⟨j, rfl⟩ := h'
      have hij : i ≠ j := mt (congrArg tip) hne
      have ha := closed_dots inter_subset_right (hs i j hx hy hij)
      refine lift ((open_wing i).sdiff ha) (open_wing j)
        ⟨Or.inr rfl, by simp⟩ (Or.inr rfl) ?_
      rintro (a | ⟨k, n⟩ | k) hz ⟨hw, hd⟩ ht
      · exact hd ⟨hz, mem_range_self a⟩
      · have h₁ : i = k := by simpa [wing] using hw
        have h₂ : j = k := by simpa [wing] using ht
        exact hij (h₁.trans h₂.symm)
      · have h₁ : k = i := by simpa [wing] using hw
        have h₂ : k = j := by simpa [wing] using ht
        exact hij (h₁.symm.trans h₂)
    exact lift isOpen_compl_singleton (isolated (not_exists.mp h')) hne rfl fun _ _ h ↦ h
  exact lift (isolated (not_exists.mp h)) isOpen_compl_singleton rfl hne.symm
    fun _ _ h k ↦ k h

/-- Each point belongs to an open Hausdorff subspace with just one tip. -/
theorem locallyHausdorff : LocallyHausdorffSpace Space := by
  constructor
  intro x
  obtain ⟨k, hk⟩ : ∃ i, x ≠ tip i := by
    by_cases h : x = tip false
    · exact ⟨true, by simp [h]⟩
    exact ⟨false, h⟩
  refine ⟨{tip k}ᶜ, isOpen_compl_singleton.mem_nhds hk, hausdorff fun i j hi hj hij ↦ ?_⟩
  cases k <;> cases i <;> cases j <;> simp_all

/-- Each compact subset lies in a closed Hausdorff subspace obtained by
retaining a finite part of the common discrete set. -/
theorem kcSquare : KCSquare Space := by
  refine kcSquare_iff.mpr fun K hk ↦ ?_
  have hf := (compact_dots hk).countable
  let F := K ∪ (range dot)ᶜ
  have hc : IsClosed F := by
    refine isOpen_compl_iff.mp fun i hi ↦ ?_
    exact (hi (Or.inr (by simp))).elim
  have hs : F ∩ range dot ⊆ K ∩ range dot := fun x hx ↦
    ⟨Or.resolve_right hx.1 (not_not.mpr hx.2), hx.2⟩
  have ht : T2Space F := hausdorff fun _ _ _ _ _ ↦ hf.mono hs
  have he : (Subtype.val : F → Space) '' (Subtype.val ⁻¹' K : Set F) = K :=
    image_preimage_eq_of_subset (by rw [Subtype.range_coe]; exact subset_union_left)
  have hd : IsCompact (Subtype.val ⁻¹' K : Set F) :=
    IsEmbedding.subtypeVal.isCompact_iff.mpr (he.symm ▸ hk)
  refine ⟨?_, hausdorff fun _ _ _ _ _ ↦ hf⟩
  exact he ▸ hc.isClosedEmbedding_subtypeVal.isClosedMap _ hd.isClosed

end TopologyByExample.SplitFortissimoWings
