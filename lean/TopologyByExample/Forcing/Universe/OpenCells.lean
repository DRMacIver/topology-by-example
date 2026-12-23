/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.MeagreCovering
public import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.MeasureTheory.OuterMeasure.BorelCantelli

/-!
# Constraints on strong measure zero sets and `Q`-sets

These theorems restrict models with `cov(ℳ) = ℵ₁ < 𝔟` in which Borel's conjecture fails or there
is an uncountable `Q`-set. Reals are points of the Cantor space `ℕ → Bool`, and
`PiNat.cylinder s n` is the set of points which agree with `s` below `n`.

* `exists_diagonal_guess`: guesses of a strong measure zero set can be combined along an interval
  partition for fewer than `𝔟` tasks.
* `measure_limsup_strongMeasureZero_eq_zero`: the joint condition on fewer than `𝔟` reals and a
  strong measure zero set.
* `IsStrongMeasureZero.isSigmaScattered`: if `cov(ℳ) < 𝔟`, then a strong measure zero set with
  fewer than `𝔟` points is covered by countably many closed sets whose traces have no fat subset.
* `not_isQSet_of_increasing_union`: there is no uncountable `Q`-set if the reals are an increasing
  union of `ℵ₁` proper subsets with a closure property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal PiNat MeasureTheory
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenCells

/-- A set of points of the Cantor space has strong measure zero when for all prescribed lengths it
is covered by one cylinder of each length. -/
@[expose] def IsStrongMeasureZero (X : Set (ℕ → Bool)) : Prop :=
  ∀ g : ℕ → ℕ, ∃ s : ℕ → ℕ → Bool, X ⊆ ⋃ n, cylinder (s n) (g n)

variable {X Y : Set (ℕ → Bool)} {f : ℕ → ℕ} {ι : Type}

/-- A strong measure zero set has a cover of prescribed lengths which meets each point infinitely
often. -/
theorem IsStrongMeasureZero.exists_guess (hX : IsStrongMeasureZero X) (g : ℕ → ℕ) :
    ∃ s : ℕ → ℕ → Bool, ∀ x ∈ X, ∃ᶠ n in atTop, x ∈ cylinder (s n) (g n) := by
  choose s hs using fun k ↦ hX fun n ↦ g (Nat.pair k n)
  refine ⟨fun j ↦ s j.unpair.1 j.unpair.2, fun x hx ↦ frequently_atTop.mpr fun k ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hs k hx)
  exact ⟨Nat.pair k n, Nat.left_le_pair k n, by simpa using hn⟩

