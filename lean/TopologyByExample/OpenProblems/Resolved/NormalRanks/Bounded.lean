/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Tails
import Mathlib.Tactic

/-!
# Bounding the ranks of a discrete set

Use the prefix argument of Fernandes, Mezabarba and Rodrigues as in
TBE-OP-0261. One representative per prefix suffices. At coordinate n the
earlier prefixes give fewer than κ n lower bounds, so one threshold handles
all of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

namespace Scale

variable (s : Scale)

open Solutions.TbeOp0261

theorem small_bound {I : Type 1} {κ : Cardinal.{0}} (hr : κ.IsRegular)
    (hi : #I < Cardinal.lift.{1} κ) (f : I → Ordinal.{0}) (hf : ∀ i, f i < κ.ord) :
    ∃ b < κ.ord, ∀ i, f i ≤ b := by
  obtain ⟨b, hb, hh⟩ := exists_ge_of_mk_lt hr (s := range f)
    (by rintro _ ⟨i, rfl⟩; exact hf i) (Cardinal.mk_range_le.trans_lt hi)
  exact ⟨_, hb, fun i ↦ hh _ (mem_range_self _)⟩

theorem lt_lam (m : ℕ) : s.κ m < s.lam := by
  have hb : BddAbove (range s.κ) :=
    ⟨Cardinal.sum s.κ, by rintro _ ⟨i, rfl⟩; exact Cardinal.le_sum s.κ i⟩
  exact (le_ciSup hb m).trans_lt s.iSup_κ_lt_lam

theorem highLam : High s.lam.ord :=
  high_ord s.lam_isRegular ((s.aleph0_lt_κ 0).trans (s.lt_lam 0))

theorem front_lt {m n : ℕ} (hmn : m ≤ n) :
    #(s.Front m) < Cardinal.lift.{1} (s.κ n) :=
  (s.mk_front m).trans_le (Cardinal.lift_le.mpr (s.κ_strictMono.monotone hmn))

theorem front_lt_lam (m : ℕ) : #(s.Front m) < Cardinal.lift.{1} s.lam :=
  (s.mk_front m).trans (Cardinal.lift_lt.mpr (s.lt_lam m))

theorem diagonal (g : ℕ → ℕ → Ordinal.{0})
    (hg : ∀ m n, m ≤ n → g m n < (s.κ n).ord) :
    ∃ f : ℕ → Ordinal.{0}, (∀ n, f n < (s.κ n).ord) ∧
      ∀ m n, m ≤ n → g m n ≤ f n := by
  refine ⟨fun n ↦ (Finset.range (n + 1)).sup fun m ↦ g m n, ?_, ?_⟩
  · intro n
    exact (Finset.sup_lt_iff (s.highLast n).1).mpr fun m hm ↦
      hg m n (Nat.le_of_lt_succ (Finset.mem_range.mp hm))
  intro m n hmn
  exact Finset.le_sup (f := fun i ↦ g i n) (Finset.mem_range.mpr (Nat.lt_succ_of_le hmn))

theorem discrete_test {D : Set s.Pt} (hd : IsDiscrete D) (x : D) :
    ∃ (k : ℕ) (g : ℕ → Ordinal.{0}), (∀ n, g n < (s.κ n).ord) ∧
      ∀ m ≥ k, ∀ y : D, s.pre m y = s.pre m x → y.val ∈ s.tail m g → y = x := by
  obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x x.property
  have hx : x.val ∈ U := by
    have h : x.val ∈ U ∩ D := he.symm ▸ mem_singleton _
    exact h.1
  obtain ⟨R, hr, hxr, hR⟩ := hu x hx
  obtain ⟨g, hg, htail⟩ := s.take_tail hr
  obtain ⟨k, hk⟩ := eventually_atTop.mp htail
  refine ⟨k, g, hg, fun m hm y hy hy' ↦ Subtype.ext ?_⟩
  apply mem_singleton_iff.mp
  rw [← he]
  refine ⟨hR ?_, y.property⟩
  intro n
  rcases lt_or_ge n m with hn | hn
  · have he' : y.val.seq n = x.val.seq n := congrFun hy ⟨n, hn⟩
    rw [he']
    exact hxr n
  exact hk _ (hm.trans hn) _ (hy' n hn)

theorem discrete_bound {D : Set s.Pt} (hd : IsDiscrete D) :
    ∃ β < s.lam.ord, D ⊆ s.initial β := by
  classical
  rcases D.eq_empty_or_nonempty with rfl | hD
  · exact ⟨_, s.highLam.1, empty_subset _⟩
  have : Nonempty D := hD.to_subtype
  choose k g hg ht using s.discrete_test hd
  have pick (m : ℕ) (p : s.Front m) :
      ∃ x : D, (∃ y : D, k y ≤ m ∧ s.pre m y = p) → k x ≤ m ∧ s.pre m x = p := by
    by_cases h : ∃ y : D, k y ≤ m ∧ s.pre m y = p
    · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
    exact ⟨Classical.arbitrary _, fun e ↦ (h e).elim⟩
  choose a ha using pick
  have per (m : ℕ) (n : ℕ) : ∃ b < (s.κ n).ord,
      m ≤ n → ∀ p, g (a m p) n ≤ b := by
    by_cases h : m ≤ n
    · obtain ⟨b, hb, hv⟩ := small_bound (s.κ_isRegular n) (s.front_lt h)
        (fun p ↦ g (a m p) n) (fun _ ↦ hg _ n)
      exact ⟨b, hb, fun _ ↦ hv⟩
    exact ⟨0, (s.highLast n).1, fun e ↦ (h e).elim⟩
  choose u hu hp using per
  obtain ⟨f, hf, hf'⟩ := s.diagonal u (fun m n _ ↦ hu m n)
  obtain ⟨γ, hγ, hl⟩ := s.f_cofinal f hf
  have ranks (m : ℕ) := small_bound s.lam_isRegular (s.front_lt_lam m)
    (fun p ↦ (a m p).val.rank) (fun _ ↦ Pt.lt _)
  choose b hb hb' using ranks
  obtain ⟨c, hc, hh⟩ := s.highLam.2 b hb
  refine ⟨_, max_lt hγ hc, fun y hy ↦ ?_⟩
  let z : D := ⟨y, hy⟩
  change z.val.rank ≤ max γ c
  by_cases h : z.val.rank ≤ γ
  · exact le_max_of_le_left h
  obtain ⟨m, hm⟩ := eventually_atTop.mp
    (hl.and ((s.strict γ z.val.rank (lt_of_not_ge h) z.val.lt).and z.val.agrees))
  let r := max m (k z)
  let p := s.pre r z
  obtain ⟨hk, he⟩ := ha r p ⟨z, le_max_right _ _, rfl⟩
  have eq : z = a r p := by
    refine ht _ _ hk z he.symm ?_
    intro n hn
    obtain ⟨h₁, h₂, h₃⟩ := hm n ((le_max_left _ _).trans hn)
    exact ((hp r n hn p).trans (hf' r n hn)).trans_lt (h₁.trans (h₂.trans_le h₃.ge))
  rw [eq]
  exact le_max_of_le_right ((hb' r p).trans (hh r).le)

end Scale

end TopologyByExample.OpenProblems.Resolved.NormalRanks
