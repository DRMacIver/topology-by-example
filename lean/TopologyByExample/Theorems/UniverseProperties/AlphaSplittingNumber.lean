/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HittingPrinciples
public import TopologyByExample.Theorems.UniverseProperties.AlphaHittingFamilies
import TopologyByExample.Theorems.MengerNotHurewicz
import TopologyByExample.Theorems.SplittingCategory
import TopologyByExample.Theorems.UniverseProperties.DistributivityBounds

/-!
# Spaces with `α₂` but not `α₁` when the bounding number is at most the splitting number

If `𝔟 ≤ 𝔰`, then some countable space has the property `α₂` but not `α₁`. If `𝔟 < 𝔡` this is known
without the hypothesis, so suppose that `𝔟 = 𝔡`.

The naturals number the finite binary strings. For a strictly increasing function `p` take the
strings whose length lies in the interval from `p j` to `p (j + 1)` and which extend the `j`th
string, for some `j`. If `p` grows fast enough, this set meets each of countably many given infinite
sets in an infinite set. Given fewer than `𝔰` functions `p`, some infinite set `X` of lengths is
split by none of the sets of those `n` for which the string belonging to the interval of `n` has
the digit one at a given place. Along `X` these strings then converge, to one sequence for each
`p`, and there is a sequence `z` different from all the limits. The initial segments of `z` with
length in `X` form an infinite set almost disjoint from the sets given by the functions `p`.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Filter Set Topology

namespace TopologyByExample

open CardinalCharacteristics

namespace Alpha

/-- The finite binary strings. -/
private abbrev Str : Type := Σ k, (Fin k → Bool)

private instance : Infinite Str :=
  Infinite.of_injective (fun k ↦ (⟨k, fun _ ↦ false⟩ : Str)) fun _ _ h ↦ congrArg Sigma.fst h

/-- A numbering of the finite binary strings. -/
private noncomputable def num : ℕ ≃ Str := (nonempty_equiv_of_countable (α := ℕ) (β := Str)).some

/-- The length of a string. -/
private noncomputable def len (x : ℕ) : ℕ := (num x).1

/-- The digits of a string, continued by zeros. -/
private noncomputable def bit (x q : ℕ) : Bool :=
  if h : q < (num x).1 then (num x).2 ⟨q, h⟩ else false

/-- The initial segment of `z` of length `n`. -/
private noncomputable def seg (z : ℕ → Bool) (n : ℕ) : ℕ := num.symm ⟨n, fun i ↦ z i⟩

private theorem len_seg (z : ℕ → Bool) (n : ℕ) : len (seg z n) = n := by simp [len, seg]

private theorem bit_seg (z : ℕ → Bool) {n q : ℕ} (h : q < n) : bit (seg z n) q = z q := by
  have key (s : Str) (hs : s = ⟨n, fun i ↦ z i⟩) :
      (if h : q < s.1 then s.2 ⟨q, h⟩ else false) = z q := by
    subst hs
    simp [h]
  exact key _ (by simp [seg])

private theorem seg_injective (z : ℕ → Bool) : Function.Injective (seg z) := fun m n h ↦ by
  rw [← len_seg z m, h, len_seg]

private theorem finite_len_le (k : ℕ) : {x | len x ≤ k}.Finite := by
  refine ((finite_Iic k).biUnion fun n _ ↦
    (finite_range fun s : Fin n → Bool ↦ num.symm ⟨n, s⟩)).subset fun x hx ↦ ?_
  exact mem_iUnion₂.mpr ⟨(num x).1, hx, (num x).2, by simp⟩

/-- The strings whose length lies in the interval from `p j` to `p (j + 1)` and which extend the
`j`th string. -/
private def follow (p : ℕ → ℕ) : Set ℕ :=
  {x | ∃ j, p j ≤ len x ∧ len x < p (j + 1) ∧ ∀ q < len j, bit x q = bit j q}

/-- The start of the intervals obtained by iterating `f`. -/
private def steps (f : ℕ → ℕ) (j : ℕ) : ℕ := (fun x ↦ max (f x) x + 1)^[j] 0

private theorem steps_succ (f : ℕ → ℕ) (j : ℕ) :
    steps f (j + 1) = max (f (steps f j)) (steps f j) + 1 := Function.iterate_succ_apply' _ j 0

