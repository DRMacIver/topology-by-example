/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.AllArrays
public import TopologyByExample.Theorems.CohenRowTraces.Covers
import TopologyByExample.Theorems.TinyBundle047
import Mathlib.Tactic.TypeStar

/-!
# A trace obstruction on every positive restriction of a cofinite row ideal

Choose partial bounds with domains meeting more and more infinite
sets. Each cofinal subfamily then covers the given labels up to a
finite set. A countable list of such subfamilies gives a common bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

namespace RowGraphs

open TopologyByExample.Alpha.Matrix Triple

open SetTheory.CohenRowTraces Ordinal Filter

variable {F : Set (ℕ → ℕ)} {I : Set ℕ}

/-- The countable closed cover argument for sequences of partial bounds.
The zero code means that the label is outside the domain of the bound. -/
theorem trace_bound (ht : Traces) (x : Index → ℕ → ℕ)
    (hc : ∀ D : Set Index, (∀ γ, ∃ i > γ, i ∈ D) →
      {n ∈ I | ∀ i ∈ D, x i n = 0}.Finite)
    (hb : ∀ i f, f ∈ F → {n | x i n ≠ 0 ∧ x i n ≤ f n}.Finite) :
    I ∈ bounded F := by
  classical
  obtain ⟨D, hd, hcover⟩ := ht.closedCovers x
  have ht' (m n : ℕ) : ∃ b : ℕ, (∃ i ∈ D m, x i n ≠ 0) →
      ∃ i ∈ D m, x i n ≠ 0 ∧ x i n = b := by
    by_cases h : ∃ i ∈ D m, x i n ≠ 0
    · obtain ⟨i, hi, hn⟩ := h
      exact ⟨x i n, fun _ ↦ ⟨i, hi, hn, rfl⟩⟩
    exact ⟨0, fun he ↦ (h he).elim⟩
  choose a ha using ht'
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt (F := range a)
    ((countable_range a).le_aleph0.trans_lt aleph0_lt_boundingNumber)
  refine ⟨g, fun f hf ↦ ?_⟩
  let C (j : ℕ) := {z : ℕ → ℕ | ∀ n ≥ j, z n = 0 ∨ f n < z n}
  have hC (j : ℕ) : IsClosed (C j) := by
    simp only [C, ofPred_forall]
    refine isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ ?_
    change IsClosed ((fun z : ℕ → ℕ ↦ z n) ⁻¹' {k | k = 0 ∨ f n < k})
    exact (isClosed_discrete _).preimage (continuous_apply n)
  have hx (i : Index) : ∃ j, x i ∈ C j := by
    obtain ⟨k, hk⟩ := (hb i f hf).bddAbove
    exact ⟨k + 1, fun n hn ↦ or_iff_not_imp_left.mpr fun h ↦
      lt_of_not_ge fun hle ↦ (hk ⟨h, hle⟩).not_gt hn⟩
  obtain ⟨m, j, hj⟩ := hcover C hC hx
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg _ (mem_range_self m))
  refine ((hc (D m) (hd m)).union (finite_Iio (max N j))).subset ?_
  rintro n ⟨hn, he⟩
  by_cases h : ∃ i ∈ D m, x i n ≠ 0
  · refine .inr (show n < max N j from lt_of_not_ge fun h' ↦ ?_)
    obtain ⟨i, hi, hne, hval⟩ := ha m n h
    exact he.not_ge (((hj i hi n (le_of_max_le_right h')).resolve_left hne).le.trans
      (hval.le.trans (hN n (le_of_max_le_left h'))))
  exact .inl ⟨hn, fun i hi ↦ Classical.byContradiction fun hne ↦ h ⟨i, hi, hne⟩⟩

/-- If every list of at most ℵ₁ infinite subsets can be met simultaneously,
the whole restriction admits a bound. -/
theorem bounded_of_intersections (ht : Traces) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2)
    (h : ∀ J : Set (Set ℕ), #J ≤ ℵ₁ → ∃ E ∈ bounded F,
      ∀ Z ∈ J, Z ⊆ I → Z.Infinite → (Z ∩ E).Infinite) :
    I ∈ bounded F := by
  classical
  have hi : #Index = ℵ_ 2 := by rw [mk_toType, card_omega]
  obtain ⟨e⟩ : Nonempty (Index ≃ Set ℕ) := Cardinal.eq.mp (by rw [hi, mk_set_nat, hc])
  have bound (i : Index) : #(e '' Iio i) ≤ ℵ₁ := by
    refine mk_image_le.trans ?_
    have hlt : #(Iio i) < ℵ_ 2 :=
      (mk_Iio_lt i (by rw [hi, type_toType, ord_aleph])).trans_eq hi
    apply Order.lt_succ_iff.mp
    rwa [succ_aleph, one_add_one_eq_two]
  choose E he hh using fun i ↦ h _ (bound i)
  choose g hg using he
  let x (i : Index) := (E i).indicator fun n ↦ g i n + 1
  refine trace_bound ht x ?_ ?_
  · intro D hd
    let Z := {n ∈ I | ∀ i ∈ D, x i n = 0}
    obtain ⟨i, hlt, hi⟩ := hd (e.symm Z)
    have hz : Z ∈ e '' Iio i := ⟨e.symm Z, hlt, e.apply_symm_apply Z⟩
    by_contra hn
    obtain ⟨n, hm, hn'⟩ := (hh i Z hz (sep_subset _ _) hn).nonempty
    have hzero := hm.2 i hi
    rw [show x i n = g i n + 1 from indicator_of_mem hn' _] at hzero
    exact Nat.succ_ne_zero _ hzero
  intro i f hf
  refine (hg i f hf).subset ?_
  rintro n ⟨hne, hle⟩
  by_cases hn : n ∈ E i
  · rw [show x i n = g i n + 1 from indicator_of_mem hn _] at hle
    exact ⟨hn, hle⟩
  exact (hne (indicator_of_notMem hn _)).elim

/-- On every positive restriction there are at most ℵ₁ infinite test sets
with no common infinite intersections from the ideal. -/
theorem small_tests (ht : Traces) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) (hi : I ∉ bounded F) :
    ∃ J : Set (Set ℕ), #J ≤ ℵ₁ ∧ (∀ Z ∈ J, Z ⊆ I ∧ Z.Infinite) ∧
      ∀ E ∈ bounded F, ∃ Z ∈ J, (Z ∩ E).Finite := by
  by_contra! h
  apply hi
  refine bounded_of_intersections ht hc fun J hj ↦ ?_
  let K := {Z ∈ J | Z ⊆ I ∧ Z.Infinite}
  obtain ⟨E, he, hh⟩ := h K ((mk_le_mk_of_subset (sep_subset _ _)).trans hj) fun _ hz ↦ hz.2
  exact ⟨E, he, fun Z hz hs hi ↦ hh Z ⟨hz, hs, hi⟩⟩

/-- The obstruction applies to cofinite row ideals with no disjointness
or separation assumptions. -/
theorem tests_on_rows (ht : Traces) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2)
    {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X} (hs : Rows x s)
    (hi : I ∉ rowIdeal .cofinite x s) :
    ∃ J : Set (Set ℕ), #J ≤ ℵ₁ ∧ (∀ Z ∈ J, Z ⊆ I ∧ Z.Infinite) ∧
      ∀ E ∈ rowIdeal .cofinite x s, ∃ Z ∈ J, (Z ∩ E).Finite := by
  obtain ⟨F, he⟩ := of_rows hs
  rw [he] at hi ⊢
  exact small_tests ht hc hi

end RowGraphs

end TopologyByExample.Alpha
