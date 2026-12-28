/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Data.Nat.Pairing

/-!
# Disjoint choices of intermediate labels in weakly infinite dimension

A locally finite numbered open cover can be replaced by open sets meeting
only their immediate neighbours, with each new index between two original
indices at every point of the set. The unions for even and odd labels give
a two-element cover, to which the partition property of weakly infinite
dimension applies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.WeaklyInfiniteDimensionalSpace

variable {X : Type*} [TopologicalSpace X]

private theorem nested [NormalSpace X] (U K : ℕ → Set X)
    (ho : ∀ i, IsOpen (U i)) (hk : ∀ i, IsClosed (K i)) (hs : ∀ i, K i ⊆ U i) :
    ∃ F W : ℕ → Set X, (∀ i, IsClosed (F i)) ∧ (∀ i, IsOpen (W i)) ∧
      (∀ i, K i ⊆ F i) ∧ (∀ i, F i ⊆ W i) ∧ (∀ i, W i ⊆ F (i + 1)) ∧
      ∀ i, W i ⊆ ⋃ j ≤ i, U j := by
  let V (i : ℕ) := ⋃ j ≤ i, U j
  have hV (i : ℕ) : IsOpen (V i) := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ ho j
  have hsub (i : ℕ) : K i ⊆ V i :=
    (hs i).trans (subset_iUnion₂_of_subset i le_rfl Subset.rfl)
  let D (i : ℕ) := {F : Set X // IsClosed F ∧ F ⊆ V i ∧ K i ⊆ F}
  choose W hw hw' hw'' using fun i (F : D i) ↦
    normal_exists_closure_subset F.property.1 (hV i) F.property.2.1
  have hm (i : ℕ) : V i ⊆ V (i + 1) :=
    iUnion₂_subset fun j hj ↦ subset_iUnion₂_of_subset j (Nat.le_succ_of_le hj) Subset.rfl
  let next (i : ℕ) (F : D i) : D (i + 1) :=
    ⟨closure (W i F) ∪ K (i + 1), isClosed_closure.union (hk _),
      union_subset ((hw'' i F).trans (hm i)) (hsub _), subset_union_right⟩
  let f : ∀ i, D i := Nat.rec ⟨K 0, hk 0, hsub 0, Subset.rfl⟩ next
  exact ⟨fun i ↦ (f i).val, fun i ↦ W i (f i), fun i ↦ (f i).property.1,
    fun i ↦ hw i _, fun i ↦ (f i).property.2.2, fun i ↦ hw' i _,
    fun i ↦ subset_closure.trans subset_union_left, fun i ↦ subset_closure.trans (hw'' i _)⟩

/-- Reindex a locally finite open cover by sets meeting only adjacent
indices. Each new index lies between two original indices at that point. -/
theorem intermediate_cover [NormalSpace X] (U : ℕ → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) (hf : LocallyFinite U) :
    ∃ V : ℕ → Set X, (∀ i, IsOpen (V i)) ∧ (⋃ i, V i) = univ ∧
      (∀ i j, i + 1 < j → Disjoint (V i) (V j)) ∧
      ∀ i x, x ∈ V i → (∃ j ≤ i, x ∈ U j) ∧ ∃ k ≥ i, x ∈ U k := by
  classical
  obtain ⟨K, hK, hk, hs⟩ := exists_iUnion_eq_closed_subset ho hf.point_finite hc
  obtain ⟨F, W, hF, hW, hfK, hfW, hwF, hwU⟩ := nested U K ho hk hs
  let V (i : ℕ) := W i \ ⋃ j < i, F j
  have hm (x : X) : ∃ i, x ∈ K i := mem_iUnion.mp (hK.symm.subset (mem_univ x))
  refine ⟨V, fun i ↦ (hW i).sdiff ((finite_Iio i).isClosed_biUnion fun j _ ↦ hF j),
    eq_univ_of_forall fun x ↦ ?_, ?_, ?_⟩
  · have he : ∃ i, x ∈ W i := by
      obtain ⟨i, hi⟩ := hm x
      exact ⟨i, hfW i (hfK i hi)⟩
    refine mem_iUnion.mpr ⟨Nat.find he, Nat.find_spec he, ?_⟩
    intro hx
    obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.mp hx
    exact Nat.find_min he hj (hfW j hjx)
  · intro i j hij
    exact disjoint_left.mpr fun _ hi hj ↦ hj.2 (mem_iUnion₂.mpr ⟨i + 1, hij, hwF i hi.1⟩)
  · intro i x hx
    obtain ⟨k, hkm⟩ := hm x
    obtain ⟨j, hj, hm⟩ := mem_iUnion₂.mp (hwU i hx.1)
    refine ⟨⟨j, hj, hm⟩, k, ?_, hs k hkm⟩
    exact le_of_not_gt fun hlt ↦ hx.2 (mem_iUnion₂.mpr ⟨k, hlt, hfK k hkm⟩)

variable [WeaklyInfiniteDimensionalSpace X]

/-- Two-element open covers admit disjoint open partial refinements
whose combined union covers the space. -/
theorem binary (A B : ℕ → Set X) (ha : ∀ n, IsOpen (A n)) (hb : ∀ n, IsOpen (B n))
    (hc : ∀ n, A n ∪ B n = univ) :
    ∃ U V : ℕ → Set X, (∀ n, IsOpen (U n)) ∧ (∀ n, IsOpen (V n)) ∧
      (∀ n, U n ⊆ A n) ∧ (∀ n, V n ⊆ B n) ∧ (∀ n, Disjoint (U n) (V n)) ∧
      ∀ x, ∃ n, x ∈ U n ∪ V n := by
  have hd (n : ℕ) : Disjoint (B n)ᶜ (A n)ᶜ := by
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    exact ((hc n).symm.subset (mem_univ x)).elim hy hx
  obtain ⟨L, hl, he⟩ := WeaklyInfiniteDimensionalSpace.out
    (fun n ↦ (B n)ᶜ) (fun n ↦ (A n)ᶜ)
    (fun n ↦ ⟨(hb n).isClosed_compl, (ha n).isClosed_compl, hd n⟩)
  choose U V hu hv hd' hbu hav huv using fun n ↦ (hl n).2
  refine ⟨U, V, hu, hv, ?_, ?_, hd', ?_⟩
  · exact fun n x hx ↦ by_contra fun hn ↦ disjoint_left.mp (hd' n) hx (hav n hn)
  · exact fun n x hx ↦ by_contra fun hn ↦ disjoint_left.mp (hd' n) (hbu n hn) hx
  · intro x
    by_contra! hn
    have hm : x ∈ ⋂ n, L n := by
      refine mem_iInter.mpr fun n ↦ ?_
      specialize hn n
      rw [huv n, notMem_compl_iff] at hn
      exact hn
    rw [he] at hm
    exact hm

private theorem choose_labels (V : ℕ → ℕ → Set X)
    (ho : ∀ n i, IsOpen (V n i)) (hc : ∀ n, ⋃ i, V n i = univ)
    (hd : ∀ n i j, i + 1 < j → Disjoint (V n i) (V n j)) :
    ∃ W : ℕ → ℕ → Set X, (∀ n i, IsOpen (W n i)) ∧ (∀ n i, W n i ⊆ V n i) ∧
      (∀ n, Pairwise fun i j ↦ Disjoint (W n i) (W n j)) ∧ ∀ x, ∃ n i, x ∈ W n i := by
  let A (n : ℕ) := ⋃ i : ℕ, ⋃ (_ : i % 2 = 0), V n i
  let B (n : ℕ) := ⋃ i : ℕ, ⋃ (_ : i % 2 ≠ 0), V n i
  have ha (n) : IsOpen (A n) := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho n i
  have hb (n) : IsOpen (B n) := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho n i
  have hab (n) : A n ∪ B n = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp ((hc n).symm.subset (mem_univ x))
    by_cases he : i % 2 = 0
    · exact Or.inl (mem_iUnion₂.mpr ⟨i, he, hi⟩)
    · exact Or.inr (mem_iUnion₂.mpr ⟨i, he, hi⟩)
  obtain ⟨U, T, hu, ht, hU, hT, hd', hcov⟩ := binary A B ha hb hab
  let W (n i : ℕ) := V n i ∩ (if i % 2 = 0 then U n else T n)
  refine ⟨W, fun n i ↦ (ho n i).inter ?_, fun _ _ ↦ inter_subset_left, ?_, ?_⟩
  · split
    · exact hu n
    · exact ht n
  · intro n i j hij
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    by_cases hij' : i + 1 < j
    · exact disjoint_left.mp (hd n i j hij') hx.1 hy.1
    by_cases hji : j + 1 < i
    · exact disjoint_left.mp (hd n j i hji) hy.1 hx.1
    have hi := hx.2
    have hj := hy.2
    split at hi <;> split at hj
    · omega
    · exact disjoint_left.mp (hd' n) hi hj
    · exact disjoint_left.mp (hd' n) hj hi
    · omega
  · intro x
    obtain ⟨n, h | h⟩ := hcov x
    · obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hU n h)
      exact ⟨n, i, hx, by simpa [hi] using h⟩
    · obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hT n h)
      exact ⟨n, i, hx, by simpa [hi] using h⟩

/-- For each of a sequence of locally finite covers choose disjoint open
sets labelled between two active cover indices at each point. Each point
belongs to the chosen sets at arbitrarily late stages. -/
theorem intermediate_often [NormalSpace X] (U : ℕ → ℕ → Set X)
    (ho : ∀ n i, IsOpen (U n i)) (hc : ∀ n, ⋃ i, U n i = univ)
    (hf : ∀ n, LocallyFinite (U n)) :
    ∃ W : ℕ → ℕ → Set X, (∀ n i, IsOpen (W n i)) ∧
      (∀ n i x, x ∈ W n i → (∃ j ≤ i, x ∈ U n j) ∧ ∃ k ≥ i, x ∈ U n k) ∧
      (∀ n, Pairwise fun i j ↦ Disjoint (W n i) (W n j)) ∧
        ∀ x m, ∃ n ≥ m, ∃ i, x ∈ W n i := by
  choose V hv he hd hs using fun n ↦ intermediate_cover (U n) (ho n) (hc n) (hf n)
  choose W hw hm hpair hcov using fun m ↦ choose_labels
    (fun n ↦ V (Nat.pair m n)) (fun _ ↦ hv _) (fun _ ↦ he _) (fun _ ↦ hd _)
  refine ⟨fun n ↦ W n.unpair.1 n.unpair.2, fun _ _ ↦ hw _ _ _, ?_,
    fun _ ↦ hpair _ _, fun x m ↦ ?_⟩
  · intro n i x hx
    apply hs n i x
    simpa only [Nat.pair_unpair] using hm _ _ i hx
  · obtain ⟨n, i, hx⟩ := hcov m x
    exact ⟨_, Nat.left_le_pair m n, i, by simpa only [Nat.unpair_pair] using hx⟩

end TopologyByExample.WeaklyInfiniteDimensionalSpace
