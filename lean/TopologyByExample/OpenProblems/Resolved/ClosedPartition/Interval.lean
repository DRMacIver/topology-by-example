/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClosedPartition.Cover
import Mathlib.Analysis.Real.OfDigits
public import TopologyByExample.Theorems.CofiniteProfiles
import all TopologyByExample.Theorems.CofiniteProfiles

/-!
# From closed partitions of the Cantor set to closed partitions of the interval

The binary expansion maps the Cantor set continuously onto the unit interval, and only eventually
constant sequences share their value with another sequence. So a partition of the Cantor set into
closed sets, among them the singletons of all eventually constant sequences, has a partition of
the interval as its image. Its members have empty interior. By the Baire category theorem there
are uncountably many of them.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Cardinal unitInterval

namespace TopologyByExample.OpenProblems.Solutions.ClosedPartition

/-- A binary sequence that is constant from some index on. -/
def EventuallyConst (x : ℕ → Bool) : Prop := ∃ n b, ∀ i, n ≤ i → x i = b

private def bit (b : Bool) : Fin 2 := if b then 1 else 0

private theorem bit_decide (e : Fin 2) : bit (decide (e = 1)) = e := by
  revert e
  decide

private def value (x : ℕ → Bool) : ℝ := Real.ofDigits fun i ↦ bit (x i)

private theorem value_split (x : ℕ → Bool) (n : ℕ) : value x =
    (∑ i ∈ Finset.range n, Real.ofDigitsTerm (fun i ↦ bit (x i)) i) +
      (2 ^ n)⁻¹ * value fun i ↦ x (i + n) := by
  simpa [value] using Real.ofDigits_eq_sum_add_ofDigits (fun i ↦ bit (x i)) n

private theorem value_zero {x : ℕ → Bool} (h : value x = 0) (i : ℕ) : x i = false := by
  have hs : HasSum (Real.ofDigitsTerm fun i ↦ bit (x i)) 0 := by
    rw [← h]
    exact Real.summable_ofDigitsTerm.hasSum
  have h0 := congrFun ((hasSum_zero_iff_of_nonneg fun _ ↦ Real.ofDigitsTerm_nonneg).mp hs) i
  by_contra hb
  rw [Bool.not_eq_false] at hb
  simp [Real.ofDigitsTerm, bit, hb] at h0

private theorem value_not (x : ℕ → Bool) : value x + value (fun i ↦ !x i) = 1 := by
  have h := Real.ofDigits_const_last_eq_one' (b := 2) one_lt_two
  rw [← h, value, value, Real.ofDigits, Real.ofDigits, Real.ofDigits,
    ← Real.summable_ofDigitsTerm.tsum_add Real.summable_ofDigitsTerm]
  refine tsum_congr fun i ↦ ?_
  cases hx : x i <;> simp [Real.ofDigitsTerm, bit, hx]

private theorem value_one {x : ℕ → Bool} (h : value x = 1) (i : ℕ) : x i = true := by
  have := value_zero (x := fun i ↦ !x i) (by linarith [value_not x]) i
  simpa using this

