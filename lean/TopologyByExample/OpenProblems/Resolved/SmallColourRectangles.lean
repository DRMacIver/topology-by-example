/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import all TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart02
import Mathlib.SetTheory.Cardinal.Pigeonhole

/-!
# Countable colourings of large squares

Above the continuum one can fix an infinite monochromatic sequence of rows in each
column among a fixed continuum of rows. The pigeonhole principle then makes both
the sequence and the colour constant on infinitely many columns.

For the omitted-colour problem, colour an unordered pair by one of the three
smallest naturals missed in both directions and use the pair step of Erdős–Rado.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Cardinal Set Function

namespace TopologyByExample.OpenProblems.Resolved.SmallColourRectangles

open PorterWoodsMonkSetTheory

/-- Every countable colouring of a square of size greater than the continuum has
an infinite monochromatic rectangle. -/
public theorem rectangle {I : Type} (hi : 𝔠 < #I) (f : I → I → ℕ) :
    ∃ (A B : Set I) (n : ℕ),
      A.Infinite ∧ B.Infinite ∧ ∀ x ∈ A, ∀ y ∈ B, f x y = n := by
  obtain ⟨e⟩ := (show #ℝ ≤ #I from mk_real.trans_le hi.le)
  have hrows (y : I) : ∃ v : (ℕ → ℝ) × ℕ,
      Injective v.1 ∧ ∀ i, f (e (v.1 i)) y = v.2 := by
    obtain ⟨n, hn⟩ := exists_infinite_fiber (fun r : ℝ ↦ f (e r) y)
      (by rw [mk_nat, mk_real]; exact aleph0_lt_continuum)
    let t := Infinite.natEmbedding ((fun r : ℝ ↦ f (e r) y) ⁻¹' {n})
    exact ⟨(fun i ↦ (t i).val, n), Subtype.val_injective.comp t.injective, fun i ↦ (t i).property⟩
  choose v hv hvf using hrows
  have : Infinite I := infinite_iff.mpr (aleph0_le_continuum.trans hi.le)
  obtain ⟨w, hw⟩ := exists_infinite_fiber v (by
    simp only [lift_id, mk_prod, mk_arrow, mk_real, mk_nat, continuum_power_aleph0,
       continuum_mul_aleph0]
    exact hi)
  obtain ⟨z, hz⟩ := (show (v ⁻¹' {w}).Infinite from Set.infinite_coe_iff.mp hw).nonempty
  have he : v z = w := hz
  subst w
  refine ⟨range (e ∘ (v z).1), v ⁻¹' {v z}, (v z).2,
    infinite_range_of_injective (e.injective.comp (hv z)), Set.infinite_coe_iff.mp hw, ?_⟩
  rintro _ ⟨i, rfl⟩ y (hy : v y = v z)
  simpa only [hy, comp_apply] using hvf y i

/-- Under CH the hypothesis in TBE-OP-2984 is unnecessary. -/
public theorem op2984 (h : continuum.{0} = ℵ₁) :
    SigmaTwoGtContinuumImpliesThetaTwoEqAlephTwo := by
  intro _ I hi
  exact rectangle (by rw [hi, h]; exact aleph_lt_aleph.mpr (by norm_num))

/-- Under CH even a square of size ℵ₂ suffices for TBE-OP-0542. -/
public theorem op0542 (h : continuum.{0} = ℵ₁) :
    BipartiteInfiniteMonochromaticThresholdThetaTwoLeAlephThree := by
  intro I hi
  exact rectangle (by rw [hi, h]; exact aleph_lt_aleph.mpr (by norm_num))

private theorem missed (a b : ℕ) : ∃ c : Fin 4, a ≠ c.val ∧ b ≠ c.val := by
  by_cases h : a ≠ 0 ∧ b ≠ 0
  · exact ⟨0, h⟩
  by_cases k : a ≠ 1 ∧ b ≠ 1
  · exact ⟨1, k⟩
  exact ⟨2, by change a ≠ 2 ∧ b ≠ 2; omega⟩

/-- TBE-OP-0748 is true under CH. -/
public theorem op0748 (h : continuum.{0} = ℵ₁) :
    OmegaTwoPairColoringOmitsColorOnUncountableEquivCH := by
  refine ⟨fun _ ↦ h, fun _ I hi f ↦ ?_⟩
  choose c hc using fun a b ↦ missed (f a b) (f b a)
  obtain ⟨r, hr, ht⟩ := Cardinal.exists_ord_eq I
  have hs : #I = Order.succ ((2 : Cardinal) ^ ℵ₀) := by
    rw [hi, two_power_aleph0, h, succ_aleph]
    norm_num
  obtain ⟨L, s, hsL, -, hL, y, k, hy, hk⟩ :=
    Solutions.AgySetTheoryWave12A.erdos_rado_step_pairs ℵ₀ le_rfl hr ht hs c
  have : IsWellOrder I r := hr
  have : IsWellOrder L s := hsL
  have : Uncountable L := aleph0_lt_mk_iff.mp (by
    rw [hL, succ_aleph0]; exact aleph0_lt_aleph_one)
  obtain ⟨d, hd⟩ := exists_uncountable_fiber k (by
    rw [hL, succ_aleph0]; exact lt_trans (lt_aleph0_of_finite _) aleph0_lt_aleph_one)
  have hinj : Injective y := by
    intro a b he
    rcases trichotomous_of s a b with hab | hab | hab
    · exact (irrefl_of r _ (he ▸ hy a b hab)).elim
    · exact hab
    · exact (irrefl_of r _ (he ▸ hy b a hab)).elim
  refine ⟨y '' (k ⁻¹' {d}), ?_, d.val, ?_⟩
  · intro hcnt
    have hh : (k ⁻¹' {d}).Countable := countable_of_injective_of_countable_image hinj.injOn hcnt
    exact not_countable hh.to_subtype
  rintro _ ⟨a, (ha : k a = d), rfl⟩ _ ⟨b, (hb : k b = d), rfl⟩ hn
  rcases trichotomous_of s a b with hab | hab | hab
  · rw [← ha, ← hk a b hab]
    exact (hc _ _).1
  · exact (hn (congrArg y hab)).elim
  · rw [← hb, ← hk b a hab]
    exact (hc _ _).2

end TopologyByExample.OpenProblems.Resolved.SmallColourRectangles