private theorem strictMono_steps (f : ℕ → ℕ) : StrictMono (steps f) :=
  strictMono_nat_of_lt_succ fun j ↦ by
    rw [steps_succ]; exact Nat.lt_succ_of_le (le_max_right _ _)

/-- An infinite set of strings has a point of accumulation. -/
private theorem exists_accumulation {Y : Set ℕ} (hY : Y.Infinite) :
    ∃ z : ℕ → Bool, ∀ k m, ∃ x ∈ Y, m ≤ len x ∧ ∀ q < k, bit x q = z q := by
  have : (cofinite ⊓ 𝓟 Y).NeBot := hY.cofinite_inf_principal_neBot
  obtain ⟨z, hz⟩ := exists_clusterPt_of_compactSpace (map bit (cofinite ⊓ 𝓟 Y))
  refine ⟨z, fun k m ↦ ?_⟩
  have hU : {y : ℕ → Bool | ∀ q ∈ Finset.range k, y q = z q} ∈ 𝓝 z := by
    have := (Finset.range k).iInter_mem_sets (f := 𝓝 z) (s := fun q ↦ {y : ℕ → Bool | y q = z q})
    refine mem_of_superset (this.mpr fun q _ ↦ ?_) fun y hy ↦ by simpa using hy
    exact ((isOpen_discrete ({z q} : Set Bool)).preimage
      (continuous_apply (A := fun _ : ℕ ↦ Bool) q)).mem_nhds rfl
  have hf := (mapClusterPt_iff_frequently.mp hz) _ hU
  have hlen : ∀ᶠ x in cofinite ⊓ 𝓟 Y, x ∈ Y ∧ m ≤ len x := by
    have h1 : ∀ᶠ x in cofinite ⊓ 𝓟 Y, x ∈ Y := mem_inf_of_right (mem_principal_self Y)
    have h2 : ∀ᶠ x in cofinite ⊓ 𝓟 Y, m ≤ len x := mem_inf_of_left <|
      mem_of_superset (finite_len_le m).compl_mem_cofinite fun x hx ↦
        show m ≤ len x from (not_le.mp hx).le
    exact h1.and h2
  obtain ⟨x, hx, hxY, hm⟩ := (hf.and_eventually hlen).exists
  exact ⟨x, hxY, hm, fun q hq ↦ hx q (Finset.mem_range.mpr hq)⟩

/-- Some function has the property that the sets given by almost larger functions meet all the given
infinite sets in infinite sets. -/
private theorem exists_follow (Y : ℕ → Set ℕ) (hY : ∀ i, (Y i).Infinite) :
    ∃ h : ℕ → ℕ, ∀ f, h ≤ᶠ[atTop] f → ∀ i, (Y i ∩ follow (steps f)).Infinite := by
  choose z hz using fun i ↦ exists_accumulation (hY i)
  choose x hxY hxm hxz using hz
  -- `h i m` bounds the lengths of the strings chosen above `m` for the first intervals.
  let h (i m : ℕ) : ℕ := (Finset.range (m + 1)).sup fun j ↦ len (x i (len j) m)
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_countable (countable_range h)
  refine ⟨g, fun f hf i ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp ((hg (h i) (mem_range_self i)).trans hf)
  have hp := strictMono_steps f
  -- Use the intervals belonging to the initial segments of the point of accumulation.
  have key (k : ℕ) (hk : N ≤ seg (z i) k) :
      x i k (steps f (seg (z i) k)) ∈ Y i ∩ follow (steps f) := by
    set j := seg (z i) k with hj
    refine ⟨hxY _ _ _, j, hxm _ _ _, ?_, fun q hq ↦ ?_⟩
    · rw [steps_succ]
      refine Nat.lt_succ_of_le (le_trans ?_ (le_max_left _ _))
      refine le_trans ?_ (hN _ (hk.trans hp.le_apply))
      have := Finset.le_sup (f := fun j' ↦ len (x i (len j') (steps f j)))
        (Finset.mem_range.mpr (Nat.lt_succ_of_le (hp.le_apply (x := j))))
      simpa only [hj, len_seg] using this
    · rw [hj, len_seg] at hq
      rw [hxz _ _ _ q hq, hj, bit_seg _ hq]
  refine infinite_of_forall_exists_gt fun a ↦ ?_
  -- Take an interval beyond the lengths of the strings numbered up to `a`.
  obtain ⟨b, hb⟩ := ((finite_Iic a).image len).bddAbove
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := (infinite_range_of_injective (seg_injective (z i))).exists_gt
    (max N (b + 1))
  refine ⟨_, key k ((le_max_left _ _).trans hk.le), lt_of_not_ge fun hle ↦ ?_⟩
  have h1 := hb (mem_image_of_mem len hle)
  have h2 := hxm i k (steps f (seg (z i) k))
  have h3 := hp.le_apply (x := seg (z i) k)
  have h4 := (le_max_right _ _).trans hk.le
  lia

