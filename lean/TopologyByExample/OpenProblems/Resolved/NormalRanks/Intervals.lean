/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.OpenProblems.Solutions.TbeOp0261.Space
import Mathlib.Tactic

/-!
# Ordinal intervals with countable intersections of open sets open

Isolate the points of countable cofinality. The initial segments of this
order still admit countable subcovers, and now closures commute with
countable unions even in finite products.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

/-- Ordinals of uncountable cofinality, tested by countable sequences. -/
def High (a : Ordinal.{0}) : Prop :=
  0 < a ∧ ∀ g : ℕ → Ordinal.{0}, (∀ n, g n < a) → ∃ b < a, ∀ n, g n < b

theorem High.gap {a b : Ordinal.{0}} (ha : High a) (hb : b < a) :
    ∃ c < a, b < c := by
  obtain ⟨c, hc, h⟩ := ha.2 (fun _ ↦ b) (fun _ ↦ hb)
  exact ⟨c, hc, h 0⟩

theorem high_ord {κ : Cardinal.{0}} (hr : κ.IsRegular) (hu : ℵ₀ < κ) : High κ.ord := by
  have h : ∀ x < κ.ord, Order.succ x < κ.ord :=
    fun _ hx ↦ (Cardinal.isSuccLimit_ord hu.le).succ_lt hx
  refine ⟨Cardinal.ord_pos.mpr (aleph0_pos.trans hu), fun g hg ↦ ?_⟩
  obtain ⟨b, hb, hgb⟩ := Solutions.TbeOp0261.exists_ge_of_mk_lt hr
    (s := range g) (by rintro _ ⟨i, rfl⟩; exact hg i)
    ((Cardinal.mk_le_aleph0_iff.mpr (countable_range g).to_subtype).trans_lt
      (Cardinal.aleph0_lt_lift.mpr hu))
  exact ⟨_, h b hb, fun i ↦ (hgb _ (mem_range_self i)).trans_lt (Order.lt_succ b)⟩

/-- A closed ordinal interval with the points of countable cofinality isolated. -/
@[ext] structure Step (a : Ordinal.{0}) where
  /-- Position in the interval. -/
  val : Ordinal.{0}
  /-- The right endpoint is included. -/
  le : val ≤ a

namespace Step

variable {a : Ordinal.{0}}

instance : TopologicalSpace (Step a) where
  IsOpen V := ∀ x ∈ V, High x.val → ∃ b < x.val,
    ∀ y, b < y.val → y.val ≤ x.val → y ∈ V
  isOpen_univ x _ hx := ⟨_, hx.1, fun _ _ _ ↦ trivial⟩
  isOpen_inter U V hu hv x h hx := by
    obtain ⟨b, hb, hU⟩ := hu x h.1 hx
    obtain ⟨c, hc, hV⟩ := hv x h.2 hx
    exact ⟨_, max_lt hb hc, fun y hy h' ↦
      ⟨hU y (max_lt_iff.mp hy).1 h', hV y (max_lt_iff.mp hy).2 h'⟩⟩
  isOpen_sUnion A h x hx hx' := by
    obtain ⟨U, hU, hy⟩ := mem_sUnion.mp hx
    obtain ⟨b, hb, ht⟩ := h U hU x hy hx'
    exact ⟨_, hb, fun y h₁ h₂ ↦ mem_sUnion.mpr ⟨U, hU, ht y h₁ h₂⟩⟩

theorem initial (b : Ordinal.{0}) : IsClopen {x : Step a | x.val ≤ b} :=
  ⟨isOpen_compl_iff.mp fun _ h _ ↦ ⟨b, lt_of_not_ge h, fun _ hy _ ↦ not_le.mpr hy⟩,
    fun _ h hx ↦ ⟨_, hx.1, fun _ _ hy ↦ hy.trans h⟩⟩

instance : T1Space (Step a) where
  t1 x := isOpen_compl_iff.mp <| by
    intro y h hy
    rcases lt_or_ge x.val y.val with h' | h'
    · exact ⟨_, h', fun z hz _ he ↦ (ne_of_lt hz) (congrArg val
        (show z = x from he).symm)⟩
    exact ⟨_, hy.1, fun z _ hz he ↦ h (Step.ext (le_antisymm h'
      (by rwa [show x = z from (show z = x from he).symm])))⟩

