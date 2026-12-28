/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Small
import all TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems

/-!
# Compact spaces of countable spread

In the model obtained by forcing with a coherent Souslin tree, a compact Hausdorff space without
uncountable discrete subspaces is hereditarily Lindelöf. Otherwise there is a right-separated
sequence of length `ω₁`, and we may project the space to a compact space `K` of weight at most `ℵ₁`
in which the sequence is still right-separated. The space `K` is sequential. Cover the points of the
sequence by the interiors of closed sets `F i` which contain countably many of its points.
The dichotomy for `P`-ideals leaves two cases. In the first, some uncountable subsequence meets each
`F i` in a finite set, so that it is discrete. In the second, every sequence of points of some
uncountable subsequence meets some `F i` infinitely often; by the bounding number the same is true
for the points in the sequential closure, which is compact and thus covered by finitely many of the
sets `F i`.

The method is that of Dow and Tall, *Hereditarily normal manifolds of dimension greater than one may
all be metrizable*, and of Todorcevic's work on the `P`-ideal dichotomy.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal Order Function Filter
open scoped TopologyByExample

namespace TopologyByExample.OpenProblems.Resolved.SpreadLindelof

open CompactHausdorff OrdinalCombinatorics TightReflection
open Cardinals Cardinals.Standard CardinalCharacteristics

local notation "𝔟" => CardinalCharacteristics.boundingNumber

local notation "𝔰" => CardinalCharacteristics.splittingNumber

variable {K : Type} [TopologicalSpace K]

