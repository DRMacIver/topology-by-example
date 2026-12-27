/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.SubsetCode

/-!
# Reading P-ideals in the universe

A sequence of members of the ideal is a function to the corresponding
subtype. Applying the graph coding to this subtype transports the P-property
without choosing any default member of the ideal.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StationaryIdeal


open Set TightReflection

variable {X : Type} {K : ZFSet.{0}} (c : UniverseCode X K)

/-- The power-set coding sends a subset to its usual code. -/
theorem pow_enc (s : Set X) : c.pow.enc s = c.subsetCode s := rfl

/-- The P-property of an arbitrary coded family. -/
theorem directed_iff {J : Set (Set X)} :
    Directed U ZFSet.omega (c.pow.subsetCode J) ↔
      ∀ f : ℕ → Set X, (∀ n, f n ∈ J) → ∃ B ∈ J, ∀ n, (f n \ B).Finite := by
  let d := members c.pow J
  let t := UniverseCode.nat
  constructor
  · intro h f hf
    let g (n : ℕ) : J := ⟨f n, hf n⟩
    have hfun := t.isFunc_graph d g
    obtain ⟨B, hb, h⟩ := h _ (mem_univ _) hfun
    obtain ⟨b, hbj, rfl⟩ := c.pow.mem_subsetCode.mp hb
    refine ⟨b, hbj, fun n ↦ (almost_code c).mp (h _ (t.mem n) _ (d.mem (g n)) ?_)⟩
    change ZFSet.pair _ (d.enc (g n)) ∈ _
    rw [← t.apply_graph d g n]
    exact pair_apply_mem (isFunction_of_isFunc hfun) ((dom_eq_of_isFunc hfun).symm ▸ t.mem n)
  intro h F hF hfun
  obtain ⟨g, rfl⟩ := ((t.maps d).mem_iff F).mp
    ((TransitiveModel.mem_funsIn (mem_univ _) (mem_univ _)).mpr ⟨hF, hfun⟩)
  obtain ⟨B, hb, h⟩ := h (fun n ↦ (g n).val) fun n ↦ (g n).property
  refine ⟨_, c.pow.enc_mem.mpr hb, fun x hx A _ he ↦ ?_⟩
  obtain ⟨n, rfl⟩ := (t.mem_iff _).mp hx
  have heq := apply_eq_of_mem (isFunction_of_isFunc hfun) he
  change apply (t.graph d g) (t.enc n) = A at heq
  rw [t.apply_graph] at heq
  subst A
  exact (almost_code c).mpr (h n)

/-- Exact correspondence for the ideal hypotheses. -/
theorem ideal_iff {J : Set (Set X)} {S : Set X} :
    IdealAt U ZFSet.omega (c.subsetCode S) (c.pow.subsetCode J) ↔
      (∀ A ∈ J, A ⊆ S ∧ A.Countable) ∧
      (∀ A ⊆ S, A.Finite → A ∈ J) ∧
      (∀ A ∈ J, ∀ B ⊆ A, B ∈ J) ∧
      (∀ A ∈ J, ∀ B ∈ J, A ∪ B ∈ J) ∧
      ∀ f : ℕ → Set X, (∀ n, f n ∈ J) → ∃ B ∈ J, ∀ n, (f n \ B).Finite := by
  have he (s : Set X) : c.subsetCode s ∈ c.pow.subsetCode J ↔ s ∈ J := c.pow.enc_mem
  simp only [IdealAt, directed_iff c, c.pow.all_subset_iff, c.pow.ex_subset_iff,
    pow_enc c, all_sub c, subset_iff c, countable_code c, finite_code c, he]
  constructor
  · rintro ⟨h₁, h₂, h₃, h₄, h₅⟩
    refine ⟨h₁, h₂, h₃, fun A ha B hb ↦ ?_, h₅⟩
    obtain ⟨C, hc, ha', hb'⟩ := h₄ A ha B hb
    exact h₃ C hc _ (union_subset ha' hb')
  rintro ⟨h₁, h₂, h₃, h₄, h₅⟩
  exact ⟨h₁, h₂, h₃, fun A ha B hb ↦
    ⟨_, h₄ A ha B hb, subset_union_left, subset_union_right⟩, h₅⟩

/-- Exact correspondence for the two stationary homogeneous alternatives. -/
theorem outcome_iff {J : Set (Set Idx)} {S : Set Idx} :
    Outcome U ZFSet.omega omegaOneOrd.toZFSet (idxCode.subsetCode S) (idxCode.pow.subsetCode J) ↔
      (∃ E ⊆ S, IsStationary E ∧ ∀ A ⊆ E, A.Countable → A ∈ J) ∨
        ∃ D ⊆ S, IsStationary D ∧ ∀ A ⊆ D, A ∈ J → A.Finite := by
  have he (s : Set Idx) : idxCode.subsetCode s ∈ idxCode.pow.subsetCode J ↔ s ∈ J :=
    idxCode.pow.enc_mem
  simp only [Outcome, ex_sub idxCode, all_sub idxCode, he, countable_code, finite_code,
    stationary_code]

/-- The interpretation is P₂₂ on all stationary domains. -/
theorem univ_iff : InModel U ↔ P22 := by
  unfold InModel
  rw [aleph1In_univ_eq_omegaOneOrd]
  constructor
  · intro h S hs J h₁ h₂ h₃ h₄ h₅
    exact outcome_iff.mp (h _ (mem_univ _) (stationary_code.mpr hs) _ (mem_univ _)
      ((ideal_iff idxCode).mpr ⟨h₁, h₂, h₃, h₄, h₅⟩))
  intro h S _ hs J _ hj
  obtain ⟨s, rfl⟩ := decode idxCode hs.1
  have hsub : J ⊆ TransitiveModel.powersetIn U omegaOneOrd.toZFSet := by
    intro A ha
    exact (TransitiveModel.mem_powersetIn (mem_univ _)).mpr
      ⟨mem_univ _, fun _ hx ↦ hs.1 ((hj.1 A ha).1 hx)⟩
  obtain ⟨j, rfl⟩ := decode idxCode.pow hsub
  obtain ⟨h₁, h₂, h₃, h₄, h₅⟩ := (ideal_iff idxCode).mp hj
  exact outcome_iff.mpr (h s (stationary_code.mp hs) j h₁ h₂ h₃ h₄ h₅)

/-- Faithfulness of the closed P₂₂ sentence. -/
theorem faithful : Satisfies U sentence_exists.choose ↔ P22 :=
  (sentence_exists.choose_spec.2 _).trans univ_iff

end TopologyByExample.Forcing.StationaryIdeal