/-- Fewer than `𝔟` functions have a monotone strict eventual bound. -/
theorem exists_monotone_bound (hι : #ι < boundingNumber) (t : ι → ℕ → ℕ) :
    ∃ d : ℕ → ℕ, Monotone d ∧ (∀ n, n < d n) ∧ ∀ i, ∀ᶠ n in atTop, t i n < d n := by
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt (F := range t) (mk_range_le.trans_lt hι)
  refine ⟨fun n ↦ (Finset.range (n + 1)).sup g + n + 1, fun a b hab ↦ ?_, fun n ↦ by
      dsimp only
      omega,
    fun i ↦ (hg _ (mem_range_self i)).mono fun n hn ↦ ?_⟩
  · have : (Finset.range (a + 1)).sup g ≤ (Finset.range (b + 1)).sup g :=
      Finset.sup_mono (Finset.range_subset_range.mpr (by omega))
    dsimp only
    omega
  · have : g n ≤ (Finset.range (n + 1)).sup g := Finset.le_sup (by simp)
    dsimp only
    omega

/-- Suppose that for each of fewer than `𝔟` tasks some point of a strong measure zero set solves
infinitely many instances, where the `n`-th instances depend only on the first `g n` bits. Then
there are an interval partition and one point for each interval, such that each task has infinitely
many intervals whose point solves an instance in the interval. -/
theorem exists_diagonal_guess (hX : IsStrongMeasureZero X) (hι : #ι < boundingNumber)
    (A : ι → ℕ → Set (ℕ → Bool)) (g : ℕ → ℕ)
    (hA : ∀ i n x y, y ∈ cylinder x (g n) → x ∈ A i n → y ∈ A i n)
    (h : ∀ i, ∃ x ∈ X, ∃ᶠ n in atTop, x ∈ A i n) :
    ∃ (p : ℕ → ℕ) (c : ℕ → ℕ → Bool), StrictMono p ∧
      ∀ i, ∃ᶠ j in atTop, ∃ n ∈ Ico (p j) (p (j + 1)), c j ∈ A i n := by
  choose x hxX hx using h
  choose t htn ht using fun i n ↦ frequently_atTop.mp (hx i) n
  obtain ⟨d, -, hd, htd⟩ := exists_monotone_bound hι t
  let p : ℕ → ℕ := Nat.rec 0 fun _ a ↦ d a
  have hp : StrictMono p := strictMono_nat_of_lt_succ fun j ↦ hd (p j)
  obtain ⟨c, hc⟩ := hX.exists_guess fun j ↦ (Finset.range (p (j + 1))).sup g
  refine ⟨p, c, hp, fun i ↦ ?_⟩
  refine ((hc _ (hxX i)).and_eventually (hp.tendsto_atTop.eventually (htd i))).mono ?_
  rintro j ⟨hj, hlt⟩
  refine ⟨t i (p j), ⟨htn i _, hlt⟩, hA i _ (x i) (c j) ?_ (ht i _)⟩
  have hle : g (t i (p j)) ≤ (Finset.range (p (j + 1))).sup g :=
    Finset.le_sup (Finset.mem_range.mpr hlt)
  exact cylinder_anti _ hle ((mem_cylinder_comm _ _ _).mp hj)

/-- **The joint condition.** Let `X` have strong measure zero, let `Z` have fewer than `𝔟` points,
and let `C n x` have measure at most `2⁻ⁿ` and depend on finitely many bits of `x`. Then almost no
point of `Z` lies in infinitely many `C n x` for some `x ∈ X`. -/
theorem measure_limsup_strongMeasureZero_eq_zero {Ω : Type} [MeasurableSpace Ω] (μ : Measure Ω)
    (hX : IsStrongMeasureZero X) {Z : Set Ω} (hZ : #Z < boundingNumber)
    (C : ℕ → (ℕ → Bool) → Set Ω) (g : ℕ → ℕ)
    (hg : ∀ n x y, y ∈ cylinder x (g n) → C n x = C n y)
    (hC : ∀ n x, μ (C n x) ≤ 2⁻¹ ^ n) :
    μ {z ∈ Z | ∃ x ∈ X, ∃ᶠ n in atTop, z ∈ C n x} = 0 := by
  set W := {z ∈ Z | ∃ x ∈ X, ∃ᶠ n in atTop, z ∈ C n x}
  have hW : #W < boundingNumber := (mk_le_mk_of_subset (sep_subset _ _)).trans_lt hZ
  obtain ⟨p, c, hp, hc⟩ := exists_diagonal_guess hX hW (fun z n ↦ {x | z.val ∈ C n x}) g
    (fun z n x y hy hx ↦ by rwa [mem_ofPred_eq, ← hg n x y hy]) fun z ↦ z.property.2
  let B (j : ℕ) : Set Ω := ⋃ n ∈ Finset.Ico (p j) (p (j + 1)), C n (c j)
  have hB (j : ℕ) : μ (B j) ≤ 2 * 2⁻¹ ^ j := by
    calc μ (B j) ≤ ∑ n ∈ Finset.Ico (p j) (p (j + 1)), μ (C n (c j)) :=
          measure_biUnion_finset_le _ _
      _ ≤ ∑ n ∈ Finset.Ico (p j) (p (j + 1)), 2⁻¹ ^ n := Finset.sum_le_sum fun n _ ↦ hC n _
      _ = ∑ n ∈ Finset.range (p (j + 1) - p j), (2⁻¹ : ENNReal) ^ (p j + n) :=
          Finset.sum_Ico_eq_sum_range _ _ _
      _ ≤ ∑' n, (2⁻¹ : ENNReal) ^ (p j + n) := sum_le_tsum _
      _ = 2⁻¹ ^ p j * 2 := by
          simp_rw [pow_add]
          rw [ENNReal.tsum_mul_left, ENNReal.tsum_geometric, ENNReal.one_sub_inv_two, inv_inv]
      _ ≤ 2 * 2⁻¹ ^ j := by
          rw [mul_comm]
          gcongr 2 * ?_
          exact pow_le_pow_right_of_le_one' (by simp) hp.le_apply
  have hs : ∑' j, μ (B j) ≠ ⊤ := by
    refine ne_top_of_le_ne_top ?_ (tsum_le_tsum hB)
    rw [ENNReal.tsum_mul_left, ENNReal.tsum_geometric, ENNReal.one_sub_inv_two, inv_inv]
    finiteness
  refine measure_mono_null (fun z hz ↦ ?_) (measure_setOfPred_frequently_eq_zero hs)
  refine (hc ⟨z, hz⟩).mono fun j ⟨n, hn, hz⟩ ↦ ?_
  exact mem_biUnion (Finset.mem_coe.mpr (Finset.mem_Ico.mpr hn)) hz

/-! ### Fat sets -/

/-- The set `Y` is fat for `f` if above some initial segment of a member of `Y`, every initial
segment of length `m` of a member of `Y` has two extensions of length `f m` which are initial
segments of members of `Y`. -/
@[expose] def IsFat (f : ℕ → ℕ) (Y : Set (ℕ → Bool)) : Prop :=
  ∃ v ∈ Y, ∃ l, ∀ y ∈ Y, y ∈ cylinder v l → ∀ m ≥ l, ∃ y' ∈ Y, ∃ y'' ∈ Y,
    y' ∈ cylinder y m ∧ y'' ∈ cylinder y m ∧ y' ∉ cylinder y'' (f m)

/-- The set `X` is covered by countably many closed sets whose traces on `X` have no fat subset. -/
@[expose] def IsSigmaScattered (f : ℕ → ℕ) (X : Set (ℕ → Bool)) : Prop :=
  ∃ K : ℕ → Set (ℕ → Bool), (∀ n, IsClosed (K n)) ∧ X ⊆ ⋃ n, K n ∧
    ∀ n, ∀ Y ⊆ X ∩ K n, ¬ IsFat f Y

section Count

open Classical in
/-- The number of the first `a` strings of a guess which are initial segments of `x`. -/
noncomputable def hits (s : ℕ → ℕ → Bool) (F : ℕ → ℕ) (x : ℕ → Bool) (a : ℕ) : ℕ :=
  ((Finset.range a).filter fun j ↦ x ∈ cylinder (s j) (F j)).card

variable {s : ℕ → ℕ → Bool} {F : ℕ → ℕ} {x y : ℕ → Bool} {a b : ℕ}

/-- A hit raises the count by one. -/
theorem hits_succ_of_mem (h : x ∈ cylinder (s a) (F a)) :
    hits s F x (a + 1) = hits s F x a + 1 := by
  classical
  unfold hits
  rw [Finset.range_add_one, Finset.filter_insert, ite_eq_left h, Finset.card_insert_of_notMem]
  simp

/-- Without a hit the count does not change. -/
theorem hits_succ_of_notMem (h : x ∉ cylinder (s a) (F a)) :
    hits s F x (a + 1) = hits s F x a := by
  classical
  unfold hits
  rw [Finset.range_add_one, Finset.filter_insert, ite_eq_right h]

/-- The count depends only on an initial segment. -/
theorem hits_congr (hF : Monotone F) (h : y ∈ cylinder x (F a)) :
    hits s F y (a + 1) = hits s F x (a + 1) := by
  classical
  unfold hits
  congr 1
  refine Finset.filter_congr fun j hj ↦ ?_
  have h' : y ∈ cylinder x (F j) :=
    cylinder_anti _ (hF (Nat.lt_succ_iff.mp (Finset.mem_range.mp hj))) h
  rw [mem_cylinder_comm, mem_cylinder_comm (s j) x, mem_cylinder_iff_eq.mp h']

private theorem isClosed_cylinder' (x : ℕ → Bool) (n : ℕ) : IsClosed (cylinder x n) := by
  rw [cylinder_eq_pi]
  exact isClosed_set_pi fun i _ ↦ isClosed_discrete _

/-- The points whose count lies in a given set form a clopen set. -/
theorem isClopen_hits (s : ℕ → ℕ → Bool) (F : ℕ → ℕ) (a : ℕ) (S : Set ℕ) :
    IsClopen {x | hits s F x a ∈ S} := by
  have hc : Continuous fun x ↦ hits s F x a := by
    induction a with
    | zero => simpa [hits] using continuous_const
    | succ a ih =>
      classical
      have he : (fun x ↦ hits s F x (a + 1)) =
          fun x ↦ hits s F x a + if x ∈ cylinder (s a) (F a) then 1 else 0 := by
        funext x
        split_ifs with h
        · exact hits_succ_of_mem h
        · exact hits_succ_of_notMem h
      rw [he]
      refine ih.add (continuous_const.if (fun x hx ↦ ?_) continuous_const)
      have h : frontier {x | x ∈ cylinder (s a) (F a)} = ∅ :=
        IsClopen.frontier_eq ⟨isClosed_cylinder' _ _, isOpen_cylinder _ _ _⟩
      exact absurd (h ▸ hx) (notMem_empty x)
  exact (isClopen_discrete S).preimage hc

/-- In a fat set the count can be kept constant for as long as we like. -/
theorem exists_dodge (hF : Monotone F) (hfF : ∀ n, f (F n) ≤ F (n + 1)) {v : ℕ → Bool} {l : ℕ}
    (hY : ∀ y ∈ Y, y ∈ cylinder v l → ∀ m ≥ l, ∃ y' ∈ Y, ∃ y'' ∈ Y,
      y' ∈ cylinder y m ∧ y'' ∈ cylinder y m ∧ y' ∉ cylinder y'' (f m))
    (hy : y ∈ Y) (hv : y ∈ cylinder v l) (ha : l ≤ F a) (hab : a ≤ b) :
    ∃ y' ∈ Y, y' ∈ cylinder y (F a) ∧ hits s F y' (b + 1) = hits s F y (a + 1) := by
  induction b, hab using Nat.le_induction with
  | base => exact ⟨y, hy, self_mem_cylinder _ _, rfl⟩
  | succ b hab ih =>
    obtain ⟨y₁, hy₁, hc, hh⟩ := ih
    have hv₁ : y₁ ∈ cylinder v l := by
      rw [← mem_cylinder_iff_eq.mp hv]
      exact cylinder_anti _ ha hc
    obtain ⟨y', hy', y'', hy'', h', h'', hne⟩ := hY y₁ hy₁ hv₁ (F b) (ha.trans (hF hab))
    have key : ∃ w ∈ Y, w ∈ cylinder y₁ (F b) ∧ w ∉ cylinder (s (b + 1)) (F (b + 1)) := by
      by_contra! H
      have e' := mem_cylinder_iff_eq.mp (H y' hy' h')
      have e'' := mem_cylinder_iff_eq.mp (H y'' hy'' h'')
      refine hne (cylinder_anti _ (hfF b) ?_)
      rw [e'', ← e']
      exact self_mem_cylinder _ _
    obtain ⟨w, hw, hwy, hws⟩ := key
    refine ⟨w, hw, ?_, ?_⟩
    · rw [← mem_cylinder_iff_eq.mp hc]
      exact cylinder_anti _ (hF hab) hwy
    · rw [hits_succ_of_notMem hws, hits_congr hF hwy, hh]

/-- Hits which come within a bound `d` raise the count by one within `d` steps. -/
theorem exists_hits_eq {d : ℕ → ℕ} (hd : Monotone d) {m : ℕ}
    (hx : ∀ i ≥ m, ∃ j, i ≤ j ∧ j < d i ∧ x ∈ cylinder (s j) (F j)) {i : ℕ} (hi : m ≤ i) (r : ℕ) :
    ∃ a, i ≤ a ∧ a ≤ d^[r] i ∧ hits s F x a = hits s F x i + r := by
  classical
  induction r with
  | zero => exact ⟨i, le_rfl, le_rfl, rfl⟩
  | succ r ih =>
    obtain ⟨a, hia, had, ha⟩ := ih
    have hex := hx a (hi.trans hia)
    obtain ⟨h1, h2, h3⟩ := Nat.find_spec hex
    have key : ∀ b, a ≤ b → b ≤ Nat.find hex → hits s F x b = hits s F x a := by
      intro b hab
      induction b, hab using Nat.le_induction with
      | base => exact fun _ ↦ rfl
      | succ b hab ih' =>
        intro hb
        rw [hits_succ_of_notMem fun hmem ↦ Nat.find_min hex (Nat.lt_of_succ_le hb)
          ⟨hab, (Nat.lt_of_succ_le hb).trans h2, hmem⟩, ih' (Nat.le_of_succ_le hb)]
    refine ⟨Nat.find hex + 1, by omega, ?_, ?_⟩
    · rw [Function.iterate_succ_apply']
      exact (Nat.succ_le_of_lt h2).trans (hd had)
    · rw [hits_succ_of_mem h3, key _ h1 le_rfl, ha, add_assoc]

end Count

/-- If `cov(ℳ) < 𝔟`, there are fewer than `𝔟` functions below one bound `b` such that every
function is eventually different from one of them. -/
theorem exists_bounded_family (h : meagreCoveringNumber < boundingNumber) :
    ∃ (ι : Type) (z : ι → ℕ → ℕ) (b : ℕ → ℕ), #ι < boundingNumber ∧ (∀ i n, z i n < b n) ∧
      ∀ c : ℕ → ℕ, ∃ i, ∀ᶠ n in atTop, c n ≠ z i n := by
  have hn : ¬ HasCommonMatch meagreCoveringNumber := fun hm ↦ hm.lt_meagreCoveringNumber.false
  unfold HasCommonMatch at hn
  push Not at hn
  obtain ⟨ι, hι, t, ht⟩ := hn
  obtain ⟨b, -, hb, htb⟩ := exists_monotone_bound (hι.trans_lt h) t
  refine ⟨ι, fun i n ↦ if t i n < b n then t i n else 0, b, hι.trans_lt h, fun i n ↦ ?_,
    fun c ↦ ?_⟩
  · dsimp only
    split_ifs with h
    · exact h
    · exact (Nat.zero_le n).trans_lt (hb n)
  · obtain ⟨i, hi⟩ := ht c
    exact ⟨i, (htb i).mono fun n hn ↦ by simpa [hn] using hi n⟩

/-- **Strong measure zero sets are thin.** If `cov(ℳ) < 𝔟`, then a strong measure zero set with
fewer than `𝔟` points is covered by countably many closed sets whose traces on it have no fat
subset. -/
theorem IsStrongMeasureZero.isSigmaScattered (hX : IsStrongMeasureZero X)
    (hcov : meagreCoveringNumber < boundingNumber) (hXb : #X < boundingNumber) (f : ℕ → ℕ) :
    IsSigmaScattered f X := by
  obtain ⟨ι, z, b, hι, hzb, hz⟩ := exists_bounded_family hcov
  let F : ℕ → ℕ := Nat.rec 0 fun _ a ↦ f a + a + 1
  have hFs (n : ℕ) : F (n + 1) = f (F n) + F n + 1 := rfl
  have hF : StrictMono F := strictMono_nat_of_lt_succ fun n ↦ by rw [hFs]; omega
  have hfF (n : ℕ) : f (F n) ≤ F (n + 1) := by rw [hFs]; omega
  obtain ⟨s, hs⟩ := hX.exists_guess F
  choose t htn ht using fun (x : X) n ↦ frequently_atTop.mp (hs x x.property) n
  obtain ⟨d, hdm, hd, htd⟩ := exists_monotone_bound hXb t
  let D (i : ℕ) : ℕ := d^[b i] i
  have hD (i : ℕ) : i ≤ D i := Function.id_le_iterate_of_id_le (fun n ↦ (hd n).le) _ i
  let e (x : ℕ → Bool) (i : ℕ) : ℕ := hits s F x (D i + 1) % b i
  obtain ⟨i₀, hi₀⟩ : ∃ i₀, ∀ x ∈ X, ∀ᶠ n in atTop, e x n ≠ z i₀ n := by
    by_contra! H
    obtain ⟨p, c, hp, hc⟩ := exists_diagonal_guess hX hι (fun i n ↦ {x | e x n = z i n})
      (fun n ↦ F (D n)) (fun i n x y hy hx ↦ by
        change hits s F y (D n + 1) % b n = _
        rw [hits_congr hF.monotone hy]
        exact hx)
      fun i ↦ by
        obtain ⟨x, hx, h⟩ := H i
        exact ⟨x, hx, by simpa [Filter.Frequently] using h⟩
    have hj (n : ℕ) : ∃ j, n < p (j + 1) := ⟨n, hp.le_apply (x := n + 1)⟩
    classical
    let q (n : ℕ) : ℕ := Nat.find (hj n)
    have hq {j n : ℕ} (hn : n ∈ Ico (p j) (p (j + 1))) : q n = j := by
      refine le_antisymm (Nat.find_min' _ hn.2) (not_lt.mp fun hlt ↦ ?_)
      exact absurd (Nat.find_spec (hj n))
        (not_lt.mpr ((hp.monotone (Nat.succ_le_of_lt hlt)).trans hn.1))
    obtain ⟨i, hi⟩ := hz fun n ↦ e (c (q n)) n
    obtain ⟨N, hN⟩ := eventually_atTop.mp hi
    obtain ⟨j, hjN, n, hn, he⟩ := frequently_atTop.mp (hc i) N
    refine hN n (hjN.trans (hp.le_apply.trans hn.1)) ?_
    rw [hq hn]
    exact he
  let K (k : ℕ) : Set (ℕ → Bool) :=
    {x | (∀ i ≥ k, ∃ j, i ≤ j ∧ j < d i ∧ x ∈ cylinder (s j) (F j)) ∧ ∀ i ≥ k, e x i ≠ z i₀ i}
  refine ⟨K, fun k ↦ ?_, fun x hx ↦ ?_, fun k Y hY ⟨v, hv, l, hl⟩ ↦ ?_⟩
  · have h1 (i : ℕ) : IsClosed {x | ∃ j, i ≤ j ∧ j < d i ∧ x ∈ cylinder (s j) (F j)} := by
      have he : {x | ∃ j, i ≤ j ∧ j < d i ∧ x ∈ cylinder (s j) (F j)} =
          ⋃ j ∈ Finset.Ico i (d i), cylinder (s j) (F j) := by
        ext x
        simp [and_assoc]
      rw [he]
      exact (Finset.finite_toSet _).isClosed_biUnion fun j _ ↦ isClosed_cylinder' _ _
    have h2 (i : ℕ) : IsClosed {x | e x i ≠ z i₀ i} :=
      (isClopen_hits s F (D i + 1) {n | n % b i ≠ z i₀ i}).isClosed
    have he : K k = (⋂ i ≥ k, {x | ∃ j, i ≤ j ∧ j < d i ∧ x ∈ cylinder (s j) (F j)}) ∩
        ⋂ i ≥ k, {x | e x i ≠ z i₀ i} := by
      ext x
      simp [K]
    rw [he]
    exact (isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ h1 i).inter
      (isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ h2 i)
  · obtain ⟨k, hk⟩ := eventually_atTop.mp ((htd ⟨x, hx⟩).and (hi₀ x hx))
    exact mem_iUnion.mpr ⟨k, fun i hi ↦ ⟨t ⟨x, hx⟩ i, htn _ i, (hk i hi).1, ht _ i⟩,
      fun i hi ↦ (hk i hi).2⟩
  · let i := max k l + 1
    have hki : k ≤ i := by omega
    have hzi := hzb i₀ i
    let r := (z i₀ i + (b i - hits s F v i % b i)) % b i
    have hr : r < b i := Nat.mod_lt _ (by omega)
    obtain ⟨a, hia, had, ha⟩ := exists_hits_eq hdm (hY hv).2.1 hki r
    obtain ⟨a, rfl⟩ : ∃ a', a = a' + 1 := ⟨a - 1, by omega⟩
    have hle : a ≤ D i := by
      have : d^[r] i ≤ d^[b i] i :=
        Function.monotone_iterate_of_id_le (fun n ↦ (hd n).le) hr.le i
      exact (Nat.le_succ a).trans (had.trans this)
    obtain ⟨y, hy, -, hh⟩ := exists_dodge (s := s) hF.monotone hfF hl hv (self_mem_cylinder _ _)
      ((show l ≤ a by omega).trans hF.le_apply) hle
    refine (hY hy).2.2 i hki ?_
    change hits s F y (D i + 1) % b i = _
    rw [hh, ha]
    have hm : hits s F v i % b i < b i := Nat.mod_lt _ (by omega)
    calc (hits s F v i + r) % b i
        = (hits s F v i % b i + (z i₀ i + (b i - hits s F v i % b i))) % b i := by
          simp [r, Nat.add_mod]
      _ = (z i₀ i + b i) % b i := by congr 1; omega
      _ = z i₀ i := by rw [Nat.add_mod_right, Nat.mod_eq_of_lt hzi]

/-! ### `Q`-sets -/

/-- Every subset of `X` is the trace on `X` of a countable union of closed sets. -/
@[expose] def IsQSet (X : Set (ℕ → Bool)) : Prop :=
  ∀ Y ⊆ X, ∃ K : ℕ → Set (ℕ → Bool), (∀ m, IsClosed (K m)) ∧ Y = X ∩ ⋃ m, K m

/-- The union of closed sets coded by `d`. The `m`-th row of `d` lists the strings whose cylinders
are disjoint from the `m`-th closed set. -/
@[expose] def codedSet (d : ℕ → Bool) : Set (ℕ → Bool) :=
  {x | ∃ m, ∀ n, d (Nat.pair m (Encodable.encode (List.ofFn fun i : Fin n ↦ x i))) = false}

/-- The bits which say which rows of `b` belong to the set coded by `d`. This is arithmetical in
`d` and `b`. -/
@[expose] noncomputable def decode (d b : ℕ → Bool) (n : ℕ) : Bool :=
  open Classical in decide ((fun i ↦ b (Nat.pair n i)) ∈ codedSet d)

/-- Every countable union of closed sets has a code. -/
theorem exists_codedSet {K : ℕ → Set (ℕ → Bool)} (hK : ∀ m, IsClosed (K m)) :
    ∃ d, codedSet d = ⋃ m, K m := by
  classical
  refine ⟨fun j ↦ decide (¬ ∃ x ∈ K j.unpair.1, ∃ n,
    Encodable.encode (List.ofFn fun i : Fin n ↦ x i) = j.unpair.2), ?_⟩
  ext x
  simp only [codedSet, mem_ofPred_eq, Nat.unpair_pair, decide_eq_false_iff_not, not_not, mem_iUnion]
  refine exists_congr fun m ↦ ⟨fun h ↦ ?_, fun h n ↦ ⟨x, h, n, rfl⟩⟩
  by_contra hx
  obtain ⟨n, hn⟩ := exists_disjoint_cylinder (hK m) hx
  obtain ⟨y, hy, k, he⟩ := h n
  have he := Encodable.encode_injective he
  obtain rfl : k = n := by simpa using congrArg List.length he
  refine disjoint_left.mp hn hy ((mem_cylinder_iff).mpr fun i hi ↦ ?_)
  exact congrFun (List.ofFn_injective he) ⟨i, hi⟩

/-- If the reals are an increasing union of at most `ℵ₁` proper subsets, each closed under the
arithmetical operation `decode`, then there is no uncountable `Q`-set. -/
theorem not_isQSet_of_increasing_union {I : Type} [LinearOrder I] (hI : #I ≤ aleph 1)
    (R : I → Set (ℕ → Bool)) (hR : Monotone R) (hU : ⋃ ξ, R ξ = Set.univ)
    (hne : ∀ ξ, R ξ ≠ Set.univ)
    (hcl : ∀ ξ, ∀ d ∈ R ξ, ∀ b ∈ R ξ, decode d b ∈ R ξ) (hX : ¬ X.Countable) : ¬ IsQSet X := by
  intro hQ
  have hIX : #(I × ℕ) ≤ #X := by
    have h1 : aleph 1 ≤ #X := by
      rw [← succ_aleph0]
      exact Order.succ_le_of_lt (not_le.mp fun h ↦ hX (le_aleph0_iff_set_countable.mp h))
    refine le_trans ?_ h1
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact mul_le_of_le (aleph0_le_aleph 1) hI (aleph0_le_aleph 1)
  obtain ⟨x⟩ := hIX
  let β (ξ : I) (j : ℕ) : Bool := (x (ξ, j.unpair.1)).val j.unpair.2
  have hmem (y : ℕ → Bool) : ∃ ξ, y ∈ R ξ := mem_iUnion.mp (hU ▸ mem_univ y)
  choose η hη using fun ξ ↦ hmem (β ξ)
  let ζ (ξ : I) : I := max ξ (η ξ)
  choose r hr using fun ξ ↦ (ne_univ_iff_exists_notMem _).mp (hne (ζ ξ))
  obtain ⟨K, hK, hY⟩ := hQ {y | ∃ ξ n, r ξ n = true ∧ (x (ξ, n)).val = y} (by
    rintro _ ⟨ξ, n, -, rfl⟩
    exact (x (ξ, n)).property)
  obtain ⟨d, hd⟩ := exists_codedSet hK
  obtain ⟨ξ, hξ⟩ := hmem d
  refine hr ξ ?_
  have he : r ξ = decode d (β ξ) := by
    funext n
    have h1 : (fun i ↦ β ξ (Nat.pair n i)) = (x (ξ, n)).val := by
      funext i
      simp [β]
    have h2 : (x (ξ, n)).val ∈ codedSet d ↔ r ξ n = true := by
      have h3 : (x (ξ, n)).val ∈ codedSet d ↔
          (x (ξ, n)).val ∈ {y | ∃ ξ n, r ξ n = true ∧ (x (ξ, n)).val = y} := by
        rw [hY, hd]
        exact ⟨fun h ↦ ⟨(x (ξ, n)).property, h⟩, fun h ↦ h.2⟩
      rw [h3]
      refine ⟨fun ⟨ξ', n', hr', hx'⟩ ↦ ?_, fun h ↦ ⟨ξ, n, h, rfl⟩⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj (x.injective (Subtype.ext hx'))
      exact hr'
    unfold decode
    classical
    rw [h1, Bool.eq_iff_iff, decide_eq_true_iff, h2]
  rw [he]
  exact hcl _ d (hR (le_max_left _ _) hξ) _ (hR (le_max_right _ _) (hη ξ))

end TopologyByExample.OpenCells
