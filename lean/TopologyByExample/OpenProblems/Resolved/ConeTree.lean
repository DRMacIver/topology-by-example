/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import TopologyByExample.OpenProblems.Resolved.ConeSystem

/-!
# Countable cone systems with a given largest rank

For every countable ordinal `β` there is a countable cone system whose largest rank is `β + 1`. Its
points are the nodes of a well-founded tree of finite sequences of natural numbers, and the cone of
a node consists of its extensions. The ranks of the immediate successors of a node of rank `ε + 1`
converge to `ε`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.ConeSystem

namespace Tree

/-- The ranks of the immediate successors. -/
private theorem exists_ranks (l : Ordinal.{0}) : ∃ c : ℕ → Ordinal.{0},
    ∀ ε, l = ε + 1 → l < Ordinal.omega 1 →
      (∀ n, c n ≤ ε ∧ (c n = 0 ∨ ∃ σ, c n = σ + 1)) ∧ ∀ γ < ε, {n | c n ≤ γ}.Finite := by
  by_cases h : ∃ ε, l = ε + 1 ∧ l < Ordinal.omega 1
  swap
  · exact ⟨fun _ ↦ 0, fun ε h1 h2 ↦ (h ⟨ε, h1, h2⟩).elim⟩
  obtain ⟨ε, rfl, hω⟩ := h
  suffices h : ∃ c : ℕ → Ordinal.{0}, (∀ n, c n ≤ ε ∧ (c n = 0 ∨ ∃ σ, c n = σ + 1)) ∧
      ∀ γ < ε, {n | c n ≤ γ}.Finite by
    obtain ⟨c, hc⟩ := h
    refine ⟨c, fun ε' h1 _ ↦ ?_⟩
    obtain rfl : ε = ε' := Order.succ_injective h1
    exact hc
  by_cases hlim : ∀ σ < ε, σ + 1 < ε
  · by_cases h0 : ε = 0
    · subst h0
      exact ⟨fun _ ↦ 0, fun _ ↦ ⟨le_rfl, Or.inl rfl⟩, fun γ hγ ↦ (not_lt_bot hγ).elim⟩
    have hcount : (Iio ε).Countable :=
      Cardinal.countable_Iio_of_lt_omega_one ((Order.lt_succ ε).trans hω)
    obtain ⟨g, hg⟩ := hcount.exists_eq_range ⟨0, bot_lt_iff_ne_bot.2 h0⟩
    have hgε (n : ℕ) : g n < ε := hg.symm.subset (mem_range_self n)
    let c (n : ℕ) : Ordinal.{0} := (Finset.range (n + 1)).sup g + 1
    have hsup (n : ℕ) : (Finset.range (n + 1)).sup g < ε :=
      (Finset.sup_lt_iff (bot_lt_iff_ne_bot.2 h0)).2 fun i _ ↦ hgε i
    refine ⟨c, fun n ↦ ⟨(hlim _ (hsup n)).le, Or.inr ⟨_, rfl⟩⟩, fun γ hγ ↦ ?_⟩
    obtain ⟨i, rfl⟩ := hg.subset hγ
    refine (finite_Iio i).subset fun n hn ↦ mem_Iio.2 (not_le.1 fun hin ↦ ?_)
    exact not_lt.2 hn (Order.lt_succ_of_le (Finset.le_sup (f := g) (Finset.mem_range.2
      (Nat.lt_succ_of_le hin))))
  · push Not at hlim
    obtain ⟨σ, hσ, hle⟩ := hlim
    have hεσ : ε = σ + 1 := le_antisymm hle (Order.succ_le_of_lt hσ)
    exact ⟨fun _ ↦ ε, fun _ ↦ ⟨le_rfl, Or.inr ⟨σ, hεσ⟩⟩, fun γ hγ ↦
      finite_empty.subset fun n hn ↦ (not_lt.2 (show ε ≤ γ from hn) hγ).elim⟩

/-- The rank of a node of the tree with the root of rank `α`. -/
private noncomputable def rk (α : Ordinal.{0}) : List ℕ → Ordinal.{0}
  | [] => α
  | n :: l => (exists_ranks (rk α l)).choose n

/-- The sequences whose proper initial segments have positive rank. -/
private def Node (α : Ordinal.{0}) : List ℕ → Prop
  | [] => True
  | _ :: l => Node α l ∧ rk α l ≠ 0

variable {β : Ordinal.{0}}

private theorem rank_aux (hβ : β < Ordinal.omega 1) {l : List ℕ} (hl : Node (β + 1) l) :
    rk (β + 1) l < Ordinal.omega 1 ∧ (rk (β + 1) l = 0 ∨ ∃ σ, rk (β + 1) l = σ + 1) := by
  induction l with
  | nil => exact ⟨(Cardinal.isSuccLimit_omega 1).succ_lt hβ, Or.inr ⟨β, rfl⟩⟩
  | cons n l ih =>
    obtain ⟨h1, h2⟩ := ih hl.1
    obtain ⟨ε, hε⟩ := h2.resolve_left hl.2
    obtain ⟨h3, -⟩ := (exists_ranks (rk (β + 1) l)).choose_spec ε hε h1
    exact ⟨((h3 n).1.trans_lt (Order.lt_succ ε)).trans (hε.symm.trans_lt h1), (h3 n).2⟩

