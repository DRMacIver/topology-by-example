/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Resolved.Core
import TopologyByExample.OpenProblems.Resolved.CCC

/-!
# TBE-OP-2795: large ccc semitopological groups of countable pseudocharacter

On the Boolean group of finite subsets of a set `κ` take as basic neighbourhoods of the empty set
the families of all sets disjoint from a given finite set whose number of elements is divisible by
`2 ^ n`. This is a zero-dimensional quasitopological group with countable cellularity whose points
are intersections of countably many open sets. A `T₁` space with a countable base has at most `𝔠`
points, so for `κ` larger than the continuum the group has no coarser regular `T₁`
second-countable topology.

The question is the semitopological case of Open Problem 5.7.3 of A. V. Arhangel'skii and
M. G. Tkachenko, *Topological Groups and Related Structures* (2008).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology TopologicalSpace
open scoped Cardinal symmDiff
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Resolved.EvenCard

variable (κ : Type)

/-- The Boolean group of finitely supported functions with values in the group of order two. -/
private abbrev B := κ →₀ ZMod 2

variable {κ}

private theorem ne_zero_iff (a : ZMod 2) : a ≠ 0 ↔ a = 1 := by revert a; decide

private theorem support_add {p u : B κ} (h : Disjoint p.support u.support) :
    (p + u).support.card = p.support.card + u.support.card := by
  classical
  rw [Finsupp.support_add_eq h, Finset.card_union_of_disjoint h]

variable (κ) in
/-- Elements vanishing on a finite set with support of cardinality divisible by `2 ^ n`. -/
private def S : ZeroNhds.System (B κ) (Finset κ × ℕ) where
  U p := {g | (∀ t ∈ p.1, g t = 0) ∧ 2 ^ p.2 ∣ g.support.card}
  ne := ⟨∅, 0⟩
  zero_mem _ := ⟨fun _ _ ↦ rfl, by simp⟩
  dir p q := by
    classical
    refine ⟨(p.1 ∪ q.1, max p.2 q.2), fun g hg ↦ ⟨⟨fun t ht ↦ ?_, ?_⟩, fun t ht ↦ ?_, ?_⟩⟩
    · exact hg.1 t (Finset.mem_union_left _ ht)
    · exact (pow_dvd_pow 2 (le_max_left _ _)).trans hg.2
    · exact hg.1 t (Finset.mem_union_right _ ht)
    · exact (pow_dvd_pow 2 (le_max_right _ _)).trans hg.2
  opn p g hg := by
    classical
    refine ⟨(p.1 ∪ g.support, p.2), fun u hu ↦ ⟨fun t ht ↦ ?_, ?_⟩⟩
    · rw [Finsupp.add_apply, hg.1 t ht, hu.1 t (Finset.mem_union_left _ ht), add_zero]
    · rw [support_add]
      · exact dvd_add hg.2 hu.2
      · exact Finset.disjoint_left.2 fun t h1 h2 ↦
          Finsupp.mem_support_iff.1 h2 (hu.1 t (Finset.mem_union_right _ h1))

private theorem compl (i : Finset κ × ℕ) (g : B κ) (hg : g ∉ (S κ).U i) :
    ∃ j, ∀ u ∈ (S κ).U j, g + u ∉ (S κ).U i := by
  classical
  refine ⟨(i.1 ∪ g.support, i.2), fun u hu hs ↦ hg ⟨fun t ht ↦ ?_, ?_⟩⟩
  · have := hs.1 t ht
    rwa [Finsupp.add_apply, hu.1 t (Finset.mem_union_left _ ht), add_zero] at this
  · have := hs.2
    rw [support_add] at this
    · exact (Nat.dvd_add_left hu.2).1 this
    · exact Finset.disjoint_left.2 fun t h1 h2 ↦
        Finsupp.mem_support_iff.1 h2 (hu.1 t (Finset.mem_union_right _ h1))

