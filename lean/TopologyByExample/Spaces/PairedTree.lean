/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PairedSpace
public import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Data.Nat.Sqrt
import Mathlib.Logic.Equiv.List

/-!
# A paired tree

In the tree of finite sequences of natural numbers, let a set be open if it contains almost all
immediate successors of each of its points for a fixed free ultrafilter. We construct a pairing of
this tree. The space of pairs is countable and connected, and its convergent sequences are
eventually constant.

## Main statements

* `TopologyByExample.PairedTree.pairing`: the pairing.
* `TopologyByExample.PairedTree.sequentiallyDiscreteSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

/-! ### The tree -/

/-- The tree of finite sequences of natural numbers, with the last term first. -/
def UltrafilterTree := List ℕ

namespace UltrafilterTree

instance : Countable UltrafilterTree := inferInstanceAs (Countable (List ℕ))

instance : TopologicalSpace UltrafilterTree where
  IsOpen U := ∀ s : List ℕ, s ∈ U → ∀ᶠ n in hyperfilter ℕ, (n :: s : List ℕ) ∈ U
  isOpen_univ := fun _ _ ↦ .of_forall fun _ ↦ trivial
  isOpen_inter := fun _ _ hU hV s hs ↦ (hU s hs.1).and (hV s hs.2)
  isOpen_sUnion := fun _ hS s ⟨U, hU, hs⟩ ↦ (hS U hU s hs).mono fun _ h ↦ ⟨U, hU, h⟩

theorem isOpen_iff {U : Set UltrafilterTree} : IsOpen U ↔
    ∀ s : List ℕ, s ∈ U → ∀ᶠ n in hyperfilter ℕ, (n :: s : List ℕ) ∈ U := Iff.rfl

theorem eventually_ne (m : ℕ) : ∀ᶠ n in hyperfilter ℕ, n ≠ m :=
  hyperfilter_le_cofinite (finite_singleton m).compl_mem_cofinite

instance : T1Space UltrafilterTree := by
  refine ⟨fun s ↦ isOpen_compl_iff.1 fun t _ ↦ ?_⟩
  rcases s with _ | ⟨m, s⟩
  · exact .of_forall fun n h ↦ List.cons_ne_nil n t h
  · exact (eventually_ne m).mono fun n hn h ↦ hn (List.cons.inj h).1

instance : RegularSpace UltrafilterTree := by
  refine .of_exists_mem_nhds_isClosed_subset fun (s : List ℕ) U hU ↦ ?_
  obtain ⟨O, hOU, hO, hs⟩ := mem_nhds_iff.1 hU
  let V : Set UltrafilterTree := {t | ∃ w : List ℕ, t = w ++ s ∧ ∀ v, v <:+ w → v ++ s ∈ O}
  have hV : IsOpen V := by
    rintro _ ⟨w, rfl, hw⟩
    filter_upwards [hO _ (hw w List.suffix_rfl)] with n hn
    refine ⟨n :: w, rfl, fun v hv ↦ ?_⟩
    rcases List.suffix_cons_iff.1 hv with rfl | hv
    exacts [hn, hw v hv]
  refine ⟨V, hV.mem_nhds ⟨[], rfl, fun v hv ↦ ?_⟩, isOpen_compl_iff.1 fun t ht ↦ ?_, ?_⟩
  · rw [List.suffix_nil.1 hv]; exact hs
  · have key : ∀ n : ℕ, (n :: t : List ℕ) ∈ V → (n :: t : List ℕ) = s := by
      rintro n ⟨_ | ⟨m, w⟩, h, hw⟩
      · exact h
      · exact absurd ⟨w, (List.cons.inj h).2, fun v hv ↦ hw v (hv.trans (List.suffix_cons _ _))⟩ ht
    by_cases hn : ∃ m, (m :: t : List ℕ) = s
    · obtain ⟨m, hm⟩ := hn
      exact (eventually_ne m).mono fun n hn h ↦ hn (List.cons.inj ((key n h).trans hm.symm)).1
    · exact .of_forall fun n h ↦ hn ⟨n, key n h⟩
  · rintro _ ⟨w, rfl, hw⟩
    exact hOU (hw w List.suffix_rfl)

/-- Two open sets contain the ends of two paths with the same sequence of steps. -/
theorem exists_append {U V : Set UltrafilterTree} (hU : IsOpen U) (hV : IsOpen V) {s t : List ℕ}
    (hs : s ∈ U) (ht : t ∈ V) (k : ℕ) :
    ∃ w : List ℕ, w.length = k ∧ w ++ s ∈ U ∧ w ++ t ∈ V := by
  induction k with
  | zero => exact ⟨[], rfl, hs, ht⟩
  | succ k ih =>
    obtain ⟨w, hw, h1, h2⟩ := ih
    obtain ⟨n, h1, h2⟩ := ((hU _ h1).and (hV _ h2)).exists
    exact ⟨n :: w, by simp [hw], h1, h2⟩

/-- Every infinite set contains an infinite closed set. -/
theorem exists_infinite_isClosed (A : Set UltrafilterTree) (hA : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ IsClosed B := by
  by_cases h : ∃ s : List ℕ, {n : ℕ | (n :: s : List ℕ) ∈ A}.Infinite
  · obtain ⟨s, hs⟩ := h
    obtain ⟨N, hNA, hN, hNp⟩ : ∃ N ⊆ {n : ℕ | (n :: s : List ℕ) ∈ A}, N.Infinite ∧
        ∀ᶠ n in hyperfilter ℕ, n ∉ N := by
      let e : ℕ → ℕ := fun n ↦ hs.natEmbedding _ n
      have he : Function.Injective e := Subtype.val_injective.comp (hs.natEmbedding _).injective
      have hi (r : ℕ) : (range fun n ↦ e (2 * n + r)).Infinite :=
        infinite_range_of_injective fun a b h ↦ by have := he h; omega
      have hr (r : ℕ) : (range fun n ↦ e (2 * n + r)) ⊆ {n : ℕ | (n :: s : List ℕ) ∈ A} := by
        rintro _ ⟨n, rfl⟩
        exact (hs.natEmbedding _ _).property
      by_cases h0 : (range fun n ↦ e (2 * n + 0)) ∈ hyperfilter ℕ
      · refine ⟨_, hr 1, hi 1, mem_of_superset h0 ?_⟩
        rintro _ ⟨n, rfl⟩ ⟨m, hm⟩
        have := he hm
        omega
      · exact ⟨_, hr 0, hi 0, Ultrafilter.compl_mem_iff_notMem.2 h0⟩
    refine ⟨(fun n ↦ (n :: s : List ℕ)) '' N, image_subset_iff.2 hNA,
      hN.image fun a _ b _ h ↦ (List.cons.inj h).1, isOpen_compl_iff.1 fun t _ ↦ ?_⟩
    filter_upwards [hNp] with n hn
    rintro ⟨m, hm, h⟩
    exact hn ((List.cons.inj h).1 ▸ hm)
  · push Not at h
    refine ⟨A, Subset.rfl, hA, isOpen_compl_iff.1 fun t _ ↦ ?_⟩
    exact hyperfilter_le_cofinite (h t).compl_mem_cofinite

end UltrafilterTree

namespace PairedTree

/-- A code of a pair of sequences that is at least as large as their lengths. -/
def code (p : List ℕ × List ℕ) : ℕ := Nat.pair (Encodable.encode p) (p.1.length + p.2.length)

/-- The number of common steps in the pairs belonging to two given sequences. -/
def steps (p : List ℕ × List ℕ) : ℕ := (code p + 1) * (code p + 1)

theorem le_code (p : List ℕ × List ℕ) : p.1.length + p.2.length ≤ code p := Nat.right_le_pair _ _

theorem eq_of_add_eq {p q : List ℕ × List ℕ} {i j : ℕ} (hi : i ≤ code p) (hj : j ≤ code q)
    (h : steps p + i = steps q + j) : p = q := by
  have key {r : List ℕ × List ℕ} {i : ℕ} (hi : i ≤ code r) :
      Nat.sqrt (steps r + i) = code r + 1 := Nat.sqrt_add_eq _ (by omega)
  have hc : code p = code q := by have := key hi; rw [h, key hj] at this; omega
  exact Encodable.encode_injective (Nat.pair_eq_pair.1 hc).1

/-- Two sequences are joined if they arise from distinct sequences `s` and `t` by the same
continuation, whose length is the number of steps for `s` and `t`. -/
def Joins (a b : List ℕ) : Prop :=
  ∃ s t w : List ℕ, s ≠ t ∧ w.length = steps (s, t) ∧ a = w ++ s ∧ b = w ++ t

theorem Joins.eq {a b c : List ℕ} (h : Joins a b ∨ Joins b a) (h' : Joins a c ∨ Joins c a) :
    b = c := by
  have key {s t w s' t' w' : List ℕ} {r r' : List ℕ} (hr : r = s ∨ r = t) (hr' : r' = s' ∨ r' = t')
      (hw : w.length = steps (s, t)) (hw' : w'.length = steps (s', t')) (h : w ++ r = w' ++ r') :
      s = s' ∧ t = t' ∧ w = w' ∧ r = r' := by
    have h1 := le_code (s, t)
    have h2 := le_code (s', t')
    have hp : (s, t) = (s', t') := eq_of_add_eq (i := r.length) (j := r'.length)
      (by rcases hr with rfl | rfl <;> simp only at h1 <;> omega)
      (by rcases hr' with rfl | rfl <;> simp only at h2 <;> omega)
      (by have := congrArg List.length h; simpa [hw, hw'] using this)
    have := List.append_inj h (by rw [hw, hw', hp])
    simp only [Prod.mk.injEq] at hp
    exact ⟨hp.1, hp.2, this.1, this.2⟩
  rcases h with ⟨s, t, w, hst, hw, h1, h2⟩ | ⟨s, t, w, hst, hw, h1, h2⟩ <;>
    rcases h' with ⟨s', t', w', hst', hw', h1', h2'⟩ | ⟨s', t', w', hst', hw', h1', h2'⟩
  · obtain ⟨rfl, rfl, rfl, -⟩ := key (.inl rfl) (.inl rfl) hw hw' (h1.symm.trans h1')
    exact h2.trans h2'.symm
  · obtain ⟨rfl, rfl, rfl, h⟩ := key (.inl rfl) (.inr rfl) hw hw' (h1.symm.trans h2')
    exact absurd h hst
  · obtain ⟨rfl, rfl, rfl, h⟩ := key (.inr rfl) (.inl rfl) hw hw' (h2.symm.trans h1')
    exact absurd h.symm hst
  · obtain ⟨rfl, rfl, rfl, -⟩ := key (.inr rfl) (.inr rfl) hw hw' (h2.symm.trans h2')
    exact h1.trans h1'.symm

open Classical in
/-- The partner of a sequence: the sequence joined to it, if there is one, and otherwise the
sequence itself. -/
noncomputable def partner (a : List ℕ) : List ℕ :=
  if h : ∃ b, Joins a b ∨ Joins b a then h.choose else a

theorem partner_eq {a b : List ℕ} (h : Joins a b ∨ Joins b a) : partner a = b := by
  have h' : ∃ b, Joins a b ∨ Joins b a := ⟨b, h⟩
  exact (dite_eq_left h').trans (Joins.eq h'.choose_spec h)

theorem partner_partner (a : List ℕ) : partner (partner a) = a := by
  by_cases h : ∃ b, Joins a b ∨ Joins b a
  · obtain ⟨b, hb⟩ := h
    rw [partner_eq hb, partner_eq hb.symm]
  · have : partner a = a := dite_eq_right h
    rw [this, this]

/-- The pairing of the tree. -/
noncomputable def pairing : Pairing UltrafilterTree where
  partner := partner
  partner_partner := partner_partner
  dense := by
    rintro U V hU hV ⟨(s : List ℕ), hs⟩ ⟨(t : List ℕ), ht⟩
    obtain ⟨s, hs, hst⟩ : ∃ s : List ℕ, s ∈ U ∧ s ≠ t := by
      by_cases h : s = t
      · obtain ⟨n, hn⟩ := (hU s hs).exists
        exact ⟨_, hn, fun h' ↦ List.cons_ne_self n s (h'.trans h.symm)⟩
      · exact ⟨s, hs, h⟩
    obtain ⟨w, hw, h1, h2⟩ := UltrafilterTree.exists_append hU hV hs ht (steps (s, t))
    exact ⟨w ++ s, h1, (partner_eq (.inl ⟨s, t, w, hst, hw, rfl, rfl⟩)).symm ▸ h2⟩

/-- The space of the orbits of the pairing of the tree. -/
abbrev Space := Paired pairing

/-- The pairs are dense in the square of the tree. -/
theorem exists_partner {U V : Set UltrafilterTree} (hU : IsOpen U) (hV : IsOpen V)
    (hUn : U.Nonempty) (hVn : V.Nonempty) : ∃ z ∈ U, pairing.partner z ∈ V :=
  pairing.dense U V hU hV hUn hVn

instance sequentiallyDiscreteSpace : SequentiallyDiscreteSpace Space :=
  Paired.sequentiallyDiscreteSpace UltrafilterTree.exists_infinite_isClosed

instance : Nonempty Space := ⟨Paired.mk pairing []⟩

instance : Nontrivial Space := by
  by_contra h
  rw [not_nontrivial_iff_subsingleton] at h
  have h2 (z : UltrafilterTree) : z = [] ∨ z = pairing.partner [] :=
    Paired.mk_eq_mk.1 (h.elim (Paired.mk pairing []) (Paired.mk pairing z))
  have h3 : ({[], pairing.partner []} : Set UltrafilterTree).Finite :=
    (finite_singleton _).insert _
  exact infinite_univ (α := List ℕ) (h3.subset fun z _ ↦ h2 z)

theorem not_t25Space : ¬T25Space Space := Paired.not_t25Space

end PairedTree

end TopologyByExample
