/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpRowsSplit
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Hereditary separability of the two families of finite powers

For a tuple in an ambient closure, impose the meeting conditions in increasing
order of its coordinates. Equal coordinates are treated in the same step.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SplitCp

open TodorcevicStrongS

/-- The bounds defining the topology on one copy. -/
def bounds (p : OmegaOne → ChoiceFn) (j : Bool) (a : OmegaOne) := quota (p a) j

variable {u : OmegaOne → ℕ → ℕ} {D : Book} {p : OmegaOne → ChoiceFn}
  (hu : Injective u) (hg : ∀ b, Good u D b (fun a _ ↦ p a) (p b))

include hu hg in
private theorem impose (j : Bool) {n : ℕ} (x : Fin n → OmegaOne) (r : OmegaOne)
    (hr : ∀ i, r < x i) (hl : ∀ k, ∀ i : Fin n, D r k i < x i)
    (ha : ∀ m : ℕ, ∃ k, ∀ i : Fin n, ∀ l < m, u (D r k i) l = u (x i) l)
    (S : Finset OmegaOne) (hs : ∀ a ∈ S, ∃ i, x i = a) (m : ℕ) :
    ∃ k, (∀ i : Fin n, ∀ l < m, u (D r k i) l = u (x i) l) ∧
      ∀ i : Fin n, x i ∈ S → D r k i ∈ meetingSet u (bounds p j) (x i) := by
  classical
  induction S using Finset.induction_on_max generalizing m with
  | empty =>
    obtain ⟨k, hk⟩ := ha m
    exact ⟨k, hk, by simp⟩
  | insert b S hlt ih =>
    obtain ⟨i₀, hi₀⟩ := hs b (Finset.mem_insert_self _ _)
    have hrb : r < b := hi₀ ▸ hr i₀
    let a (i : Fin n) : Option (Iio b) :=
      if h : x i ∈ S then some ⟨x i, hlt _ h⟩ else none
    let v (i : Fin n) (l : Fin m) := u (x i) l
    let J := Finset.univ.filter fun i ↦ x i = b
    have ok (N : ℕ) : ∃ k, Accept u (fun c (_ : c < b) ↦ p c) j a v (D r k) ∧
        ∀ i ∈ J, D r k i < b ∧ N < PiNat.firstDiff (u (D r k i)) (u b) := by
      obtain ⟨k, hk, hm⟩ := ih (fun c hc ↦ hs _ (Finset.mem_insert_of_mem hc)) (max m (N + 1))
      refine ⟨k, ⟨fun i l ↦ hk i _ (l.isLt.trans_le (le_max_left _ _)), ?_⟩, ?_⟩
      · intro i c hc
        by_cases hi : x i ∈ S
        · have he : (⟨x i, hlt _ hi⟩ : Iio b) = c := Option.some.inj (by simpa [a, hi] using hc)
          subst c
          exact hm i hi
        · simp [a, hi] at hc
      · intro i hi
        have hb := (Finset.mem_filter.mp hi).2
        rw [← hb]
        exact ⟨hl k i, (PiNat.mem_cylinder_iff_le_firstDiff (hu.ne (hl k i).ne) (N + 1)).mp
          (fun l h ↦ hk i _ (h.trans_le (le_max_right _ _)))⟩
    obtain ⟨k, ⟨hk, ha'⟩, hj⟩ := hg b n m j ⟨r, hrb⟩ a v J ok
    refine ⟨k, fun i l h ↦ hk i ⟨l, h⟩, fun i h ↦ ?_⟩
    rcases Finset.mem_insert.mp h with hi | hi
    · rw [hi]
      exact hj i (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hi⟩)
    exact ha' i ⟨x i, hlt _ hi⟩ (by simp [a, hi])

include hu hg in
private theorem meeting (hd : Surjective D) (j : Bool) {ι : Type} [Finite ι] :
    Space.HasClosureMeeting (ι := ι) u (bounds p j) := by
  classical
  let := Fintype.ofFinite ι
  let n := Fintype.card ι
  let e := Fintype.equivFin ι
  intro A F hf hcl m
  obtain ⟨B, hb, hc, hB⟩ := exists_countable_ambient_dense_tuples u hu A
  obtain ⟨c, hbc⟩ := exists_strict_bound_countable_tuples hc
  have ambient : tupleCode u '' F ⊆ closure (tupleCode u '' B) :=
    hcl.trans (closure_minimal hB isClosed_closure)
  have bn : B.Nonempty := by
    obtain ⟨y, hy, _⟩ := hf c
    exact (nonempty_of_mem (ambient (mem_image_of_mem _ hy))).of_closure.of_image
  obtain ⟨s, hs⟩ := hc.exists_eq_range bn
  obtain ⟨r, hr⟩ := hd (fun k i ↦ if h : i < n then s k (e.symm ⟨i, h⟩) else c)
  have eq (k : ℕ) (i : Fin n) : D r k i = s k (e.symm i) := by
    rw [hr]
    simp [i.isLt]
  obtain ⟨y, hy, hxy⟩ := hf (max c r)
  let x (i : Fin n) := y (e.symm i)
  have ha (l : ℕ) : ∃ k, ∀ i : Fin n, ∀ t < l, u (D r k i) t = u (x i) t := by
    obtain ⟨d, hd', hpre⟩ := exists_tuple_prefix_of_mem_closure u
      (ambient (mem_image_of_mem _ hy)) (fun _ ↦ l) (fun i t ↦ u (y i) t) (fun _ _ ↦ rfl)
    rw [hs] at hd'
    obtain ⟨k, rfl⟩ := hd'
    exact ⟨k, fun i t ht ↦ by rw [eq]; exact hpre _ ⟨t, ht⟩⟩
  have hl (k : ℕ) (i : Fin n) : D r k i < x i := by
    rw [eq]
    exact (hbc _ (hs.symm ▸ mem_range_self k) _).trans
      ((le_max_left _ _).trans_lt (hxy _))
  obtain ⟨k, hk, hm⟩ := impose hu hg j x r (fun i ↦ (le_max_right _ _).trans_lt (hxy _))
    hl ha (Finset.univ.image x) (fun _ h ↦ by
      obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp h
      exact ⟨i, rfl⟩) m
  refine ⟨s k, hb (hs.symm ▸ mem_range_self k), y, hy, fun i ↦ ?_, fun i l h ↦ ?_⟩
  · simpa [eq, x] using hm (e i) (Finset.mem_image_of_mem x (Finset.mem_univ _))
  · simpa [eq, x] using hk (e i) l h

include hu hg in
/-- Every finite power on either side is hereditarily separable. -/
theorem powers (hd : Surjective D) (j : Bool) (n : ℕ) :
    HereditarilySeparableSpace (Fin n → Space u (bounds p j)) := by
  have hstrip : Space.HasClosureStripControl.{0} u (bounds p j) :=
    Space.closureStripControl_of_meeting _ _ fun _ _ _ ↦ meeting hu hg hd j
  refine ⟨fun B ↦ ?_⟩
  obtain ⟨A, hab, hc, ha⟩ := Space.exists_countable_dense_finite_power_aux _ _ hu hstrip
    _ (Fin n) rfl B
  exact separableSpace_of_countable_dense_subset hc hab ha

end TopologyByExample.OpenProblems.Resolved.SplitCp