private theorem eq_zero (g : B κ) (h : ∀ n, g ∈ (S κ).U (∅, n)) : g = 0 := by
  by_contra hg
  have hpos : 0 < g.support.card := Finset.card_pos.2 (Finsupp.support_nonempty_iff.2 hg)
  exact absurd (Nat.le_of_dvd hpos (h g.support.card).2) (not_le.2 Nat.lt_two_pow_self)

private theorem t35 : @T35Space (B κ) (S κ).top :=
  (S κ).t35 compl fun g h ↦ eq_zero g fun _ ↦ h _

private theorem psi : @topPseudocharacter (B κ) (S κ).top ≤ ℵ₀ := by
  let := (S κ).top
  refine ciSup_le' fun a ↦ csInf_le_of_le (OrderBot.bddBelow _)
    ⟨range fun n ↦ {x | x - a ∈ (S κ).U (∅, n)}, ?_, ?_, rfl⟩
    (Cardinal.mk_le_aleph0_iff.2 (countable_range _).to_subtype)
  · rintro _ ⟨n, rfl⟩
    exact (S κ).isOpen_translate a _
  · ext x
    simp only [sInter_range, mem_iInter, mem_singleton_iff]
    refine ⟨fun h ↦ sub_eq_zero.1 (eq_zero _ h), ?_⟩
    rintro rfl n
    change x - x ∈ (S κ).U (∅, n)
    rw [sub_self]
    exact (S κ).zero_mem _

private theorem aux₁ {x y z w : Prop} [Decidable x] [Decidable ((x ∨ y) ∨ z)] (h1 : x → w)
    (h2 : w → y → x) (h3 : z → ¬w) :
    ((if (x ∨ y) ∨ z then 1 else 0) - (if x then 1 else 0) : ZMod 2) ≠ 0 ↔ (y ∧ ¬w) ∨ z := by
  by_cases hx : x <;> by_cases hy : y <;> by_cases hz : z <;> by_cases hw : w <;> simp_all

private theorem aux₂ {x y z w : Prop} [Decidable y] [Decidable ((x ∨ y) ∨ z)] (h1 : y → w)
    (h2 : w → x → y) (h3 : z → ¬w) :
    ((if (x ∨ y) ∨ z then 1 else 0) - (if y then 1 else 0) : ZMod 2) ≠ 0 ↔ (x ∧ ¬w) ∨ z := by
  by_cases hx : x <;> by_cases hy : y <;> by_cases hz : z <;> by_cases hw : w <;> simp_all