/-- In a sequential compact space, a subsequence without infinite parts orthogonal to the closed
sets `F i` is covered by finitely many of them. -/
theorem exists_orthogonal [CompactSpace K] [SequentialSpace K] (hb : ℵ₁ < 𝔟)
    {I : Type} (hi : #I ≤ ℵ₁) (y : Idx → K) (F W : I → Set K) (hF : ∀ i, IsClosed (F i))
    (hW : ∀ i, IsOpen (W i)) (hFW : ∀ i, F i ⊆ W i) (hy : ∀ a, ∃ i, y a ∈ F i)
    (hc : ∀ i, {a | y a ∈ W i}.Countable) {D : Set Idx} (hD : ¬ D.Countable) :
    ∃ A ⊆ D, A.Infinite ∧ ∀ i, (A ∩ {a | y a ∈ F i}).Finite := by
  let Q : Set K := {z | ∃ c : ℕ → Idx, (∀ k, c k ∈ D) ∧
    ∀ i, z ∉ F i → ∀ᶠ k in atTop, y (c k) ∉ F i}
  have hQ : IsClosed Q := by
    refine IsSeqClosed.isClosed fun z p hz hp ↦ ?_
    choose c hcD hcF using hz
    have h1 (i : I) (h : p ∉ F i) : ∃ u : ℕ → ℕ, ∀ᶠ m in atTop, ∀ k ≥ u m, y (c m k) ∉ F i := by
      have h2 (m : ℕ) : ∃ u : ℕ, z m ∉ F i → ∀ k ≥ u, y (c m k) ∉ F i := by
        by_cases hm : z m ∈ F i
        · exact ⟨0, fun h ↦ (h hm).elim⟩
        · obtain ⟨u, hu⟩ := eventually_atTop.mp (hcF m i hm)
          exact ⟨u, fun _ ↦ hu⟩
      choose u hu using h2
      exact ⟨u, (hp.eventually ((hF i).isOpen_compl.mem_nhds h)).mono fun m hm ↦ hu m hm⟩
    choose! u hu using h1
    obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
      (F := range u) ((mk_range_le.trans hi).trans_lt hb)
    refine ⟨fun m ↦ c m (g m), fun m ↦ hcD _ _, fun i h ↦ ?_⟩
    filter_upwards [hu i h, hg (u i) (mem_range_self i)] with m h1 h2
    exact h1 _ h2
  have hDQ : ∀ a ∈ D, y a ∈ Q := fun a ha ↦ ⟨fun _ ↦ a, fun _ ↦ ha, fun i h ↦ Eventually.of_forall
    fun _ ↦ h⟩
  by_cases hcov : Q ⊆ ⋃ i, W i
  · obtain ⟨t, ht⟩ := hQ.isCompact.elim_finite_subcover W hW hcov
    refine (hD ((t.finite_toSet.countable.biUnion fun i _ ↦ hc i).mono fun a ha ↦ ?_)).elim
    obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (ht (hDQ a ha))
    exact mem_iUnion₂.mpr ⟨i, hi, h⟩
  · obtain ⟨z, ⟨c, hcD, hcF⟩, hz⟩ := not_subset.mp hcov
    have hz' (i : I) : ∀ᶠ k in atTop, y (c k) ∉ F i :=
      hcF i fun h ↦ hz (mem_iUnion.mpr ⟨i, hFW i h⟩)
    refine ⟨range c, range_subset_iff.mpr hcD, fun hfin ↦ ?_, fun i ↦ ?_⟩
    · have : ∀ᶠ k in atTop, ∀ a ∈ range c, c k ≠ a := by
        refine (eventually_all_finite hfin).mpr fun a _ ↦ ?_
        obtain ⟨i, hi⟩ := hy a
        exact (hz' i).mono fun k hk h ↦ hk (h ▸ hi)
      obtain ⟨k, hk⟩ := this.exists
      exact hk _ (mem_range_self k) rfl
    · obtain ⟨N, hN⟩ := eventually_atTop.mp (hz' i)
      refine ((finite_Iio N).image c).subset ?_
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      exact ⟨k, lt_of_not_ge fun h ↦ hN k h hk, rfl⟩

/-- Sequential compacta of countable spread have no right-separated sequences of length `ω₁`. -/
theorem no_sequence [CompactSpace K] [SequentialSpace K] [CountableSpread K] [T1Space K]
    (hp : P22) (hb : ℵ₁ < 𝔟) {I : Type} (hi : #I ≤ ℵ₁) (y : Idx → K)
    (hinj : Injective y) (F W : I → Set K) (hF : ∀ i, IsClosed (F i)) (hW : ∀ i, IsOpen (W i))
    (hFW : ∀ i, F i ⊆ W i) (hy : ∀ a, ∃ i, y a ∈ interior (F i))
    (hc : ∀ i, {a | y a ∈ W i}.Countable) : False := by
  have hs : IsStationary (Set.univ : Set Idx) := isStationary_univ_iff.mpr inferInstance
  obtain ⟨E, -, hE, hf⟩ := stationary_orthogonal hp hb hi hs (fun i ↦ {a | y a ∈ F i})
    (fun i ↦ (hc i).mono fun _ h ↦ hFW i h) fun D _ hD ↦
      exists_orthogonal hb hi y F W hF hW hFW
        (fun a ↦ (hy a).imp fun i h ↦ interior_subset h) hc (not_countable_of_isStationary hD)
  have hd : IsDiscrete (y '' E) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨a, ha, rfl⟩
    obtain ⟨i, hai⟩ := hy a
    let P := y '' (E ∩ {b | y b ∈ F i}) \ {y a}
    have hP : IsClosed P := ((hf i).image y).sdiff.isClosed
    refine ⟨interior (F i) \ P, isOpen_interior.sdiff hP, Subset.antisymm ?_
      (singleton_subset_iff.mpr ⟨⟨hai, fun h ↦ h.2 rfl⟩, mem_image_of_mem y ha⟩)⟩
    rintro _ ⟨hz, b, hb, rfl⟩
    exact of_not_not fun hn ↦ hz.2 ⟨⟨b, ⟨hb, interior_subset (s := F i) hz.1⟩, rfl⟩, hn⟩
  exact not_countable_of_isStationary hE
    (((CountableSpread.out _ hd).preimage hinj).mono (subset_preimage_image y E))

/-- Countable spread passes to continuous images. -/
theorem countableSpread_of_surjective {X : Type} [TopologicalSpace X] [CountableSpread X]
    {f : X → K} (hf : Continuous f) (hs : Surjective f) : CountableSpread K := by
  refine ⟨fun S hS ↦ ?_⟩
  choose g hg using hs
  have hd : IsDiscrete (g '' S) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨a, ha, rfl⟩
    obtain ⟨V, hV, h⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hS a ha
    refine ⟨f ⁻¹' V, hV.preimage hf, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨?_, ?_⟩)⟩
    · rintro _ ⟨hz, b, hb, rfl⟩
      rw [mem_preimage, hg] at hz
      have : b ∈ V ∩ S := ⟨hz, hb⟩
      rw [h] at this
      exact congrArg g this
    · rw [mem_preimage, hg]
      exact (h.symm ▸ mem_singleton a : a ∈ V ∩ S).1
    · exact mem_image_of_mem g ha
  exact ((CountableSpread.out _ hd).preimage (LeftInverse.injective hg)).mono
    (subset_preimage_image g S)

/-- Compact Hausdorff spaces of countable spread are hereditarily Lindelöf in the model. -/
theorem hereditarilyLindelof {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CountableSpread X] (hp : P22) (hd : SmallPPI) (hb : ℵ₁ < 𝔟)
    (hs : ℵ₁ < 𝔰) : HereditarilyLindelofSpace X := by
  classical
  by_contra hn
  obtain ⟨x, U, ho, hright⟩ := exists_rightSeparated_of_not_hereditarilyLindelof hn
  choose φ h0 h1 _ using fun i ↦ exists_continuous_zero_one_of_isClosed
    (ho i).1.isClosed_compl (isClosed_singleton (x := x i))
    (disjoint_singleton_right.mpr (not_not.mpr (ho i).2))
  let q (y : X) (i : TopologyByExample.OmegaOne) := φ i y
  have hq : Continuous q := continuous_pi fun i ↦ (φ i).continuous
  have hk := isCompact_range hq
  have : CompactSpace (range q) := isCompact_iff_compactSpace.mp hk
  have hw : weight (range q) ≤ ℵ₁ :=
    (weight_subtype_le _).trans (weight_power_le mk_omegaOne.le
      ((weight_eq_aleph0_iff.mpr inferInstance).trans_le aleph0_lt_aleph_one.le))
  have : CountableSpread (range q) :=
    countableSpread_of_surjective hq.rangeFactorization rangeFactorization_surjective
  have := sequential_small hd hs hw
  let y := rangeFactorization q ∘ x
  let F (i : TopologyByExample.OmegaOne) := {z : range q | 1 / 2 ≤ z.val i}
  let W (i : TopologyByExample.OmegaOne) := {z : range q | 0 < z.val i}
  have hc (i : TopologyByExample.OmegaOne) : Continuous fun z : range q ↦ z.val i :=
    (continuous_apply i).comp continuous_subtypeVal
  have hV (i : TopologyByExample.OmegaOne) : y i ∈ interior (F i) := by
    refine mem_interior.mpr ⟨{z | 1 / 2 < z.val i}, fun z (hz : 1 / 2 < z.val i) ↦ hz.le,
      isOpen_lt continuous_const (hc i), ?_⟩
    change (1 : ℝ) / 2 < φ i (x i)
    rw [h1 i (mem_singleton (x i))]
    norm_num
  have hFW (i : TopologyByExample.OmegaOne) : F i ⊆ W i := fun z hz ↦
    lt_of_lt_of_le (by norm_num : (0 : ℝ) < 1 / 2) hz
  have hright' (i j : TopologyByExample.OmegaOne) (h : i < j) : y j ∉ W i := by
    change ¬ 0 < φ i (x j)
    rw [h0 i (hright i j h)]
    exact lt_irrefl _
  have hy : Injective y := by
    intro i j h
    exact le_antisymm
      (le_of_not_gt fun hlt ↦ hright' _ _ hlt (h.symm ▸ hFW _ (interior_subset (hV j))))
      (le_of_not_gt fun hlt ↦ hright' _ _ hlt (h ▸ hFW _ (interior_subset (hV i))))
  obtain ⟨r⟩ : Nonempty (Idx ≃ TopologyByExample.OmegaOne) :=
    Cardinal.eq.mp (card_index.trans mk_omegaOne.symm)
  refine no_sequence hp hb mk_omegaOne.le (y ∘ r) (hy.comp r.injective) F W
    (fun i ↦ isClosed_le continuous_const (hc i)) (fun i ↦ isOpen_lt continuous_const (hc i))
    hFW (fun a ↦ ⟨r a, hV (r a)⟩) fun i ↦ ?_
  refine (((TopologyByExample.OmegaOne.countable_Iic i).preimage r.injective)).mono ?_
  exact fun a ha ↦ le_of_not_gt fun h ↦ hright' i (r a) h ha

end TopologyByExample.OpenProblems.Resolved.SpreadLindelof