/-- For fewer than `𝔰` functions there is an infinite set almost disjoint from all the sets which
they give. -/
private theorem exists_almostDisjoint_follow {I : Type} (hI : #I < splittingNumber)
    (p : I → ℕ → ℕ) (hp : ∀ i, StrictMono (p i)) (h0 : ∀ i, p i 0 = 0) :
    ∃ A : Set ℕ, A.Infinite ∧ ∀ i, (A ∩ follow (p i)).Finite := by
  -- The interval of `n`.
  have hj (i : I) (n : ℕ) : ∃ j, p i j ≤ n ∧ n < p i (j + 1) := by
    have hex : ∃ j, n < p i (j + 1) := ⟨n, (Nat.lt_succ_self n).trans_le (hp i).le_apply⟩
    refine ⟨Nat.find hex, ?_, Nat.find_spec hex⟩
    rcases hd : Nat.find hex with _ | j
    · rw [h0]; exact Nat.zero_le _
    · exact not_lt.mp (Nat.find_min hex (hd ▸ Nat.lt_succ_self j))
  choose j hj1 hj2 using hj
  have hjuniq {i : I} {n k : ℕ} (h1 : p i k ≤ n) (h2 : n < p i (k + 1)) : k = j i n := by
    have h3 := (hp i).lt_iff_lt.mp (h1.trans_lt (hj2 i n))
    have h4 := (hp i).lt_iff_lt.mp ((hj1 i n).trans_lt h2)
    lia
  let S (s : I × ℕ) : Set ℕ := {n | bit (j s.1 n) s.2 = true}
  have hcard : #(range S) < splittingNumber := by
    refine mk_range_le.trans_lt ?_
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact mul_lt_of_lt aleph0_lt_splittingNumber.le hI aleph0_lt_splittingNumber
  obtain ⟨X, hX, hXS⟩ := exists_unsplit_of_cardinal_lt hcard
  -- The limit along `X`.
  have hlim (i : I) (q : ℕ) : ∃ b, {n ∈ X | bit (j i n) q ≠ b}.Finite := by
    rcases hXS (S (i, q)) ⟨_, rfl⟩ with h | h
    · refine ⟨true, (almostSubset_iff.mp h).subset ?_⟩
      exact fun n hn ↦ ⟨hn.1, hn.2⟩
    · refine ⟨false, (almostSubset_iff.mp h).subset ?_⟩
      exact fun n hn ↦ ⟨hn.1, fun hS ↦ hS (Bool.eq_true_of_not_eq_false hn.2)⟩
  choose y hy using hlim
  obtain ⟨z, hz⟩ : ∃ z : ℕ → Bool, z ∉ range y := by
    by_contra! hall
    have : #(range y) = 𝔠 := by
      rw [eq_univ_of_forall hall, mk_univ]
      simp
    exact (mk_range_le.trans_lt (hI.trans_le splittingNumber_le_continuum)).ne this
  refine ⟨seg z '' X, hX.image (seg_injective z).injOn, fun i ↦ ?_⟩
  obtain ⟨q, hq⟩ := Function.ne_iff.mp fun h : z = y i ↦ hz ⟨i, h.symm⟩
  refine (((hy i q).union (((finite_len_le q).biUnion fun k _ ↦
    finite_Iio (p i (k + 1))).union (finite_Iic q))).image (seg z)).subset ?_
  rintro _ ⟨⟨n, hn, rfl⟩, k, h1, h2, h3⟩
  rw [len_seg] at h1 h2
  refine mem_image_of_mem _ (by_contra fun hno ↦ ?_)
  simp only [mem_union, mem_ofPred_eq, mem_iUnion, mem_Iio, mem_Iic, not_or, not_exists, not_and,
    not_not, not_le, not_lt] at hno
  obtain ⟨h4, h5, h6⟩ := hno
  have hkq : q < len k := lt_of_not_ge fun hle ↦ (h5 k hle).not_gt h2
  have h7 := h3 q hkq
  rw [bit_seg z h6, hjuniq h1 h2, h4 hn] at h7
  exact hq h7

/-- Small hitting subfamilies imply `𝔰 = ℵ₁`. -/
theorem SmallHittingSubfamilies.splittingNumber_eq (h : SmallHittingSubfamilies) :
    splittingNumber = ℵ₁ := by
  refine le_antisymm (h.le_of_omegaHitting (H := fun f ↦ follow (steps f)) ?_ ?_)
    aleph_one_le_splittingNumber
  · intro Y hY
    obtain ⟨f, hf⟩ := exists_follow Y hY
    exact ⟨_, mem_range_self f, hf f Filter.EventuallyLE.rfl⟩
  · intro I hi f
    exact exists_almostDisjoint_follow hi (fun i ↦ steps (f i))
      (fun _ ↦ strictMono_steps _) fun _ ↦ rfl

/-- The splitting bound for small `ω`-hitting subfamilies. -/
theorem SmallHitting.splittingNumber_eq (h : SmallHitting) : splittingNumber = ℵ₁ :=
  h.smallHittingSubfamilies.splittingNumber_eq

/-- If `𝔟 ≤ 𝔰` then some countable space has the property `α₂` but not `α₁`. -/
theorem exists_two_not_one_of_boundingNumber_le_splittingNumber
    (h : boundingNumber ≤ splittingNumber) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Space .two X ∧ ¬Space .one X := by
  rcases boundingNumber_le_dominatingNumber.eq_or_lt with hbd | hlt
  swap
  · exact exists_two_not_one_of_boundingNumber_lt hlt
  obtain ⟨f, hf, -, hdom⟩ := exists_increasing_dominating_scale hbd
  have hdisj (a : BoundingIndex) := exists_almostDisjoint_follow
    ((cardinal_initial_boundingIndex a).trans_le h) (fun b : Iio a ↦ steps (f b))
    (fun b ↦ strictMono_steps _) fun b ↦ rfl
  choose A hA hAE using hdisj
  choose T hTA hT hsp using fun a ↦ exists_sparse_subset (hA a) (f a)
  refine exists_two_not_one_of_hitting mk_Iic_boundingIndex_lt T (fun a ↦ follow (steps (f a))) hT
    (fun b a hba ↦ (hAE a ⟨b, hba⟩).subset (inter_subset_inter_left _ (hTA a))) (fun Y hY ↦ ?_)
    fun g ↦ ?_
  · obtain ⟨h, hh⟩ := exists_follow Y hY
    obtain ⟨_, ⟨a, rfl⟩, ha⟩ := hdom h
    exact ⟨a, hh _ ha⟩
  · -- If `g` bounds the next members of `T a`, then `f a` is bounded by an iterate of `g`.
    let G (n : ℕ) : ℕ := (Finset.range (n + 1)).sup g
    have le_G {m n : ℕ} (hmn : m ≤ n) : g m ≤ G n :=
      Finset.le_sup (f := g) (Finset.mem_range.mpr (Nat.lt_succ_of_le hmn))
    obtain ⟨_, ⟨a, rfl⟩, ha⟩ := hdom fun n ↦ G (g n + 1) + 1
    refine ⟨a, ?_⟩
    by_contra! hb
    obtain ⟨k, hk⟩ := hb
    obtain ⟨N, hN⟩ := eventually_atTop.mp ha
    obtain ⟨m₁, hm₁, hle₁, hg₁⟩ := hk (max k N) (le_max_left _ _)
    obtain ⟨m₂, hm₂, hle₂, hg₂⟩ := hk (m₁ + 1)
      (((le_max_left _ _).trans hle₁).trans (Nat.le_succ _))
    have h1 := hN _ (le_max_right k N)
    have h2 := (hf a).monotone hle₁
    have h3 := hsp a m₁ hm₁ m₂ hm₂ hle₂
    have h4 : g (m₁ + 1) ≤ G (g (max k N) + 1) := le_G (Nat.succ_le_succ hg₁)
    dsimp only at h1
    lia

end Alpha

end TopologyByExample
