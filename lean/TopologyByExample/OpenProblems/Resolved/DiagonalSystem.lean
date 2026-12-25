/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Retractions
public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.UrysohnsLemma

/-!
# A system of functions from a σ-closure-preserving outer base of the diagonal

Let the diagonal of the compact Hausdorff space `X` have a `σ`-closure-preserving outer base in
`X × X`. For points `p, q, p', q'` and a level `n` choose, if possible, a member `B` of level `n`
which contains `(p, q)` and `(p', q')` such that the sections of the closure of `B` at `p` and `p'`
are disjoint, and a continuous function which separates these sections. The functions obtained in
this way form a system: those with parameters in `A` separate the points of the closure of `A`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Retractions

/-- Every point has a neighbourhood which is disjoint from all members of a closure-preserving
family whose closures do not contain the point. -/
theorem exists_isOpen_of_closurePreserving {Y J : Type*} [TopologicalSpace Y] {B : J → Set Y}
    (hB : ∀ J' : Set J, closure (⋃ i ∈ J', B i) = ⋃ i ∈ J', closure (B i)) (z : Y) :
    ∃ W, IsOpen W ∧ z ∈ W ∧ ∀ i, ∀ w ∈ W, w ∈ B i → z ∈ closure (B i) := by
  refine ⟨(closure (⋃ i ∈ {i | z ∉ closure (B i)}, B i))ᶜ, isClosed_closure.isOpen_compl, ?_, ?_⟩
  · rw [hB]
    intro h
    obtain ⟨i, hi, hz⟩ := mem_iUnion₂.1 h
    exact hi hz
  · intro i w hw hwB
    by_contra hz
    exact hw (subset_closure (mem_iUnion₂.2 ⟨i, hz, hwB⟩))

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- A `σ`-closure-preserving outer base of the diagonal. -/
structure DiagonalBase (X : Type) [TopologicalSpace X] where
  /-- The index types. -/
  J : ℕ → Type
  /-- The members. -/
  B : ∀ n, J n → Set (X × X)
  closurePreserving : ∀ n (J' : Set (J n)),
    closure (⋃ i ∈ J', B n i) = ⋃ i ∈ J', closure (B n i)
  isOpen : ∀ n i, IsOpen (B n i)
  diag_mem : ∀ n i x, (x, x) ∈ B n i
  exists_subset : ∀ U : Set (X × X), IsOpen U → (∀ x, (x, x) ∈ U) → ∃ n i, B n i ⊆ U

namespace DiagonalBase

variable (𝓑 : DiagonalBase X)

omit [CompactSpace X] [T2Space X] in
/-- Members on whose closure a continuous function varies by less than `ε`. -/
theorem exists_small {g : X → ℝ} (hg : Continuous g) {ε : ℝ} (hε : 0 < ε) :
    ∃ n i, ∀ u v, (u, v) ∈ closure (𝓑.B n i) → |g u - g v| < ε := by
  have hc : Continuous fun p : X × X ↦ |g p.1 - g p.2| := by fun_prop
  obtain ⟨n, i, h⟩ := 𝓑.exists_subset {p | |g p.1 - g p.2| < ε / 2}
    (isOpen_lt hc continuous_const) fun x ↦ by simpa using hε
  refine ⟨n, i, fun u v huv ↦ ?_⟩
  have h1 : closure (𝓑.B n i) ⊆ {p | |g p.1 - g p.2| ≤ ε / 2} :=
    closure_minimal
      (fun p hp ↦ (show |g p.1 - g p.2| < ε / 2 from h hp).le) (isClosed_le hc continuous_const)
  exact (h1 huv).trans_lt (half_lt_self hε)

/-- A member which contains `(p, q)` and `(p', q')` and separates the sections at `p` and `p'`. -/
def Good (n : ℕ) (p q p' q' : X) (i : 𝓑.J n) : Prop :=
  (p, q) ∈ 𝓑.B n i ∧ (p', q') ∈ 𝓑.B n i ∧
    ∀ z, (p, z) ∈ closure (𝓑.B n i) → (p', z) ∉ closure (𝓑.B n i)

theorem exists_fn (n : ℕ) (p q p' q' : X) : ∃ f : X → ℝ, Continuous f ∧ (∀ x, |f x| ≤ 1) ∧
    ((∃ i, 𝓑.Good n p q p' q' i) → ∃ i, 𝓑.Good n p q p' q' i ∧
      (∀ z, (p, z) ∈ closure (𝓑.B n i) → f z = 0) ∧
      ∀ z, (p', z) ∈ closure (𝓑.B n i) → f z = 1) := by
  by_cases h : ∃ i, 𝓑.Good n p q p' q' i
  · obtain ⟨i, hi⟩ := h
    obtain ⟨f, h0, h1, h01⟩ := exists_continuous_zero_one_of_isClosed
      (s := {z | (p, z) ∈ closure (𝓑.B n i)}) (t := {z | (p', z) ∈ closure (𝓑.B n i)})
      (isClosed_closure.preimage (by fun_prop)) (isClosed_closure.preimage (by fun_prop))
      (disjoint_left.2 hi.2.2)
    refine ⟨f, f.continuous, fun x ↦ ?_, fun _ ↦ ⟨i, hi, fun z hz ↦ h0 hz, fun z hz ↦ h1 hz⟩⟩
    rw [abs_of_nonneg (h01 x).1]
    exact (h01 x).2
  · exact ⟨0, continuous_const, by simp, fun h' ↦ absurd h' h⟩

open Classical in
/-- The system of functions given by an outer base of the diagonal. -/
noncomputable def system : System X where
  T := ℕ × X × X × X × X
  fn t := (𝓑.exists_fn t.1 t.2.1 t.2.2.1 t.2.2.2.1 t.2.2.2.2).choose
  supp t := {t.2.1, t.2.2.1, t.2.2.2.1, t.2.2.2.2}
  continuous_fn t := (𝓑.exists_fn t.1 t.2.1 t.2.2.1 t.2.2.2.1 t.2.2.2.2).choose_spec.1
  abs_le t := (𝓑.exists_fn t.1 t.2.1 t.2.2.1 t.2.2.2.1 t.2.2.2.2).choose_spec.2.1
  countable P := by
    have hP : (P : Set X).Countable := P.countable_toSet
    refine (countable_univ.prod (hP.prod (hP.prod (hP.prod hP)))).mono fun t ht ↦ ?_
    replace ht := Finset.insert_subset_iff.1 ht
    have h2 := Finset.insert_subset_iff.1 ht.2
    have h3 := Finset.insert_subset_iff.1 h2.2
    exact ⟨mem_univ (t.1 : ℕ), ht.1, h2.1, h3.1, Finset.singleton_subset_iff.1 h3.2⟩
  separates := by
    intro A x y hx hy h
    by_contra hxy
    obtain ⟨g, hg0, hg1, -⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := x)) (isClosed_singleton (x := y)) (by simpa using hxy)
    have hgx : g x = 0 := hg0 rfl
    have hgy : g y = 1 := hg1 rfl
    obtain ⟨n, i, hi⟩ := 𝓑.exists_small g.continuous (ε := 1 / 4) (by norm_num)
    have key (w : X) (hw : w ∈ closure A) : ∃ p ∈ A, ∃ q ∈ A, |g p - g w| < 1 / 4 ∧
        (p, q) ∈ 𝓑.B n i ∧ ∀ j, (p, q) ∈ 𝓑.B n j → (p, w) ∈ closure (𝓑.B n j) := by
      obtain ⟨p, ⟨hp1, hp2⟩, hpA⟩ := mem_closure_iff.1 hw
        ({p | (p, w) ∈ 𝓑.B n i} ∩ {p | |g p - g w| < 1 / 4})
        (((𝓑.isOpen n i).preimage (by fun_prop)).inter
          (isOpen_lt (by fun_prop) continuous_const)) ⟨𝓑.diag_mem n i w, by simp⟩
      obtain ⟨W, hW, hzW, hWB⟩ := exists_isOpen_of_closurePreserving (𝓑.closurePreserving n) (p, w)
      obtain ⟨q, ⟨hq1, hq2⟩, hqA⟩ := mem_closure_iff.1 hw
        ({q | (p, q) ∈ 𝓑.B n i} ∩ {q | (p, q) ∈ W})
        (((𝓑.isOpen n i).preimage (by fun_prop)).inter (hW.preimage (by fun_prop))) ⟨hp1, hzW⟩
      exact ⟨p, hpA, q, hqA, hp2, hq1, fun j hj ↦ hWB j _ hq2 hj⟩
    obtain ⟨p, hp, q, hq, hpx, hpq, hW⟩ := key x hx
    obtain ⟨p', hp', q', hq', hpy, hpq', hW'⟩ := key y hy
    have hgood : 𝓑.Good n p q p' q' i := by
      refine ⟨hpq, hpq', fun z hz hz' ↦ ?_⟩
      have h1 := abs_lt.1 (hi _ _ hz)
      have h2 := abs_lt.1 (hi _ _ hz')
      rw [hgx] at hpx
      rw [hgy] at hpy
      have h3 := abs_lt.1 hpx
      have h4 := abs_lt.1 hpy
      linarith [h1.1, h1.2, h2.1, h2.2, h3.1, h3.2, h4.1, h4.2]
    obtain ⟨j, hj, h0, h1⟩ := (𝓑.exists_fn n p q p' q').choose_spec.2.2 ⟨i, hgood⟩
    have h2 := h (n, p, q, p', q') (by
      simp only [Finset.coe_insert, Finset.coe_singleton, insert_subset_iff, singleton_subset_iff]
      exact ⟨hp, hq, hp', hq'⟩)
    rw [h0 x (hW j hj.1), h1 y (hW' j hj.2.1)] at h2
    exact zero_ne_one h2

end DiagonalBase

end TopologyByExample.OpenProblems.Resolved.Retractions

end
