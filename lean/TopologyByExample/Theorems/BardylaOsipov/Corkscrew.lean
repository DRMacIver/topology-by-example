/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Theorems.BardylaOsipov.Basic
public import TopologyByExample.Theorems.SparseTwin013

/-!
# The corkscrew step of the Bardyla–Osipov construction

Let `Y` be a space with two disjoint closed sets `H` and `K`, and let `X₀` be the double Jones
space `DoubleJones.Space d` built from them: integer-indexed copies of `Y`, glued alternately
along `H` and along `K`, with two ideal ends `neg` and `pos`. This file proves two facts about
it, used in the construction of S. Bardyla and A. Osipov, *On regular κ-bounded spaces admitting
only constant continuous mappings into T₁ spaces of pseudo-character ≤ κ* (arXiv:1912.10423,
preprint), where their space `R/∼` plays the role of `X₀`:

* `kappaBounded_space`: for infinite κ, if `Y` is κ-bounded, so is `X₀`;
* `apply_neg_eq_apply_pos`: suppose there are filters `FT ≤ 𝓟 H`, `FK ≤ 𝓟 K` such that every
  continuous map from `Y` to a `T₁` space `R` is eventually equal, along both filters, to one
  and the same value. Then every continuous map `X₀ → R` takes the same value at the two ends.

The second statement is the abstract form of the argument of the paper (where `Y` is a
Tychonoff-type plank and the filters are the tails of its two edges); phrasing it through
filters and through the library's double Jones construction is the agents' own arrangement of
the proof, which is not claimed as new.

The original proof was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman). The cardinal generalization was written by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologyByExample.DoubleJones
open Cardinal hiding univ

namespace TopologyByExample.BardylaOsipov

variable {Y : Type*} [TopologicalSpace Y] (d : Data Y)

/-- On the gluing set `H`, the levels `2k` and `2k+1` are identified. -/
theorem chart_two_mul_eq_of_mem_H (k : ℤ) {p : Y} (hp : p ∈ d.H) :
    d.chart (2 * k) p = d.chart (2 * k + 1) p := by
  simp only [Data.chart, Data.slot, hp, ↓reduceIte]
  congr 1
  omega

/-- On the gluing set `K`, the levels `2k-1` and `2k` are identified. -/
theorem chart_two_mul_sub_one_eq_of_mem_K (k : ℤ) {p : Y} (hp : p ∈ d.K) :
    d.chart (2 * k - 1) p = d.chart (2 * k) p := by
  have hH : p ∉ d.H := fun h ↦ disjoint_left.mp d.disjoint h hp
  simp only [Data.chart, Data.slot, hH, hp, ↓reduceIte]
  congr 1
  omega

/-- A point of a level is never one of the two ends. -/
theorem chart_ne_neg (n : ℤ) (p : Y) : d.chart n p ≠ Space.neg := by
  simp only [Data.chart, ne_eq, reduceCtorEq, not_false_eq_true]

/-- A point of a level is never one of the two ends. -/
theorem chart_ne_pos (n : ℤ) (p : Y) : d.chart n p ≠ Space.pos := by
  simp only [Data.chart, ne_eq, reduceCtorEq, not_false_eq_true]

/-- The set made of the two ends and, on each level `n`, of a compact set `C n`, is compact
in the two-ended sum. -/
theorem isCompact_ends_union (C : ℤ → Set Y) (hC : ∀ n, IsCompact (C n)) :
    IsCompact {p : Raw Y | match p with
      | .neg => True
      | .pos => True
      | .layer n y => y ∈ C n} := by
  apply isCompact_of_finite_subcover
  intro ι U hU hcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (show (Raw.neg : Raw Y) ∈ _ from trivial))
  obtain ⟨i₁, hi₁⟩ := mem_iUnion.mp (hcov (show (Raw.pos : Raw Y) ∈ _ from trivial))
  obtain ⟨N, hN⟩ := (Raw.isOpen_iff.mp (hU i₀)).2.1 hi₀
  obtain ⟨M, hM⟩ := (Raw.isOpen_iff.mp (hU i₁)).2.2 hi₁
  have hsub (n : ℤ) : Raw.layer n '' C n ⊆ ⋃ i, U i := by
    rintro _ ⟨y, hy, rfl⟩
    exact hcov (show Raw.layer n y ∈ _ from hy)
  choose t ht using fun n ↦ ((hC n).image (Raw.continuous_layer n)).elim_finite_subcover U hU
    (hsub n)
  classical
  refine ⟨{i₀, i₁} ∪ (Finset.Ioo N M).biUnion t, ?_⟩
  rintro (_ | _ | ⟨n, y⟩) hp
  · exact mem_iUnion₂.mpr ⟨i₀, by simp, hi₀⟩
  · exact mem_iUnion₂.mpr ⟨i₁, by simp, hi₁⟩
  · by_cases h1 : n ≤ N
    · exact mem_iUnion₂.mpr ⟨i₀, by simp, hN n h1 y⟩
    by_cases h2 : M ≤ n
    · exact mem_iUnion₂.mpr ⟨i₁, by simp, hM n h2 y⟩
    obtain ⟨i, hi, hiU⟩ := mem_iUnion₂.mp (ht n ⟨y, hp, rfl⟩)
    refine mem_iUnion₂.mpr ⟨i, ?_, hiU⟩
    exact Finset.mem_union_right _ (Finset.mem_biUnion.mpr
      ⟨n, Finset.mem_Ioo.mpr ⟨by omega, by omega⟩, hi⟩)

