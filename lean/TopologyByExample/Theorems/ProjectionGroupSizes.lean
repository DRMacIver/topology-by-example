/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionGroups
import all TopologyByExample.Theorems.ProjectionGroups
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Tactic.TypeStar

/-!
# Size and torsion of the homeomorphism group of a sum

The inverse images of the first summand index the cosets of the subgroup
preserving both summands. Even when these cosets are infinite in number,
torsion depends only on the two factors and the existence of return times
for the first summand under each homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.IndependentProjection

open HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homeomorphism preserving both summands is the sum of its restrictions. -/
theorem exists_sumCongr_of_preserves (h : (X ⊕ Y) ≃ₜ (X ⊕ Y))
    (he : ∀ z, h z ∈ range Sum.inl ↔ z ∈ range Sum.inl) :
    ∃ (f : X ≃ₜ X) (g : Y ≃ₜ Y), h = f.sumCongr g := by
  obtain ⟨f, hf⟩ := restrictHomeomorph IsOpenEmbedding.inl.isEmbedding h he
  have he' (z) : h z ∈ range Sum.inr ↔ z ∈ range Sum.inr := by
    rw [← compl_range_inl]
    exact not_congr (he z)
  obtain ⟨g, hg⟩ := restrictHomeomorph IsOpenEmbedding.inr.isEmbedding h he'
  refine ⟨f, g, ?_⟩
  ext z
  cases z with
  | inl x => exact (hf x).symm
  | inr y => exact (hg y).symm

/-- The inverse image of the left summand. -/
@[expose] def summandTrace (h : (X ⊕ Y) ≃ₜ (X ⊕ Y)) : Clopens (X ⊕ Y) :=
  ⟨h ⁻¹' range Sum.inl, isClopen_range_inl.preimage h.continuous⟩

/-- Each trace admits a representative followed by arbitrary changes inside the summands. -/
theorem exists_surjection_of_traces (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] :
    ∃ f : range (summandTrace (X := X) (Y := Y)) × (X ≃ₜ X) × (Y ≃ₜ Y) →
      ((X ⊕ Y) ≃ₜ (X ⊕ Y)), Surjective f := by
  choose r hr using fun t : range (summandTrace (X := X) (Y := Y)) ↦ t.property
  refine ⟨fun p ↦ (r p.1).trans (p.2.1.sumCongr p.2.2), fun h ↦ ?_⟩
  let t : range summandTrace := ⟨summandTrace h, mem_range_self h⟩
  have he : (r t) ⁻¹' range Sum.inl = h ⁻¹' range Sum.inl :=
    congrArg (fun C : Clopens (X ⊕ Y) ↦ (C : Set (X ⊕ Y))) (hr t)
  have hp (z) : ((r t).symm.trans h) z ∈ range Sum.inl ↔ z ∈ range Sum.inl := by
    change (r t).symm z ∈ h ⁻¹' range Sum.inl ↔ _
    rw [← he, mem_preimage, Homeomorph.apply_symm_apply]
  obtain ⟨f, g, heq⟩ := exists_sumCongr_of_preserves _ hp
  refine ⟨(t, f, g), ?_⟩
  change (r t).trans (f.sumCongr g) = h
  rw [← heq]
  ext z
  simp

/-- Finiteness is equivalent to finiteness on the summands and finitely many traces. -/
theorem finiteHomeomorphismGroup_sum_iff_finite_traces (X Y : Type*)
    [TopologicalSpace X] [TopologicalSpace Y] :
    FiniteHomeomorphismGroup (X ⊕ Y) ↔
      FiniteHomeomorphismGroup X ∧ FiniteHomeomorphismGroup Y ∧
        Finite (range (summandTrace (X := X) (Y := Y))) := by
  constructor
  · intro _
    have := FiniteHomeomorphismGroup.out (X := X ⊕ Y)
    exact ⟨sum_finiteHomeo_reflects (Y := Y) |>.1, sum_finiteHomeo_reflects (X := X) |>.2,
      (finite_range _).to_subtype⟩
  rintro ⟨_, _, _⟩
  have := FiniteHomeomorphismGroup.out (X := X)
  have := FiniteHomeomorphismGroup.out (X := Y)
  obtain ⟨f, hf⟩ := exists_surjection_of_traces X Y
  exact ⟨Finite.of_surjective f hf⟩