private theorem cell [Infinite κ] : @topCellularity (B κ) (S κ).top ≤ ℵ₀ := by
  classical
  refine (S κ).topCellularity_le fun M a i hM ↦ ?_
  obtain ⟨V, hV, W, hW, hne, hn, hag⟩ := ZeroNhds.exists_compatible hM
    (fun V ↦ (a V).support ∪ (i V).1) (fun V t ↦ a V t)
    (fun V ↦ ((i V).2, (a V).support.card))
  rw [Prod.mk.injEq] at hn
  refine ⟨V, hV, W, hW, hne, ?_⟩
  set A := a V
  set C := a W
  set P := A.support ∪ (i V).1 with hP
  set Q := C.support ∪ (i W).1 with hQ
  set n := (i V).2
  -- a finite set outside everything that corrects the cardinality
  obtain ⟨T, hT, hTc⟩ := Infinite.exists_superset_card_eq (P ∪ Q)
    ((P ∪ Q).card + (2 ^ n - 1) * (C.support \ P).card) (Nat.le_add_right _ _)
  let R := (A.support ∪ C.support) ∪ (T \ (P ∪ Q))
  let f : B κ := Finsupp.indicator R fun _ _ ↦ 1
  have hf (t : κ) : f t = if t ∈ R then 1 else 0 := by
    simp [f, Finsupp.indicator_apply]
  have h01 (g : B κ) (t : κ) : g t = if t ∈ g.support then 1 else 0 := by
    split_ifs with h
    · exact (ne_zero_iff _).1 (Finsupp.mem_support_iff.1 h)
    · exact Finsupp.notMem_support_iff.1 h
  have hsuppAC {t : κ} (hp : t ∈ P) (hc : t ∈ C.support) : t ∈ A.support := by
    have := hag t hp (Finset.mem_union_left _ hc)
    rw [Finsupp.mem_support_iff] at hc ⊢
    exact fun h ↦ hc (this.symm.trans h)
  have hsuppCA {t : κ} (hq : t ∈ Q) (ha : t ∈ A.support) : t ∈ C.support := by
    have := hag t (Finset.mem_union_left _ ha) hq
    rw [Finsupp.mem_support_iff] at ha ⊢
    exact fun h ↦ ha (this.trans h)
  have hTT (t : κ) : t ∈ T \ (P ∪ Q) → t ∉ P ∧ t ∉ Q := by
    simp only [Finset.mem_sdiff, Finset.mem_union, not_or]
    exact fun h ↦ h.2
  have hcardT : (T \ (P ∪ Q)).card = (2 ^ n - 1) * (C.support \ P).card := by
    rw [Finset.card_sdiff_of_subset hT, hTc, Nat.add_sub_cancel_left]
  have h1 : (f - A).support = (C.support \ P) ∪ (T \ (P ∪ Q)) := by
    ext t
    rw [Finsupp.mem_support_iff, Finsupp.sub_apply, hf, h01 A t]
    have e1 : t ∈ A.support → t ∈ P := fun h ↦ Finset.mem_union_left _ h
    have e2 := @hsuppAC t
    have e3 := hTT t
    simp only [R, Finset.mem_union, Finset.mem_sdiff (s := C.support)] at e1 e2 e3 ⊢
    exact aux₁ e1 e2 fun h ↦ (e3 h).1
  have h2 : (f - C).support = (A.support \ Q) ∪ (T \ (P ∪ Q)) := by
    ext t
    rw [Finsupp.mem_support_iff, Finsupp.sub_apply, hf, h01 C t]
    have e1 : t ∈ C.support → t ∈ Q := fun h ↦ Finset.mem_union_left _ h
    have e2 := @hsuppCA t
    have e3 := hTT t
    simp only [R, Finset.mem_union, Finset.mem_sdiff (s := A.support)] at e1 e2 e3 ⊢
    exact aux₂ e1 e2 fun h ↦ (e3 h).2
  have d1 : Disjoint (C.support \ P) (T \ (P ∪ Q)) := Finset.disjoint_left.2 fun t h h' ↦
    (hTT t h').2 (Finset.mem_union_left _ (Finset.mem_sdiff.1 h).1)
  have d2 : Disjoint (A.support \ Q) (T \ (P ∪ Q)) := Finset.disjoint_left.2 fun t h h' ↦
    (hTT t h').1 (Finset.mem_union_left _ (Finset.mem_sdiff.1 h).1)
  have hAC : (A.support \ Q).card = (C.support \ P).card := by
    have e1 : A.support \ Q = A.support \ C.support := by
      ext t
      simp only [Finset.mem_sdiff]
      exact ⟨fun h ↦ ⟨h.1, fun hc ↦ h.2 (Finset.mem_union_left _ hc)⟩,
        fun h ↦ ⟨h.1, fun hq ↦ h.2 (hsuppCA hq h.1)⟩⟩
    have e2 : C.support \ P = C.support \ A.support := by
      ext t
      simp only [Finset.mem_sdiff]
      exact ⟨fun h ↦ ⟨h.1, fun hc ↦ h.2 (Finset.mem_union_left _ hc)⟩,
        fun h ↦ ⟨h.1, fun hq ↦ h.2 (hsuppAC hq h.1)⟩⟩
    rw [e1, e2]
    exact Finset.card_sdiff_comm hn.2
  have hdvd : 2 ^ n ∣ (C.support \ P).card + (T \ (P ∪ Q)).card := by
    rw [hcardT]
    have hp : 0 < 2 ^ n := Nat.two_pow_pos n
    refine ⟨(C.support \ P).card, ?_⟩
    rw [Nat.sub_mul, one_mul]
    have : (C.support \ P).card ≤ 2 ^ n * (C.support \ P).card := Nat.le_mul_of_pos_left _ hp
    omega
  refine ⟨f, ⟨fun t ht ↦ ?_, ?_⟩, fun t ht ↦ ?_, ?_⟩
  · refine Finsupp.notMem_support_iff.1 ?_
    rw [h1, Finset.mem_union, not_or]
    have : t ∈ P := Finset.mem_union_right _ ht
    exact ⟨fun h ↦ (Finset.mem_sdiff.1 h).2 this, fun h ↦ (hTT t h).1 this⟩
  · rw [h1, Finset.card_union_of_disjoint d1]
    exact hdvd
  · refine Finsupp.notMem_support_iff.1 ?_
    rw [h2, Finset.mem_union, not_or]
    have : t ∈ Q := Finset.mem_union_right _ ht
    exact ⟨fun h ↦ (Finset.mem_sdiff.1 h).2 this, fun h ↦ (hTT t h).2 this⟩
  · rw [h2, Finset.card_union_of_disjoint d2, hAC, ← hn.1]
    exact hdvd

/-- **TBE-OP-2795** is refuted: a Tychonoff semitopological group of countable pseudocharacter and
countable cellularity need not have a coarser regular `T₁` second-countable topology. -/
theorem op2795 : ¬ At573TychonoffSemiCountablePseudocharCccWeakerRegularSecondCountable := by
  intro h
  obtain ⟨κ, hκ⟩ : ∃ κ : Type, #κ = Order.succ 𝔠 := ⟨_, Cardinal.mk_out _⟩
  have : Infinite κ := by
    rw [Cardinal.infinite_iff, hκ]
    exact (Cardinal.aleph0_le_continuum).trans (Order.le_succ _)
  let := (S κ).top
  obtain ⟨t', -, -, h1, h2⟩ := h (Multiplicative (B κ)) (S κ).isSemitopologicalGroup t35 psi cell
  have h3 : #(Multiplicative (B κ)) ≤ 𝔠 := by
    let := t'
    have := h1
    have := h2
    let b := countableBasis (Multiplicative (B κ))
    have hb : IsTopologicalBasis b := isBasis_countableBasis _
    have hinj : Injective fun (x : Multiplicative (B κ)) ↦ {s : b | x ∈ s.val} := by
      intro x y hxy
      by_contra hne
      obtain ⟨s, hs, hxs, hsy⟩ := hb.exists_subset_of_mem_open
        (show x ∈ ({y}ᶜ : Set (Multiplicative (B κ))) from hne) isClosed_singleton.isOpen_compl
      have : (⟨s, hs⟩ : b) ∈ {s : b | y ∈ s.val} := by
        have hxy' : {s : b | x ∈ s.val} = {s : b | y ∈ s.val} := hxy
        rw [← hxy']
        exact hxs
      exact hsy this rfl
    have : Countable b := (countable_countableBasis _).to_subtype
    calc _ ≤ #(Set b) := Cardinal.mk_le_of_injective hinj
      _ = 2 ^ #b := Cardinal.mk_set
      _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left two_ne_zero (Cardinal.mk_le_aleph0)
      _ = 𝔠 := Cardinal.two_power_aleph0
  have h4 : #κ ≤ #(Multiplicative (B κ)) :=
    Cardinal.mk_le_of_injective (f := fun t ↦ Multiplicative.ofAdd (Finsupp.single t (1 : ZMod 2)))
      fun s t hst ↦ Finsupp.single_left_injective one_ne_zero (Multiplicative.ofAdd.injective hst)
  rw [hκ] at h4
  exact absurd (h4.trans h3) (not_le.2 (Order.lt_succ _))

end TopologyByExample.OpenProblems.Resolved.EvenCard
