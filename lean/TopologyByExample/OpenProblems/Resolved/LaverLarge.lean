/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Resolved.LaverHurewicz
import TopologyByExample.Theorems.TsabanSelection.LargeCovers
import all TopologyByExample.Theorems.HurewiczGroupable
import Mathlib.Analysis.Convex.PartitionOfUnity

/-!
# τ-groupable subcovers of large covers

In a Hurewicz space every open large cover contains a τ-groupable open cover. Under the Laver
principles the converse holds for separable metrizable spaces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.LaverChains

open Alpha SelectionPrinciples

/-- Under the Laver principles there are bounds below which every member of a chain has a
prescribed number of elements. -/
theorem IsChainFamily.exists_many {X : Type} {a : X → Set ℕ} (h : IsChainFamily a)
    (hp : LaverPrinciples) (c : ℕ → ℕ) :
    ∃ H : ℕ → ℕ, ∀ x, ∀ᶠ M in atTop, ∃ s : Finset ℕ, s.card = c M ∧
      ∀ n ∈ s, n ∈ a x ∧ n < H M := by
  classical
  obtain ⟨g, hg⟩ := h.exists_meeting hp
  let T (i M : ℕ) : ℕ := (fun N ↦ max (g N) N)^[i] M
  have hT (i M : ℕ) : T (i + 1) M = max (g (T i M)) (T i M) := Function.iterate_succ_apply' _ _ _
  have hTM (i M : ℕ) : M ≤ T i M := by
    induction i with
    | zero => exact le_rfl
    | succ i ih => exact ih.trans (hT i M ▸ le_max_right _ _)
  refine ⟨fun M ↦ T (c M) M, fun x ↦ ?_⟩
  obtain ⟨M₀, hM₀⟩ := eventually_atTop.mp (hg x)
  filter_upwards [eventually_ge_atTop M₀] with M hM
  have key (i : ℕ) : ∃ s : Finset ℕ, s.card = i ∧ ∀ n ∈ s, n ∈ a x ∧ n < T i M := by
    induction i with
    | zero => exact ⟨∅, rfl, by simp⟩
    | succ i ih =>
      obtain ⟨s, hs, hs'⟩ := ih
      obtain ⟨n, hn, hn1, hn2⟩ := hM₀ (T i M) (hM.trans (hTM i M))
      refine ⟨insert n s, ?_, fun m hm ↦ ?_⟩
      · rw [Finset.card_insert_of_notMem fun hc ↦ absurd (hs' n hc).2 (not_lt.mpr hn1), hs]
      · rw [hT]
        rcases Finset.mem_insert.mp hm with rfl | hm
        · exact ⟨hn, lt_max_of_lt_left hn2⟩
        · exact ⟨(hs' m hm).1, lt_max_of_lt_right (hs' m hm).2⟩
  exact key (c M)

variable {X : Type} [TopologicalSpace X]

/-- In a Hurewicz space every open large cover contains a τ-groupable open cover. -/
theorem choose_tauGroupable_of_hurewicz (h : Hurewicz X) {𝒰 : Set (Set X)}
    (h𝒰 : 𝒰 ∈ SpmAndArxivSurveys.largeCovers X) :
    ∃ 𝒱 ⊆ 𝒰, 𝒱 ∈ SpmAndArxivSurveys.openTauGroupableCovers X := by
  have := h.lindelof
  have hX : Nonempty X := h𝒰.1.toIsCover.nonempty_type
  obtain ⟨V, hV, hVl, hVc⟩ := largeCovers_countable h𝒰
  have : Countable V := hVc.to_subtype
  have : Infinite V := ((hVl.2 hX.some).mono (sep_subset _ _)).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ V) := nonempty_equiv_of_countable
  let U (n : ℕ) : Set X := e n
  have hUinj : Function.Injective U := Subtype.val_injective.comp e.injective
  have hUV (n) : U n ∈ V := (e n).property
  have hφ (x : X) : {n | x ∈ U n}.Infinite := by
    refine fun hfin ↦ hVl.2 x ((hfin.image U).subset fun u hu ↦ ?_)
    obtain ⟨n, hn⟩ := e.surjective ⟨u, hu.1⟩
    have hn' : U n = u := congrArg Subtype.val hn
    exact ⟨n, (hn' ▸ hu.2 : x ∈ U n), hn'⟩
  obtain ⟨b, hb⟩ := h.exists_bound (fun m i ↦ U (m + i)) (fun m i ↦ hVl.1.isOpen _ (hUV _))
    fun m x ↦ by
      obtain ⟨n, hn, hmn⟩ := (hφ x).exists_gt m
      exact ⟨n - m, by rwa [Nat.add_sub_cancel' hmn.le]⟩
  let t : ℕ → ℕ := Nat.rec 0 fun _ m ↦ m + b m + 1
  have ht (n : ℕ) : t (n + 1) = t n + b (t n) + 1 := rfl
  have htm : StrictMono t := strictMono_nat_of_lt_succ fun n ↦ by rw [ht]; omega
  let P (j : ℕ) : Set (Set X) := U '' Ico (t j) (t (j + 1))
  have hx (x : X) : ∀ᶠ j in atTop, x ∈ ⋃₀ P j := by
    filter_upwards [htm.tendsto_atTop.eventually (hb x)] with j ⟨i, hi, hxi⟩
    exact ⟨_, ⟨t j + i, ⟨Nat.le_add_right _ _, by rw [ht]; omega⟩, rfl⟩, hxi⟩
  refine ⟨V, hV, hVl.1, P, fun n ↦ ⟨(finite_Ico _ _).image U, ?_⟩, fun i j hij ↦ ?_,
    fun x ↦ ?_, fun x y ↦ Or.inl ?_⟩
  · rintro _ ⟨n, -, rfl⟩
    exact hUV n
  · refine (disjoint_image_iff hUinj).mpr (Set.disjoint_left.mpr fun n hn hn' ↦ ?_)
    rcases lt_or_gt_of_ne hij with hl | hl
    · exact absurd (hn.2.trans_le (htm.monotone hl)) (not_lt.mpr hn'.1)
    · exact absurd (hn'.2.trans_le (htm.monotone hl)) (not_lt.mpr hn.1)
  · exact Nat.frequently_atTop_iff_infinite.mp (hx x).frequently
  · have h1 := hx y
    rw [← Nat.cofinite_eq_atTop] at h1
    exact Finite.subset h1 fun j hj hc ↦ hj.2 hc

/-- A set on which one sequence of indices eventually covers. -/
def BoundedOn (W : ℕ → ℕ → Set X) (B : Set X) : Prop :=
  ∃ b : ℕ → ℕ, ∀ x ∈ B, ∀ᶠ n in atTop, x ∈ W n (b n)

theorem IsDescending.boundedOn_sUnion {W : ℕ → ℕ → Set X} (hW : IsDescending W)
    {𝒞 : Set (Set X)} (hc : 𝒞.Countable) (h : ∀ B ∈ 𝒞, BoundedOn W B) : BoundedOn W (⋃₀ 𝒞) := by
  have := hc.to_subtype
  choose b hb using fun B : 𝒞 ↦ h B B.property
  obtain ⟨g, hg⟩ := CardinalCharacteristics.isEventuallyBounded_of_countable (countable_range b)
  refine ⟨g, fun x ⟨B, hB, hx⟩ ↦ ?_⟩
  filter_upwards [hb ⟨B, hB⟩ x hx, hg _ (mem_range_self ⟨B, hB⟩)] with n hn hn'
  exact hW.mono n hn' hn

theorem IsDescending.boundedOn_union {W : ℕ → ℕ → Set X} (hW : IsDescending W) {A B : Set X}
    (hA : BoundedOn W A) (hB : BoundedOn W B) : BoundedOn W (A ∪ B) := by
  rw [← sUnion_pair]
  refine hW.boundedOn_sUnion (by simp) ?_
  rintro C (rfl | rfl)
  · exact hA
  · exact hB

/-- An increasing open cover of a paracompact normal space is controlled by a continuous
function. -/
theorem IsDescending.exists_height [NormalSpace X] [ParacompactSpace X] {W : ℕ → ℕ → Set X}
    (hW : IsDescending W) (n : ℕ) :
    ∃ φ : C(X, ℝ), ∀ x, 0 ≤ φ x ∧ ∀ k : ℕ, φ x ≤ k → x ∈ W n k := by
  refine exists_continuous_forall_mem_convex_of_local_const
    (t := fun x ↦ {r : ℝ | 0 ≤ r ∧ ∀ k : ℕ, r ≤ k → x ∈ W n k}) (fun x ↦ ?_) fun x ↦ ?_
  · refine OrdConnected.convex ⟨fun r hr s _ t ht ↦ ⟨hr.1.trans ht.1, fun k hk ↦ ?_⟩⟩
    exact hr.2 k (ht.1.trans hk)
  · obtain ⟨k, hk⟩ := hW.covers n x
    refine ⟨k, ?_⟩
    filter_upwards [(hW.isOpen n k).mem_nhds hk] with y hy
    exact ⟨Nat.cast_nonneg k, fun k' hk' ↦ hW.mono n (Nat.cast_le.mp hk') hy⟩

end TopologyByExample.OpenProblems.Resolved.LaverChains
