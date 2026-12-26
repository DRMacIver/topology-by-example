/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Assemble

/-!
# Regular-cardinal induction

At each stage of a regular chain, enlarge the earlier union together with the
next Lindelöf set. Diamond at countable cofinality makes the good cuts a club
up to thinning. The cuts give disjoint patches which can be partitioned
using the earlier enlargements.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

/-- Diamond on stationary sets of countable cofinality at regular cardinals
above the first uncountable cardinal. -/
def WiderDiamond : Prop :=
  ∀ κ : Cardinal.{0}, ℵ₁ < κ → κ.IsRegular → ∀ S : Set κ.ord.ToType, IsStationary S →
    (∀ a ∈ S, CountableLimit a) → LabelDiamond S

variable {X : Type} [TopologicalSpace X] {Y : Set X} {κ : Cardinal.{0}}

local notation "J" => κ.ord.ToType

/-- The order type of an infinite regular cardinal is a regular cardinal order. -/
theorem regular_order (hr : κ.IsRegular) : IsRegularCardinalOrder J :=
  ⟨by rw [Ordinal.type_toType, Ordinal.cof_toType, hr.cof_ord]⟩

/-- Every infinite initial ordinal has no last element. -/
theorem no_max (hκ : ℵ₀ ≤ κ) : NoMaxOrder J := by
  apply Ordinal.isSuccPrelimit_type_lt_iff.mp
  simpa only [Ordinal.type_toType] using (Cardinal.isSuccLimit_ord hκ).isSuccPrelimit

/-- An uncountable cofinality suffices to close the union of a clopen chain. -/
theorem long_patch [FrechetUrysohnSpace X] {I : Type} [LinearOrder I] (hi : ℵ₀ < cof I)
    {U : I → Set X} (hu : ∀ a, Patch Y (U a))
    (hg : ∀ a, CompactHausdorff.before U a ⊆ U a) : Patch Y (⋃ a, U a) := by
  refine ⟨isOpen_iUnion fun a ↦ (hu a).isOpen, iUnion_subset fun a ↦ (hu a).sub,
    closed_long_chain (fun a ↦ fun _ h ↦ (hu a).closed ⟨h.1, closure_mono (hg a) h.2⟩) ?_⟩
  intro u
  by_contra! hn
  apply hi.not_ge
  have hc : IsCofinal (range u) := by
    intro a
    obtain ⟨n, hn⟩ := hn a
    exact ⟨_, mem_range_self n, hn⟩
  exact (cof_le hc).trans (mk_range_le.trans_eq mk_nat)

private theorem regular_chain (hκ : ℵ₁ < κ) (hr : κ.IsRegular) (ih : Below Y κ)
    {V : Set X} (h : Covered Y κ V) :
    ∃ U : J → Set X, (∀ a, ∃ μ < κ, Divided Y μ (U a)) ∧
      (∀ a, CompactHausdorff.before U a ⊆ U a) ∧ V ⊆ ⋃ a, U a := by
  obtain ⟨K, hk, hcov⟩ := h.index (mk_ord_toType κ).ge
  let P (D : Set X) := ∃ μ < κ, Divided Y μ D
  let R (a : J) (E D : Set X) := E ⊆ D ∧ K a ⊆ D
  have step (a : J) (v : Iio a → Set X) (hv : ∀ b, P (v b)) :
      ∃ D, P D ∧ R a (⋃ b, v b) D := by
    choose μ hm hd using hv
    choose I hi W hw he using fun b ↦ (hd b).covered
    have ht := (mk_le_mk_of_subset (Iio_subset_Iic_self (a := a))).trans_lt
      (initial_lt hr.aleph0_le a)
    have hl : #(Σ b, I b) < κ := by
      rw [mk_sigma]
      exact sum_lt_of_isRegular hr ht fun b ↦ (hi b).trans_lt (hm b)
    let ν := max ℵ₁ #(Σ b, I b)
    have hn : ν < κ := max_lt hκ hl
    have hc : Covered Y ν (⋃ b, v b) := by
      refine ⟨Σ b, I b, le_max_right _ _, fun p ↦ W p.1 p.2, fun p ↦ hw _ _,
        iUnion_subset fun b ↦ (he b).trans ?_⟩
      exact iUnion_subset fun i ↦ subset_iUnion (fun p : Σ b, I b ↦ W p.1 p.2) ⟨b, i⟩
    have hn' : ℵ₀ ≤ ν := aleph0_lt_aleph_one.le.trans (le_max_left _ _)
    obtain ⟨Z, hz, hs⟩ := ih ν (le_max_left _ _) hn _
      (hc.union hn' (covered_one hn' (hk a).1 (hk a).2))
    exact ⟨Z, ⟨ν, hn, hz⟩, subset_union_left.trans hs, subset_union_right.trans hs⟩
  obtain ⟨U, hu⟩ := choose_stages P R step
  exact ⟨U, fun a ↦ (hu a).1, fun a ↦ (hu a).2.1, hcov.trans (iUnion_mono fun a ↦
    (hu a).2.2)⟩

/-- The regular induction step at arbitrary weight. -/
theorem regular_step [FrechetUrysohnSpace X] [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X] (hd : WiderDiamond) (hκ : ℵ₁ < κ)
    (hr : κ.IsRegular) (ih : Below Y κ) : Enlarge Y κ := by
  intro V hv
  have := regular_order hr
  have := no_max hr.aleph0_le
  have hcf : cof J = κ := (Ordinal.cof_toType _).trans hr.cof_ord
  have : Nonempty J := cof_ne_zero_iff.mp (hcf.trans_ne (aleph0_pos.trans_le hr.aleph0_le).ne')
  obtain ⟨U, hu, hg, hcov⟩ := regular_chain hκ hr ih hv
  choose μ hm hdiv using hu
  have hp (a) := (hdiv a).1
  choose I hi Q _ hs _ he using fun a ↦ (hdiv a).2
  have hcut := wide_good_cuts (card_index.trans_lt (hκ.trans_eq hcf.symm))
    (hd κ hκ hr) hp hg (R := I) (fun a ↦ ((hi a).trans_lt (hm a)).trans_eq hcf.symm) hs he
  obtain ⟨D, hD, hsub, hdis, heq⟩ := cut_partition (fun a ↦ (hp a).isOpen)
    (fun a ↦ (hp a).sub) hg hcut
  refine ⟨_, combine hr.aleph0_le (mk_ord_toType κ).le ?_ hdis
    (long_patch ((aleph0_lt_aleph_one.trans hκ).trans_eq hcf.symm) hp hg) heq, hcov⟩
  intro a
  obtain ⟨b, hb⟩ := hsub a
  exact ((hdiv b).restrict (hD a) hb).raise (hm b).le

end TopologyByExample.TightReflection
