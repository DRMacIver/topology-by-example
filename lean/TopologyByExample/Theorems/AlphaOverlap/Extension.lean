/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Links
import Mathlib.Data.Fintype.Pigeonhole

/-!
# Extending finitely many lower bounds simultaneously

Given finitely many lower bounds on a common infinite reservoir,
move to one new label and decrease all bounds strictly. The proof
chooses a sequence of labels with successively thinner tails. If
the desired step always fails, one fixed lower bound fails along
an entire infinite subsequence.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

variable {ι : Type*} [Finite ι] {M : Set ℕ}

private theorem thin_tails (hi : M.Infinite) (P : ι → ℕ → Set ℕ → Prop)
    (hp : ∀ i n, Antitone (P i n))
    (h : ∀ K ⊆ M, K.Infinite → ∃ n ∈ K, ∃ L ⊆ K ∩ Ioi n, L.Infinite ∧ ∃ i, P i n L) :
    ∃ i, ∃ A ⊆ M, A.Infinite ∧ ∀ n ∈ A, P i n (A ∩ Ioi n) := by
  let Part := {K : Set ℕ // K ⊆ M ∧ K.Infinite}
  have step (D : Part) :
      ∃ n ∈ D.val, ∃ B : Part, B.val ⊆ D.val ∩ Ioi n ∧ ∃ i, P i n B.val := by
    obtain ⟨n, hn, L, hl, hL, i, he⟩ := h _ D.property.1 D.property.2
    exact ⟨n, hn, ⟨L, (hl.trans inter_subset_left).trans D.property.1, hL⟩, hl, i, he⟩
  choose n hn B hb i he using step
  let U : ℕ → Part := Nat.rec (motive := fun _ ↦ Part) ⟨M, Subset.rfl, hi⟩ fun _ D ↦ B D
  let x (k : ℕ) := n (U k)
  have hU : Antitone (fun k ↦ (U k).val) :=
    antitone_nat_of_succ_le fun k ↦ (hb (U k)).trans inter_subset_left
  have hx : StrictMono x := strictMono_nat_of_lt_succ fun k ↦
    (hb (U k) (hn (U (k + 1)))).2
  obtain ⟨j, hj⟩ := Finite.exists_infinite_fiber (fun k ↦ i (U k))
  let K := {k | i (U k) = j}
  have hk : K.Infinite := Set.infinite_coe_iff.mp hj
  refine ⟨j, x '' K, image_subset_iff.mpr fun k _ ↦ (U k).property.1 (hn _),
    hk.image hx.injective.injOn, ?_⟩
  rintro _ ⟨k, hk, rfl⟩
  have hm : x '' K ∩ Ioi (x k) ⊆ (U (k + 1)).val := by
    rintro _ ⟨⟨l, _, rfl⟩, hl⟩
    exact hU (Nat.succ_le_of_lt (hx.lt_iff_lt.mp hl)) (hn _)
  rw [← (show i (U k) = j from hk)]
  exact hp _ _ hm (he (U k))

/-- One new label can simultaneously realize all the prescribed
strictly smaller bounds on a common infinite tail. -/
theorem extend_lower (hi : M.Infinite) (T : ι → Family) (ht : ∀ i, Antitone (T i))
    (α β : ι → Ordinal.{0}) (h : ∀ i, Lower (T i) M (α i)) (hb : ∀ i, β i < α i) :
    ∃ n ∈ M, ∃ L ⊆ M ∩ Ioi n, L.Infinite ∧
      ∀ i, T i {n} ∧ Lower (link (T i) {n}) L (β i) := by
  by_contra hn
  let P i n K := T i {n} → ∃ γ < β i, NerveRank γ (within (link (T i) {n}) K)
  have hp (i n) : Antitone (P i n) := by
    intro K L hk h hs
    obtain ⟨γ, hg, hr⟩ := h hs
    exact ⟨γ, hg, within_subset hr hk⟩
  suffices step : ∀ K ⊆ M, K.Infinite → ∃ n ∈ K,
      ∃ L ⊆ K ∩ Ioi n, L.Infinite ∧ ∃ i, P i n L by
    obtain ⟨i, A, ha, hA, hh⟩ := thin_tails hi P hp step
    exact h i A ha hA _ (hb i) (bound_of_links (ht i) hh)
  intro K hk hK
  obtain ⟨n, hm⟩ := hK.nonempty
  have ht' : (K ∩ Ioi n).Infinite := by
    simpa only [sdiff_eq, compl_Iic] using hK.sdiff (finite_Iic n)
  have hf : ¬ ∀ i, T i {n} ∧ Lower (link (T i) {n}) (K ∩ Ioi n) (β i) :=
    fun ha ↦ hn ⟨n, hk hm, _, inter_subset_inter hk Subset.rfl, ht', ha⟩
  obtain ⟨i, he⟩ := not_forall.mp hf
  by_cases hs : T i {n}
  · have hl : ¬ Lower (link (T i) {n}) (K ∩ Ioi n) (β i) := fun h ↦ he ⟨hs, h⟩
    unfold Lower at hl
    push Not at hl
    obtain ⟨L, hl, hL, hu⟩ := hl
    exact ⟨n, hm, L, hl, hL, i, fun _ ↦ hu⟩
  exact ⟨n, hm, _, Subset.rfl, ht', i, fun h ↦ (hs h).elim⟩

end TopologyByExample.Alpha.Overlap
