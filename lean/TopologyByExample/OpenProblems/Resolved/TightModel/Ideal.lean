/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Chain
public import TopologyByExample.Theorems.SparseTwin009

/-!
# The stationary P-ideal argument

For a family of at most ℵ₁ countable sets, the ideal of countable sets orthogonal
to it is a P-ideal when the bounding number is large. We apply the stationary-domain
version of Dow and Tall's P₂₂. The domain remains fixed throughout.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

open Filter CardinalCharacteristics

/-- P₂₂ on arbitrary stationary subsets of ω₁. The ideals contain all finite
subsets of their domain and are directed modulo finite sets. -/
def P22 : Prop :=
  ∀ S : Set Idx, IsStationary S → ∀ J : Set (Set Idx),
    (∀ A ∈ J, A ⊆ S ∧ A.Countable) →
    (∀ A ⊆ S, A.Finite → A ∈ J) →
    (∀ A ∈ J, ∀ B ⊆ A, B ∈ J) →
    (∀ A ∈ J, ∀ B ∈ J, A ∪ B ∈ J) →
    (∀ f : ℕ → Set Idx, (∀ n, f n ∈ J) → ∃ A ∈ J, ∀ n, (f n \ A).Finite) →
    (∃ E ⊆ S, IsStationary E ∧ ∀ A ⊆ E, A.Countable → A ∈ J) ∨
      ∃ D ⊆ S, IsStationary D ∧ ∀ A ⊆ D, A ∈ J → A.Finite

variable {I : Type}

/-- The ideal of countable subsets of the stationary domain meeting each test
set only finitely often. -/
def orthogonal (S : Set Idx) (T : I → Set Idx) : Set (Set Idx) :=
  {A | A ⊆ S ∧ A.Countable ∧ ∀ i, (A ∩ T i).Finite}

/-- A single eventual bound supplies the diagonal P-ideal witness. -/
theorem orthogonal_directed (hb : ℵ₁ < boundingNumber) (hi : #I ≤ ℵ₁)
    {S : Set Idx} {T : I → Set Idx} (f : ℕ → Set Idx)
    (hf : ∀ n, f n ∈ orthogonal S T) :
    ∃ A ∈ orthogonal S T, ∀ n, (f n \ A).Finite := by
  classical
  let D := ⋃ n, f n
  have hc : D.Countable := countable_iUnion fun n ↦ (hf n).2.1
  have := hc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat D
  let r (a : Idx) := if h : a ∈ D then e ⟨a,h⟩ else 0
  have hr : InjOn r D := by
    intro a ha b hb hab
    simp only [r, dite_eq_left ha, dite_eq_left hb] at hab
    exact congrArg Subtype.val (he hab)
  choose u hu using fun i n ↦ (((hf n).2.2 i).image r).bddAbove
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    (F := range u) ((mk_range_le.trans hi).trans_lt hb)
  let A := ⋃ n, {a ∈ f n | g n < r a}
  have hd : A ⊆ D := by
    intro a ha
    obtain ⟨n, hn⟩ := mem_iUnion.mp ha
    exact mem_iUnion.mpr ⟨n, hn.1⟩
  refine ⟨A, ⟨hd.trans (iUnion_subset fun n ↦ (hf n).1), hc.mono hd, fun i ↦ ?_⟩, fun n ↦ ?_⟩
  · obtain ⟨k, hk⟩ := eventually_atTop.mp (hg (u i) (mem_range_self i))
    refine ((finite_Iio k).biUnion (t := fun n ↦ f n ∩ T i) fun n _ ↦ (hf n).2.2 i).subset ?_
    rintro a ⟨ha, ht⟩
    obtain ⟨n, han, hlt⟩ := mem_iUnion.mp ha
    have hle : r a ≤ u i n := hu i n (mem_image_of_mem _ ⟨han, ht⟩)
    exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge fun h ↦ hlt.not_ge (hle.trans (hk n h)), han, ht⟩
  · have hinj : InjOn r (f n \ A) := hr.mono (sdiff_subset.trans (subset_iUnion f n))
    refine Set.Finite.of_finite_image ((finite_Iic (g n)).subset ?_) hinj
    rintro _ ⟨a, ⟨ha, hn⟩, rfl⟩
    exact le_of_not_gt fun h ↦ hn (mem_iUnion.mpr ⟨n, ha, h⟩)

/-- If every stationary subset has an infinite orthogonal subset then some
stationary subset is itself orthogonal. -/
theorem stationary_orthogonal (hp : P22) (hb : ℵ₁ < boundingNumber) (hi : #I ≤ ℵ₁)
    {S : Set Idx} (hs : IsStationary S) (T : I → Set Idx) (ht : ∀ i, (T i).Countable)
    (hex : ∀ D ⊆ S, IsStationary D → ∃ A ⊆ D, A.Infinite ∧ ∀ i, (A ∩ T i).Finite) :
    ∃ E ⊆ S, IsStationary E ∧ ∀ i, (E ∩ T i).Finite := by
  have hsub : ∀ A ∈ orthogonal S T, ∀ B ⊆ A, B ∈ orthogonal S T :=
    fun _ ha _ h ↦ ⟨h.trans ha.1, ha.2.1.mono h,
      fun i ↦ (ha.2.2 i).subset (inter_subset_inter_left _ h)⟩
  have hu : ∀ A ∈ orthogonal S T, ∀ B ∈ orthogonal S T, A ∪ B ∈ orthogonal S T := by
    intro A ha B hb
    refine ⟨union_subset ha.1 hb.1, ha.2.1.union hb.2.1, fun i ↦ ?_⟩
    rw [union_inter_distrib_right]
    exact (ha.2.2 i).union (hb.2.2 i)
  rcases hp S hs (orthogonal S T) (fun _ h ↦ ⟨h.1, h.2.1⟩)
    (fun _ h hf ↦ ⟨h, hf.countable, fun _ ↦ hf.subset inter_subset_left⟩)
    hsub hu (orthogonal_directed hb hi) with ⟨E, he, hE, hj⟩ | ⟨D, hd, hD, hj⟩
  · refine ⟨E, he, hE, fun i ↦ ?_⟩
    have h := (hj (E ∩ T i) inter_subset_left ((ht i).mono inter_subset_right)).2.2 i
    exact h.subset fun _ ha ↦ ⟨ha, ha.2⟩
  obtain ⟨A, ha, hA, ho⟩ := hex D hd hD
  obtain ⟨B, hba, hbc, hbi⟩ := hA.exists_subset_countable_infinite
  exact (hbi (hj B (hba.trans ha) ⟨(hba.trans ha).trans hd, hbc,
    fun i ↦ (ho i).subset (fun _ h ↦ ⟨hba h.1, h.2⟩)⟩)).elim

end TopologyByExample.TightReflection
