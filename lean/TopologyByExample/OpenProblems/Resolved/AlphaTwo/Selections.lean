/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions

/-!
# Single selections of convergent sequences

At a point of a T₁ space the family and sequence formulations of
α₂ agree. To pass from a family selection to a convergent sequence,
remove more and more of a fixed enumeration of all terms from each
successive row. Each value can then be chosen only finitely often.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.AlphaTwo

variable {Y : Type} [TopologicalSpace Y]

/-- A family converges to a point outside it, in the sense of cofinite membership. -/
def Converging (y : Y) (A : Set Y) : Prop :=
  A.Countable ∧ A.Infinite ∧ y ∉ A ∧ ∀ U, IsOpen U → y ∈ U → (A \ U).Finite

/-- Single selections preserving convergence of countably infinite families. -/
def Select (y : Y) : Prop :=
  ∀ A : ℕ → Set Y, (∀ n, Converging y (A n)) →
    ∃ u : ℕ → Y, (∀ n, u n ∈ A n) ∧ Converging y (range u)

/-- Every array of sequences with the same limit admits a diagonal with that limit. -/
def SequenceSelect (y : Y) : Prop :=
  ∀ f : ℕ → ℕ → Y, (∀ n, Tendsto (f n) atTop (𝓝 y)) →
    ∃ k : ℕ → ℕ, Tendsto (fun n ↦ f n (k n)) atTop (𝓝 y)

variable [T1Space Y] {y : Y}

private theorem converging_range {u : ℕ → Y} (ht : Tendsto u atTop (𝓝 y))
    (hne : ∀ n, u n ≠ y) : Converging y (range u) := by
  have hmiss : y ∉ range u := by
    rintro ⟨n, hn⟩
    exact hne n hn
  refine ⟨countable_range _, ?_, hmiss, fun U ho hy ↦ ?_⟩
  · intro hf
    exact hmiss (hf.isClosed.mem_of_tendsto ht (.of_forall fun n ↦ mem_range_self n))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ht (ho.mem_nhds hy))
  apply ((finite_Iio N).image u).subset
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, lt_of_not_ge fun h ↦ hn (hN n h), rfl⟩

omit [T1Space Y] in
private theorem tendsto_of_converging {u : ℕ → Y} (h : Converging y (range u))
    (hfin : ∀ z ∈ range u, ∀ᶠ n in atTop, u n ≠ z) : Tendsto u atTop (𝓝 y) := by
  refine tendsto_nhds.mpr fun U ho hy ↦ ?_
  have he : ∀ᶠ n in atTop, ∀ z ∈ range u \ U, u n ≠ z :=
    (eventually_all_finite (h.2.2.2 U ho hy)).mpr fun z hz ↦ hfin z hz.1
  exact he.mono fun n hn ↦ by_contra fun hnu ↦ hn (u n) ⟨mem_range_self n, hnu⟩ rfl

private theorem punctured (h : Select y) (f : ℕ → ℕ → Y)
    (ht : ∀ n, Tendsto (f n) atTop (𝓝 y)) (hn : ∀ n m, f n m ≠ y) :
    ∃ k : ℕ → ℕ, Tendsto (fun n ↦ f n (k n)) atTop (𝓝 y) := by
  let u (i : ℕ) := f (Nat.unpair i).1 (Nat.unpair i).2
  let A (n : ℕ) := range (f n) \ u '' Iic n
  have ha (n) : Converging y (A n) := by
    obtain ⟨hc, hi, hmiss, hco⟩ := converging_range (ht n) (hn n)
    exact ⟨hc.mono sdiff_subset, hi.sdiff ((finite_Iic n).image u), fun h ↦ hmiss h.1,
      fun U ho hy ↦ (hco U ho hy).subset fun _ h ↦ ⟨h.1.1, h.2⟩⟩
  obtain ⟨g, hg, hc⟩ := h A ha
  choose k hk using fun n ↦ (hg n).1
  have hfin (z) (hz : z ∈ range g) : ∀ᶠ n in atTop, g n ≠ z := by
    obtain ⟨i, rfl⟩ := hz
    filter_upwards [eventually_ge_atTop (Nat.pair i (k i))] with n hn he
    exact (hg n).2 ⟨Nat.pair i (k i), hn, by simpa [u] using (hk i).trans he.symm⟩
  exact ⟨k, (funext hk).symm ▸ tendsto_of_converging hc hfin⟩

/-- The sequence and family formulations of α₂ agree at any point of a T₁ space. -/
theorem select_iff_sequence : Select y ↔ SequenceSelect y := by
  classical
  constructor
  · intro h f ht
    by_cases hall : ∀ n, y ∈ range (f n)
    · choose k hk using hall
      exact ⟨k, (funext hk).symm ▸ tendsto_const_nhds⟩
    obtain ⟨d, hd⟩ := not_forall.mp hall
    let a (n : ℕ) := if y ∈ range (f n) then d else n
    have hn (n m) : f (a n) m ≠ y := by
      unfold a
      split
      · exact fun he ↦ hd ⟨m, he⟩
      · rename_i hmiss
        exact fun he ↦ hmiss ⟨m, he⟩
    obtain ⟨k, hk⟩ := punctured h (fun n ↦ f (a n)) (fun _ ↦ ht _) hn
    have pick (n) : ∃ j, f n j = y ∨ f n j = f (a n) (k n) := by
      by_cases hm : y ∈ range (f n)
      · obtain ⟨j, hj⟩ := hm
        exact ⟨j, .inl hj⟩
      exact ⟨k n, .inr (by simp only [a, ite_eq_right hm])⟩
    choose j hj using pick
    refine ⟨j, tendsto_nhds.mpr fun U ho hy ↦ ?_⟩
    filter_upwards [hk (ho.mem_nhds hy)] with n hmem
    change f n (j n) ∈ U
    change f (a n) (k n) ∈ U at hmem
    exact (hj n).elim (fun he ↦ he.symm ▸ hy) fun he ↦ he.symm ▸ hmem
  intro h A ha
  let e (n) := (ha n).2.1.natEmbedding _
  let f (n m : ℕ) := (e n m).val
  have ht (n) : Tendsto (f n) atTop (𝓝 y) := by
    refine tendsto_nhds.mpr fun U ho hy ↦ ?_
    have hi : Function.Injective (f n) := Subtype.val_injective.comp (e n).injective
    change ∀ᶠ m in atTop, f n m ∈ U
    rw [← Nat.cofinite_eq_atTop, eventually_cofinite]
    exact (((ha n).2.2.2 _ ho hy).preimage hi.injOn).subset fun m hm ↦ ⟨(e n m).property, hm⟩
  obtain ⟨k, hk⟩ := h f ht
  refine ⟨_, fun n ↦ (e n (k n)).property, converging_range hk ?_⟩
  exact fun n he ↦ (ha n).2.2.1 (he ▸ show f n (k n) ∈ A n from (e n _).property)

end TopologyByExample.OpenProblems.Resolved.AlphaTwo