instance : RegularSpace (Step a) := by
  refine RegularSpace.of_lift'_closure_le fun x U hu ↦ ?_
  obtain ⟨V, hV, vo, xv⟩ := mem_nhds_iff.mp hu
  by_cases hx : High x.val
  · obtain ⟨b, hb, hk⟩ := vo x xv hx
    have h := (initial (a := a) x.val).diff (initial b)
    refine mem_of_superset (mem_lift' (h.isOpen.mem_nhds (x := x)
      ⟨show x.val ≤ x.val from le_rfl, not_le.mpr hb⟩)) ?_
    rw [h.isClosed.closure_eq]
    exact fun y hy ↦ hV (hk y (lt_of_not_ge hy.2) hy.1)
  have ho : IsOpen ({x} : Set (Step a)) := by rintro y rfl h; exact (hx h).elim
  refine mem_of_superset (mem_lift' (ho.mem_nhds (mem_singleton x))) ?_
  rw [isClosed_singleton.closure_eq]
  exact singleton_subset_iff.mpr (mem_of_mem_nhds hu)

instance : PSpace (Step a) where
  isOpen_of_isGδ U h := by
    obtain ⟨V, hv, rfl⟩ := h.eq_iInter_nat
    intro x hx hh
    choose b hb h' using fun i ↦ hv i x (mem_iInter.mp hx i) hh
    obtain ⟨c, hc, he⟩ := hh.2 b hb
    exact ⟨_, hc, fun y hy h₁ ↦ mem_iInter.mpr fun i ↦ h' i y ((he i).trans hy) h₁⟩

theorem segment (b : Ordinal.{0}) (hb : b ≤ a) :
    IsLindelof {x : Step a | x.val ≤ b} := by
  induction b using WellFoundedLT.induction with
  | ind b ih =>
    refine isLindelof_iff_countable_subcover.mpr ?_
    intro ι U ho hc
    let x : Step a := ⟨b, hb⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (show x.val ≤ b from le_rfl))
    suffices ∃ S : Set (Step a), IsLindelof S ∧ S ⊆ {y | y.val ≤ b} ∧
        ∀ y : Step a, y.val ≤ b → y ∉ U i → y ∈ S by
      obtain ⟨S, hs, he, hv⟩ := this
      obtain ⟨D, hd, ht⟩ := hs.elim_countable_subcover U ho (he.trans hc)
      refine ⟨insert i D, hd.insert _, fun y hy ↦ ?_⟩
      by_cases h : y ∈ U i
      · exact mem_iUnion₂.mpr ⟨_, mem_insert _ _, h⟩
      obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (ht (hv y hy h))
      exact mem_iUnion₂.mpr ⟨_, mem_insert_of_mem _ hj, hj'⟩
    have below : ∀ y : Step a, y.val ≤ b → y ∉ U i → y.val < b :=
      fun y hy ht ↦ lt_of_le_of_ne hy fun he ↦ ht ((show y = x from Step.ext he).symm ▸ hi)
    by_cases h : High b
    · obtain ⟨c, hc', hk⟩ := ho i x hi h
      exact ⟨_, ih c hc' (hc'.le.trans hb), fun y hy ↦ le_trans hy hc'.le,
        fun y hy ht ↦ le_of_not_gt fun he ↦ ht (hk y he hy)⟩
    by_cases h₀ : 0 < b
    · have h' := mt (And.intro h₀) h
      push Not at h'
      obtain ⟨f, hf, hg⟩ := h'
      refine ⟨_, isLindelof_iUnion fun i ↦ ih _ (hf i) ((hf i).le.trans hb),
        iUnion_subset fun i _ hy ↦ le_trans hy (hf i).le, ?_⟩
      intro y hy ht
      obtain ⟨n, hn⟩ := hg _ (below y hy ht)
      exact mem_iUnion.mpr ⟨n, hn⟩
    exact ⟨∅, isLindelof_empty, empty_subset _, fun y hy ht ↦
      (h₀ ((bot_le).trans_lt (below y hy ht))).elim⟩

instance : LindelofSpace (Step a) where
  isLindelof_univ := (show {x : Step a | x.val ≤ a} = univ from
    eq_univ_of_forall fun x ↦ x.le) ▸ segment a le_rfl

end Step

end TopologyByExample.OpenProblems.Resolved.NormalRanks
