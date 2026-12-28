/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LargeClimb
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Sequences of sets which are not separated by a ladder family

Every member of a ladder family depends on countably many coordinates, and for every countable set A
of indices there are only countably many ladders with infinitely many terms in A. Hence every
countable set of indices is contained in the first set of a tower of countable sets. If Uₙ are
nonempty sets of points each of which depends on countably many coordinates, then there is a set M
such that the union of the sets Uₙ for n ∈ M and the union for n ∉ M are near to each other with
respect to the whole family: choose points in the sets Uₙ, a subsequence along which the countably
many members with index in the tower converge, and put every other term of it in M.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set unitInterval Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

variable {Ω : Type} [LinearOrder Ω] {η : Ω → ℕ → Ω} {g : Ω → (Ω → I) → ℝ}

theorem LadderFam.mem_Icc (hg : LadderFam η g) (α : Ω) (x : Ω → I) : g α x ∈ Icc (0 : ℝ) 1 := by
  rcases hg α with h | ⟨f, ν, M, β, h⟩
  · rw [h]
    exact ⟨le_rfl, zero_le_one⟩
  · by_cases hx : ∃ n ∈ M, f n x ≠ 0
    · obtain ⟨n, hn, hnx⟩ := hx
      rw [h.value n hn x hnx]
      have h1 := (x (η α n)).property
      exact ⟨mul_nonneg (h.nonneg n x) (dir_nonneg h1.1 h1.2),
        (mul_le_of_le_one_right (h.nonneg n x) (dir_le_one h1.1 h1.2)).trans (h.le_one n x)⟩
    · push Not at hx
      rw [h.zero x hx]
      exact ⟨le_rfl, zero_le_one⟩

theorem LadderFam.fam_mem_Icc (hg : LadderFam η g) (i : Ω × Bool) (x : Ω → I) :
    Fam g i x ∈ Icc (0 : ℝ) 1 := by
  obtain ⟨α, t⟩ := i
  cases t
  · exact hg.mem_Icc α x
  · exact (x α).property

omit [LinearOrder Ω] in
/-- A uniformly continuous function depends on countably many coordinates if the members do. -/
theorem UCont.exists_countable {B : Set Ω} {f : (Ω → I) → ℝ} (hf : UCont g B f)
    (hB : ∀ i : Ω × Bool, i.1 ∈ B → ∃ Y : Set Ω, Y.Countable ∧ DependsOn (Fam g i) Y) :
    ∃ Y : Set Ω, Y.Countable ∧ DependsOn f Y := by
  classical
  have hB' (i : Ω × Bool) : ∃ Y : Set Ω, Y.Countable ∧ (i.1 ∈ B → DependsOn (Fam g i) Y) := by
    by_cases h : i.1 ∈ B
    · obtain ⟨Y, h1, h2⟩ := hB i h
      exact ⟨Y, h1, fun _ => h2⟩
    · exact ⟨∅, countable_empty, fun h' => (h h').elim⟩
  choose Y hY hYd using hB'
  choose H hH δ hδ hHδ using fun m : ℕ => hf (1 / ((m : ℝ) + 1)) Nat.one_div_pos_of_nat
  refine ⟨⋃ m, ⋃ i ∈ H m, Y i, countable_iUnion fun m => (H m).countable_toSet.biUnion
    fun i _ => hY i, fun x y hxy => ?_⟩
  by_contra hne
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt (abs_pos.mpr (sub_ne_zero.mpr hne))
  refine lt_asymm hm (hHδ m x y fun i hi => ?_)
  rw [hYd i (hH m i hi) fun b hb => hxy b (mem_iUnion.mpr ⟨m, mem_biUnion hi hb⟩), sub_self,
    abs_zero]
  exact hδ m

