/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.EfimovRelevant
public import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Order.Filter.Cofinite

/-!
# Continuing a coherent sequence by one stage

Suppose that a sequence `S` converges to the point at infinity at stage `α` of a coherent sequence
of simple extensions, and that every family of functions from `ℕ` to `ℕ` indexed by the stages
before `α` is eventually bounded by one function. Following Dow and Shelah (*An Efimov space from
Martin's Axiom*), one chooses compact open neighbourhoods of infinitely many points of `S` which
converge to the point at infinity. The union of every second of them is a cut that splits `S` into
two infinite parts and satisfies the requirements for the next stage.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.CoherentEfimov

variable {Ω : Type*} [LinearOrder Ω] [WellFoundedLT Ω] {p : Ω → Stage Ω} {α : Ω} {S : Set Ω}

/-- The partition required at a stage with a σ-compact space exists. -/
theorem exists_num (hg : ∀ γ < α, Good p γ) (hα : Sig p α) : ∃ f : Ω → ℕ,
    ∀ m, Nice p α {ρ | InC p α ρ ∧ ρ < α} {x | x < α ∧ f x = m} := by
  classical
  obtain ⟨C, hC, hCα, hCx⟩ := hα
  have h1 : ∀ β < α, ∃ W, e p β ⊆ W ∧ Nice p α {ρ | InC p α ρ ∧ ρ < α} W := fun β hβ ↦
    exists_nice_superset hg (fun σ hσ ↦ hσ.1) (fun σ hσ ↦ (hg σ hσ.2).num hσ.1.1) hβ
  obtain ⟨V, hV, hVx⟩ : ∃ V : ℕ → Set Ω, (∀ i, Nice p α {ρ | InC p α ρ ∧ ρ < α} (V i)) ∧
      ∀ x < α, ∃ i, x ∈ V i := by
    rcases C.eq_empty_or_nonempty with rfl | hne
    · exact ⟨fun _ ↦ ∅, fun _ ↦ Nice.empty, fun x hx ↦ by simpa using hCx x hx⟩
    · obtain ⟨g, rfl⟩ := hC.exists_eq_range hne
      choose V hV hVn using fun i ↦ h1 (g i) (hCα _ (mem_range_self i))
      refine ⟨V, hVn, fun x hx ↦ ?_⟩
      obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hCx x hx
      exact ⟨i, hV i hi⟩
  refine ⟨fun x ↦ if h : ∃ i, x ∈ V i then Nat.find h else 0, fun m ↦ ?_⟩
  refine (congrArg (Nice p α _) ?_).mp ((hV m).diff (Nice.exists_lt hV m))
  ext x
  simp only [Set.mem_sdiff, mem_ofPred_eq, not_exists, not_and]
  constructor
  · rintro ⟨h1, h2⟩
    have h3 : ∃ i, x ∈ V i := ⟨m, h1⟩
    refine ⟨(hV m).bdd.lt hg h1, ?_⟩
    rw [dite_eq_left h3]
    exact (Nat.find_eq_iff h3).mpr ⟨h1, h2⟩
  · rintro ⟨h1, h2⟩
    have h3 := hVx x h1
    rw [dite_eq_left h3] at h2
    exact (Nat.find_eq_iff h3).mp h2

/-- The requirements on the cut and the bound of stage `α`, for a given partition. -/
structure IsCut (p : Ω → Stage Ω) (α : Ω) (U : Set Ω) (τ : Ω) : Prop where
  /-- The cut consists of earlier points. -/
  sub : ∀ x ∈ U, x < α
  /-- The cut is clopen in the space of earlier points. -/
  resp : ∀ β < α, Respects p U β
  /-- The cut is σ-compact. -/
  cover : ∃ C : Set Ω, C.Countable ∧ (∀ β ∈ C, β < α) ∧ ∀ x ∈ U, ∃ β ∈ C, x ∈ e p β
  /-- The bound is one of the relevant stages. -/
  level_mem : InC p α τ
  /-- The bound bounds the part of the cut in relevant stages. -/
  level : ∀ σ, InC p α σ → ∀ x ∈ U, x < σ → x < τ
  /-- The cut is saturated. -/
  sat : Sat p {σ | InC p α σ} U

omit [WellFoundedLT Ω] in
/-- The empty cut is allowed at a stage with a σ-compact space. -/
theorem IsCut.empty (h : Sig p α) : IsCut p α ∅ α where
  sub _ h := h.elim
  resp _ _ := ⟨∅, by simp, by simp⟩
  cover := ⟨∅, countable_empty, by simp, by simp⟩
  level_mem := ⟨h, le_rfl, fun _ h1 h2 ↦ absurd h1 h2.not_ge⟩
  level _ _ _ h := h.elim
  sat _ _ _ _ _ h := h.elim

/-- A convergent sequence can be split into two infinite parts by an admissible cut. -/
theorem exists_isCut (hg : ∀ γ < α, Good p γ) (hn : Sig p α → Num p α) (hS : Conv p α S)
    (hb : ∀ F : Iio α → ℕ → ℕ, ∃ g : ℕ → ℕ, ∀ β, ∀ᶠ n in atTop, F β n ≤ g n) :
    ∃ U τ, IsCut p α U τ ∧ (S ∩ U).Infinite ∧ (S \ U).Infinite := by
  classical
  obtain ⟨τ, hτ, S', hS'S, hS', hloc⟩ := hS.exists_local hg hn
  choose! c hc hcanti hcW using hloc
  -- a sequence of points with few incidences
  obtain ⟨x, hxS, hx⟩ := exists_seq_of_forall_finset_exists (· ∈ S') (fun y z ↦ z ∉ c y 0)
    fun F hF ↦ by
      have hfin : (S' ∩ ⋃ y ∈ F, c y 0).Finite := by
        rw [inter_iUnion₂]
        exact Set.Finite.biUnion F.finite_toSet fun y hy ↦
          (hS.finite_inter ((hc y (hF y hy) 0).2.1.bdd)).subset
            (inter_subset_inter_left _ hS'S)
      obtain ⟨z, hz, hzF⟩ := (hS'.sdiff hfin).nonempty
      exact ⟨z, hz, fun y hy hzy ↦ hzF ⟨hz, mem_iUnion₂.mpr ⟨y, hy, hzy⟩⟩⟩
  have hxself : ∀ n k, x n ∈ c (x n) k := fun n k ↦ (hc (x n) (hxS n) k).1
  have hxinj : Function.Injective x := by
    intro m n hmn
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact hx m n h (hmn ▸ hxself m 0)
    · exact hx n m h (hmn ▸ hxself n 0)
  -- the functions to be bounded
  have hW : ∀ β : Iio α, ∃ W, e p β ⊆ W ∧ Nice p α {σ | InC p α σ} W := fun β ↦
    exists_nice_superset hg (fun σ hσ ↦ hσ) (fun σ hσ ↦ by
      rcases hσ.2.1.eq_or_lt with rfl | h
      · exact hn hσ.1
      · exact (hg σ h).num hσ.1) β.property
  choose W hWe hWn using hW
  have hF : ∀ (β : Iio α) n, ∃ k, x n ∉ W β → Disjoint (c (x n) k) (W β) := by
    intro β n
    by_cases h : x n ∈ W β
    · exact ⟨0, fun h' ↦ absurd h h'⟩
    · exact (hcW (x n) (hxS n) (W β) (hWn β) h).imp fun k hk _ ↦ hk
  choose F hF using hF
  obtain ⟨g, hg'⟩ := hb F
  have hG : ∀ n, ∃ k, ∀ m < n, Disjoint (c (x n) k) (c (x m) 0) := by
    intro n
    have h1 : ∀ m, ∃ k, m < n → Disjoint (c (x n) k) (c (x m) 0) := by
      intro m
      by_cases h : m < n
      · exact (hcW (x n) (hxS n) _ (hc (x m) (hxS m) 0).2.1 (hx m n h)).imp fun k hk _ ↦ hk
      · exact ⟨0, fun h' ↦ absurd h' h⟩
    choose k hk using h1
    refine ⟨(Finset.range n).sup k, fun m hm ↦ (hk m hm).mono_left
      (hcanti (x n) (hxS n) (Finset.le_sup (Finset.mem_range.mpr hm)))⟩
  choose G hG using hG
  let b : ℕ → Set Ω := fun n ↦ c (x n) (max (g n) (G n))
  have hbn : ∀ n, Nice p α {σ | InC p α σ} (b n) := fun n ↦ (hc (x n) (hxS n) _).2.1
  have hbe : ∀ β < α, ∀ᶠ n in atTop, Disjoint (b n) (e p β) := by
    intro β hβ
    have h1 : ∀ᶠ n in atTop, x n ∉ W ⟨β, hβ⟩ := by
      have h2 : {n | x n ∈ W ⟨β, hβ⟩}.Finite :=
        ((hS.finite_inter (hWn ⟨β, hβ⟩).bdd).preimage hxinj.injOn).subset
          fun n hn ↦ ⟨hS'S (hxS n), hn⟩
      rw [← Nat.cofinite_eq_atTop]
      exact h2.compl_mem_cofinite
    filter_upwards [h1, hg' ⟨β, hβ⟩] with n h2 h3
    exact (hF ⟨β, hβ⟩ n h2).mono
      (hcanti (x n) (hxS n) (h3.trans (le_max_left _ _))) (hWe ⟨β, hβ⟩)
  have hbx : ∀ m n, m ≠ n → x m ∉ b n := by
    intro m n hmn h
    rcases lt_or_gt_of_ne hmn with h1 | h1
    · exact disjoint_left.mp (hG n m h1)
        (hcanti (x n) (hxS n) (le_max_right _ _) h) (hxself m 0)
    · exact hx n m h1 (hcanti (x n) (hxS n) (Nat.zero_le _) h)
  refine ⟨⋃ n, b (2 * n), τ, ⟨?_, ?_, ?_, hτ, ?_, ?_⟩, ?_, ?_⟩
  · intro y hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    exact (hbn _).bdd.lt hg hn
  · intro β hβ
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hbe β hβ)
    refine ((Nice.exists_lt (fun n ↦ hbn (2 * n)) N).resp β).congr fun y hy ↦ ?_
    refine ⟨fun ⟨n, _, hn⟩ ↦ mem_iUnion.mpr ⟨n, hn⟩, fun h ↦ ?_⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    refine ⟨n, ?_, hn⟩
    by_contra! h1
    exact disjoint_left.mp (hN (2 * n) (by omega)) hn hy
  · choose E hEα hE using fun n ↦ (hbn (2 * n)).bdd
    refine ⟨⋃ n, (E n : Set Ω), countable_iUnion fun n ↦ (E n).countable_toSet,
      fun β hβ ↦ ?_, fun y hy ↦ ?_⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.mp hβ
      exact hEα n β hn
    · obtain ⟨n, hn⟩ := mem_iUnion.mp hy
      obtain ⟨β, hβ, hyβ⟩ := hE n y hn
      exact ⟨β, mem_iUnion.mpr ⟨n, hβ⟩, hyβ⟩
  · intro σ hσ y hy hyσ
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    exact (hc _ (hxS _) _).2.2 σ hσ y hn hyσ
  · intro σ hσ y z hyz hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨n, (hbn _).sat σ hσ y z hyz hn⟩
  · exact infinite_of_injective_forall_mem (f := fun n ↦ x (2 * n))
      (hxinj.comp fun m n (h : 2 * m = 2 * n) ↦ by omega)
      fun n ↦ ⟨hS'S (hxS _), mem_iUnion.mpr ⟨n, hxself _ _⟩⟩
  · refine infinite_of_injective_forall_mem (f := fun n ↦ x (2 * n + 1))
      (hxinj.comp fun m n (h : 2 * m + 1 = 2 * n + 1) ↦ by omega) fun n ↦ ⟨hS'S (hxS _), fun h ↦ ?_⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp h
    exact hbx _ _ (by omega) hm

end TopologyByExample.OpenProblems.Resolved.CoherentEfimov