private theorem rank_cons_lt (hβ : β < Ordinal.omega 1) {n : ℕ} {l : List ℕ}
    (hl : Node (β + 1) (n :: l)) : rk (β + 1) (n :: l) < rk (β + 1) l := by
  obtain ⟨h1, h2⟩ := rank_aux hβ hl.1
  obtain ⟨ε, hε⟩ := h2.resolve_left hl.2
  obtain ⟨h3, -⟩ := (exists_ranks (rk (β + 1) l)).choose_spec ε hε h1
  exact ((h3 n).1.trans_lt (Order.lt_succ ε)).trans_eq hε.symm

private theorem rank_lt (hβ : β < Ordinal.omega 1) {m l : List ℕ} (hm : Node (β + 1) m)
    (h : l <:+ m) (hne : m ≠ l) : rk (β + 1) m < rk (β + 1) l := by
  induction m with
  | nil => exact (hne (List.suffix_nil.1 h).symm).elim
  | cons n m ih =>
    rcases List.suffix_cons_iff.1 h with h | h
    · exact (hne h.symm).elim
    · have h1 := rank_cons_lt hβ hm
      by_cases h2 : m = l
      · exact h2 ▸ h1
      · exact h1.trans (ih hm.1 h h2)

/-- For every countable ordinal `β` there is a countable cone system with the largest rank
`β + 1`. -/
theorem exists_cones (hβ : β < Ordinal.omega 1) : ∃ (T : Type) (_ : Countable T)
    (B : T → T → Prop) (ρ : T → Ordinal.{0}) (t : T),
      Cones univ B ρ ∧ ρ t = β + 1 ∧ ∀ a, B a t := by
  let T : Type := {l : List ℕ // Node (β + 1) l}
  let B : T → T → Prop := fun m l ↦ l.val <:+ m.val
  let ρ : T → Ordinal.{0} := fun l ↦ rk (β + 1) l.val
  have hlt {p y : T} (hyp : B y p) (hne : y ≠ p) : ρ y < ρ p :=
    rank_lt hβ y.property hyp fun h ↦ hne (Subtype.ext h)
  refine ⟨T, inferInstance, B, ρ, ⟨[], trivial⟩, ?_, rfl, fun a ↦ List.nil_suffix⟩
  constructor
  · exact fun p _ ↦ List.suffix_refl _
  · exact fun p _ y _ hyp hne ↦ hlt hyp hne
  · intro p _ q _ hpq
    by_cases hqp : B q p
    · refine ⟨{q}, finite_singleton q, subset_univ _, ?_, fun y _ hy ↦ ⟨q, rfl, hy.2⟩⟩
      rintro _ rfl
      exact hlt hqp fun h ↦ hpq (h ▸ List.suffix_refl _)
    · refine (cov_empty _).mono fun y _ hy ↦ ?_
      rcases List.suffix_or_suffix_of_suffix hy.1 hy.2 with h | h
      exacts [(hqp h).elim, (hpq h).elim]
  · exact fun p _ q _ hpq ↦ (cov_empty _).mono fun y _ hy ↦ (hy.2 (hpq.trans hy.1)).elim
  · rintro ⟨l, hl⟩ -
    obtain ⟨h1, h2⟩ := rank_aux hβ hl
    refine h2.imp id fun ⟨ε, hε⟩ ↦ ?_
    have h0 : rk (β + 1) l ≠ 0 := by
      rw [hε]
      exact Order.succ_ne_bot ε
    let s (n : ℕ) : T := ⟨n :: l, hl, h0⟩
    have hs : Function.Injective s := fun m n h ↦ (List.cons.inj (congrArg Subtype.val h)).1
    obtain ⟨h3, h4⟩ := (exists_ranks (rk (β + 1) l)).choose_spec ε hε h1
    refine ⟨ε, range s, hε, subset_univ _, ?_, infinite_range_of_injective hs, ?_, fun γ hγ ↦ ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact List.suffix_cons n l
    · rintro _ ⟨n, rfl⟩
      exact (h3 n).1
    · refine ((h4 γ hγ).image s).subset ?_
      rintro _ ⟨⟨n, rfl⟩, hn⟩
      exact ⟨n, hn, rfl⟩
  · refine ⟨⟨[], trivial⟩, trivial, ?_, fun a _ ↦ List.nil_suffix⟩
    exact (bot_le (a := β)).trans_lt (Order.lt_succ β)

end Tree

end TopologyByExample.OpenProblems.Resolved.ConeSystem

end