/-- Countability is equivalent to countability on the summands and countably many traces. -/
theorem countableHomeomorphismGroup_sum_iff_countable_traces (X Y : Type*)
    [TopologicalSpace X] [TopologicalSpace Y] :
    CountableHomeomorphismGroup (X ⊕ Y) ↔
      CountableHomeomorphismGroup X ∧ CountableHomeomorphismGroup Y ∧
        Countable (range (summandTrace (X := X) (Y := Y))) := by
  constructor
  · intro _
    have := CountableHomeomorphismGroup.out (X := X ⊕ Y)
    exact ⟨sum_countableHomeo_reflects (Y := Y) |>.1, sum_countableHomeo_reflects (X := X) |>.2,
      (countable_range _).to_subtype⟩
  rintro ⟨_, _, _⟩
  have := CountableHomeomorphismGroup.out (X := X)
  have := CountableHomeomorphismGroup.out (X := Y)
  obtain ⟨f, hf⟩ := exists_surjection_of_traces X Y
  exact ⟨hf.countable⟩

/-- For finitely many clopen sets, finiteness passes in both directions. -/
theorem finiteHomeomorphismGroup_sum_iff (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y]
    [Finite (Clopens X)] [Finite (Clopens Y)] :
    FiniteHomeomorphismGroup (X ⊕ Y) ↔ FiniteHomeomorphismGroup X ∧ FiniteHomeomorphismGroup Y := by
  have := finiteClopens_sum X Y
  rw [finiteHomeomorphismGroup_sum_iff_finite_traces, ← and_assoc, and_iff_left (by infer_instance)]

/-- Countability of the clopen algebra is preserved by binary sums. -/
theorem countableClopens_sum (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y]
    [Countable (Clopens X)] [Countable (Clopens Y)] : Countable (Clopens (X ⊕ Y)) := by
  let traces : Clopens (X ⊕ Y) → Clopens X × Clopens Y := fun U ↦
    (⟨Sum.inl ⁻¹' (U : Set (X ⊕ Y)), U.isClopen.preimage continuous_inl⟩,
      ⟨Sum.inr ⁻¹' (U : Set (X ⊕ Y)), U.isClopen.preimage continuous_inr⟩)
  apply Injective.countable (f := traces)
  intro U V h
  apply SetLike.ext
  rintro (x | y)
  · exact SetLike.ext_iff.mp (congrArg Prod.fst h) x
  · exact SetLike.ext_iff.mp (congrArg Prod.snd h) y

/-- With countable clopen algebras, countability passes in both directions. -/
theorem countableHomeomorphismGroup_sum_iff (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y]
    [Countable (Clopens X)] [Countable (Clopens Y)] :
    CountableHomeomorphismGroup (X ⊕ Y) ↔
      CountableHomeomorphismGroup X ∧ CountableHomeomorphismGroup Y := by
  have := countableClopens_sum X Y
  rw [countableHomeomorphismGroup_sum_iff_countable_traces, ← and_assoc,
    and_iff_left (by infer_instance)]

private theorem pow_apply (h : X ≃ₜ X) (n : ℕ) (x : X) : (h ^ n) x = (h : X → X)^[n] x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => rw [pow_succ, Homeomorph.mul_apply, ih, iterate_succ_apply]

private theorem pow_sumCongr (f : X ≃ₜ X) (g : Y ≃ₜ Y) (n : ℕ) :
    (f.sumCongr g) ^ n = (f ^ n).sumCongr (g ^ n) := by
  induction n with
  | zero => ext z; cases z <;> rfl
  | succ n ih =>
    rw [pow_succ, pow_succ, pow_succ, ih]
    ext z
    cases z <;> rfl

private theorem exists_pow_eq_one [TorsionHomeomorphismGroup X] (f : X ≃ₜ X) :
    ∃ n : ℕ, 0 < n ∧ f ^ n = 1 := by
  obtain ⟨n, hn, he⟩ := TorsionHomeomorphismGroup.out f
  refine ⟨n, hn, ?_⟩
  ext x
  rw [pow_apply, he]
  rfl

/-- When the factors are torsion, it suffices that each homeomorphism have a positive
power preserving the left summand. -/
theorem torsionHomeomorphismGroup_sum_iff_returns (X Y : Type*)
    [TopologicalSpace X] [TopologicalSpace Y] :
    TorsionHomeomorphismGroup (X ⊕ Y) ↔
      TorsionHomeomorphismGroup X ∧ TorsionHomeomorphismGroup Y ∧
        ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), ∃ n : ℕ, 0 < n ∧ summandTrace (h ^ n) = summandTrace 1 := by
  constructor
  · intro _
    refine ⟨sum_torsion_reflects (Y := Y) |>.1, sum_torsion_reflects (X := X) |>.2,
      fun h ↦ ?_⟩
    obtain ⟨n, hn, he⟩ := exists_pow_eq_one h
    exact ⟨n, hn, congrArg summandTrace he⟩
  rintro ⟨_, _, hr⟩
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨n, hn, ht⟩ := hr h
  obtain ⟨f, g, he⟩ := exists_sumCongr_of_preserves (h ^ n) (SetLike.ext_iff.mp ht)
  obtain ⟨j, hj, hf⟩ := exists_pow_eq_one f
  obtain ⟨k, hk, hg⟩ := exists_pow_eq_one g
  refine ⟨n * (j * k), Nat.mul_pos hn (Nat.mul_pos hj hk), funext fun z ↦ ?_⟩
  rw [← pow_apply, pow_mul, he, pow_sumCongr, pow_mul, hf, one_pow, Nat.mul_comm j k,
    pow_mul, hg, one_pow]
  cases z <;> rfl

