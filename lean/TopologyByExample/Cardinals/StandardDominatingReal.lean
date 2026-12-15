/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NaturalsContinuumPower
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Cofinality of pointwise orders over the reals

The pointwise orders on families of natural numbers and on families of finite
subsets of an infinite set of size at most continuum have the same cofinality
when indexed by the reals. We use the closed discrete family of distance codes
to handle the passage from numbers to finite subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

/-- The cofinality of the pointwise order on natural-valued functions on the reals. -/
def dominatingReal : Cardinal.{0} :=
  sInf {κ | ∃ F : Set (ℝ → ℕ), IsCofinal F ∧ #F = κ}

theorem exists_dominatingReal : ∃ F : Set (ℝ → ℕ), IsCofinal F ∧ #F = dominatingReal :=
  show sInf {κ | ∃ F : Set (ℝ → ℕ), IsCofinal F ∧ #F = κ} ∈
    {κ | ∃ F : Set (ℝ → ℕ), IsCofinal F ∧ #F = κ} from
  csInf_mem ⟨_, univ, fun f ↦ ⟨f, mem_univ f, le_rfl⟩, rfl⟩

theorem dominatingReal_le {F : Set (ℝ → ℕ)} (h : IsCofinal F) : dominatingReal ≤ #F :=
  csInf_le' ⟨F, h, rfl⟩

theorem continuum_lt_dominatingReal : 𝔠 < dominatingReal := by
  obtain ⟨F, hf, he⟩ := exists_dominatingReal
  rw [← he, lt_iff_not_ge]
  intro h
  obtain ⟨e⟩ : #F ≤ #ℝ := h.trans_eq mk_real.symm
  let g (x : F) := x.val (e x) + 1
  obtain ⟨f, hF, hle⟩ := hf (Function.extend e g (fun _ ↦ 0))
  have hb := hle (e ⟨f, hF⟩)
  rw [e.injective.extend_apply] at hb
  exact Nat.not_succ_le_self _ hb

theorem dominatingReal_le_power : dominatingReal ≤ 2 ^ 𝔠 := by
  refine (dominatingReal_le (F := univ) (fun f ↦ ⟨f, mem_univ f, le_rfl⟩)).trans ?_
  rw [mk_univ, mk_arrow, lift_id, lift_id, mk_real, mk_nat]
  apply (power_le_power_right aleph0_le_continuum).trans_eq
  calc
    𝔠 ^ 𝔠 = (2 ^ ℵ₀ : Cardinal) ^ 𝔠 := by rw [two_power_aleph0]
    _ = 2 ^ 𝔠 := by rw [← power_mul, aleph0_mul_eq aleph0_le_continuum]

theorem dominatingReal_le_of_finset {A : Type} [Infinite A] {F : Set (ℝ → Finset A)}
    (h : IsCofinal F) : dominatingReal ≤ #F := by
  classical
  let e := Infinite.natEmbedding A
  let g (f : F) (t : ℝ) := ((f.val t).preimage e e.injective.injOn).sup id
  apply (dominatingReal_le (F := range g) ?_).trans mk_range_le
  intro k
  obtain ⟨f, hf, hle⟩ := h (fun t ↦ {e (k t)})
  refine ⟨_, mem_range_self (f := g) ⟨f, hf⟩, fun t ↦ ?_⟩
  exact Finset.le_sup (f := id) (Finset.mem_preimage.mpr
    (show e (k t) ∈ f t from hle t (Finset.mem_singleton_self _)))

open NaturalsContinuumPower

/-- A pointwise bound allows only finitely many members of the distance code. -/
theorem finite_distance_codes {A : Type} (e : A ↪ unitInterval) (g : unitInterval → ℕ) :
    {a | ∀ i, distanceCode (e a) i ≤ g i}.Finite := by
  have hc : IsCompact {x : unitInterval → ℕ | ∀ i, x i ≤ g i} :=
    isCompact_pi_infinite (s := fun i ↦ Iic (g i)) fun i ↦ (finite_Iic _).isCompact
  have hf := (hc.inter_right isClosed_range_distanceCode).finite
    (isDiscrete_range_distanceCode.mono inter_subset_right)
  exact (hf.preimage (distanceCode_injective.comp e.injective).injOn).subset
    (fun a ha ↦ ⟨ha, mem_range_self _⟩)

theorem exists_cofinal_finset {A : Type} (ha : #A ≤ 𝔠) :
    ∃ F : Set (ℝ → Finset A), IsCofinal F ∧ #F ≤ dominatingReal := by
  obtain ⟨e⟩ : #A ≤ #unitInterval := ha.trans_eq mk_unitInterval.symm
  obtain ⟨i⟩ : Nonempty ((ℝ × unitInterval) ≃ ℝ) := Cardinal.eq.mp (by
    rw [mk_prod, lift_id, lift_id, mk_real, mk_unitInterval, mul_eq_self aleph0_le_continuum])
  obtain ⟨F, hf, he⟩ := exists_dominatingReal
  let g (f : F) (t : ℝ) := (finite_distance_codes e (fun u ↦ f.val (i (t, u)))).toFinset
  refine ⟨range g, ?_, mk_range_le.trans_eq he⟩
  intro k
  obtain ⟨f, hF, hle⟩ := hf (fun r ↦ (k (i.symm r).1).sup
    (fun a ↦ distanceCode (e a) (i.symm r).2))
  refine ⟨_, mem_range_self (f := g) ⟨f, hF⟩, fun t a ha' ↦ ?_⟩
  apply (Set.Finite.mem_toFinset _).mpr
  intro u
  have hb := hle (i (t, u))
  simp only [i.symm_apply_apply] at hb
  exact (Finset.le_sup (f := fun a ↦ distanceCode (e a) u) ha').trans hb

assert_standard_axioms continuum_lt_dominatingReal
assert_standard_axioms dominatingReal_le_power
assert_standard_axioms exists_cofinal_finset

end TopologyByExample.Cardinals.Standard
