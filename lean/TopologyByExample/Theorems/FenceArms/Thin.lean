/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FenceArms.Ideal
public import Mathlib.Data.Set.Countable

/-!
# Every infinite set admits an infinite subset in the ideal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting Lean arguments supplied to the project.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.FenceArms

noncomputable section

variable {I : Type*} {𝒰 : Ultrafilter ℕ}

local notation "A" => (I × ℕ)

/-- In infinitely many arms use increasing cutoffs. In one arm, use
alternate blocks around a sequence with gaps tending to infinity. -/
theorem sparse (h𝒰 : (𝒰 : Filter ℕ) ≤ cofinite) (B : Set A) (hb : B.Infinite) :
    ∃ D ⊆ B, D.Infinite ∧ Small 𝒰 D := by
  classical
  by_cases hp : (Prod.fst '' B).Infinite
  · let j : ℕ → I := Subtype.val ∘ hp.natEmbedding _
    have inj : Function.Injective j := Subtype.val_injective.comp (hp.natEmbedding _).injective
    have ex (n : ℕ) : ∃ m, (j n, m) ∈ B := by
      have hm : j n ∈ Prod.fst '' B := (hp.natEmbedding _ n).property
      obtain ⟨a, ha, he⟩ := hm
      exact ⟨a.2, by rw [← he]; exact ha⟩
    choose f hf using ex
    let g (n : ℕ) : A := (j n, f n)
    have hi : Function.Injective g := fun _ _ h ↦ inj (congrArg Prod.fst h)
    let C := {a : A | ∀ n, a.1 = j n → f n + n < a.2}
    refine ⟨range g, range_subset_iff.mpr hf, infinite_range_of_injective hi, C, ?_, ?_⟩
    · intro i
      by_cases h : ∃ n, i = j n
      · obtain ⟨n, rfl⟩ := h
        refine mem_of_superset (h𝒰 (finite_Iic (f n + n)).compl_mem_cofinite)
          fun m hm k hk ↦ ?_
        rw [← inj hk]
        exact lt_of_not_ge hm
      exact mem_of_superset (show Set.univ ∈ 𝒰 from univ_mem)
        fun _ _ k hk ↦ (h ⟨k, hk⟩).elim
    · intro r
      refine ((finite_Iio r).image g).subset ?_
      rintro _ ⟨⟨n, rfl⟩, b, hb, hn⟩
      have h1 : f n + n < b.2 := hb n hn.1.symm
      have h2 : b.2 ≤ f n + r := hn.2.2
      exact ⟨n, mem_Iio.mpr (by omega), rfl⟩
  have ex : ∃ i : I, {n | (i, n) ∈ B}.Infinite := by
    by_contra! h
    apply hb
    have hfin : (Prod.fst '' B).Finite := not_infinite.mp hp
    refine (hfin.biUnion fun i _ ↦ (h i).image (Prod.mk i)).subset ?_
    exact fun a ha ↦ mem_iUnion₂.mpr ⟨a.1, mem_image_of_mem _ ha, a.2, ha, rfl⟩
  obtain ⟨i, hi⟩ := ex
  have next (k : ℕ) : ∃ n, (i, n) ∈ B ∧ k < n := by
    obtain ⟨n, hn, h⟩ := hi.exists_notMem_finite (finite_Iic k)
    exact ⟨n, hn, lt_of_not_ge h⟩
  choose f hf hgt using next
  let g : ℕ → ℕ := Nat.rec (f 0) fun n v ↦ f (v + n+n + 1)
  have grow (n : ℕ) : g n + n+n + 1 < g (n + 1) := hgt _
  have mem (n : ℕ) : (i, g n) ∈ B := by
    cases n <;> exact hf _
  have sep (n m : ℕ) (h : n < m) : g n + n+m < g m := by
    induction m, h using Nat.le_induction with
    | base => have := grow n; omega
    | succ m _ ih => have := grow m; omega
  let ballU (e : ℕ) := {m : ℕ | ∃ n, g (2 * n + e) ≤ m + n ∧ m ≤ g (2 * n + e) + n}
  have miss : ∃ e, ballU e ∉ 𝒰 := by
    by_contra! h
    obtain ⟨m, ⟨n, hn, hn'⟩, k, hk, hk'⟩ := Ultrafilter.nonempty_of_mem (inter_mem (h 0) (h 1))
    by_cases hle : n ≤ k
    · have := sep (2 * n + 0) (2 * k + 1) (by omega)
      omega
    · have := sep (2 * k + 1) (2 * n + 0) (by omega)
      omega
  obtain ⟨e, he⟩ := miss
  let a (n : ℕ) : A := (i, g (2 * n + e))
  have inj : Function.Injective a := by
    apply Function.Injective.of_lt_imp_ne
    intro n m h eq
    have h1 := sep (2 * n + e) (2 * m + e) (by omega)
    have h2 : g (2 * n + e) = g (2 * m + e) := congrArg Prod.snd eq
    omega
  let C := {b : A | b.2 ∉ ballU e}
  refine ⟨range a, range_subset_iff.mpr (fun n ↦ mem _), infinite_range_of_injective inj,
    C, fun _ ↦ Ultrafilter.compl_mem_iff_notMem.mpr he, fun r ↦ ((finite_Iio r).image a).subset ?_⟩
  rintro _ ⟨⟨n, rfl⟩, b, hb, hn⟩
  refine ⟨n, mem_Iio.mpr (lt_of_not_ge fun h ↦ hb ⟨n, ?_, ?_⟩), rfl⟩
  · exact hn.2.1.trans (Nat.add_le_add_left h _)
  · exact hn.2.2.trans (Nat.add_le_add_left h _)

end

end TopologyByExample.FenceArms