/-- Torsion passes in both directions when the set of traces is finite. -/
theorem torsionHomeomorphismGroup_sum_iff_of_finite_traces (X Y : Type*)
    [TopologicalSpace X] [TopologicalSpace Y]
    [Finite (range (summandTrace (X := X) (Y := Y)))] :
    TorsionHomeomorphismGroup (X ⊕ Y) ↔
      TorsionHomeomorphismGroup X ∧ TorsionHomeomorphismGroup Y := by
  rw [torsionHomeomorphismGroup_sum_iff_returns]
  suffices ∀ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), ∃ n : ℕ, 0 < n ∧ summandTrace (h ^ n) = summandTrace 1 by
    rw [and_iff_left this]
  intro h
  let tr (n : ℕ) : range (summandTrace (X := X) (Y := Y)) :=
    ⟨summandTrace (h ^ n), mem_range_self _⟩
  obtain ⟨i, j, hlt, he⟩ : ∃ i j, i < j ∧ tr i = tr j := by
    obtain ⟨i, j, hne, he⟩ := Finite.exists_ne_map_eq_of_infinite tr
    exact hne.lt_or_gt.elim (fun h ↦ ⟨i, j, h, he⟩) fun h ↦ ⟨j, i, h, he.symm⟩
  refine ⟨j - i, Nat.sub_pos_of_lt hlt, ?_⟩
  apply SetLike.ext
  intro z
  obtain ⟨x, rfl⟩ := (h ^ i).surjective z
  change (h ^ (j - i)) ((h ^ i) x) ∈ range Sum.inl ↔ (h ^ i) x ∈ range Sum.inl
  rw [← Homeomorph.mul_apply, ← pow_add, Nat.sub_add_cancel hlt.le]
  exact (SetLike.ext_iff.mp (congrArg Subtype.val he) x).symm

/-- For finitely many clopen sets, torsion passes in both directions. -/
theorem torsionHomeomorphismGroup_sum_iff (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y]
    [Finite (Clopens X)] [Finite (Clopens Y)] :
    TorsionHomeomorphismGroup (X ⊕ Y) ↔
      TorsionHomeomorphismGroup X ∧ TorsionHomeomorphismGroup Y := by
  have := finiteClopens_sum X Y
  exact torsionHomeomorphismGroup_sum_iff_of_finite_traces X Y

end TopologyByExample.IndependentProjection
