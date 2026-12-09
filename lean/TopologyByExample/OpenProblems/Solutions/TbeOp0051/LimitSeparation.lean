/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0051.Basic

/-!
# Tomita's construction: limits of the bad sequences

Given a `TestEmbedding E` of the free group into a topological group, the test characters
separate the possible limits of integer combinations of the two bad sequences:

* `notMem_supported_range_badIdx`: along a free ultrafilter, a limit of a nonzero combination
  `r 0 • bad 0 i + r 1 • bad 1 i` is never supported on the indices of the bad sequences;
* `comboLimit_ne`: limits of combinations along two different ultrafilters are different, as
  soon as the second combination is nonzero.

Consequently no free ultrafilter is "bad" for the set of bad indices
(`badUltrafilters_range_badIdx`), and there are at most as many bad ultrafilters for `I` as
elements of the free group supported in `I` (`mk_badUltrafilters_le`). This is Step 5 of the
proof of the case `M = 1` of Theorem 10 of A. H. Tomita, *A van Douwen-like ZFC theorem for small
powers of countably compact groups without non-trivial convergent sequences*, Topology Appl. 259
(2019) 347–364; we use a single coordinate of the circle where Tomita uses an independent set.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology
open scoped Cardinal

namespace TopologyByExample.Tomita

noncomputable section

/-- For every nonzero integer `m` some point of the circle is not killed by `m`. -/
theorem exists_zsmul_ne_zero (m : ℤ) (hm : m ≠ 0) : ∃ a : UnitAddCircle, m • a ≠ 0 := by
  refine ⟨((1 / (2 * m) : ℝ) : UnitAddCircle), ?_⟩
  rw [← AddCircle.coe_zsmul, zsmul_eq_mul, Ne, AddCircle.coe_eq_zero_iff]
  rintro ⟨k, hk⟩
  have hm' : (m : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hm
  have h2 : (k : ℝ) * 2 = 1 := by
    field_simp at hk
    simpa [zsmul_eq_mul] using hk
  have h3 : (k * 2 : ℤ) = 1 := by exact_mod_cast h2
  omega

open Classical in
/-- The test direction equal to `a` at the coordinates `(m, i)` with `i ∈ B`, and `0`
elsewhere. -/
def dirOn (m : Fin 2) (B : Set ℕ) (a : UnitAddCircle) : Dir :=
  fun q => if q.1 = m ∧ q.2 ∈ B then a else 0

variable {P : Type} [AddCommGroup P] [TopologicalSpace P] (E : TestEmbedding P)

/-- The test character on a combination of the bad sequences. -/
theorem χ_combo (D : Dir) (r : Fin 2 → ℤ) (i : ℕ) :
    E.χ D (E.e (r 0 • bad 0 i + r 1 • bad 1 i)) = r 0 • D (0, i) + r 1 • D (1, i) := by
  simp [map_add, map_zsmul, E.χ_bad]

/-- The test character on a multiple of a bad generator. -/
theorem χ_single (D : Dir) (q : Fin 2 × ℕ) (k : ℤ) :
    E.χ D (E.e (Finsupp.single (badIdx q) k)) = k • D q := by
  have : Finsupp.single (badIdx q) k = k • bad q.1 q.2 := by
    simp [bad, Finsupp.smul_single]
  rw [this, map_zsmul, map_zsmul, E.χ_bad]

/-- Applying a test character to a combination limit. -/
theorem tendsto_χ_of_isComboLimit {U : Ultrafilter ℕ} {r : Fin 2 → ℤ} {ℓ : Free}
    (h : IsComboLimit E U r ℓ) (D : Dir) :
    Tendsto (fun i => r 0 • D (0, i) + r 1 • D (1, i)) (U : Filter ℕ) (𝓝 (E.χ D (E.e ℓ))) := by
  have := ((E.χ_continuous D).tendsto _).comp h
  simpa [Function.comp_def, E.χ_bad] using this

