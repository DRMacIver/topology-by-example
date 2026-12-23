/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TowerAlpha
import all TopologyByExample.Theorems.TowerAlpha
import TopologyByExample.Theorems.GapFilterScale

/-!
# Spaces with `α₂` but not `α₁` from hitting families

A method for constructing countable spaces with the property `α₂` but not `α₁`, and such a space if
`𝔟 < 𝔡`.

Suppose that sets `E b` of naturals are listed in a linear order whose initial segments are smaller
than `𝔟`, that any countably many infinite sets all meet some `E b` in infinite sets, and that `T a`
is an infinite set almost disjoint from `E b` for `b < a`. Suppose also that the functions taking
`n` to the least member of `T a` from `n` on are not all eventually bounded by one function. The
space consists of the isolated points of `ℕ × ℕ` and one further point, whose convergent sets are
those almost disjoint from the graph of each of these functions.

If `𝔟 < 𝔡`, take for `T` a base of length `𝔟` of a filter obtained from an unbounded scale, and for
`E b` the complement of `T b`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set Topology

namespace TopologyByExample

open CardinalCharacteristics

namespace Alpha

open IdealPoint in
/-- A family of subsets of `ℕ × ℕ` with finite columns gives a countable space without `α₁` if no
function lies almost above all its members. The space has the property `α₂` if any infinite sets
`A n` almost disjoint from the family have a common such set meeting each `A n` in an infinite
set. -/
theorem exists_two_not_one_of_family {L : Type} (J : L → Set (ℕ × ℕ))
    (hcol : ∀ a n, {k | (n, k) ∈ J a}.Finite)
    (hunb : ∀ g : ℕ → ℕ, ∃ a, ∀ m, ∃ n ≥ m, ∃ k, g n < k ∧ (n, k) ∈ J a)
    (htwo : ∀ A : ℕ → Set (ℕ × ℕ), (∀ n, (A n).Infinite) → (∀ n a, (A n ∩ J a).Finite) →
      ∃ C ⊆ ⋃ n, A n, (∀ a, (C ∩ J a).Finite) ∧ ∀ n, (A n ∩ C).Infinite) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Space .two X ∧ ¬Space .one X := by
  let X := IdealPoint J
  have hsome : Function.Injective (pt : ℕ × ℕ → X) := pt_injective
  refine ⟨X, inferInstance, inferInstance, ⟨?_⟩, fun h1 ↦ ?_⟩
  · rintro (_ | w) s hs -
    · let A (n : ℕ) : Set (ℕ × ℕ) := {w | (pt w : X) ∈ s n}
      have hAinf (n : ℕ) : (A n).Infinite := fun hf ↦ (hs n).2.1 <|
        ((hf.image pt).insert infinity).subset (by
          rintro (_ | w) hw
          · exact mem_insert _ _
          · exact mem_insert_of_mem _ ⟨w, hw, rfl⟩)
      obtain ⟨C, hCA, hCJ, hCi⟩ := htwo A hAinf fun n a ↦
        converges_infinity_iff.mp (hs n).2.2 a
      refine ⟨pt '' C, ?_, (to_countable C).image _,
        ((hCi 0).mono inter_subset_right).image hsome.injOn,
        converges_infinity_iff.mpr fun a ↦ ?_, fun n ↦ ?_⟩
      · rintro _ ⟨w, hw, rfl⟩
        obtain ⟨n, hn⟩ := mem_iUnion.mp (hCA hw)
        exact mem_iUnion.mpr ⟨n, hn⟩
      · have hpre : {w | (pt w : X) ∈ pt '' C} = C := preimage_image_eq C hsome
        rw [hpre]
        exact hCJ a
      · refine ((hCi n).image hsome.injOn).mono ?_
        rintro _ ⟨w, hw, rfl⟩
        exact ⟨hw.1, w, hw.2, rfl⟩
    · exact (not_converges_pt (hs 0).2.1 w (hs 0).2.2).elim
  · let s (n : ℕ) : Set X := range fun k ↦ pt (n, k)
    have hinj (n : ℕ) : Function.Injective fun k ↦ (pt (n, k) : X) :=
      hsome.comp (Prod.mk_right_injective n)
    have hsJ (n : ℕ) (a : L) : ({w | (pt w : X) ∈ s n} ∩ J a).Finite := by
      refine ((hcol a n).image (Prod.mk n)).subset ?_
      rintro ⟨n', k⟩ ⟨⟨k', hk'⟩, hw⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (hsome hk')
      exact ⟨k', hw, rfl⟩
    obtain ⟨A, -, -, -, hA, hcap⟩ := h1.out infinity s
      (fun n ↦ ⟨countable_range _, infinite_range_of_injective (hinj n),
        converges_infinity_iff.mpr (hsJ n)⟩) (fun h ↦ nomatch h)
    have hbd (n : ℕ) : ∃ m, ∀ k, (pt (n, k) : X) ∉ A → k ≤ m := by
      obtain ⟨m, hm⟩ := ((hcap n).preimage (hinj n).injOn).bddAbove
      exact ⟨m, fun k hk ↦ hm ⟨⟨k, rfl⟩, hk⟩⟩
    choose g hg using hbd
    obtain ⟨a, ha⟩ := hunb g
    obtain ⟨m, hm⟩ := ((converges_infinity_iff.mp hA a).image Prod.fst).bddAbove
    obtain ⟨n, hn, k, hk, hkJ⟩ := ha (m + 1)
    have hkA : (pt (n, k) : X) ∈ A := by_contra fun h ↦ (hg n k h).not_gt hk
    exact (hm ⟨(n, k), ⟨hkA, hkJ⟩, rfl⟩).not_gt hn