/-- Every member of a ladder family depends on countably many coordinates. -/
theorem LadderFam.exists_countable [WellFoundedLT Ω] (hg : LadderFam η g) (α : Ω) :
    ∃ Y : Set Ω, Y.Countable ∧ DependsOn (g α) Y := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    rcases hg α with h | ⟨f, ν, M, β, h⟩
    · exact ⟨∅, countable_empty, fun x y _ => by rw [h, h]⟩
    · choose Y hY hYd using fun n => (h.ucont n).exists_countable fun ⟨b, t⟩ hb => by
        cases t
        · exact ih b (lt_trans hb h.lt)
        · exact ⟨{b}, countable_singleton b, fun x y hxy => congrArg Subtype.val (hxy b rfl)⟩
      refine ⟨(⋃ n, Y n) ∪ range (η α), (countable_iUnion hY).union (countable_range _),
        fun x y hxy => ?_⟩
      have h1 (n : ℕ) : f n x = f n y :=
        hYd n fun b hb => hxy b (.inl (mem_iUnion.mpr ⟨n, hb⟩))
      by_cases hx : ∃ n ∈ M, f n x ≠ 0
      · obtain ⟨n, hn, hnx⟩ := hx
        rw [h.value n hn x hnx, h.value n hn y (h1 n ▸ hnx), h1, hxy _ (.inr ⟨n, rfl⟩)]
      · push Not at hx
        rw [h.zero x hx, h.zero y fun n hn => (h1 n).symm.trans (hx n hn)]

