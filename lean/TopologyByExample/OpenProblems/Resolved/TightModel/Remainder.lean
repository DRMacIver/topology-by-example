/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Induction

/-!
# Separating the forcing requirements

The arithmetic certified in the binary Souslin tree model gives the
first diamond instance by Shelah's argument. This leaves only the
instances strictly above ω₂, where the proposed iteration is small
relative to the cardinal. The continuum bound lets us apply Erdős–Rado
at singular cardinals of countable cofinality.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

/-- The part already certified in a single model. -/
def TreeArithmetic : Prop := TreeInputs ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠 ∧ continuum.{0} = ℵ_ 2

/-- The remaining diamond instances. -/
def HigherDiamond : Prop :=
  ∀ κ : Cardinal.{0}, ℵ_ 2 < κ → κ.IsRegular → ∀ S : Set κ.ord.ToType, IsStationary S →
    (∀ a ∈ S, CountableLimit a) → LabelDiamond S

/-- The additional principles needed jointly in the final extension. -/
def Remainder : Prop := P22 ∧ SmallPPI ∧ HigherDiamond

/-- The bottom diamond instance follows from arithmetic. -/
theorem wider_of_arithmetic (hp : (2 : Cardinal.{0}) ^ ℵ₁ = ℵ_ 2)
    (hd : HigherDiamond) : WiderDiamond := by
  intro κ hk hr
  have hle : ℵ_ 2 ≤ κ := by
    have hs : Order.succ (ℵ₁ : Cardinal.{0}) ≤ κ := succ_le_of_lt hk
    rw [succ_aleph, one_add_one_eq_two] at hs
    exact hs
  rcases hle.eq_or_lt with h | h
  · subst κ
    have aux (o : Ordinal.{0}) (ho : o = Ordinal.omega ((1 : ℕ) + 1)) :
        ∀ S : Set o.ToType, IsStationary S →
          (∀ a ∈ S, CountableLimit a) → LabelDiamond S := by
      subst o
      exact fun S hs hc ↦ labelDiamond_two hp hs hc
    exact aux _ (by rw [ord_aleph, Nat.cast_one, one_add_one_eq_two])
  exact hd κ h hr

/-- The certified part and the remaining principles give all the inputs
used by the topological induction. -/
theorem iteration_of_remainder (h : TreeArithmetic ∧ Remainder) : IterationPrinciples := by
  obtain ⟨⟨ht, hp, hc⟩, h₁, h₂, h₃⟩ := h
  exact ⟨⟨ht, h₁, h₂⟩, wider_of_arithmetic (hp.trans hc) h₃, Or.inr hc⟩

end TopologyByExample.TightReflection
