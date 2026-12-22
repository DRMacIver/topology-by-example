/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Params
public import TopologyByExample.Forcing.MeasuredQSet.Instances
public import TopologyByExample.Forcing.PartitionTight.Arithmetic
import TopologyByExample.Forcing.MeasuredQSet.InModel

/-!
# The parameters of the forcing with measured creatures

Under CH there are parameters for the forcing with trees of creatures in which the big sets of
labels are the measured creatures. The notion of a big set and the relation between labels and
points are arithmetical in the model. A set of labels which contains a given proportion of a
measured creature contains a measured creature whose exponent is smaller by one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredQSet

open TransitiveModel PartitionTight PartitionForcing CreatureQSet

/-- A set of labels which contains a given proportion of a big set contains a big set whose exponent
is smaller by one. -/
@[expose] def System.Thins {P N C : ℕ → ℕ} {r : ℕ → ℕ → ℕ → Prop} (S : System P N C r) : Prop :=
  ∀ {j n : ℕ} {O O' : Finset ℕ}, S.Big j (n + 1) O → O' ⊆ O → O.card ≤ 16 * C j * O'.card →
    ∃ O₁ ⊆ O', S.Big j n O₁

/-- Measured creatures can be thinned. -/
theorem thins_measuredSystem {r : ℕ → ℕ → ℕ → Prop}
    (h : ∀ j, Uniform (Num.P j) (labels j) (patt j) j (r j)) : (measuredSystem h).Thins := by
  rintro j n O O' ⟨F, hF, h'⟩ hO hc
  obtain rfl := Finset.coe_injective hF
  obtain ⟨O₁, h1, h2⟩ := h'.thin (O' := O') (s := ∅) (σ := fun _ ↦ True) (h j)
    (fit_C (by have := h'.le; omega)) (mul_C_le_patt j) (Finset.empty_subset _) (by simp) (by simp)
    (by rwa [sel_empty]) (by rwa [sel_empty])
  exact ⟨O₁, h1, O₁, rfl, h2⟩

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- **The parameters with measured creatures.** -/
theorem exists_measuredParams (hCH : CHIn M) : ∃ (D : Params M) (r : ℕ → ℕ → ℕ → Prop)
    (h : ∀ j, Uniform (Num.P j) (labels j) (patt j) j (r j)),
      D.r = r ∧ D.N = labels ∧ D.sys ≍ measuredSystem h := by
  obtain ⟨r, h, -, ⟨ν, hν⟩, ⟨ρ, hρ, hr⟩, β, hβ, hβi⟩ := exists_measured_mem M
  have hfix (j : ℕ) : fixed (Num.P j) (r j) {d | d < labels j} = ∅ := by
    obtain ⟨F, hF, hc⟩ := (measuredSystem h).all (le_refl j)
    have := hc.card
    rwa [Nat.sub_self, zero_mul, Nat.le_zero, Finset.card_eq_zero, hF] at this
  obtain ⟨D, h1, h2, h3⟩ := exists_params_of hCH (measuredSystem h) hfix
    (fun j ↦ show 0 < patt j by unfold patt; omega) (fun j ↦ by
      refine le_trans (le_of_eq ?_) (pow_nodes_le j)
      rfl) hν hρ hr hβ hβi
  exact ⟨D, r, h, h1, h2, h3⟩

end TopologyByExample.Forcing.MeasuredQSet
