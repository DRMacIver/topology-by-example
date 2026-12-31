/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Ladders.MovingBounds
public import Mathlib.Topology.Compactness.LocallyFinite

/-!
# Defeating TWO in the moving-off game

TWO can be made to play any prescribed singleton of sufficiently high rank.
At a suitable countable limit we can prescribe a convergent subsequence of
a ladder, violating local finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MovingLadders

open OrdinalCombinatorics Opit2Ch01To17 Order

local notation "Ω" => OrdinalCombinatorics.OmegaOne

/-- The least countable ordinal gives a default bound. -/
noncomputable local instance botTwo : OrderBot Ω := WellFoundedLT.toOrderBot Ω

variable {X : Type} [TopologicalSpace X] {r : X → Ω} {S : Set Ω}

private theorem force_singleton (hK : ∀ K : Set X, IsCompact K → ∃ a, ∀ x ∈ K, r x < a)
    (p : Set (Set X) → Set X)
    (hp : ∀ A ∈ compactAvoidingFamilies X, p A ∈ A) :
    ∃ a, ∀ x, a < r x → ∃ A ∈ compactAvoidingFamilies X, p A = {x} := by
  classical
  let M := {x | ¬ ∃ A ∈ compactAvoidingFamilies X, p A = {x}}
  have hm : ∃ L : Set X, IsCompact L ∧ M ⊆ L := by
    by_contra! h
    let A := (fun x ↦ ({x} : Set X)) '' M
    have ha : A ∈ compactAvoidingFamilies X := by
      constructor
      · rintro _ ⟨x, _, rfl⟩
        exact ⟨isCompact_singleton, singleton_nonempty _⟩
      · intro L hL
        obtain ⟨x, hx, hn⟩ := not_subset.mp (h L hL)
        exact ⟨{x}, mem_image_of_mem _ hx, disjoint_singleton_right.mpr hn⟩
    obtain ⟨x, hx, he⟩ := hp A ha
    exact hx ⟨A, ha, he.symm⟩
  obtain ⟨L, hL, h⟩ := hm
  obtain ⟨a, ha⟩ := hK L hL
  refine ⟨a, fun x hx ↦ by_contra fun hn ↦ ?_⟩
  exact (ha x (h hn)).not_ge hx.le