/-- Only countably many ladders have infinitely many terms in a given countable set. -/
theorem countable_hit [WellFoundedLT Ω] (η : Ω → ℕ → Ω) {A : Set Ω} (hA : A.Countable) :
    {α | Ladder α (η α) ∧ {n | η α n ∈ A}.Infinite}.Countable := by
  set T := {α | Ladder α (η α) ∧ {n | η α n ∈ A}.Infinite} with hT
  have key {α α' : Ω} (h' : α' ∈ T) (h : α < α') : ∃ a ∈ A, α ≤ a ∧ a < α' := by
    obtain ⟨m, hm⟩ := h'.1.cofinal α h
    obtain ⟨n, hn, hmn⟩ := h'.2.exists_gt m
    exact ⟨η α' n, hn, (hm.trans (h'.1.strictMono hmn)).le, h'.1.lt n⟩
  have h1 : (T ∩ {α | ∃ a ∈ A, α ≤ a}).Countable := by
    have hex (α : Ω) : ∃ b, (∃ a ∈ A, α ≤ a) → b ∈ A ∧ α ≤ b ∧ ∀ a ∈ A, α ≤ a → b ≤ a := by
      by_cases h : ∃ a ∈ A, α ≤ a
      · obtain ⟨b, hb, hb'⟩ := exists_minimal_of_wellFoundedLT (fun a => a ∈ A ∧ α ≤ a) h
        exact ⟨b, fun _ => ⟨hb.1, hb.2, fun a ha ha' =>
          (le_total b a).elim id fun h => hb' ⟨ha, ha'⟩ h⟩⟩
      · exact ⟨α, fun h' => (h h').elim⟩
    choose φ hφ using hex
    refine MapsTo.countable_of_injOn (f := φ) (t := A) (fun α hα => (hφ α hα.2).1) ?_ hA
    have hlt {α α' : Ω} (hα : α ∈ T ∩ {α | ∃ a ∈ A, α ≤ a})
        (hα' : α' ∈ T ∩ {α | ∃ a ∈ A, α ≤ a}) (h : α < α') : φ α < φ α' := by
      obtain ⟨a, ha, h2, h3⟩ := key hα'.1 h
      exact ((hφ α hα.2).2.2 a ha h2).trans_lt (h3.trans_le (hφ α' hα'.2).2.1)
    intro α hα α' hα' h
    rcases lt_trichotomy α α' with h2 | h2 | h2
    · exact ((hlt hα hα' h2).ne h).elim
    · exact h2
    · exact ((hlt hα' hα h2).ne h.symm).elim
  have h2 : (T ∩ {α | ¬ ∃ a ∈ A, α ≤ a}).Countable := by
    refine Subsingleton.countable fun α hα α' hα' => ?_
    rcases lt_trichotomy α α' with h2 | h2 | h2
    · obtain ⟨a, ha, h3, -⟩ := key hα'.1 h2
      exact (hα.2 ⟨a, ha, h3⟩).elim
    · exact h2
    · obtain ⟨a, ha, h3, -⟩ := key hα.1 h2
      exact (hα'.2 ⟨a, ha, h3⟩).elim
  refine (h1.union h2).mono fun α hα => ?_
  by_cases h : ∃ a ∈ A, α ≤ a
  · exact .inl ⟨hα, h⟩
  · exact .inr ⟨hα, h⟩

omit [LinearOrder Ω] in
/-- Every countable set of indices is contained in a countable set which is closed with respect to
the coordinates on which the members depend. -/
theorem exists_dep_countable (hg : ∀ α, ∃ Y : Set Ω, Y.Countable ∧ DependsOn (g α) Y) {C : Set Ω}
    (hC : C.Countable) : ∃ B : Set Ω, B.Countable ∧ C ⊆ B ∧ Dep g B := by
  choose Y hY hYd using hg
  let Z : ℕ → Set Ω := fun n => Nat.rec C (fun _ Z => Z ∪ ⋃ b ∈ Z, Y b) n
  have hZ (n : ℕ) : Z (n + 1) = Z n ∪ ⋃ b ∈ Z n, Y b := rfl
  have hZc (n : ℕ) : (Z n).Countable := by
    induction n with
    | zero => exact hC
    | succ n ih =>
      rw [hZ]
      exact ih.union (ih.biUnion fun b _ => hY b)
  refine ⟨⋃ n, Z n, countable_iUnion hZc, subset_iUnion Z 0, ?_⟩
  rintro ⟨b, t⟩ hb x y hxy
  cases t
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hb
    refine hYd b fun c hc => hxy c (mem_iUnion.mpr ⟨n + 1, ?_⟩)
    rw [hZ]
    exact .inr (mem_biUnion hn hc)
  · exact congrArg Subtype.val (hxy b hb)

variable [WellFoundedLT Ω]

/-- Every countable set of indices is contained in the first set of a tower of countable sets. -/
theorem LadderFam.exists_tower (hg : LadderFam η g) {C : Set Ω} (hC : C.Countable) :
    ∃ A, Tower η g A ∧ (∀ k, (A k).Countable) ∧ C ⊆ A 0 := by
  have h (C : Set Ω) : ∃ B : Set Ω, C.Countable → B.Countable ∧ C ⊆ B ∧ Dep g B := by
    by_cases hC : C.Countable
    · obtain ⟨B, hB⟩ := exists_dep_countable hg.exists_countable hC
      exact ⟨B, fun _ => hB⟩
    · exact ⟨∅, fun h => (hC h).elim⟩
  choose cl hcl using h
  let N : Set Ω → Set Ω := fun A => A ∪ {α | Ladder α (η α) ∧ {n | η α n ∈ A}.Infinite}
  let A : ℕ → Set Ω := fun k => Nat.rec (cl C) (fun _ A => cl (N A)) k
  have hN {A : Set Ω} (hA : A.Countable) : (N A).Countable := hA.union (countable_hit η hA)
  have hA (k : ℕ) : A (k + 1) = cl (N (A k)) := rfl
  have hAc (k : ℕ) : (A k).Countable := by
    induction k with
    | zero => exact (hcl C hC).1
    | succ k ih => exact (hcl _ (hN ih)).1
  refine ⟨A, ⟨monotone_nat_of_le_succ fun k => ?_, fun k => ?_, fun k α h1 h2 => ?_⟩, hAc,
    (hcl C hC).2.1⟩
  · rw [hA]
    exact subset_union_left.trans (hcl _ (hN (hAc k))).2.1
  · cases k with
    | zero => exact (hcl C hC).2.2
    | succ k => exact (hcl _ (hN (hAc k))).2.2
  · rw [hA]
    exact (hcl _ (hN (hAc k))).2.1 (.inr ⟨h1, h2⟩)

/-- The sets of a sequence can be divided into two parts whose unions are near to each other. -/
theorem LadderFam.exists_near (hg : LadderFam η g) {U : ℕ → Set (Ω → I)} (hU : ∀ n, (U n).Nonempty)
    (hUd : ∀ n, ∃ C : Set Ω, C.Countable ∧ SetDep C (U n)) :
    ∃ M : Set ℕ, Near g univ (⋃ n ∈ M, U n) (⋃ n ∈ Mᶜ, U n) := by
  choose C hC hCU using hUd
  choose u hu using hU
  obtain ⟨A, hA, hAc, hCA⟩ := hg.exists_tower (countable_iUnion hC)
  have hdep (M : Set ℕ) : SetDep (A 0) (⋃ n ∈ M, U n) := by
    intro x y hxy hx
    simp only [mem_iUnion] at hx ⊢
    obtain ⟨n, hn, hx⟩ := hx
    exact ⟨n, hn, hCU n x y (fun b hb => hxy b (hCA (mem_iUnion.mpr ⟨n, hb⟩))) hx⟩
  let S : Set (Ω × Bool) := {i | i.1 ∈ ⋃ k, A k}
  have hS : S.Countable := by
    have h1 : S ⊆ (⋃ k, A k) ×ˢ (univ : Set Bool) := fun i hi => ⟨hi, trivial⟩
    exact ((countable_iUnion hAc).prod countable_univ).mono h1
  have := hS.to_subtype
  let z : ℕ → S → ℝ := fun n i => Fam g i.val (u n)
  obtain ⟨L, -, φ, hφ, hL⟩ := (isCompact_univ_pi fun _ : S => isCompact_Icc
    (a := (0 : ℝ)) (b := 1)).tendsto_subseq (x := z) fun n i _ => hg.fam_mem_Icc i.val (u n)
  rw [tendsto_pi_nhds] at hL
  refine ⟨range fun k => φ (2 * k), hg.near hA (hdep _) (hdep _) fun H hH ε hε => ?_⟩
  have h1 : ∀ᶠ n in atTop, ∀ i ∈ H, ∀ hi : i ∈ S, |z (φ n) ⟨i, hi⟩ - L ⟨i, hi⟩| < ε / 2 := by
    refine (Finset.eventually_all H).mpr fun i hi => ?_
    have h2 := (Metric.tendsto_nhds.mp (hL ⟨i, hH i hi⟩)) (ε / 2) (half_pos hε)
    exact h2.mono fun n hn _ => hn
  obtain ⟨N, hN⟩ := eventually_atTop.mp h1
  have hodd : φ (2 * N + 1) ∈ (range fun k => φ (2 * k))ᶜ := by
    rintro ⟨k, hk⟩
    have := hφ.injective hk
    lia
  refine ⟨u (φ (2 * N)), mem_biUnion ⟨N, rfl⟩ (hu _), u (φ (2 * N + 1)),
    mem_biUnion hodd (hu _), fun i hi => ?_⟩
  have h2 := hN (2 * N) (by lia) i hi (hH i hi)
  have h3 := hN (2 * N + 1) (by lia) i hi (hH i hi)
  change |Fam g i (u (φ (2 * N))) - L ⟨i, _⟩| < _ at h2
  change |Fam g i (u (φ (2 * N + 1))) - L ⟨i, _⟩| < _ at h3
  rw [abs_lt] at h2 h3 ⊢
  constructor <;> linarith [h2.1, h2.2, h3.1, h3.2]

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
