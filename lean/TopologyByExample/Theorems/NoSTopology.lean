/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Tactic.TypeStar

/-!
# From a free set to hereditary Lindelöfness

We adapt Todorčević's argument for excluding S-spaces, presented by
Teruyuki Yorioka in [Killing some S-spaces by a coherent Suslin tree][slides]
(Joint FWF-JSPS Seminar on Forcing in Set Theory, 24 January 2012, slides 12–15).

[slides]: https://www.winterschool.eu/files/212-Yorioka_Killing_some_S-spaces_by_a_coherent_Suslin_treeKilling_some_S-spaces_by_a_coherent_Suslin_tree.pdf#page=12

We use David R. MacIver's right-separated sequence lemma from
`CompactHausdorffBatch7LitTheorems` and his countable spread criterion
`CountableSpread.countable_index`.

Shrink the right-separating neighbourhoods to closed neighbourhoods.
Avoiding finitely many earlier ones at each index lets us arrange that any
finite list of points is missed arbitrarily late. If all countable subsets
of an uncountable set could be covered by finitely many of the resulting
neighbourhoods, we could recursively separate uncountably many points
from their predecessors as well as their successors.

This file was written by Codex (OpenAI GPT-6) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NoS

variable {X : Type*} [TopologicalSpace X]

/-- Every finite set occurs as a request outside any given countable set. -/
private theorem requests :
    ∃ R : OmegaOne → Finset OmegaOne, ∀ A : Set OmegaOne, A.Countable →
      ∀ F : Finset OmegaOne, ∃ i ∉ A, i ∉ F ∧ R i = F := by
  obtain ⟨e⟩ : Nonempty ((Finset OmegaOne × OmegaOne) ≃ OmegaOne) := Cardinal.eq.mp (by
    simp only [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_finset_of_infinite,
      Cardinal.mul_eq_self (Cardinal.aleph0_le_mk OmegaOne)])
  refine ⟨fun i ↦ (e.symm i).1, fun A hA F ↦ ?_⟩
  have hs := (hA.union F.countable_toSet).image (fun i ↦ (e.symm i).2)
  obtain ⟨j, hj⟩ := (ne_univ_iff_exists_notMem
    ((fun i ↦ (e.symm i).2) '' (A ∪ (F : Set OmegaOne)))).mp
    (fun he ↦ not_countable_univ (he ▸ hs))
  have hout : e (F, j) ∉ A ∪ (F : Set OmegaOne) :=
    fun h ↦ hj ⟨_, h, by simp⟩
  exact ⟨e (F, j), fun h ↦ hout (.inl h), fun h ↦ hout (.inr h), by simp⟩

/-- Closed right-separators avoiding any prescribed finite list arbitrarily late. -/
private theorem closed_sequence [RegularSpace X] (hn : ¬HereditarilyLindelofSpace X) :
    ∃ (x : OmegaOne → X) (V : OmegaOne → Set X),
      (∀ i, IsClosed (V i)) ∧ (∀ i, x i ∈ interior (V i)) ∧
      (∀ i j, i < j → x j ∉ V i) ∧
      ∀ A : Set OmegaOne, A.Countable → ∀ F : Finset OmegaOne,
        ∃ i ∉ A, ∀ j ∈ F, x j ∉ V i := by
  classical
  obtain ⟨x, U, ho, hr⟩ :=
    CompactHausdorff.exists_rightSeparated_of_not_hereditarilyLindelof hn
  choose W hw hc hs using fun i ↦ exists_mem_nhds_isClosed_subset ((ho i).1.mem_nhds (ho i).2)
  have hl (i j : OmegaOne) (hij : i < j) : x j ∉ W i := fun h ↦ hr i j hij (hs i h)
  obtain ⟨R, hR⟩ := requests
  let L (i : OmegaOne) := (R i).filter (· < i)
  have hne (i : OmegaOne) : (W i \ ⋃ j ∈ L i, W j) ∈ 𝓝 (x i) := by
    refine Filter.inter_mem (hw i)
      ((isClosed_biUnion_finset fun j _ ↦ hc j).isOpen_compl.mem_nhds ?_)
    intro h
    obtain ⟨j, hj, hjw⟩ := mem_iUnion₂.mp h
    exact hl j i (Finset.mem_filter.mp hj).2 hjw
  choose V hv hvc hsub using fun i ↦ exists_mem_nhds_isClosed_subset (hne i)
  refine ⟨x, V, hvc, fun i ↦ mem_interior_iff_mem_nhds.mpr (hv i),
    fun i j hij h ↦ hl i j hij (hsub i h).1, ?_⟩
  intro A hA F
  obtain ⟨i, hi, hiF, he⟩ := hR A hA F
  refine ⟨i, hi, fun j hj h ↦ ?_⟩
  rcases lt_or_gt_of_ne (show j ≠ i from fun e ↦ hiF (e ▸ hj)) with hji | hij
  · have hjr : j ∈ R i := he.symm ▸ hj
    exact (hsub i h).2 (mem_iUnion₂.mpr
      ⟨j, Finset.mem_filter.mpr ⟨hjr, hji⟩, mem_of_mem_nhds (hw j)⟩)
  · exact hl i j hij (hsub i h).1