/-- Countably many sets almost disjoint from fewer than `𝔟` given sets can be changed on finite
sets so that their union is almost disjoint from the given sets. -/
theorem exists_finite_iUnion_sdiff {W I : Type} [Countable W] (J : I → Set W)
    (hI : #I < boundingNumber) (B : ℕ → Set W) (hB : ∀ n a, (B n ∩ J a).Finite) :
    ∃ F : ℕ → Set W, (∀ n, (F n).Finite) ∧ ∀ a, ((⋃ n, B n \ F n) ∩ J a).Finite := by
  obtain ⟨code, hcode⟩ := exists_injective_nat W
  have hbd (a : I) (n : ℕ) : ∃ m, ∀ w ∈ B n ∩ J a, code w ≤ m := by
    obtain ⟨m, hm⟩ := ((hB n a).image code).bddAbove
    exact ⟨m, fun w hw ↦ hm ⟨w, hw, rfl⟩⟩
  choose q hq using hbd
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt (mk_range_le.trans_lt hI : #(range q) < _)
  refine ⟨fun n ↦ {w | code w ≤ g n}, fun n ↦ (finite_Iic (g n)).preimage hcode.injOn, fun a ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg (q a) ⟨a, rfl⟩)
  refine ((finite_Iio N).biUnion fun n _ ↦ hB n a).subset fun w hw ↦ ?_
  obtain ⟨n, hn, hgn⟩ := mem_iUnion.mp hw.1
  refine mem_iUnion₂.mpr ⟨n, mem_Iio.mpr (lt_of_not_ge fun hNn ↦ hgn ?_), hn, hw.2⟩
  exact (hq a n w ⟨hn, hw.2⟩).trans (hN n hNn)

/-- A family `E` of sets of naturals which hits any countably many infinite sets at once, and
infinite sets `T a` almost disjoint from the earlier members of the family, whose next-member
functions are unbounded, give a countable space with `α₂` but not `α₁`. -/
theorem exists_two_not_one_of_hitting {L : Type} [LinearOrder L]
    (hL : ∀ a : L, #(Iic a) < boundingNumber) (T E : L → Set ℕ) (hT : ∀ a, (T a).Infinite)
    (hTE : ∀ b a, b < a → (T a ∩ E b).Finite)
    (hE : ∀ Y : ℕ → Set ℕ, (∀ i, (Y i).Infinite) → ∃ b, ∀ i, (Y i ∩ E b).Infinite)
    (hunb : ∀ g : ℕ → ℕ, ∃ a, ∀ k, ∃ n ≥ k, ∀ m ∈ T a, n ≤ m → g n < m) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Space .two X ∧ ¬Space .one X := by
  -- `next a n` is the least member of `T a` from `n` on.
  have hnext (a : L) (n : ℕ) : ∃ m ∈ T a, n ≤ m := by
    obtain ⟨m, hm, hnm⟩ := (hT a).exists_gt n
    exact ⟨m, hm, hnm.le⟩
  choose next hnextT hnextle using hnext
  -- `(n, k)` represents the pair of `n` and `n + k`.
  let φ (w : ℕ × ℕ) : ℕ := w.1 + w.2
  have hφ {S : Set ℕ} (hS : S.Finite) : (φ ⁻¹' S).Finite := by
    obtain ⟨m, hm⟩ := hS.bddAbove
    refine ((finite_Iic m).prod (finite_Iic m)).subset fun w hw ↦ ?_
    have := hm hw
    exact ⟨(Nat.le_add_right _ _).trans this, (Nat.le_add_left _ _).trans this⟩
  let J (a : L) : Set (ℕ × ℕ) := {w | φ w = next a w.1}
  refine exists_two_not_one_of_family J (fun a n ↦ ?_) (fun g ↦ ?_) fun A hA hAJ ↦ ?_
  · refine (finite_singleton (next a n - n)).subset fun k hk ↦ ?_
    change n + k = next a n at hk
    rw [mem_singleton_iff, ← hk, Nat.add_sub_cancel_left]
  · obtain ⟨a, ha⟩ := hunb fun n ↦ n + g n
    refine ⟨a, fun m ↦ ?_⟩
    obtain ⟨n, hn, h⟩ := ha m
    have h' : n + g n < next a n := h _ (hnextT a n) (hnextle a n)
    refine ⟨n, hn, next a n - n, by lia, ?_⟩
    change n + (next a n - n) = next a n
    lia
  · obtain ⟨b, hb⟩ := hE (fun n ↦ φ '' A n) fun n hf ↦
      hA n ((hφ hf).subset (subset_preimage_image _ _))
    let B (n : ℕ) : Set (ℕ × ℕ) := A n ∩ φ ⁻¹' E b
    have hBinf (n : ℕ) : (B n).Infinite := fun hf ↦ hb n ((hf.image φ).subset (by
      rintro _ ⟨⟨w, hw, rfl⟩, hw'⟩
      exact ⟨w, ⟨hw, hw'⟩, rfl⟩))
    obtain ⟨F, hF, hFJ⟩ := exists_finite_iUnion_sdiff (fun a : Iic b ↦ J a) (hL b) B
      fun n a ↦ (hAJ n a).subset (inter_subset_inter_left _ inter_subset_left)
    refine ⟨⋃ n, B n \ F n, iUnion_mono fun n w hw ↦ hw.1.1, fun a ↦ ?_, fun n ↦ ?_⟩
    · rcases le_or_gt a b with hab | hba
      · exact hFJ ⟨a, hab⟩
      · refine (hφ (hTE b a hba)).subset fun w hw ↦ ?_
        obtain ⟨n, hn, -⟩ := mem_iUnion.mp hw.1
        exact ⟨(show φ w = next a w.1 from hw.2) ▸ hnextT a w.1, hn.2⟩
    · refine ((hBinf n).sdiff (hF n)).mono fun w (hw : w ∈ B n \ F n) ↦ ?_
      exact ⟨hw.1.1, mem_iUnion.mpr ⟨n, hw⟩⟩

/-- The initial segments of the index set `𝔟`, with their last elements, are smaller than `𝔟`. -/
theorem mk_Iic_boundingIndex_lt (b : BoundingIndex) : #(Iic b) < boundingNumber := by
  rw [← insert_Iio]
  exact mk_insert_le.trans_lt (add_lt_of_lt aleph0_lt_boundingNumber.le
    (cardinal_initial_boundingIndex b) (one_lt_aleph0.trans aleph0_lt_boundingNumber))

/-- A countable set of indices below `𝔟` has a strict upper bound. -/
private theorem exists_bound_index (c : ℕ → BoundingIndex) : ∃ d, ∀ n, c n < d := by
  have hs : #(range c) < Order.cof BoundingIndex := by
    unfold BoundingIndex
    rw [Ordinal.cof_toType]
    exact (mk_range_le.trans mk_nat.le).trans_lt
      (aleph0_lt_boundingNumber.trans_le isRegular_boundingNumber.le_cof_ord)
  obtain ⟨d, hd⟩ := not_isCofinal_iff.mp fun h ↦ hs.not_ge (Order.cof_le h)
  exact ⟨d, fun n ↦ hd _ (mem_range_self n)⟩

/-- If `𝔟 < 𝔡` then some countable space has the property `α₂` but not `α₁`. -/
theorem exists_two_not_one_of_boundingNumber_lt (h : boundingNumber < dominatingNumber) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Space .two X ∧ ¬Space .one X := by
  obtain ⟨F, hF, hgap, -, T, hTF, hdec, hbase⟩ := GapFilter.exists_menger_filter_with_scale h
  have := hF.1
  have hT (a : BoundingIndex) : (T a).Infinite := fun hf ↦ by
    have h1 : (T a)ᶜ ∈ F := hF.2 hf.compl_mem_cofinite
    exact empty_notMem F (by simpa using inter_mem (hTF a) h1)
  have hunb (g : ℕ → ℕ) : ∃ a, ∀ k, ∃ n ≥ k, ∀ m ∈ T a, n ≤ m → g n < m := by
    obtain ⟨A, hA, hd⟩ := hgap g
    obtain ⟨a, ha⟩ := hbase A hA
    obtain ⟨N, hN⟩ := eventually_atTop.mp ha
    refine ⟨a, fun k ↦ ?_⟩
    obtain ⟨n, hn, hdis⟩ := hd (max k N)
    refine ⟨n, (le_max_left _ _).trans hn, fun m hm hnm ↦ lt_of_not_ge fun hle ↦ ?_⟩
    exact disjoint_left.mp hdis (hN m (((le_max_right _ _).trans hn).trans hnm) hm) ⟨hnm, hle⟩
  have hdec' (a b : BoundingIndex) (hab : a ≤ b) : (T b \ T a).Finite := by
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hdec a b hab)
    exact (finite_Iio N).subset fun n hn ↦ lt_of_not_ge fun hle ↦ hn.2 (hN n hle hn.1)
  -- The sets `T a` have no infinite pseudo-intersection.
  have hpseudo {Y : Set ℕ} (hY : Y.Infinite) : ∃ a, (Y \ T a).Infinite := by
    by_contra! hn
    choose g hgY hg using fun n ↦ hY.exists_gt n
    obtain ⟨a, ha⟩ := hunb g
    obtain ⟨m, hm⟩ := (hn a).bddAbove
    obtain ⟨n, hmn, h⟩ := ha (m + 1)
    have hgT : g n ∈ T a := by_contra fun hgT ↦
      (hm ⟨hgY n, hgT⟩).not_gt ((Nat.lt_of_succ_le hmn).trans (hg n))
    exact (h _ hgT (hg n).le).false
  refine exists_two_not_one_of_hitting mk_Iic_boundingIndex_lt T (fun a ↦ (T a)ᶜ) hT
    (fun b a hba ↦ hdec' b a hba.le) (fun Y hY ↦ ?_) hunb
  choose c hc using fun i ↦ hpseudo (hY i)
  obtain ⟨d, hd⟩ := exists_bound_index c
  refine ⟨d, fun i ↦ ((hc i).sdiff (hdec' _ _ (hd i).le)).mono ?_⟩
  exact fun n hn ↦ ⟨hn.1.1, fun hT ↦ hn.2 ⟨hT, hn.1.2⟩⟩

end Alpha

end TopologyByExample
