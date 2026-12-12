/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.ShelahWeight.Hull
public import Mathlib.SetTheory.Cardinal.Regular

/-! # Binary strings of length below a regular cardinal

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Order

namespace TopologyByExample.OpenProblems.Solutions.ShelahWeight

/-- Cantor's theorem implies κ ≤ 2^{<κ} for every cardinal κ. -/
theorem le_two_powerlt (κ : Cardinal) : κ ≤ 2 ^< κ := by
  by_contra! h
  exact ((Cardinal.cantor (2 ^< κ)).trans_le (le_powerlt 2 h)).false

/-- A function indexed by fewer than κ elements into the union of the binary
power sets of smaller ordinals only uses boundedly many lengths. -/
theorem powerlt_closed_of_regular {κ : Cardinal.{0}} (hκ : κ.IsRegular) (hω : ℵ₀ < κ) :
    ∀ d < κ, ((2 : Cardinal) ^< κ) ^ d ≤ 2 ^< κ := by
  classical
  intro d hd
  let I := κ.ord.ToType
  let F (i : I) := Set (Iio i)
  let A := Σ i, F i
  let H := (2 : Cardinal) ^< κ
  have hco : Order.cof I = κ := (Ordinal.cof_toType _).trans hκ.cof_ord
  have hcard (i : I) : #(Iio i) < κ := by simpa [I] using mk_Iio_lt i (by simp [I])
  have hHA : H ≤ #A := by
    apply powerlt_le.mpr
    intro e he
    let i : I := Ordinal.enum (α := I) (· < ·) ⟨e.ord, by simpa [I] using ord_lt_ord.mpr he⟩
    have hi : #(Iio i) = e := by
      change (Ordinal.typein LT.lt i).card = e
      simp [i]
    rw [← hi, ← Cardinal.mk_set]
    exact Cardinal.mk_le_of_injective
      (show Function.Injective (Sigma.mk i : F i → A) from sigma_mk_injective)
  have hωH := hω.le.trans (le_two_powerlt κ)
  let Q (i : I) := Σ j : Iio i, F j.val
  have hQ (i : I) : #(d.out → Q i) ≤ H := by
    let t := max ℵ₀ (#(Iio i))
    have hti : t < κ := max_lt hω (hcard i)
    have hQt : #(Q i) ≤ 2 ^ t := by
      rw [show #(Q i) = Cardinal.sum (fun j : Iio i ↦ #(F j.val)) from mk_sigma _]
      apply (sum_le_mk_mul_iSup _).trans
      apply Cardinal.mul_le_of_le ((le_max_left _ _).trans (Cardinal.cantor t).le)
        ((le_max_right _ _).trans (Cardinal.cantor t).le)
      apply ciSup_le'
      intro j
      rw [show #(F j.val) = 2 ^ #(Iio j.val) from mk_set]
      exact power_le_power_left two_ne_zero ((Cardinal.mk_le_mk_of_subset
        (Iio_subset_Iio j.property.le)).trans (le_max_right _ _))
    simp only [mk_arrow, lift_id, mk_out]
    apply (power_le_power_right hQt).trans
    rw [← power_mul]
    apply le_powerlt
    apply (mul_le_of_le (show ℵ₀ ≤ max t d from (le_max_left _ _).trans (le_max_left _ _))
      (le_max_left _ _) (le_max_right _ _)).trans_lt
    exact max_lt hti hd
  have bounded (f : d.out → A) : ∃ i : I, ∀ t, (f t).1 < i := by
    let g : d.out → I := fun t ↦ (f t).1
    have hn : ¬ IsCofinal (range g) := fun h ↦ hd.not_ge (hco ▸
      (Order.cof_le h).trans (by simpa using (Cardinal.mk_range_le (f := g))))
    obtain ⟨i, hi⟩ := not_isCofinal_iff.mp hn
    exact ⟨i, fun t ↦ hi _ (mem_range_self _)⟩
  choose b hb using bounded
  let code (f : d.out → A) : Σ i : I, d.out → Q i :=
    ⟨b f, fun t ↦ ⟨⟨(f t).1, hb f t⟩, (f t).2⟩⟩
  let decode (y : Σ i : I, d.out → Q i) (t : d.out) : A := ⟨(y.2 t).1.val, (y.2 t).2⟩
  have hinj : Function.Injective code := Function.LeftInverse.injective (g := decode) fun _ ↦ rfl
  apply (power_le_power_right hHA).trans
  calc
    #A ^ d = #(d.out → A) := by simp
    _ ≤ _ := Cardinal.mk_le_of_injective hinj
    _ = Cardinal.sum _ := mk_sigma _
    _ ≤ #I * H := (sum_le_mk_mul_iSup _).trans (mul_le_mul' le_rfl (ciSup_le' hQ))
    _ ≤ H := Cardinal.mul_le_of_le hωH (by simpa [I] using le_two_powerlt κ) le_rfl

end TopologyByExample.OpenProblems.Solutions.ShelahWeight