variable [CountableSpread X]

/-- Among the points indexed by any uncountable set, a countable selection already
escapes all finite unions of the right-separating closed neighbourhoods. -/
private theorem countable_selection (x : OmegaOne → X) (V : OmegaOne → Set X)
    (hc : ∀ i, IsClosed (V i)) (hm : ∀ i, x i ∈ interior (V i))
    (hr : ∀ i j, i < j → x j ∉ V i) (A : Set OmegaOne) (hA : ¬ A.Countable) :
    ∃ B : Set OmegaOne, B ⊆ A ∧ B.Countable ∧
      ∀ F : Finset OmegaOne, ∃ b ∈ B, ∀ f ∈ F, x b ∉ V f := by
  classical
  by_contra! hbad
  -- Extend any countable list by a point with a neighbourhood missing the list's
  -- members in A and all later points.
  have step (C : Set OmegaOne) (hC : C.Countable) :
      ∃ b ∈ A, (∀ i ∈ C, i < b) ∧ ∃ W : Set X, IsOpen W ∧ x b ∈ W ∧
        (∀ i ∈ C, i ∈ A → x i ∉ W) ∧ ∀ i, b < i → x i ∉ W := by
    obtain ⟨F, hF⟩ := hbad (C ∩ A) inter_subset_right (hC.mono inter_subset_left)
    obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hC.union F.countable_toSet)
    obtain ⟨b, hb, hab⟩ : ∃ b ∈ A, a < b := by
      by_contra! h
      exact hA ((OmegaOne.countable_Iic a).mono fun i hi ↦ h i hi)
    refine ⟨b, hb, fun i hi ↦ lt_of_le_of_lt (ha (.inl hi)) hab,
      interior (V b) \ ⋃ f ∈ F, V f, isOpen_interior.sdiff (isClosed_biUnion_finset fun f _ ↦
        hc f), ⟨hm b, ?_⟩, ?_, fun i hi h ↦ hr b i hi (interior_subset h.1)⟩
    · intro h
      obtain ⟨f, hf, hbf⟩ := mem_iUnion₂.mp h
      exact hr f b (lt_of_le_of_lt (ha (.inr hf)) hab) hbf
    · intro i hi hia h
      obtain ⟨f, hf, hif⟩ := hF i ⟨hi, hia⟩
      exact h.2 (mem_iUnion₂.mpr ⟨f, hf, hif⟩)
  let pick (a : OmegaOne) (f : ∀ i < a, OmegaOne) : OmegaOne := by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    exact (step (range fun i : Iio a ↦ f i.val i.property) (countable_range _)).choose
  let s : OmegaOne → OmegaOne := wellFounded_lt.fix pick
  have good (a : OmegaOne) : s a ∈ A ∧ (∀ i < a, s i < s a) ∧
      ∃ W : Set X, IsOpen W ∧ x (s a) ∈ W ∧ (∀ i < a, s i ∈ A → x (s i) ∉ W) ∧
        ∀ j, s a < j → x j ∉ W := by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    let C := range fun i : Iio a ↦ s i.val
    have he : s a = pick a (fun i _ ↦ s i) := wellFounded_lt.fix_eq pick a
    change s a = (step C (countable_range _)).choose at he
    have hstep := (step C (countable_range _)).choose_spec
    rw [← he] at hstep
    obtain ⟨hsa, hlt, W, ho, hw, hl, ht⟩ := hstep
    have hmem (i : OmegaOne) (hi : i < a) : s i ∈ C := ⟨⟨i, hi⟩, rfl⟩
    exact ⟨hsa, fun i hi ↦ hlt _ (hmem i hi), W, ho, hw,
      fun i hi ↦ hl _ (hmem i hi), ht⟩
  choose W ho hw hl ht using fun a ↦ (good a).2.2
  refine not_countable (CountableSpread.countable_index (fun i ↦ x (s i)) W ho ?_)
  intro i j
  refine ⟨fun h ↦ ?_, by rintro rfl; exact hw _⟩
  rcases lt_trichotomy i j with hij | hij | hij
  · exact (ht i _ ((good j).2.1 i hij) h).elim
  · exact hij
  · exact (hl i j hij (good j).1 h).elim

