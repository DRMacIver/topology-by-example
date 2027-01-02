/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairAlternativeAlpha
public import TopologyByExample.Theorems.GammaSelection
public import TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.GammaSelection

/-!
# Uniform α-tests on parametrized families

Fix a collection of allowed membership sets in a parameter space.
Ask for an α-property of every orthogonal topology built from
families with these membership sets. For any collection stable under
finite unions, α₂ and α₄ give the same test. In particular the closed
membership test is indexed open γ-selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Orthogonal

open SelectionPrinciples

variable {X : Type*} {P : Set X → Prop}

/-- Every family of subsets of the integers parametrized by X, with
each membership test satisfying P, has the specified α-property in
its orthogonal topology. -/
@[expose] def OnFamilies (k : Kind) (P : Set X → Prop) : Prop :=
  ∀ A : X → Set ℕ, (∀ m, P {x | m ∈ A x}) → @Space k ℕ (topology (range A))

/-- The only nontrivial selection in an orthogonal topology is at zero. -/
theorem space_iff_zero {A : Set (Set ℕ)} {k : Kind} :
    @Space k ℕ (topology A) ↔ @Selects ℕ (topology A) k 0 := by
  let := topology A
  refine ⟨fun h ↦ h.out 0, fun h ↦ ⟨fun x s hs hd ↦ ?_⟩⟩
  by_cases hx : x = 0
  · subst x
    exact h s hs hd
  have ho : IsOpen {x} := fun hz ↦ (hx (Eq.symm hz)).elim
  exact ((hs 0).2.1 (((hs 0).2.2 _ (ho.mem_nhds rfl)).of_sdiff (finite_singleton x))).elim

/-- Repetitions with shifted starting indices turn one selection
per row into infinite capture of every row. -/
theorem two_of_diagonal
    (h : ∀ V : ℕ → ℕ → Set X, (∀ i k, P (V i k)) →
      (∀ x i, ∀ᶠ k in atTop, x ∉ V i k) →
      ∃ g : ℕ → ℕ, ∀ x, ∀ᶠ i in atTop, x ∉ V i (g i)) :
    OnFamilies .two P := by
  intro A ha
  let := topology (range A)
  apply space_iff_zero.mpr
  intro s hs _
  let e (n) := (hs n).2.1.natEmbedding _
  let a (n k : ℕ) := (e n k).val
  have hi (n) : Injective (a n) := Subtype.val_injective.comp (e n).injective
  have hf (x n) : ∀ᶠ k in atTop, a n k ∉ A x := by
    rw [← Nat.cofinite_eq_atTop]
    have h' := (converges_iff _ _).mp (hs n).2.2 _ (mem_range_self x)
    exact (h'.preimage (hi n).injOn).subset fun k hk ↦ ⟨(e n k).property, not_not.mp hk⟩
  obtain ⟨g, hg⟩ := h (fun j m ↦ {x | a j.unpair.1 (m + j.unpair.2) ∈ A x})
    (fun _ _ ↦ ha _) (fun x j ↦ (tendsto_add_atTop_nat _).eventually (hf x _))
  let b (j : ℕ) := a j.unpair.1 (g j + j.unpair.2)
  have hb (n) : (s n ∩ range b).Infinite := by
    let D := range fun k ↦ g (Nat.pair n k) + k
    have hd : D.Infinite := by
      intro h'
      obtain ⟨N, hN⟩ := h'.bddAbove
      have := hN (mem_range_self (N + 1))
      omega
    refine (hd.image (hi n).injOn).mono ?_
    rintro _ ⟨m, ⟨k, rfl⟩, rfl⟩
    exact ⟨(e n _).property, Nat.pair n k, by simp only [b, Nat.unpair_pair]⟩
  refine ⟨range b, range_subset_iff.mpr fun j ↦ mem_iUnion.mpr ⟨_, (e _ _).property⟩,
    countable_range _, (hb 0).mono inter_subset_right, (converges_iff _ _).mpr ?_, hb⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hg x)
  refine ((finite_Iio N).image b).subset ?_
  rintro _ ⟨⟨j, rfl⟩, hj⟩
  exact ⟨j, show j < N from lt_of_not_ge fun h ↦ hN j h hj, rfl⟩

/-- α₄ already gives a diagonal selection. Code the first n
requirements together in the nth row. -/
theorem OnFamilies.diagonal (h : OnFamilies .four P)
    (hu : ∀ U : ℕ → Set X, (∀ i, P (U i)) → ∀ n, P (⋃ i ∈ Iic n, U i))
    (V : ℕ → ℕ → Set X) (hv : ∀ i k, P (V i k))
    (he : ∀ x i, ∀ᶠ k in atTop, x ∉ V i k) :
    ∃ g : ℕ → ℕ, ∀ x, ∀ᶠ i in atTop, x ∉ V i (g i) := by
  let A (x : X) := {p : ℕ | x ∈ ⋃ i ∈ Iic p.unpair.1, V i p.unpair.2}
  let := topology (range A)
  have ha := space_iff_zero.mp (h A fun m ↦ hu _ (fun i ↦ hv i m.unpair.2) _)
  let s (n : ℕ) := range (Nat.pair n)
  have hi (n) : (s n).Infinite :=
    infinite_range_of_injective (fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2)
  have hs (n) : Avoids (range A) (s n) := by
    rintro _ ⟨x, rfl⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp ((finite_Iic n).eventually_all.mpr fun i _ ↦ he x i)
    refine ((finite_Iio N).image (Nat.pair n)).subset ?_
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    simp only [A, mem_ofPred, Nat.unpair_pair] at hk
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp hk
    exact ⟨k, show k < N from lt_of_not_ge fun h ↦ hN k h i hi hx, rfl⟩
  obtain ⟨B, -, -, -, hb, hB⟩ := ha s (fun n ↦
    ⟨to_countable _, hi n, (converges_iff _ _).mpr (hs n)⟩) (by simp)
  change {n | (s n ∩ B).Nonempty}.Infinite at hB
  have hh (i : ℕ) : ∃ n ≥ i, ∃ k, Nat.pair n k ∈ B := by
    obtain ⟨n, ⟨_, ⟨k, rfl⟩, hk⟩, hn⟩ := hB.exists_notMem_finite (finite_Iio i)
    exact ⟨n, le_of_not_gt hn, k, hk⟩
  choose n hn g hg using hh
  refine ⟨g, fun x ↦ ?_⟩
  obtain ⟨N, hN⟩ := ((converges_iff _ _).mp hb _ (mem_range_self x)).bddAbove
  filter_upwards [eventually_gt_atTop N] with i hi
  intro h'
  refine hi.not_ge (((hn i).trans (Nat.left_le_pair _ _)).trans (hN ⟨hg i, ?_⟩))
  simp only [A, mem_ofPred, Nat.unpair_pair]
  exact mem_iUnion₂.mpr ⟨i, hn i, h'⟩

/-- Uniform α₂ and α₄ tests agree for every class of admissible
membership sets stable under finite nonempty unions. -/
theorem two_iff_four
    (hu : ∀ U : ℕ → Set X, (∀ i, P (U i)) → ∀ n, P (⋃ i ∈ Iic n, U i)) :
    OnFamilies .two P ↔ OnFamilies .four P :=
  ⟨fun h A ha ↦ by
    let := topology (range A)
    exact three_four (two_three (h A ha)),
    fun h ↦ two_of_diagonal (h.diagonal hu)⟩

end TopologyByExample.Alpha.Orthogonal
