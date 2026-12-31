/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerProductPrinciples
public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.ReznichenkoBasic
import TopologyByExample.Theorems.MillerCardinals
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Basic.Denumerable
import Mathlib.Data.Nat.Nth
import Mathlib.Data.Nat.Find
import Mathlib.Data.Fintype.Card

/-!
# Strong fan tightness and the Reznichenko property from reaping and grouping

We adapt the gap and cut-point lemmas from David R. MacIver’s PairAlphaMiller
for neighbourhood traces. Instead of a cover game, we apply strong fan
tightness once to sufficiently late tails. The chosen points then occupy
too few intervals to contain the projection of any member of a small
reaping family. The grouping assumption already gives the large dominating
number needed to place the thresholds.

This file was written by Codex (OpenAI's GPT-6) working under the direction of
Evgenii Pavlov.
-/

public section

open Set Filter Topology
open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.ReznichenkoSpace

variable {X : Type*} [TopologicalSpace X] {v : ℕ → X} {x : X}

/-- One fixed sequence of thresholds makes every selection miss at least
one value of each prescribed increasing sequence. -/
private theorem sparse_thresholds (hg : MillerGrouping) {ι : Type}
    (hi : Cardinal.mk ι ≤ Cardinal.aleph 1) (f : ι → ℕ → ℕ) (hf : ∀ i, StrictMono (f i)) :
    ∃ d : ℕ → ℕ, ∀ q : ℕ → ℕ, (∀ m, d m ≤ q m) → ∀ i, ¬range (f i) ⊆ range q := by
  obtain ⟨g, he⟩ := CardinalCharacteristics.exists_not_dominated_of_cardinal_lt
    (Cardinal.mk_range_le (f := f) |>.trans_lt (hi.trans_lt hg.lt_dominatingNumber))
  refine ⟨fun m ↦ (Finset.Iic m).sup g, fun q hq i hsub ↦ ?_⟩
  obtain ⟨n, hn⟩ : ∃ n, f i n < g n := by
    by_contra! h
    exact he _ (mem_range_self i) (Eventually.of_forall h)
  choose r hr using fun j : ℕ ↦ hsub (mem_range_self j)
  have hrlt (j : Fin (n + 1)) : r j < n := by
    by_contra! h
    have hle : g n ≤ q (r j) :=
      (Finset.le_sup (f := g) (Finset.mem_Iic.mpr h)).trans (hq _)
    rw [hr] at hle
    exact hn.not_ge (hle.trans ((hf i).monotone (Nat.le_of_lt_succ j.isLt)))
  let e : Fin (n + 1) → Fin n := fun j ↦ ⟨r j, hrlt j⟩
  have hei : Function.Injective e := by
    intro j k hjk
    have heq : r j = r k := congrArg Fin.val hjk
    exact Fin.ext ((hf i).injective ((hr j).symm.trans ((congrArg q heq).trans (hr k))))
  have h := Fintype.card_le_of_injective e hei
  simp only [Fintype.card_fin] at h
  exact (Nat.not_succ_le_self n) h

/-- Deleting any finite initial segment preserves an external closure point. -/
private theorem late_hit [T1Space X] (hx : x ∈ closure (range v)) (hn : x ∉ range v)
    {U : Set X} (ho : IsOpen U) (hu : x ∈ U) (m : ℕ) : ∃ i ≥ m, v i ∈ U := by
  have hsmall := ((finite_Iio m).image v).isClosed
  obtain ⟨_, ⟨ht, ha⟩, i, rfl⟩ := mem_closure_iff.mp hx _
    (ho.inter hsmall.isOpen_compl) ⟨hu, fun h ↦ hn (image_subset_range _ _ h)⟩
  exact ⟨i, le_of_not_gt (fun h ↦ ha ⟨i, h, rfl⟩), ht⟩

/-- Choose indices with large projections, retaining the original closure point. -/
private theorem choose_late [T1Space X] [h : FanTightness .one X]
    (hx : x ∈ closure (range v)) (hn : x ∉ range v)
    (p : ℕ → ℕ) (hp : ∀ t, ∃ m, ∀ i ≥ m, t ≤ p i) (d : ℕ → ℕ) :
    ∃ j : ℕ → ℕ, x ∈ closure (range (v ∘ j)) ∧ ∀ n, d n ≤ p (j n) := by
  let S n := v '' {i | d n ≤ p i}
  have hs (n) : x ∈ closure (S n) := by
    apply mem_closure_iff.mpr
    intro U ho hu
    obtain ⟨m, hm⟩ := hp (d n)
    obtain ⟨i, hi, hiU⟩ := late_hit hx hn ho hu m
    exact ⟨v i, hiU, i, hm i hi, rfl⟩
  obtain ⟨A, hA, hsing, hcl⟩ := h.out x S hs
  have hone (n : ℕ) : ∃ i, d n ≤ p i ∧ A n = {v i} := by
    obtain ⟨a, ha⟩ := hsing n
    obtain ⟨i, hi, rfl⟩ := hA n (show a ∈ A n by rw [ha]; exact mem_singleton _)
    exact ⟨i, hi, ha⟩
  choose j hj hje using hone
  refine ⟨j, closure_mono (iUnion_subset fun n ↦ ?_) hcl, hj⟩
  rw [hje]
  exact singleton_subset_iff.mpr (mem_range_self n)

private def HasGaps (v : ℕ → X) (x : X) : Prop :=
  ∀ g : ℕ → ℕ, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
    ∀ m, ∃ n ≥ m, ∀ i ∈ Icc n (g n), v i ∉ U

/-- For a fixed small family of infinite sets, obtain cut points making
each of those sets meet the intervals used by some neighbourhood. -/
private theorem project_gaps (hg : MillerGrouping) (hgap : HasGaps v x)
    {B : Set (Set ℕ)} (hc : Cardinal.mk B ≤ Cardinal.aleph 1) (hi : ∀ b ∈ B, b.Infinite) :
    ∃ p : ℕ → ℕ, (∀ t, ∃ m, ∀ i ≥ m, t ≤ p i) ∧
      ∀ b ∈ B, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ m, ∀ i ≥ m, v i ∈ U → p i ∈ p '' b := by
  classical
  choose nextB hmem hlt using fun b : B ↦ fun n : ℕ ↦ (hi b.val b.property).exists_gt n
  let D (b : B) := {a : Set ℕ | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
    ∀ n ∈ a, ∀ i ∈ Icc n (nextB b n), v i ∉ U}
  have hD : ∀ d ∈ range D, ∀ f : ℕ → ℕ, ∃ a ∈ d, ∀ k, ∃ n ≥ k, Icc n (f n) ⊆ a := by
    rintro _ ⟨b, rfl⟩ f
    obtain ⟨U, ho, hu, hmiss⟩ := hgap (fun n ↦ (Finset.Iic (f n)).sup (nextB b))
    let a := {j | ∀ i ∈ Icc j (nextB b j), v i ∉ U}
    refine ⟨a, ⟨U, ho, hu, fun _ h ↦ h⟩, fun k ↦ ?_⟩
    obtain ⟨n, hn, h⟩ := hmiss k
    refine ⟨n, hn, fun j hj i hi ↦ h i ⟨hj.1.trans hi.1, hi.2.trans ?_⟩⟩
    exact Finset.le_sup (f := nextB b) (Finset.mem_Iic.mpr hj.2)
  obtain ⟨C, hC, hcut⟩ := hg (range D) (Cardinal.mk_range_le.trans hc) hD
  let p i := Nat.findGreatest (· ∈ C) i
  have hp (t : ℕ) : ∃ m, ∀ i ≥ m, t ≤ p i := by
    obtain ⟨m, hm, htm⟩ := hC.exists_gt t
    exact ⟨m, fun _ hi ↦ htm.le.trans (Nat.le_findGreatest hi hm)⟩
  refine ⟨p, hp, fun b hb ↦ ?_⟩
  let z : B := ⟨b, hb⟩
  obtain ⟨a, ⟨U, ho, hu, ha⟩, k, hk⟩ := hcut _ (mem_range_self z)
  obtain ⟨m, hm, hkm⟩ := hC.exists_gt k
  refine ⟨U, ho, hu, m, fun i hi hv ↦ ?_⟩
  have hpc : p i ∈ C := Nat.findGreatest_spec (P := (· ∈ C)) hi hm
  have hpi : p i ≤ i := Nat.findGreatest_le _
  have hpa : p i ∈ a := hk _ hpc (hkm.le.trans (Nat.le_findGreatest hi hm))
  have hnext : nextB z (p i) ≤ i :=
    (lt_of_not_ge fun hn ↦ ha _ hpa i ⟨hpi, hn⟩ hv).le
  exact ⟨_, hmem z (p i), le_antisymm (Nat.findGreatest_mono_right _ hnext)
    (Nat.le_findGreatest (hlt z (p i)).le hpc)⟩

private theorem no_gaps (hr : MillerReaping) (hg : MillerGrouping)
    [T1Space X] [FanTightness .one X]
    (hx : x ∈ closure (range v)) (hn : x ∉ range v) : ¬HasGaps v x := by
  intro hgap
  obtain ⟨B, hc, hi, hr⟩ := hr
  obtain ⟨p, hp, hu⟩ := project_gaps hg hgap hc hi
  have hinf (b : B) : (p '' b.val).Infinite := by
    intro hfin
    obtain ⟨t, ht⟩ := hfin.bddAbove
    obtain ⟨m, hm⟩ := hp (t + 1)
    obtain ⟨i, hib, hi⟩ := (hi _ b.property).exists_gt m
    exact Nat.not_succ_le_self t ((hm i hi.le).trans (ht (mem_image_of_mem p hib)))
  let f (b : B) := Nat.nth (· ∈ p '' b.val)
  have hf (b : B) : StrictMono (f b) := Nat.nth_strictMono (hinf b)
  obtain ⟨d, hd⟩ := sparse_thresholds hg hc f hf
  obtain ⟨j, hj, hdj⟩ := choose_late hx hn p hp d
  obtain ⟨b, hb, hR⟩ := hr (p ⁻¹' range (p ∘ j))
  rcases hR with hsub | hdis
  · let z : B := ⟨b, hb⟩
    apply hd (p ∘ j) hdj z
    rintro _ ⟨n, rfl⟩
    obtain ⟨i, hi, he⟩ : f z n ∈ p '' b := Nat.nth_mem_of_infinite (hinf z) n
    exact he ▸ (show p i ∈ range (p ∘ j) from hsub hi)
  · obtain ⟨U, ho, hU, m, hlate⟩ := hu b hb
    have hv : x ∉ v '' Iio m := fun h ↦ hn (image_subset_range _ _ h)
    obtain ⟨_, ⟨hV, ha⟩, n, rfl⟩ := mem_closure_iff.mp hj _
      (ho.inter ((finite_Iio m).image v).isClosed.isOpen_compl) ⟨hU, hv⟩
    have hmn : m ≤ j n := le_of_not_gt fun h ↦ ha ⟨j n, h, rfl⟩
    obtain ⟨i, hi, he⟩ := hlate (j n) hmn hV
    exact disjoint_left.mp hdis hi (show p i ∈ range (p ∘ j) from ⟨n, he.symm⟩)

/-- Under reaping and grouping, countable strong fan tightness on a T₁
space supplies disjoint finite blocks converging to every external closure point. -/
theorem of_strongFan_reaping_grouping (hr : MillerReaping) (hg : MillerGrouping)
    [T1Space X] [h : FanTightness .one X] : ReznichenkoSpace X := by
  classical
  apply iff_sets.mpr
  intro A x hx ha
  obtain ⟨S, hs, hc, hcl⟩ := h.of_strong.countablyTight.out A x hx
  have hinf : S.Infinite := fun hf ↦ ha (hs (hf.isClosed.closure_eq ▸ hcl))
  have : Infinite S := hinf.to_subtype
  have : Countable S := hc.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ S) := nonempty_equiv_of_countable
  let v (i : ℕ) := (e i).val
  have hR : range v = S := by
    refine Subset.antisymm (range_subset_iff.mpr fun i ↦ (e i).property) fun y hy ↦ ?_
    exact ⟨e.symm ⟨y, hy⟩, by simp [v]⟩
  have hng := no_gaps hr hg (v := v) (x := x) (by rw [hR]; exact hcl)
    (by rw [hR]; exact fun h ↦ ha (hs h))
  unfold HasGaps at hng
  push Not at hng
  obtain ⟨g, hg⟩ := hng
  let k : ℕ → ℕ := Nat.rec 0 fun _ t ↦ max t (g t) + 1
  have hk (n) : k (n + 1) = max (k n) (g (k n)) + 1 := rfl
  have hkm : StrictMono k := strictMono_nat_of_lt_succ fun _ ↦
    Nat.lt_succ_of_le (le_max_left _ _)
  let F (n : ℕ) := v '' Ico (k n) (k (n + 1))
  have hd {i j : ℕ} (hij : i < j) : Disjoint (F i) (F j) := by
    apply disjoint_left.mpr
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, he⟩
    have hba : b = a := e.injective (Subtype.ext he)
    subst b
    exact ha.2.not_ge ((hkm.monotone hij).trans hb.1)
  refine ⟨F, fun n ↦ ⟨(finite_Ico _ _).image _,
    image_subset_iff.mpr fun i _ ↦ hs (e i).property⟩,
    fun _ _ h ↦ (lt_or_gt_of_ne h).elim hd (fun h ↦ (hd h).symm), fun U ho hu ↦ ?_⟩
  obtain ⟨m, hU⟩ := hg U ho hu
  filter_upwards [eventually_ge_atTop m] with n hn
  obtain ⟨i, hi, hiv⟩ := hU (k n) (hn.trans (hkm.id_le n))
  exact ⟨_, mem_image_of_mem v (show i ∈ Ico (k n) (k (n + 1)) from
    ⟨hi.1, by rw [hk]; exact Nat.lt_succ_of_le (hi.2.trans (le_max_right _ _))⟩), hiv⟩

/-- Under the Miller principles, countable strong fan tightness on a T₁
space supplies disjoint finite blocks converging to every external closure point. -/
theorem of_strongFan_miller (hm : MillerPrinciples) [T1Space X] [FanTightness .one X] :
    ReznichenkoSpace X :=
  of_strongFan_reaping_grouping hm.1 hm.2.1

end TopologyByExample.ReznichenkoSpace
