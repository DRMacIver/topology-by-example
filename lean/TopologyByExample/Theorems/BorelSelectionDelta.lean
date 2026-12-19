/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GerlitsNagyDelta
import Mathlib.Data.Nat.Pairing

/-!
# A covering lemma for the Gerlits–Nagy δ property

Suppose each open set in an ω-cover satisfies one of a sequence of
conditions detectable on finite subsets. One can cover the space using
each condition just once, allowing the new sets to be arbitrary subsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function

namespace TopologyByExample.SelectionPrinciples.GerlitsNagyDelta

variable {X : Type*}

private def Approximated (P : ℕ → Set X → Prop) (S : Set X) : Prop :=
  ∃ B : ℕ → ℕ → Set X, (∀ i j, ∃ n ≥ j, P n (B i j)) ∧
    ∀ x ∈ S, ∃ i, ∀ᶠ j in atTop, x ∈ B i j

private theorem Approximated.cover {P : ℕ → Set X → Prop} (he : ∀ n, P n ∅)
    (h : Approximated P univ) : ∃ A : ℕ → Set X, (∀ n, P n (A n)) ∧ ⋃ n, A n = univ := by
  obtain ⟨B, hb, hc⟩ := h
  choose a ha hp using hb
  let i (k : ℕ) := (Nat.unpair k).1
  let j : ℕ → ℕ := Nat.rec 0 (fun k t ↦ a (i k) t + 1)
  let b (k : ℕ) := a (i k) (j k)
  have hj : StrictMono j := strictMono_nat_of_lt_succ fun k ↦
    Nat.lt_succ_of_le (ha (i k) (j k))
  have hmono : StrictMono b := strictMono_nat_of_lt_succ fun k ↦
    (show b k < j (k + 1) from Nat.lt_succ_self _).trans_le (ha _ _)
  let V (k : ℕ) := B (i k) (j k)
  let A := extend b V (fun _ ↦ ∅)
  have hA (k) : A (b k) = V k := hmono.injective.extend_apply V (fun _ ↦ ∅) k
  refine ⟨A, fun n ↦ ?_, iUnion_eq_univ_iff.mpr fun x ↦ ?_⟩
  · by_cases hn : n ∈ range b
    · obtain ⟨k, rfl⟩ := hn
      rw [hA]
      exact hp _ _
    rw [show A n = ∅ from extend_apply' V (fun _ ↦ ∅) n hn]
    exact he n
  obtain ⟨m, hm⟩ := hc x (mem_univ _)
  obtain ⟨N, hN⟩ := eventually_atTop.mp hm
  refine ⟨b (Nat.pair m N), ?_⟩
  rw [hA]
  unfold V i
  rw [Nat.unpair_pair]
  exact hN _ ((Nat.right_le_pair _ _).trans (hj.id_le _))

private theorem approximated_of_frequently {P : ℕ → Set X → Prop} {A : ℕ → Set X}
    {S : Set X} (hs : ∀ x ∈ S, ∀ᶠ k in atTop, x ∈ A k)
    (h : ∃ᶠ k in atTop, Approximated P (A k)) : Approximated P S := by
  choose a ha hb using frequently_atTop.mp h
  choose B hp hc using hb
  refine ⟨fun i ↦ B (Nat.unpair i).1 (Nat.unpair i).2,
    fun i j ↦ hp _ _ _, fun x hx ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hs x hx)
  obtain ⟨m, hm⟩ := hc N x (hN _ (ha N))
  exact ⟨Nat.pair N m, by simpa only [Nat.unpair_pair] using hm⟩

