/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.Axioms.LeafBundle001
public import TopologyByExample.Spaces.NiemytzkiOver
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer036

/-!
# A nonmetrizable compactum with a second countable `Σ⁰_ω` universal

Under Martin's axiom for `ℵ₁` dense sets and `𝔠 = ℵ₂` there is an uncountable set `A` of reals all
of whose subsets are relative `G_δ`-sets (a `Q`-set). Let `X` be the one-point compactification of
the discrete space `A`. A subset of `X` is given by a code for a `G_δ`-set of reals and by one bit
for the point at infinity. The codes form a second countable space, and the resulting universal set
is the union of a `G_δ`-set and a closed set. So `X` has a `Σ⁰_ω` universal parameterized by a
second countable space, but it is not metrizable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SigmaUniversal

open Opit2Ch57To70

/-- The codes: a matrix of bits for a `G_δ`-set of reals, and a bit for the point at infinity. -/
abbrev Code : Type := (ℕ × ℕ → Bool) × Bool

section

variable {A : Set ℝ} (b : ℕ → Set ℝ)

/-- The universal set. -/
def universal (A : Set ℝ) (b : ℕ → Set ℝ) : Set (Code × OnePoint A) :=
  {p | ∃ a : A, p.2 = ↑a ∧ ∀ n, ∃ k, p.1.1 (n, k) = true ∧ (a : ℝ) ∈ b k} ∪
    {p | p.2 = OnePoint.infty ∧ p.1.2 = true}

variable [TopologicalSpace A] [DiscreteTopology A]

theorem isOpen_part (n : ℕ) : IsOpen {p : Code × OnePoint A |
    ∃ a : A, p.2 = ↑a ∧ ∃ k, p.1.1 (n, k) = true ∧ (a : ℝ) ∈ b k} := by
  have h : {p : Code × OnePoint A |
      ∃ a : A, p.2 = ↑a ∧ ∃ k, p.1.1 (n, k) = true ∧ (a : ℝ) ∈ b k} =
      ⋃ (a : A) (k : ℕ) (_ : (a : ℝ) ∈ b k),
        {c : Code | c.1 (n, k) = true} ×ˢ {(a : OnePoint A)} := by
    ext p
    simp only [mem_ofPred_eq, mem_iUnion, mem_prod, mem_singleton_iff, exists_prop]
    constructor
    · rintro ⟨a, h1, k, h2, h3⟩
      exact ⟨a, k, h3, h2, h1⟩
    · rintro ⟨a, k, h3, h2, h1⟩
      exact ⟨a, h1, k, h2, h3⟩
  rw [h]
  refine isOpen_iUnion fun a ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ IsOpen.prod ?_ ?_
  · exact (isOpen_discrete {true}).preimage
      ((continuous_apply (n, k)).comp continuous_fst : Continuous fun c : Code ↦ c.1 (n, k))
  · have h1 : ({(a : OnePoint A)} : Set (OnePoint A)) = (↑) '' ({a} : Set A) := by simp
    rw [h1]
    exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)

theorem isSigmaOmegaSet_universal : IsSigmaOmegaSet (universal A b) := by
  let P₀ : Set (Code × OnePoint A) :=
    {p | ∃ a : A, p.2 = ↑a ∧ ∀ n, ∃ k, p.1.1 (n, k) = true ∧ (a : ℝ) ∈ b k}
  let P₁ : Set (Code × OnePoint A) := {p | p.2 = OnePoint.infty ∧ p.1.2 = true}
  let O : ℕ → Set (Code × OnePoint A) := fun n ↦
    {p | ∃ a : A, p.2 = ↑a ∧ ∃ k, p.1.1 (n, k) = true ∧ (a : ℝ) ∈ b k}
  have h₀ : ⋃ n, (O n)ᶜ = P₀ᶜ := by
    rw [← compl_iInter]
    congr 1
    ext p
    simp only [O, P₀, mem_iInter, mem_ofPred_eq]
    constructor
    · intro h
      obtain ⟨a, ha, -⟩ := h 0
      refine ⟨a, ha, fun n ↦ ?_⟩
      obtain ⟨a', ha', h1⟩ := h n
      have h2 : a = a' := OnePoint.coe_injective (ha.symm.trans ha')
      rwa [← h2] at h1
    · rintro ⟨a, ha, h⟩ n
      exact ⟨a, ha, h n⟩
  have h₁ : IsOpen P₁ᶜ := by
    have h1 : IsClosed P₁ := (OnePoint.isClosed_infty.preimage continuous_snd).inter
      ((isClosed_discrete {true}).preimage (continuous_snd.comp continuous_fst))
    exact h1.isOpen_compl
  refine ⟨fun k ↦ if k = 0 then 1 else 0, fun k ↦ if k = 0 then P₀ else P₁, fun k ↦ ?_, ?_⟩
  · by_cases hk : k = 0
    · simp only [hk, ↓reduceIte]
      refine ⟨fun j S ↦ (j = 0 ∧ IsOpen S) ∨ (j = 1 ∧ S = P₀ᶜ), Or.inr ⟨rfl, rfl⟩, ?_, ?_⟩
      · rintro S (h | h)
        · exact h.2
        · exact absurd h.1 (by simp)
      · rintro j S (h | ⟨h, rfl⟩)
        · exact absurd h.1 (by simp)
        · obtain rfl : j = 0 := by simpa using h
          exact ⟨fun n ↦ (O n)ᶜ, fun n ↦ Or.inl ⟨rfl, by
            rw [compl_compl]
            exact isOpen_part b n⟩, h₀⟩
    · simp only [hk, ↓reduceIte]
      refine ⟨fun j S ↦ j = 0 ∧ IsOpen S, ⟨rfl, h₁⟩, fun S h ↦ h.2, ?_⟩
      rintro j S ⟨h, -⟩
      exact absurd h (by simp)
  · ext p
    simp only [mem_iUnion]
    constructor
    · rintro ⟨k, hk⟩
      by_cases h : k = 0
      · exact Or.inl (by simpa only [h, ↓reduceIte] using hk)
      · exact Or.inr (by simpa only [h, ↓reduceIte] using hk)
    · rintro (h | h)
      · exact ⟨0, by simpa only [↓reduceIte] using h⟩
      · exact ⟨1, by simpa only [one_ne_zero, ↓reduceIte] using h⟩

