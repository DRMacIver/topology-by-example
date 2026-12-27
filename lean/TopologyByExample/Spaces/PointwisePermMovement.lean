/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermCentralizer
public import TopologyByExample.Spaces.PointwisePermTests
public import Mathlib.Data.Set.Card

/-!
# Forcing a point to move on a bounded support level

Near a permutation moving x, finitely many noncommutation conditions
force every nearby permutation with bounded support to move x. These
conditions use only the complements of centralizers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

/-- Permutations moving at most n points. -/
def level (n : ℕ) := {g : d.Space | (moved (d.act g)).encard ≤ n}

/-- Permutations moving exactly n points. -/
def exactLevel (n : ℕ) := {g : d.Space | (moved (d.act g)).encard = n}

variable {X : Type*} [TopologicalSpace X] {f : X → d.Space}

theorem force_move (ho : ∀ s, s * s = 1 → IsOpen (f ⁻¹' (d.central s)ᶜ)) (n : ℕ)
    {a : X} {x : d.I} (hx : x ∈ moved (d.act (f a))) :
    ∀ᶠ b in 𝓝 a, f b ∈ d.level n → x ∈ moved (d.act (f b)) := by
  classical
  obtain ⟨F, hs, hf⟩ := ((finite_singleton (d.act (f a) x)).insert x).infinite_compl
    |>.exists_subset_card_eq (n + 1)
  have h : ∀ᶠ b in 𝓝 a, ∀ y ∈ (F : Set d.I), f b ∉ d.central (d.transposition x y) := by
    apply F.finite_toSet.eventually_all.mpr
    intro y hy
    refine (ho _ (d.swap_square _ _)).mem_nhds ?_
    intro he
    have hxy : x ≠ y := fun h ↦ hs hy (Or.inl h.symm)
    have hay : d.act (f a) x ≠ y := fun h ↦ hs hy (Or.inr h.symm)
    exact swap_detects hx hay hxy (congrArg d.act he)
  filter_upwards [h] with b hb hg
  by_contra hn
  have hm : (F : Set d.I) ⊆ moved (d.act (f b)) := by
    intro y hy
    by_contra hny
    exact hb y hy (mul_inv_eq_iff_eq_mul.mp (by
      rw [d.conjugate_swap, show d.act (f b) x = x from not_not.mp hn,
        show d.act (f b) y = y from not_not.mp hny]))
  have hle : (F : Set d.I).encard ≤ n := (encard_mono hm).trans hg
  rw [encard_coe_eq_coe_finsetCard, ENat.natCast_le_natCast, hf] at hle
  exact Nat.not_succ_le_self _ hle

theorem force_set (ho : ∀ s, s * s = 1 → IsOpen (f ⁻¹' (d.central s)ᶜ)) (n : ℕ)
    {a : X} {S : Set d.I} (hs : S.Finite) (h : S ⊆ moved (d.act (f a))) :
    ∀ᶠ b in 𝓝 a, f b ∈ d.level n → S ⊆ moved (d.act (f b)) := by
  have hm := hs.eventually_all.mpr (fun x hx ↦ d.force_move ho n (h hx))
  exact hm.mono fun _ h' hn x hx ↦ h' x hx hn

theorem level_closed (ho : ∀ s, s * s = 1 → IsOpen (f ⁻¹' (d.central s)ᶜ)) (n : ℕ) :
    IsClosed (f ⁻¹' d.level n) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  intro a ha
  have h : n < (moved (d.act (f a))).encard := lt_of_not_ge ha
  obtain ⟨S, hs, he⟩ := exists_subset_encard_eq
    (show ((n + 1 : ℕ) : ENat) ≤ (moved (d.act (f a))).encard by
      rw [Nat.cast_succ]
      exact Order.add_one_le_of_lt h)
  filter_upwards [d.force_set ho n (finite_of_encard_eq_coe he) hs] with b hb h'
  have hle : S.encard ≤ n := (encard_mono (hb h')).trans h'
  rw [he, ENat.natCast_le_natCast] at hle
  exact Nat.not_succ_le_self _ hle

end Data

end TopologyByExample.PointwisePerm