private theorem stable {P : ℕ → Set X → Prop}
    (hf : ∀ n S, P n S ↔ ∀ F : Finset X, (F : Set X) ⊆ S → P n F)
    (A : ℕ → Set X) (hA : ∀ k, (∃ n, P n (A k)) ∨ Approximated P (A k))
    (S : Set X) (hs : ∀ x ∈ S, ∀ᶠ k in atTop, x ∈ A k) :
    (∃ n, P n S) ∨ Approximated P S := by
  by_cases h : ∃ᶠ k in atTop, Approximated P (A k)
  · exact .inr (approximated_of_frequently hs h)
  by_cases h' : ∃ n, ∃ᶠ k in atTop, P n (A k)
  · obtain ⟨n, hn⟩ := h'
    refine .inl ⟨n, (hf n S).mpr fun F hF ↦ ?_⟩
    have he : ∀ᶠ k in atTop, ∀ x ∈ F, x ∈ A k :=
      (eventually_all_finset F).mpr fun x hx ↦ hs x (hF hx)
    obtain ⟨k, hk, hk'⟩ := (hn.and_eventually he).exists
    exact (hf n (A k)).mp hk F fun x hx ↦ hk' x hx
  have H (j : ℕ) : ∃ k ≥ j, ∃ n ≥ j, P n (A k) := by
    have ht : ∀ᶠ k in atTop, ∀ n ∈ Finset.range j, ¬ P n (A k) :=
      (eventually_all_finset _).mpr fun n _ ↦ not_frequently.mp (fun e ↦ h' ⟨n, e⟩)
    obtain ⟨k, hk, hn, hp⟩ :=
      ((eventually_ge_atTop j).and ((not_frequently.mp h).and ht)).exists
    obtain ⟨n, hnk⟩ := (hA k).resolve_right hn
    exact ⟨k, hk, n, le_of_not_gt fun e ↦ hp n (Finset.mem_range.mpr e) hnk, hnk⟩
  choose a ha hp using H
  exact .inr ⟨fun _ j ↦ A (a j), fun _ ↦ hp,
    fun x hx ↦ ⟨0, (tendsto_atTop_mono ha tendsto_id).eventually (hs x hx)⟩⟩

/-- In a δ space, if each finite set has an open neighbourhood satisfying
one of the conditions indexed by ℕ, then sets satisfying the respective
conditions can be chosen to cover the space. The conditions must hold for
the empty set and be determined by testing finite subsets. -/
theorem cover_of_finite_tests [TopologicalSpace X] (h : GerlitsNagyDelta X)
    (P : ℕ → Set X → Prop) (he : ∀ n, P n ∅)
    (hf : ∀ n S, P n S ↔ ∀ F : Finset X, (F : Set X) ⊆ S → P n F)
    (ho : ∀ F : Finset X, ∃ U : Set X, IsOpen U ∧ (F : Set X) ⊆ U ∧ ∃ n, P n U) :
    ∃ A : ℕ → Set X, (∀ n, P n (A n)) ∧ ⋃ n, A n = univ := by
  by_cases hu : ∃ n, P n univ
  · obtain ⟨n, hn⟩ := hu
    refine ⟨fun i ↦ if i = n then univ else ∅, fun i ↦ ?_, iUnion_eq_univ_iff.mpr ?_⟩
    · by_cases hi : i = n
      · simpa [hi] using hn
      simpa [hi] using he i
    exact fun x ↦ ⟨n, by simp⟩
  let U := {V : Set X | IsOpen V ∧ ∃ n, P n V}
  have hU : U ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset (fun _ hV ↦ hV.1) (fun e ↦ hu e.2) ?_
    intro F
    obtain ⟨V, hv, hF, hn⟩ := ho F
    exact ⟨V, ⟨hv, hn⟩, hF⟩
  apply Approximated.cover he
  refine (show (∃ n, P n univ) ∨ Approximated P univ from
    h U hU {S | (∃ n, P n S) ∨ Approximated P S} (fun _ hV ↦ Or.inl hV.2)
      (fun A hA ↦ stable hf A hA _ ?_)).resolve_left hu
  intro x hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  exact eventually_atTop.mpr ⟨n, fun k hk ↦ mem_iInter.mp hn ⟨k, hk⟩⟩

end TopologyByExample.SelectionPrinciples.GerlitsNagyDelta