/-- The two-ended double Jones space preserves κ-boundedness. -/
theorem kappaBounded_space {κ : Cardinal} (hκ : ℵ₀ ≤ κ) (hY : KappaBounded κ Y) :
    KappaBounded κ (Space d) := by
  intro S hS
  set S' : Set (Raw Y) := d.quotient ⁻¹' S with hS'
  have hS'c : #S' ≤ κ := by
    rw [hS', ← biUnion_preimage_singleton]
    exact mk_biUnion_small hκ hS fun x _ ↦
      (le_aleph0_iff_set_countable.2 (d.finite_fibre x).countable).trans hκ
  have hinj (n : ℤ) : Function.Injective (Raw.layer (Y := Y) n) :=
    fun _ _ h ↦ (Raw.layer.inj h).2
  set C : ℤ → Set Y := fun n ↦ closure (Raw.layer n ⁻¹' S') with hC
  set Q : Set (Raw Y) := {p | match p with
    | .neg => True
    | .pos => True
    | .layer n y => y ∈ C n} with hQ
  have hQc : IsCompact Q :=
    isCompact_ends_union C fun n ↦ hY _ ((mk_preimage_of_injective _ _ (hinj n)).trans hS'c)
  have hQcl : IsClosed Q := by
    refine Raw.isClosed_iff.mpr ⟨fun n ↦ isClosed_closure, fun h ↦ (h trivial).elim,
      fun h ↦ (h trivial).elim⟩
  have hSQ : S ⊆ d.quotient '' Q := by
    intro x hx
    obtain ⟨z, rfl⟩ := d.surjective_quotient x
    refine ⟨z, ?_, rfl⟩
    rcases z with _ | _ | ⟨n, y⟩
    · trivial
    · trivial
    · exact subset_closure (show Raw.layer n y ∈ S' from hx)
  have hcl : closure S ⊆ d.quotient '' Q :=
    closure_minimal hSQ (d.isClosedMap Q hQcl)
  exact (hQc.image d.isQuotientMap.continuous).of_isClosed_subset isClosed_closure hcl

/-- The double Jones space over an `ω`-bounded space is `ω`-bounded. -/
theorem omegaBounded_space (hY : OmegaBounded Y) : OmegaBounded (Space d) :=
  fun S hS ↦ kappaBounded_space d le_rfl (fun T ht ↦ hY T (le_aleph0_iff_set_countable.1 ht))
    S (le_aleph0_iff_set_countable.2 hS)

/-- **Both ends are identified by continuous maps.** If every continuous map from `Y` to a `T₁`
space `R` is eventually constant, with one common value, along a filter on `H` and along a
filter on `K`, then every continuous map from the double Jones space to `R` agrees at the two
ends. -/
theorem apply_neg_eq_apply_pos {R : Type*} [TopologicalSpace R] [T1Space R]
    (FT FK : Filter Y) [FT.NeBot] [FK.NeBot] (hT : FT ≤ 𝓟 d.H) (hK : FK ≤ 𝓟 d.K)
    (hedge : ∀ g : Y → R, Continuous g →
      ∃ y, (∀ᶠ p in FT, g p = y) ∧ (∀ᶠ p in FK, g p = y))
    (g : Space d → R) (hg : Continuous g) :
    g .neg = g .pos := by
  choose y hyT hyK using fun n ↦ hedge (g ∘ d.chart n) (hg.comp (d.continuous_chart n))
  have hTH : ∀ᶠ p in FT, p ∈ d.H := le_principal_iff.mp hT
  have hKK : ∀ᶠ p in FK, p ∈ d.K := le_principal_iff.mp hK
  have step (n : ℤ) : y n = y (n + 1) := by
    obtain ⟨k, rfl | rfl⟩ : ∃ k, n = 2 * k ∨ n = 2 * k + 1 := ⟨n / 2, by omega⟩
    · obtain ⟨p, hp, h1, h2⟩ := (hTH.and ((hyT (2 * k)).and (hyT (2 * k + 1)))).exists
      have h := congrArg g (chart_two_mul_eq_of_mem_H d k hp)
      exact h1.symm.trans (h.trans h2)
    · obtain ⟨p, hp, h1, h2⟩ := (hKK.and ((hyK (2 * k + 1)).and (hyK (2 * (k + 1))))).exists
      have h := congrArg g (chart_two_mul_sub_one_eq_of_mem_K d (k + 1) hp)
      rw [show 2 * (k + 1) - 1 = 2 * k + 1 by omega] at h
      rw [show 2 * k + 1 + 1 = 2 * (k + 1) by omega]
      exact h1.symm.trans (h.trans h2)
  have hall (n : ℤ) : y n = y 0 := by
    induction n using Int.induction_on with
    | zero => rfl
    | succ i ih => exact (step i).symm.trans ih
    | pred i ih => exact (step (-(i : ℤ) - 1)).trans (by simpa only [sub_add_cancel] using ih)
  choose q hq using fun n ↦ (hyT n).exists
  have hval (n : ℤ) : g (d.chart n (q n)) = y 0 := (hq n).trans (hall n)
  have hclosed : IsClosed (g ⁻¹' {y 0}) := isClosed_singleton.preimage hg
  have hneg : g .neg = y 0 :=
    hclosed.mem_of_tendsto (d.tendsto_neg q) (Eventually.of_forall hval)
  have hpos : g .pos = y 0 :=
    hclosed.mem_of_tendsto (d.tendsto_pos q) (Eventually.of_forall hval)
  exact hneg.trans hpos.symm

end TopologyByExample.BardylaOsipov