private theorem obtain_step (hK : ∀ K : Set X, IsCompact K → ∃ a, ∀ x ∈ K, r x < a)
    (hu : ∀ a, ∃ x, a < r x)
    (τ : ∀ n : ℕ, (Fin (n + 1) → Set (Set X)) → Set X)
    (hτ : ∀ A : ℕ → Set (Set X), (∀ n, A n ∈ compactAvoidingFamilies X) →
      ∀ n : ℕ, τ n (fun i ↦ A i.val) ∈ A n) (n : ℕ) (v : Fin n → Set (Set X)) :
    ∃ b, ∀ x, ∃ A ∈ compactAvoidingFamilies X, (∀ i, v i ∈ compactAvoidingFamilies X) →
      b < r x → τ n (Fin.snoc v A) = {x} := by
  classical
  let D := range (fun x ↦ ({x} : Set X))
  have hd : D ∈ compactAvoidingFamilies X := by
    constructor
    · rintro _ ⟨x, rfl⟩
      exact ⟨isCompact_singleton, singleton_nonempty _⟩
    · intro L hL
      obtain ⟨a, ha⟩ := hK _ hL
      obtain ⟨x, hx⟩ := hu a
      exact ⟨{x}, mem_range_self x, disjoint_singleton_right.mpr fun h ↦
        hx.not_ge (ha x h).le⟩
  by_cases hv : ∀ i, v i ∈ compactAvoidingFamilies X
  · have hp (A) (ha : A ∈ compactAvoidingFamilies X) : τ n (Fin.snoc v A) ∈ A := by
      let w : Fin (n+1) → Set (Set X) := Fin.snoc v A
      have hw : ∀ i, w i ∈ compactAvoidingFamilies X := by
        intro i
        cases i using Fin.lastCases with
        | last => simpa [w] using ha
        | cast i => simpa [w] using hv i
      have hc : ∀ i, complete D w i ∈ compactAvoidingFamilies X := by
        intro i
        unfold complete
        split
        · exact hw _
        · exact hd
      have ht := hτ (complete D w) hc n
      have he : (fun i : Fin (n+1) ↦ complete D w i.val) = w :=
        funext fun i ↦ dite_eq_left i.isLt
      have he' : complete D w n = A :=
        (congrFun he (Fin.last n)).trans (Fin.snoc_last _ _)
      rwa [he', he] at ht
    obtain ⟨b, hb⟩ := force_singleton hK _ hp
    refine ⟨b, fun x ↦ ?_⟩
    by_cases h : b < r x
    · obtain ⟨A, ha, he⟩ := hb x h
      exact ⟨A, ha, fun _ _ ↦ he⟩
    · exact ⟨D, hd, fun _ hx ↦ (h hx).elim⟩
  · exact ⟨⊥, fun _ ↦ ⟨D, hd, fun h ↦ (hv h).elim⟩⟩

omit [TopologicalSpace X] in
private theorem choose_subseq {d : Ω} (L : OrdinalCombinatorics.Ladder d) {a : ℕ → X}
    (ha : ∀ n, r (a n) = L.point n)
    (bound : ∀ n : ℕ, (Fin n → X) → Ω)
    (hb : ∀ n v, (∀ i, r (v i) < d) → bound n v < d) :
    ∃ j : ℕ → ℕ, StrictMono j ∧ ∀ n, bound n (fun i ↦ a (j i.val)) < r (a (j n)) := by
  have h (n : ℕ) (v : Fin n → ℕ) :
      ∃ k, (∀ i, v i < k) ∧ bound n (fun i ↦ a (v i)) < r (a k) := by
    obtain ⟨k, hk⟩ := L.cofinal _ (hb n (fun i ↦ a (v i)) fun i ↦ by
      rw [ha]
      exact L.below _)
    refine ⟨max k (Finset.univ.sup v + 1), fun i ↦ ?_, ?_⟩
    · exact lt_of_lt_of_le (Nat.lt_succ_of_le (Finset.le_sup (f := v) (Finset.mem_univ i)))
        (le_max_right _ _)
    · rw [ha]
      exact hk.trans_le (L.strictMono.monotone (le_max_left _ _))
  choose k hk hk' using h
  let j := play (fun n v (_ : Unit) ↦ k n v) (fun _ ↦ ())
  have hj (n : ℕ) : j n = k n (fun i ↦ j i.val) := play_eq _ _ _
  refine ⟨j, fun m n hmn ↦ ?_, fun n ↦ ?_⟩
  · rw [hj n]
    exact hk n (fun i ↦ j i.val) ⟨m, hmn⟩
  · rw [hj n]
    exact hk' _ _

theorem not_two (hr : Small r)
    (hK : ∀ K : Set X, IsCompact K → ∃ a, ∀ x ∈ K, r x < a) (hu : ∀ a, ∃ x, a < r x)
    (hs : IsStationary S)
    (hL : ∀ d ∈ S, ∃ (L : OrdinalCombinatorics.Ladder d) (a : ℕ → X) (x : X),
      (∀ n, r (a n) = L.point n) ∧ Tendsto a atTop (𝓝 x)) :
    ¬ TwoWinsG1 (compactAvoidingFamilies X) (locallyFiniteCompactFamilies X) := by
  classical
  rintro ⟨τ, hτ⟩
  choose b hb using obtain_step hK hu τ (fun A h ↦ (hτ A h).1)
  choose step hstep hforce using hb
  obtain ⟨z, _⟩ := hu ⊥
  let bound (n : ℕ) (v : Fin n → X) := b n (fun i ↦ play step (complete z v) i.val)
  obtain ⟨d, hd, _, hc⟩ := closed_stage hs hr bound
  obtain ⟨L, a, x, ha, hx⟩ := hL d hd
  obtain ⟨j, hj, high⟩ := choose_subseq L ha bound hc
  let u := a ∘ j
  let t := play step u
  have ht (i : ℕ) : t i ∈ compactAvoidingFamilies X := by
    unfold t
    rw [play_eq]
    exact hstep _ _ _
  have he (n : ℕ) : τ n (fun i ↦ t i.val) = {u n} := by
    let v : Fin n → Set (Set X) := fun i ↦ t i.val
    have hb' : b n v < r (u n) := by
      have H : bound n (fun i ↦ u i.val) < r (u n) := high n
      unfold bound at H
      rwa [complete_prefix] at H
    have H := hforce n v (u n) (fun i ↦ ht _) hb'
    have hsnoc : (Fin.snoc v (t n) : Fin (n+1) → Set (Set X)) = (fun i ↦ t i.val) :=
      Fin.snoc_init_self (fun i : Fin (n+1) ↦ t i.val)
    have heq : t n = step n v (u n) := play_eq _ _ _
    rwa [← heq, hsnoc] at H
  have lf := (hτ t ht).2.2
  rw [funext he] at lf
  let f (n : ℕ) := ({u n} : Set X)
  have hi : Injective (r ∘ u) := (show StrictMono (r ∘ u) by
    intro m n hmn
    simp only [u, comp_apply, ha]
    exact L.strictMono (hj hmn)).injective
  have hinj : Injective (rangeFactorization f) := by
    intro m n hmn
    have hm : ({u m} : Set X) = {u n} := congrArg Subtype.val hmn
    exact hi (congrArg r (singleton_injective hm))
  have hlf : LocallyFinite f := lf.comp_injective hinj
  obtain ⟨i, hi'⟩ := (hlf.finite_nonempty_inter_compact hx.isCompact_insert_range).exists_notMem
  exact hi' ⟨u i, mem_singleton _, mem_insert_of_mem _ (mem_range_self (j i))⟩

end TopologyByExample.OpenProblems.Resolved.MovingLadders