omit [TopologicalSpace A] [DiscreteTopology A] in
/-- Every subset of the compactification of a `Q`-set is a slice. -/
theorem exists_slice (hA : IsRealQSet A) (hb : IsTopologicalBasis (range b))
    (V : Set (OnePoint A)) : ∃ c : Code, {x | (c, x) ∈ universal A b} = V := by
  classical
  obtain ⟨F, hF, hFV⟩ := hA {r | ∃ h : r ∈ A, ((⟨r, h⟩ : A) : OnePoint A) ∉ V}
    fun r ⟨h, _⟩ ↦ h
  have hmem (a : A) : (a : OnePoint A) ∈ V ↔ ∀ n, (a : ℝ) ∉ F n := by
    have h1 : (a : ℝ) ∈ {r | ∃ h : r ∈ A, ((⟨r, h⟩ : A) : OnePoint A) ∉ V} ↔
        (a : ℝ) ∈ ⋃ n, F n ∩ A := by rw [hFV]
    have h2 : (a : ℝ) ∈ {r | ∃ h : r ∈ A, ((⟨r, h⟩ : A) : OnePoint A) ∉ V} ↔
        (a : OnePoint A) ∉ V := ⟨fun ⟨_, h⟩ ↦ h, fun h ↦ ⟨a.property, h⟩⟩
    rw [h2] at h1
    rw [← not_iff_not, h1]
    simp [a.property]
  refine ⟨(fun p ↦ decide (b p.2 ⊆ (F p.1)ᶜ), decide (OnePoint.infty ∈ V)), ?_⟩
  ext x
  induction x using OnePoint.rec with
  | infty =>
    constructor
    · rintro (⟨a, h, -⟩ | ⟨-, h⟩)
      · exact absurd h (OnePoint.infty_ne_coe a)
      · exact of_decide_eq_true h
    · exact fun h ↦ Or.inr ⟨rfl, decide_eq_true h⟩
  | coe a =>
    rw [hmem a]
    constructor
    · rintro (⟨a', h, h1⟩ | ⟨h, -⟩) n
      · obtain rfl := OnePoint.coe_injective h
        obtain ⟨k, h2, h3⟩ := h1 n
        exact of_decide_eq_true h2 h3
      · exact absurd h (OnePoint.coe_ne_infty a)
    · refine fun h ↦ Or.inl ⟨a, rfl, fun n ↦ ?_⟩
      obtain ⟨_, ⟨k, rfl⟩, h1, h2⟩ := hb.exists_subset_of_mem_open
        (show (a : ℝ) ∈ (F n)ᶜ from h n) (hF n).isOpen_compl
      exact ⟨k, decide_eq_true h2, h1⟩

end

/-- Under `MA(ℵ₁)` and `𝔠 = ℵ₂` there is a compact Hausdorff space which is not metrizable, but has
a `Σ⁰_ω` universal parameterized by a second countable space. -/
theorem op2643_of_ma (h : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1) ∧
    Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ GalwayCompactSigmaOmegaUniversalSecondCountableMetrizable := by
  intro H
  obtain ⟨hfull, hnCH⟩ := Forcing.martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2 h
  obtain ⟨A, hA, hc⟩ := Solutions.NiemytzkiQSet.exists_isRealQSet_mk_eq_aleph_one
    (SetTheory.martinsAxiomSigmaCentred_of_martinsAxiom hfull) hnCH
  have hunc : ¬ Countable A := fun h1 ↦ by
    have h2 := Cardinal.mk_le_aleph0_iff.2 h1
    rw [hc] at h2
    exact absurd h2 (not_le.2 Cardinal.aleph0_lt_aleph_one)
  let : TopologicalSpace A := ⊥
  have : DiscreteTopology A := ⟨rfl⟩
  obtain ⟨b, hb⟩ : ∃ b : ℕ → Set ℝ, IsTopologicalBasis (range b) := by
    obtain ⟨V, hV, -⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open (mem_univ 0)
      isOpen_univ
    obtain ⟨b, hb⟩ := (countable_countableBasis ℝ).exists_eq_range ⟨V, hV⟩
    exact ⟨b, hb ▸ isBasis_countableBasis ℝ⟩
  have hm : MetrizableSpace (OnePoint A) := H (OnePoint A) Code inferInstance inferInstance
    inferInstance inferInstance inferInstance
    ⟨universal A b, isSigmaOmegaSet_universal b, fun V _ ↦ exists_slice b hA hb V⟩
  let := metrizableSpaceMetric (OnePoint A)
  have : SecondCountableTopology (OnePoint A) := inferInstance
  have : SecondCountableTopology A :=
    OnePoint.isOpenEmbedding_coe.isInducing.secondCountableTopology
  exact hunc (separableSpace_iff_countable.1 inferInstance)

end TopologyByExample.OpenProblems.Resolved.SigmaUniversal