private theorem eventuallyConst_of_lt {x y : ℕ → Bool} (h : value x = value y) {n : ℕ}
    (he : ∀ i < n, x i = y i) (hx : x n = false) (hy : y n = true) :
    EventuallyConst x ∧ EventuallyConst y := by
  have hs : ∑ i ∈ Finset.range n, Real.ofDigitsTerm (fun i ↦ bit (x i)) i =
      ∑ i ∈ Finset.range n, Real.ofDigitsTerm (fun i ↦ bit (y i)) i :=
    Finset.sum_congr rfl fun i hi ↦ by
      simp [Real.ofDigitsTerm, he i (Finset.mem_range.mp hi)]
  have h₁ := value_split x (n + 1)
  have h₂ := value_split y (n + 1)
  rw [Finset.sum_range_succ, hs] at h₁
  rw [Finset.sum_range_succ] at h₂
  have hx' : Real.ofDigitsTerm (fun i ↦ bit (x i)) n = 0 := by simp [Real.ofDigitsTerm, bit, hx]
  have hy' : Real.ofDigitsTerm (fun i ↦ bit (y i)) n = (2 ^ (n + 1))⁻¹ := by
    simp [Real.ofDigitsTerm, bit, hy]
  rw [hx'] at h₁
  rw [hy'] at h₂
  have hp : (0 : ℝ) < (2 ^ (n + 1))⁻¹ := by positivity
  have hk : value (fun i ↦ x (i + (n + 1))) = 1 + value fun i ↦ y (i + (n + 1)) := by
    refine mul_left_cancel₀ hp.ne' ?_
    linarith
  have h1 : value (fun i ↦ x (i + (n + 1))) ≤ 1 := Real.ofDigits_le_one _
  have h0 : 0 ≤ value fun i ↦ y (i + (n + 1)) := Real.ofDigits_nonneg _
  refine ⟨⟨n + 1, true, fun i hi ↦ ?_⟩, n + 1, false, fun i hi ↦ ?_⟩
  · simpa [Nat.sub_add_cancel hi] using value_one (le_antisymm h1 (by linarith)) (i - (n + 1))
  · simpa [Nat.sub_add_cancel hi] using value_zero (le_antisymm (by linarith) h0) (i - (n + 1))

private theorem eventuallyConst_of_value_eq {x y : ℕ → Bool} (h : value x = value y)
    (hne : x ≠ y) : EventuallyConst x ∧ EventuallyConst y := by
  have hex : ∃ n, x n ≠ y n := Function.ne_iff.mp hne
  classical
  have he : ∀ i < Nat.find hex, x i = y i := fun i hi ↦ not_not.mp (Nat.find_min hex hi)
  have hn := Nat.find_spec hex
  cases hx : x (Nat.find hex) <;> cases hy : y (Nat.find hex)
  · exact (hn (hx.trans hy.symm)).elim
  · exact eventuallyConst_of_lt h he hx hy
  · exact (eventuallyConst_of_lt h.symm (fun i hi ↦ (he i hi).symm) hy hx).symm
  · exact (hn (hx.trans hy.symm)).elim

private theorem continuous_value : Continuous value :=
  Real.continuous_ofDigits.comp
    (continuous_pi fun i ↦ (continuous_of_discreteTopology (f := bit)).comp (continuous_apply i))

private def expand (x : ℕ → Bool) : I := ⟨value x, Real.ofDigits_nonneg _, Real.ofDigits_le_one _⟩

private theorem continuous_expand : Continuous expand := continuous_value.subtype_mk _

private theorem expand_surjective : Function.Surjective expand := by
  intro t
  obtain ⟨d, -, hd⟩ := Real.ofDigits_SurjOn (b := 2) one_lt_two t.property
  refine ⟨fun i ↦ decide (d i = 1), Subtype.ext ?_⟩
  rw [← hd]
  exact congrArg Real.ofDigits (funext fun i ↦ bit_decide (d i))

private theorem dense_eventuallyConst : Dense {x | EventuallyConst x} := by
  intro x
  let s (n : ℕ) : ℕ → Bool := fun i ↦ if i < n then x i else false
  refine mem_closure_of_tendsto (f := s) (b := Filter.atTop) (tendsto_pi_nhds.mpr fun i ↦ ?_)
    (Filter.Eventually.of_forall fun n ↦ ⟨n, false, fun i hi ↦ ite_eq_right hi.not_gt⟩)
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [Filter.eventually_gt_atTop i] with n hn
  exact (ite_eq_left hn).symm

/-- A partition of the Cantor set into at most `ℵ₁` closed sets, some of them possibly empty, with
the singletons of all eventually constant sequences gives a partition of the interval. -/
theorem intervalAlephOnePartition {K : Set (Set (ℕ → Bool))} (hK : #K ≤ ℵ₁)
    (hc : ∀ s ∈ K, IsClosed s) (hd : K.PairwiseDisjoint id)
    (he : ∀ x, EventuallyConst x → {x} ∈ K) (hu : ∀ x, ∃ s ∈ K, x ∈ s) :
    IntervalAlephOnePartition := by
  let S : Set (Set I) := (expand '' ·) '' {s ∈ K | s.Nonempty}
  have hcl : ∀ s ∈ S, IsClosed s := by
    rintro _ ⟨s, hs, rfl⟩
    exact ((hc s hs.1).isCompact.image continuous_expand).isClosed
  have hsame {s : Set (ℕ → Bool)} (hs : s ∈ K) {x : ℕ → Bool} (hx : x ∈ s)
      (hxe : EventuallyConst x) : s = {x} := by
    by_contra hne
    exact disjoint_left.mp (hd hs (he x hxe) hne) hx rfl
  have hdj : S.PairwiseDisjoint id := by
    rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne
    refine disjoint_left.mpr ?_
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, hxy⟩
    refine hne ?_
    by_cases h : x = y
    · subst h
      by_contra hne'
      exact disjoint_left.mp (hd hs.1 ht.1 fun h ↦ hne' (by rw [h])) hx hy
    · obtain ⟨h₁, h₂⟩ := eventuallyConst_of_value_eq (congrArg Subtype.val hxy).symm h
      simp only [hsame hs.1 hx h₁, hsame ht.1 hy h₂, image_singleton, hxy]
  have hcov : ⋃₀ S = Set.univ := by
    refine eq_univ_of_forall fun t ↦ ?_
    obtain ⟨x, rfl⟩ := expand_surjective t
    obtain ⟨s, hs, hx⟩ := hu x
    exact ⟨_, ⟨s, ⟨hs, x, hx⟩, rfl⟩, x, hx, rfl⟩
  have hint : ∀ s ∈ S, interior s = ∅ := by
    rintro _ ⟨s, hs, rfl⟩
    by_contra hne
    obtain ⟨_, ht, x, hx, rfl⟩ := (expand_surjective.denseRange.dense_image continuous_expand
      dense_eventuallyConst).inter_open_nonempty _ isOpen_interior (ne_empty_iff_nonempty.mp hne)
    obtain ⟨y, hy, hxy⟩ := interior_subset ht
    have hs' : s = {y} := by
      by_cases h : y = x
      · exact h ▸ hsame hs.1 (h ▸ hy) hx
      · exact hsame hs.1 hy (eventuallyConst_of_value_eq (congrArg Subtype.val hxy) h).1
    subst hs'
    have : PreconnectedSpace I := Subtype.preconnectedSpace isPreconnected_Icc
    refine hne ?_
    change interior (expand '' {y}) = ∅
    rw [image_singleton, interior_singleton]
  refine ⟨S, le_antisymm ?_ ?_, fun s hs ↦ ⟨hcl s hs, ?_⟩, hdj, hcov⟩
  · exact mk_image_le.trans ((mk_le_mk_of_subset (sep_subset K _)).trans hK)
  · rw [aleph_one_le_iff, ← not_le, mk_le_aleph0_iff]
    intro hS
    obtain ⟨s, hs⟩ := nonempty_interior_of_iUnion_of_closed (f := fun s : S ↦ s.val)
      (fun s ↦ hcl _ s.property) (by rw [← sUnion_eq_iUnion, hcov])
    exact hs.ne_empty (hint _ s.property)
  · obtain ⟨t, ht, rfl⟩ := hs
    exact ht.2.image _

end TopologyByExample.OpenProblems.Solutions.ClosedPartition
