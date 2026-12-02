/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSClosureStrips
public import TopologyByExample.Theorems.TodorcevicStrongSDenseSubsets
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Hereditary separability of every finite power

Choose a countable ambient approximation to any subset of a finite power.
The points it misses in the recursive closure lie in finitely many countably
bounded coordinate strips. Each strip is a countable union of continuous
images of smaller powers. Induction therefore supplies countably many further
points, all inside the original subset, which complete the dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TodorcevicStrongS.Space

universe v

/-- Every subset of a finite power has a countable dense subset contained in it. -/
theorem exists_countable_dense_finite_power_aux
    (u g : OmegaOne → ℕ → ℕ) (hu : Function.Injective u)
    (hstrip : HasClosureStripControl.{v} u g) (n : ℕ) :
    ∀ (ι : Type v) [Fintype ι], Fintype.card ι = n → ∀ B : Set (ι → Space u g),
      ∃ D ⊆ B, D.Countable ∧ B ⊆ closure D := by
  classical
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro ι _ hcard B
    cases isEmpty_or_nonempty ι with
    | inl hι =>
      let := hι
      exact ⟨B, subset_rfl, Set.to_countable B, subset_closure⟩
    | inr hι =>
      let := hι
      obtain ⟨D₀raw, hD₀B, hD₀c, hD₀⟩ := exists_countable_ambient_dense_tuples u hu B
      let D₀ : Set (ι → Space u g) := D₀raw
      obtain ⟨a, ha⟩ := hstrip ι D₀
      let K := ι × Iic a
      let : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
      let S (k : K) : Set (ι → Space u g) := {x | x ∈ B ∧ x k.1 = k.2.val}
      have hS (k : K) : ∃ D ⊆ S k, D.Countable ∧ S k ⊆ closure D := by
        let J := {j : ι // j ≠ k.1}
        have hJ : Fintype.card J < n := by
          rw [← hcard]
          exact Fintype.card_subtype_lt (x := k.1) (not_not_intro rfl)
        have hsmall := ih (Fintype.card J) hJ J rfl
        let e : (J → Space u g) → (ι → Space u g) :=
          fun z ↦ (Homeomorph.funSplitAt (Space u g) k.1).symm (k.2.val, z)
        have he : Continuous e :=
          (Homeomorph.funSplitAt (Space u g) k.1).symm.continuous.comp
            (continuous_const.prodMk continuous_id)
        apply exists_countable_dense_subset_of_continuous_image hsmall he (S k)
        intro x hx
        refine ⟨fun j ↦ x j.val, ?_⟩
        have hp : (Homeomorph.funSplitAt (Space u g) k.1) x =
            (k.2.val, fun j : J ↦ x j.val) := Prod.ext hx.2 rfl
        exact (congrArg (Homeomorph.funSplitAt (Space u g) k.1).symm hp).symm.trans
          ((Homeomorph.funSplitAt (Space u g) k.1).symm_apply_apply x)
      choose E hES hEc hSE using hS
      let D := D₀ ∪ ⋃ k, E k
      refine ⟨D, ?_, hD₀c.union (countable_iUnion hEc), ?_⟩
      · intro x hx
        rcases hx with hx | hx
        · exact hD₀B hx
        · obtain ⟨k, hk⟩ := mem_iUnion.1 hx
          exact (hES k hk).1
      · intro x hx
        by_cases hxD : x ∈ closure D₀
        · exact closure_mono subset_union_left hxD
        · have hxambient : x ∈ ambientClosure u g D₀ :=
            hD₀ (mem_image_of_mem _ hx)
          obtain ⟨i, hi⟩ := ha x ⟨hxambient, hxD⟩
          let k : K := (i, ⟨x i, hi⟩)
          have hxS : x ∈ S k := ⟨hx, rfl⟩
          exact closure_mono (fun y hy ↦ Or.inr (mem_iUnion.2 ⟨k, hy⟩)) (hSE k hxS)

/-- Every subspace of every finite power of the constructed scale topology is separable. -/
theorem separableSpace_finite_power_subtype {ι : Type v} [Finite ι]
    (f : OmegaOne → ℕ → ℕ) (hmono : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : CardinalCharacteristics.IsUnbounded (range f))
    (B : Set (ι → Space f f)) : SeparableSpace B := by
  let : Fintype ι := Fintype.ofFinite ι
  obtain ⟨D, hDB, hDc, hD⟩ :=
    exists_countable_dense_finite_power_aux f f (injective_of_eventually_increasing f hinc)
      (closureStripControl_scale f hmono hinc hunbounded) (Fintype.card ι) ι rfl B
  exact separableSpace_of_countable_dense_subset hDc hDB hD

end TopologyByExample.TodorcevicStrongS.Space