variable (h : ∀ U : OmegaOne → Set OmegaOne,
  (∀ A : Set OmegaOne, ¬A.Countable → ∃ B : Set OmegaOne, B ⊆ A ∧ B.Countable ∧
    ∀ F : Finset OmegaOne, ∃ b ∈ B, ∀ f ∈ F, b ∉ U f) →
  (∀ A : Set OmegaOne, A.Countable → ∀ F : Finset OmegaOne, ∃ x ∉ A, ∀ f ∈ F, f ∉ U x) →
  ∃ D : Set OmegaOne, ¬D.Countable ∧ ∀ x ∈ D, ∀ y ∈ D, x < y → x ∉ U y)

include h

/-- A free set of indices would yield an uncountable discrete subspace. -/
theorem regular [RegularSpace X] : HereditarilyLindelofSpace X := by
  by_contra hn
  obtain ⟨x, V, hc, hm, hr, hf⟩ := closed_sequence hn
  obtain ⟨D, hD, hd⟩ := h (fun i ↦ x ⁻¹' V i) (countable_selection x V hc hm hr) hf
  refine hD (countable_coe_iff.mp (CountableSpread.countable_index
    (fun i : D ↦ x i.val) (fun i ↦ interior (V i.val)) (fun _ ↦ isOpen_interior) ?_))
  intro i j
  refine ⟨fun hij ↦ ?_, by rintro rfl; exact hm _⟩
  by_contra hne
  rcases lt_or_gt_of_ne (show j.val ≠ i.val from fun e ↦ hne (Subtype.ext e.symm)) with hji | hij'
  · exact hd j.val j.property i.val i.property hji (show x j.val ∈ V i.val from interior_subset hij)
  · exact hr i.val j.val hij' (interior_subset hij)

/-- A clopen basis gives regularity even without any separation axiom. -/
theorem zero_dimensional [ZeroDimensionalSpace X] : HereditarilyLindelofSpace X :=
  regular h

/-- Countably many regular pieces suffice. -/
theorem of_regular_cover (A : ℕ → Set X) (hA : (⋃ n, A n) = univ)
    (hd : ∀ n, RegularSpace (A n)) : HereditarilyLindelofSpace X := by
  constructor
  intro S _
  have he : S = ⋃ n, Subtype.val '' (Subtype.val ⁻¹' S : Set (A n)) := by
    ext x
    constructor
    · intro hx
      obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp hA x
      exact mem_iUnion.mpr ⟨n, ⟨x, hn⟩, hx, rfl⟩
    · intro hx
      obtain ⟨n, y, hy, rfl⟩ := mem_iUnion.mp hx
      exact hy
  rw [he]
  refine isLindelof_iUnion fun n ↦ ?_
  have := hd n
  have : CountableSpread (A n) := countableSpread_of_embedding IsEmbedding.subtypeVal
  have : HereditarilyLindelofSpace (A n) := regular h
  exact (HereditarilyLindelofSpace.isLindelof _).image continuous_subtypeVal

/-- Countable dimension suffices without any separation axiom. -/
theorem countable_dimensional [CountableDimensionalSpace X] : HereditarilyLindelofSpace X := by
  obtain ⟨A, hA, hd⟩ := CountableDimensionalSpace.out (X := X)
  refine of_regular_cover h A hA fun n ↦ ?_
  have := hd n
  infer_instance

end TopologyByExample.NoS
