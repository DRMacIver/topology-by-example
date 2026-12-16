/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PSpaces

/-!
# A P-space of cardinality `𝔠` whose weight exceeds `𝔠`

The space `TopologyByExample.TraceCodeSpace`.

Let `G = (ℕ → ℝ) × (ℕ → ℕ → Bool)`, a set of cardinality `𝔠`. A point `(s, h)` of `G` codes a
countable set of reals `{s k}` and a countable family of its subsets, the `n`-th consisting of the
`s k` with `h n k = true`. For `T ⊆ ℝ` let `A T` be the set of codes whose family contains the
trace of `T`. This family of `2^𝔠` subsets of `G` is *independent* in the sense that no `A T` is
covered by countably many other members: given countably many sets `T' ≠ T`, choose for each a
real `α` on which `T` and `T'` differ, and code the set of these reals together with the trace of
`T` alone.

The space is `G` with one extra point `∞`; every point of `G` is isolated, and a set containing
`∞` is open when it contains every point of `G` outside some countable union of members `A T`.
Countable unions of countable families are countable, so this is a P-space; it has cardinality
`𝔠`. In a base, each member around `∞` contains all of `G` outside countably many members `A T`,
and by independence every `T` must occur among these countably many for some basic set inside the
complement of `A T`. So a base of size at most `𝔠` would mention at most `𝔠` sets `T`, fewer than
`2^𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample

namespace TraceCodeSpace

/-- Codes of a countable set of reals together with a countable family of its subsets. -/
abbrev Code : Type := (ℕ → ℝ) × (ℕ → ℕ → Bool)

/-- The codes whose family contains the trace of `T`. -/
def A (T : Set ℝ) : Set Code := {g | ∃ n, ∀ k, (g.1 k ∈ T ↔ g.2 n k = true)}

/-- No member `A T` is covered by countably many other members. -/
theorem exists_mem_A_notMem (T : Set ℝ) {C : Set (Set ℝ)} (hC : C.Countable) (hT : T ∉ C) :
    ∃ g ∈ A T, ∀ T' ∈ C, g ∉ A T' := by
  classical
  obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp hC
  let α : ℕ → ℝ := fun m ↦ Classical.epsilon fun x ↦ ¬(x ∈ T ↔ x ∈ f m)
  refine ⟨(α, fun _ k ↦ decide (α k ∈ T)), ⟨0, fun k ↦ (decide_eq_true_iff).symm⟩, ?_⟩
  rintro T' hT' ⟨n, hn⟩
  obtain ⟨m, rfl⟩ := hf hT'
  have hne : ∃ x, ¬(x ∈ T ↔ x ∈ f m) := by
    by_contra h
    push Not at h
    exact hT (Set.ext h ▸ hT')
  have hspec := Classical.epsilon_spec hne
  exact hspec (by simpa using (hn m).symm)

end TraceCodeSpace

/-- `G` with one extra point at which neighbourhoods omit countably many members `A T`. -/
def TraceCodeSpace : Type := Option TraceCodeSpace.Code

namespace TraceCodeSpace

/-- The topology of `TraceCodeSpace`: points of `G` are isolated, and a neighbourhood of the
extra point contains all of `G` outside countably many members `A T`. -/
instance : TopologicalSpace TraceCodeSpace where
  IsOpen U := (none : Option Code) ∈ U →
    ∃ C : Set (Set ℝ), C.Countable ∧ ∀ g, (∀ T ∈ C, g ∉ A T) → (some g : Option Code) ∈ U
  isOpen_univ _ := ⟨∅, countable_empty, fun _ _ ↦ mem_univ _⟩
  isOpen_inter U V hU hV h := by
    obtain ⟨C, hC, hCU⟩ := hU h.1
    obtain ⟨D, hD, hDV⟩ := hV h.2
    exact ⟨C ∪ D, hC.union hD, fun g hg ↦
      ⟨hCU g fun T hT ↦ hg T (Or.inl hT), hDV g fun T hT ↦ hg T (Or.inr hT)⟩⟩
  isOpen_sUnion S hS h := by
    obtain ⟨U, hUS, hU⟩ := mem_sUnion.mp h
    obtain ⟨C, hC, hCU⟩ := hS U hUS hU
    exact ⟨C, hC, fun g hg ↦ mem_sUnion.mpr ⟨U, hUS, hCU g hg⟩⟩

/-- The open sets of `TraceCodeSpace`. -/
theorem isOpen_iff {U : Set TraceCodeSpace} : IsOpen U ↔ ((none : Option Code) ∈ U →
    ∃ C : Set (Set ℝ), C.Countable ∧ ∀ g, (∀ T ∈ C, g ∉ A T) → (some g : Option Code) ∈ U) :=
  Iff.rfl

/-- `TraceCodeSpace` is a P-space. -/
theorem pSpace : PSpace TraceCodeSpace := by
  refine ⟨fun s ⟨S, hSo, hSc, hs⟩ ↦ isOpen_iff.mpr fun hn ↦ ?_⟩
  subst hs
  have : ∀ t ∈ S, ∃ C : Set (Set ℝ), C.Countable ∧
      ∀ g, (∀ T ∈ C, g ∉ A T) → (some g : Option Code) ∈ t :=
    fun t ht ↦ isOpen_iff.mp (hSo t ht) (mem_sInter.mp hn t ht)
  choose C hC hCt using this
  refine ⟨⋃ t ∈ S, ⋃ (ht : t ∈ S), C t ht, hSc.biUnion fun t _ ↦ countable_iUnion fun ht ↦ hC t ht,
    fun g hg ↦ mem_sInter.mpr fun t ht ↦ hCt t ht g fun T hT ↦ hg T ?_⟩
  exact mem_biUnion ht (mem_iUnion.mpr ⟨ht, hT⟩)

/-- `TraceCodeSpace` has cardinality `𝔠`. -/
theorem mk_space : #TraceCodeSpace = 𝔠 := by
  have hreal : #(ℕ → ℝ) = 𝔠 := by
    rw [mk_arrow, mk_real, mk_nat]
    simp [continuum_power_aleph0]
  have hbool : #(ℕ → ℕ → Bool) = 𝔠 := by
    rw [mk_arrow, mk_arrow, mk_bool, mk_nat]
    simp [two_power_aleph0, continuum_power_aleph0]
  change #(Option Code) = 𝔠
  rw [mk_option, mk_prod, hreal, hbool]
  simpa using continuum_add_nat 1

/-- `TraceCodeSpace` does not have weight at most `𝔠`. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum TraceCodeSpace := by
  rintro ⟨B, hB, hBc⟩
  classical
  have hC : ∀ b : B, ∃ C : Set (Set ℝ), C.Countable ∧ ((none : Option Code) ∈ b.val →
      ∀ g, (∀ T ∈ C, g ∉ A T) → (some g : Option Code) ∈ b.val) := by
    intro b
    by_cases hn : (none : Option Code) ∈ b.val
    · obtain ⟨C, hC, hCb⟩ := isOpen_iff.mp (hB.isOpen b.property) hn
      exact ⟨C, hC, fun _ ↦ hCb⟩
    · exact ⟨∅, countable_empty, fun h ↦ (hn h).elim⟩
  choose C hCc hCb using hC
  have he : ∀ b : B, ∃ e : ℕ → Set ℝ, C b ⊆ range e := fun b ↦
    countable_iff_exists_subset_range.mp (hCc b)
  choose e he using he
  have hsurj : Function.Surjective fun p : B × ℕ ↦ e p.1 p.2 := by
    intro T
    let N : Set TraceCodeSpace := {x | ∀ g, x = (some g : Option Code) → g ∉ A T}
    have hNo : IsOpen N := isOpen_iff.mpr fun _ ↦ ⟨{T}, countable_singleton T,
      fun g hg g' hg' ↦ Option.some_injective _ hg' ▸ hg T rfl⟩
    have hnN : (none : Option Code) ∈ N := fun g hg ↦ (Option.some_ne_none g hg.symm).elim
    obtain ⟨b, hbB, hnb, hbN⟩ := hB.exists_subset_of_mem_open hnN hNo
    have hT : T ∈ C ⟨b, hbB⟩ := by
      by_contra hT
      obtain ⟨g, hgT, hg⟩ := exists_mem_A_notMem T (hCc ⟨b, hbB⟩) hT
      exact hbN (hCb ⟨b, hbB⟩ hnb g hg) g rfl hgT
    obtain ⟨n, hn⟩ := he ⟨b, hbB⟩ hT
    exact ⟨(⟨b, hbB⟩, n), hn⟩
  have h1 : #(Set ℝ) ≤ #(B × ℕ) := mk_le_of_surjective hsurj
  rw [mk_set, mk_real, mk_prod, mk_nat] at h1
  simp only [lift_id] at h1
  have h2 : #B * ℵ₀ ≤ 𝔠 := (mul_le_mul' hBc le_rfl).trans continuum_mul_aleph0.le
  exact (cantor 𝔠).not_ge (h1.trans h2)

end TraceCodeSpace

end TopologyByExample
