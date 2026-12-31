/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Tails
import Mathlib.Tactic

/-!
# Adherence at a rank of uncountable cofinality

An exact upper bound cannot be avoided on every tail. Combine the
obstructions by taking finitely many maxima at each coordinate. On the
resulting fixed tail, a countable subcover argument finds one prefix near
which the same simultaneous approximation is still possible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

namespace Scale

variable (s : Scale)

/-- Simultaneous lower bounds with a fixed upper bound on the tail. -/
def Reaches (A : Set s.Pt) (m : ℕ) (f : ℕ → Ordinal.{0}) (V : Set (s.Front m)) :=
  ∀ g : ℕ → Ordinal.{0}, (∀ n ≥ m, g n < f n) →
    ∃ y ∈ A, s.pre m y ∈ V ∧ y ∈ s.tail m g ∧ ∀ n ≥ m, (y.seq n).val ≤ f n

theorem reaches_front {A m f} (hr : s.Reaches A m f univ)
    (hh : ∀ n ≥ m, High (f n)) :
    ∃ p : s.Front m, ∀ V ∈ 𝓝 p, s.Reaches A m f V := by
  classical
  by_contra! h
  choose V hv hf using h
  have fail (p) : ∃ g : ℕ → Ordinal.{0}, (∀ n ≥ m, g n < f n) ∧
      ∀ y ∈ A, s.pre m y ∈ V p → y ∈ s.tail m g → ¬ ∀ n ≥ m, (y.seq n).val ≤ f n := by
    have h₀ := hf p
    unfold Reaches at h₀
    push Not at h₀
    simpa using h₀
  choose g hg he using fail
  obtain ⟨D, hd, hc⟩ := LindelofSpace.elim_nhds_subcover V hv
  have hn : D.Nonempty := by
    have hm : (fun i : Fin m ↦ s.last i) ∈ ⋃ p ∈ D, V p := by rw [hc]; trivial
    obtain ⟨p, hp, _⟩ := mem_iUnion₂.mp hm
    exact ⟨p, hp⟩
  obtain ⟨p, rfl⟩ := hd.exists_eq_range hn
  have bound (n) : ∃ b : Ordinal.{0}, m ≤ n → b < f n ∧ ∀ i, g (p i) n < b := by
    by_cases hmn : m ≤ n
    · obtain ⟨b, hb, hh'⟩ := (hh n hmn).2 (fun i ↦ g (p i) n) fun _ ↦ hg _ n hmn
      exact ⟨_, fun _ ↦ ⟨hb, hh'⟩⟩
    exact ⟨0, fun e ↦ (hmn e).elim⟩
  choose b hb using bound
  obtain ⟨y, hy, _, ht, hu⟩ := hr b fun n hn ↦ (hb n hn).1
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ :=
    mem_iUnion₂.mp (show s.pre m y ∈ ⋃ q ∈ range p, V q by rw [hc]; trivial)
  exact he (p i) y hy hi (fun n hn ↦ ((hb n hn).2 i).trans (ht n hn)) hu

theorem reaches_tail {δ : Ordinal.{0}} (hδ : δ < s.lam.ord) (hh : High δ)
    {A : Set s.Pt} (ha : ∀ β < δ, ∃ x ∈ A, β < x.rank ∧ x.rank < δ) :
    ∃ m, (∀ n ≥ m, High (s.f δ n)) ∧ s.Reaches A m (s.f δ) univ := by
  classical
  obtain ⟨k, hk⟩ := eventually_atTop.mp (s.high _ hδ hh)
  by_contra! hn
  have fail (i : ℕ) : ∃ g : ℕ → Ordinal.{0}, (∀ n ≥ max k i, g n < s.f δ n) ∧
      ¬ ∃ y ∈ A, y ∈ s.tail (max k i) g ∧ ∀ n ≥ max k i, (y.seq n).val ≤ s.f δ n := by
    specialize hn (max k i) (fun n h ↦ hk n ((le_max_left _ _).trans h))
    unfold Reaches at hn
    simpa only [not_forall, exists_prop, not_imp, mem_univ, true_and] using hn
  choose g hg he using fail
  let b (n : ℕ) := (Finset.range (n + 1)).sup fun i ↦ g i n
  have hb : ∀ᶠ n in atTop, b n < s.f δ n := by
    filter_upwards [eventually_ge_atTop k] with n hn'
    exact (Finset.sup_lt_iff (hk n hn').1).mpr fun i hi ↦
      hg i n (max_le hn' (Nat.le_of_lt_succ (Finset.mem_range.mp hi)))
  obtain ⟨β, hp, hv⟩ := s.exactBound _ hδ hh b hb
  obtain ⟨x, hx, h₁, h₂⟩ := ha _ hp
  have hxy : ∀ᶠ n in atTop, b n < (x.seq n).val ∧ (x.seq n).val ≤ s.f δ n := by
    filter_upwards [x.agrees, hv, s.strict _ _ h₁ x.lt, s.strict _ _ h₂ hδ] with n e u v w
    rw [e]
    exact ⟨u.trans v, w.le⟩
  obtain ⟨m, hm⟩ := eventually_atTop.mp hxy
  refine he m ⟨x, hx, fun n h ↦ ?_, fun n h ↦ (hm n ((le_max_right _ _).trans h)).2⟩
  have hmn := (le_max_right _ _).trans h
  exact (Finset.le_sup (f := fun i ↦ g i n)
    (Finset.mem_range.mpr (Nat.lt_succ_of_le hmn))).trans_lt (hm n hmn).1

theorem adherent {δ : Ordinal.{0}} (hδ : δ < s.lam.ord) (hh : High δ)
    {A : Set s.Pt} (ha : ∀ β < δ, ∃ x ∈ A, β < x.rank ∧ x.rank < δ) :
    ∃ x ∈ closure A, x.rank = δ := by
  obtain ⟨m, hm, hr⟩ := s.reaches_tail hδ hh ha
  obtain ⟨p, hp⟩ := s.reaches_front hr hm
  refine ⟨s.join m p δ hδ, s.closure_test (m := m) ?_ ?_, rfl⟩
  · intro n hn
    rw [s.join_tail hn]
    exact hm n hn
  intro V hv g hg
  rw [s.pre_join] at hv
  obtain ⟨y, hy, ht, hu, hw⟩ := hp V hv g (by
    intro n hn
    rw [← s.join_tail (p := p) (ha := hδ) hn]
    exact hg n hn)
  exact ⟨y, hy, ht, hu, fun n hn ↦ by rw [s.join_tail hn]; exact hw n hn⟩

end Scale

end TopologyByExample.OpenProblems.Resolved.NormalRanks