/-- The character `χ (dirOn m B a)` at a combination limit along an ultrafilter containing `B`. -/
theorem χ_dirOn_of_mem {U : Ultrafilter ℕ} {r : Fin 2 → ℤ} {ℓ : Free}
    (h : IsComboLimit E U r ℓ) (m : Fin 2) {B : Set ℕ} (hB : B ∈ U) (a : UnitAddCircle) :
    E.χ (dirOn m B a) (E.e ℓ) = r m • a := by
  refine tendsto_nhds_unique (tendsto_χ_of_isComboLimit E h _) (tendsto_const_nhds.congr' ?_)
  filter_upwards [hB] with i hi
  fin_cases m <;> simp [dirOn, hi]

/-- The character `χ (dirOn m B a)` vanishes at a combination limit along an ultrafilter
containing the complement of `B`. -/
theorem χ_dirOn_of_compl_mem {U : Ultrafilter ℕ} {r : Fin 2 → ℤ} {ℓ : Free}
    (h : IsComboLimit E U r ℓ) (m : Fin 2) {B : Set ℕ} (hB : Bᶜ ∈ U) (a : UnitAddCircle) :
    E.χ (dirOn m B a) (E.e ℓ) = 0 := by
  refine tendsto_nhds_unique (tendsto_χ_of_isComboLimit E h _) (tendsto_const_nhds.congr' ?_)
  filter_upwards [hB] with i hi
  simp only [Set.mem_compl_iff] at hi
  simp [dirOn, hi]

/-- (5a) Along a free ultrafilter, a limit of a nonzero combination of the bad sequences is not
supported on the bad indices. -/
theorem notMem_supported_range_badIdx {U : Ultrafilter ℕ} (hU : (U : Filter ℕ) ≤ cofinite)
    {r : Fin 2 → ℤ} (hr : r ≠ 0) {ℓ : Free} (h : IsComboLimit E U r ℓ) :
    ℓ ∉ supported (Set.range badIdx) := by
  intro hℓ
  by_cases h0 : ℓ = 0
  · obtain ⟨m, hm⟩ : ∃ m, r m ≠ 0 := by
      by_contra! H
      exact hr (funext H)
    obtain ⟨a, ha⟩ := exists_zsmul_ne_zero _ hm
    have := χ_dirOn_of_mem E h m Filter.univ_mem a
    rw [h0, map_zero, map_zero] at this
    exact ha this.symm
  · obtain ⟨x, hx⟩ := Finsupp.support_nonempty_iff.mpr h0
    obtain ⟨p, rfl⟩ := mem_supported.mp hℓ hx
    obtain ⟨a, ha⟩ := exists_zsmul_ne_zero _ (Finsupp.mem_support_iff.mp hx)
    have hB : ({p.2} : Set ℕ)ᶜ ∈ U := hU (Set.finite_singleton _).compl_mem_cofinite
    have h1 := χ_dirOn_of_compl_mem E h p.1 hB a
    have hsum : E.χ (dirOn p.1 {p.2} a) (E.e ℓ) =
        ∑ x ∈ ℓ.support, E.χ (dirOn p.1 {p.2} a) (E.e (Finsupp.single x (ℓ x))) := by
      conv_lhs => rw [← Finsupp.sum_single ℓ]
      rw [Finsupp.sum, map_sum, map_sum]
    apply ha
    rw [← h1, hsum, Finset.sum_eq_single (badIdx p)]
    · rw [χ_single]
      simp [dirOn]
    · intro y hy hyp
      obtain ⟨q, rfl⟩ := mem_supported.mp hℓ hy
      rw [χ_single]
      have hq : q ≠ p := fun hq => hyp (hq ▸ rfl)
      have : ¬ (q.1 = p.1 ∧ q.2 ∈ ({p.2} : Set ℕ)) := by
        rintro ⟨h1, h2⟩
        exact hq (Prod.ext h1 h2)
      unfold dirOn
      simp only [this, ↓reduceIte, smul_zero]
    · intro hp
      exact absurd hx hp

/-- (5b) Limits of combinations of the bad sequences along different ultrafilters differ, provided
the second combination is nonzero. -/
theorem comboLimit_ne {U U' : Ultrafilter ℕ} (hUU' : U ≠ U') {r r' : Fin 2 → ℤ} (hr' : r' ≠ 0)
    {ℓ ℓ' : Free} (h : IsComboLimit E U r ℓ) (h' : IsComboLimit E U' r' ℓ') : ℓ ≠ ℓ' := by
  rintro rfl
  obtain ⟨B, hB', hB⟩ : ∃ B, B ∈ U' ∧ B ∉ U := by
    by_contra! H
    exact hUU' (Ultrafilter.eq_of_le fun B hB => H B hB)
  obtain ⟨m, hm⟩ : ∃ m, r' m ≠ 0 := by
    by_contra! H
    exact hr' (funext H)
  obtain ⟨a, ha⟩ := exists_zsmul_ne_zero _ hm
  have h1 := χ_dirOn_of_compl_mem E h m (Ultrafilter.compl_mem_iff_notMem.mpr hB) a
  have h2 := χ_dirOn_of_mem E h' m hB' a
  exact ha (h2.symm.trans h1)

/-- If both bad sequences converge, every combination of them converges to the corresponding
combination of the limits. -/
theorem isComboLimit_of_tendsto [IsTopologicalAddGroup P] {U : Ultrafilter ℕ} {ℓ₀ ℓ₁ : Free}
    (h₀ : Tendsto (fun i => E.e (bad 0 i)) (U : Filter ℕ) (𝓝 (E.e ℓ₀)))
    (h₁ : Tendsto (fun i => E.e (bad 1 i)) (U : Filter ℕ) (𝓝 (E.e ℓ₁))) (r : Fin 2 → ℤ) :
    IsComboLimit E U r (r 0 • ℓ₀ + r 1 • ℓ₁) := by
  unfold IsComboLimit
  simp only [map_add, map_zsmul]
  exact (((continuous_zsmul _).tendsto _).comp h₀).add (((continuous_zsmul _).tendsto _).comp h₁)

/-- Bad ultrafilters are monotone in the index set. -/
theorem badUltrafilters_mono {I I' : Set Idx} (h : I ⊆ I') :
    badUltrafilters E I ⊆ badUltrafilters E I' := by
  rintro U ⟨hU, ℓ₀, ℓ₁, h₀, h₁, r, hr, hs⟩
  exact ⟨hU, ℓ₀, ℓ₁, h₀, h₁, r, hr, (Finsupp.supported_mono (R := ℤ) (M := ℤ) h) hs⟩

/-- No free ultrafilter is bad for the set of bad indices. -/
theorem badUltrafilters_range_badIdx [IsTopologicalAddGroup P] :
    badUltrafilters E (Set.range badIdx) = ∅ := by
  ext U
  simp only [Set.mem_empty_iff_false, iff_false]
  rintro ⟨hU, ℓ₀, ℓ₁, h₀, h₁, r, hr, hs⟩
  exact notMem_supported_range_badIdx E hU hr (isComboLimit_of_tendsto E h₀ h₁ r) hs

/-- There are at most as many bad ultrafilters for `I` as elements supported in `I`. -/
theorem mk_badUltrafilters_le [IsTopologicalAddGroup P] (I : Set Idx) :
    #(badUltrafilters E I) ≤ #(supported I) := by
  have key : ∀ U : badUltrafilters E I, ∃ r : Fin 2 → ℤ, r ≠ 0 ∧ ∃ ℓ : supported I,
      IsComboLimit E U r ℓ := by
    rintro ⟨U, hU, ℓ₀, ℓ₁, h₀, h₁, r, hr, hs⟩
    exact ⟨r, hr, ⟨_, hs⟩, isComboLimit_of_tendsto E h₀ h₁ r⟩
  choose r hr ℓ hℓ using key
  refine Cardinal.mk_le_of_injective (f := ℓ) fun U U' hUU' => ?_
  by_contra hne
  exact comboLimit_ne E (fun h => hne (Subtype.ext h)) (hr U') (hℓ U) (hℓ U')
    (congrArg Subtype.val hUU')

/-- The limit of a bad sequence through `e` is unique. -/
theorem tendsto_bad_unique [T2Space P] {U : Ultrafilter ℕ} {n : Fin 2} {ℓ ℓ' : Free}
    (h : Tendsto (fun i => E.e (bad n i)) (U : Filter ℕ) (𝓝 (E.e ℓ)))
    (h' : Tendsto (fun i => E.e (bad n i)) (U : Filter ℕ) (𝓝 (E.e ℓ'))) : ℓ = ℓ' :=
  E.e_injective (tendsto_nhds_unique h h')

end

end TopologyByExample.Tomita
