/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.ShelahWeight.Stationary

/-! # The regular-cardinal case of Shelah's weight and spread argument

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Order
open TopologyByExample.Cardinals
open TopologyByExample.OpenProblems.Solutions.ScottBool

namespace TopologyByExample.OpenProblems.Solutions.ShelahWeight

variable {X : Type} [TopologicalSpace X] [LocallyCompactSpace X] [RegularSpace X]

/-- If μ is regular, μ ≤ w(X), and taking powers of exponent below the
regular chain-condition cardinal κ leaves cofinally many bounds below μ
unchanged, X has a discrete subspace of size at least μ. -/
theorem exists_discrete_of_regular (μ κ : Cardinal) (hμ : μ.IsRegular) (hκ : κ.IsRegular)
    (hlt : κ < μ) (hw : μ ≤ weight X)
    (hc : ∀ D : Set (RegOpen X), D.Pairwise Disjoint → (∀ d ∈ D, d ≠ ⊥) → #D < κ)
    (hpow : ∀ θ₀ < μ, ∃ θ < μ, κ ≤ θ ∧ θ₀ ≤ θ ∧ ∀ d < κ, θ ^ d ≤ θ) :
    ∃ D : Set X, IsDiscrete D ∧ μ ≤ #D := by
  classical
  let I := μ.ord.ToType
  have hco : Order.cof I = μ := (Ordinal.cof_toType _).trans hμ.cof_ord
  let : IsRegularCardinalOrder I := ⟨by rw [hco, Ordinal.type_toType]⟩
  have hs (i : I) := hpow (#(Iio i)) (by simpa [I] using mk_Iio_lt i (by simp [I]))
  obtain ⟨p, hp⟩ := exists_pairs (X := X) (I := I) κ hκ.aleph0_le hc (fun i ↦ by
    obtain ⟨θ, hθ, hκθ, hiθ, hclosed⟩ := hs i
    exact ⟨θ, hκθ, hiθ, hclosed, hθ.trans_le hw⟩)
  let C := past κ p
  let a (i : I) := upper (C i) (p i).1
  let b (i : I) := lower (C i) (p i).2
  have hcard (i : I) : #(C i) < Order.cof I := by
    obtain ⟨θ, hθ, hκθ, hiθ, hclosed⟩ := hs i
    rw [hco]
    apply lt_of_le_of_lt _ hθ
    apply mk_hull_le κ θ (hκ.aleph0_le.trans hκθ) hκ.aleph0_le hκθ hclosed
    simp only [mk_prod, Cardinal.lift_id, mk_fintype, Fintype.card_bool]
    exact Cardinal.mul_le_of_le (hκ.aleph0_le.trans hκθ) hiθ
      ((natCast_lt_aleph0 (n := 2)).le.trans (hκ.aleph0_le.trans hκθ))
  have ha (i : I) : a i ∈ C i := sInf_mem_hull hc _ fun _ h ↦ h.1
  have hb (i : I) : b i ∈ C i := sSup_mem_hull hc _ fun _ h ↦ h.1
  let E : Set I := {i | Order.cof (Iio i) = κ}
  have hE : IsStationary E := stationary_cof μ κ hμ hκ hlt
  have hω : Order.cof I ≠ ℵ₀ := by rw [hco]; exact (hκ.aleph0_le.trans_lt hlt).ne'
  obtain ⟨A, hA⟩ := stationary_constant_of_earlier hE hω C hcard a fun i hi ↦
    earlier_of_mem_past κ hκ.aleph0_le p (ge_of_eq hi) (ha i)
  obtain ⟨B, hB⟩ := stationary_constant_of_earlier hA hω C hcard b fun i hi ↦
    earlier_of_mem_past κ hκ.aleph0_le p (ge_of_eq hi.1) (hb i)
  let S := (E ∩ a ⁻¹' {A}) ∩ b ⁻¹' {B}
  have hS : IsStationary S := hB
  have hA' (i : S) : a i = A := i.property.1.2
  have hB' (i : S) : b i = B := i.property.2
  have hP : Projected (fun i : S ↦ C i) (fun i ↦ (p i).1) (fun i ↦ (p i).2) A B := by
    obtain ⟨i, hi⟩ := hS.nonempty
    let i₀ : S := ⟨i, hi⟩
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · rw [← hA' i₀, ← hB' i₀]
      exact (hp i).2.2
    · exact fun i ↦ hA' i ▸ ha i
    · exact fun i ↦ hB' i ▸ hb i
    · intro i x y hx hy
      rw [← sInf_pair]
      exact sInf_mem_hull hc _ (pair_subset hx hy)
    · exact fun _ ↦ compl_mem_hull
    · exact fun _ _ ↦ first_mem_past κ p
    · exact fun _ _ ↦ second_mem_past κ p
    · intro i x hx hx'
      rw [← hA' i]
      exact upper_le_of_mem hx hx'
    · intro i x hx hx'
      rw [← hB' i]
      exact le_lower_of_mem hx hx'
  obtain ⟨f, hf, hd⟩ := discrete_of_projected hP (fun i ↦ (hp i).1) fun i ↦ (hp i).2.1
  exact ⟨range f, hd, hco ▸ (Order.cof_le hS.isCofinal).trans (by
    simpa using (Cardinal.mk_range_eq_of_injective hf).ge)⟩

end TopologyByExample.OpenProblems.Solutions.ShelahWeight
