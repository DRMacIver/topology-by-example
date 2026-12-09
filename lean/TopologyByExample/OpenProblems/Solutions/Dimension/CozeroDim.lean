/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.Compactification.StoneCech

/-!
# Cozero covering dimension zero is strong zero-dimensionality

The cozero (Katětov–Smirnov) covering dimension `dim₀ X ≤ n`
(`TopologyByExample.OpenProblems.CozeroCoveringDimLe`) is defined as the Čech–Lebesgue covering
dimension of the Stone–Čech compactification `βX`. This file proves
`cozeroCoveringDimLe_zero_iff`: `dim₀ X = 0` exactly when `X` is strongly zero-dimensional
(`TopologyByExample.OpenProblems.StronglyZeroDimensional`: every finite cozero cover has a finite
clopen refinement).

* If `X` is strongly zero-dimensional, shrink a finite open cover of `βX` twice, take Urysohn
  functions, pull them back to `X`, refine there by finitely many disjoint clopen sets, and extend
  the resulting locally constant map `X → Fin m` to `βX`. Its fibres are a disjoint open
  refinement of the original cover.
* Conversely, normalise a finite cozero cover `{fᵢ ≠ 0}` of `X` to a partition of unity
  `|fᵢ| / ∑ⱼ |fⱼ|`, extend it to `βX`, refine the resulting open cover of `βX` by pairwise
  disjoint open (hence clopen) sets, and pull these back to `X`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace TopologyByExample.OpenProblems

namespace TopologyByExample.Dimension

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A finite cover by clopen sets can be replaced by a locally constant map to `Fin m` whose
fibres refine it. -/
theorem exists_continuous_fin_of_clopen_cover {m : ℕ} (D : Fin m → Set X)
    (hD : ∀ j, IsClopen (D j)) (hcov : ⋃ j, D j = univ) :
    ∃ Φ : X → Fin m, Continuous Φ ∧ ∀ x, x ∈ D (Φ x) := by
  classical
  have hex : ∀ x, ∃ j, x ∈ D j := fun x => mem_iUnion.1 (hcov ▸ mem_univ x)
  -- the least index of a member containing `x`
  have hmin : ∀ x, ∃ j, x ∈ D j ∧ ∀ l < j, x ∉ D l := by
    intro x
    obtain ⟨j, hj, hmin⟩ := WellFounded.has_min wellFounded_lt {j | x ∈ D j} (hex x)
    exact ⟨j, hj, fun l hl hlD => hmin l hlD hl⟩
  choose Φ hΦ using hmin
  refine ⟨Φ, continuous_discrete_rng.2 fun j => ?_, fun x => (hΦ x).1⟩
  have : Φ ⁻¹' {j} = D j ∩ ⋂ (l : Fin m) (_ : l < j), (D l)ᶜ := by
    ext x
    simp only [mem_preimage, mem_singleton_iff, mem_inter_iff, mem_iInter, mem_compl_iff]
    constructor
    · rintro rfl
      exact ⟨(hΦ x).1, (hΦ x).2⟩
    · rintro ⟨hx, hl⟩
      rcases lt_trichotomy (Φ x) j with h | h | h
      · exact absurd (hΦ x).1 (hl _ h)
      · exact h
      · exact absurd hx ((hΦ x).2 j h)
  rw [this]
  exact (hD j).isOpen.inter (isOpen_biInter_finset' fun l _ => (hD l).compl.isOpen)
where
  isOpen_biInter_finset' {p : Fin m → Prop} {s : Fin m → Set X}
      (h : ∀ l, p l → IsOpen (s l)) : IsOpen (⋂ (l : Fin m) (_ : p l), s l) :=
    isOpen_iInter_of_finite fun l => by
      by_cases hl : p l
      · simpa [hl] using h l hl
      · simp [hl]

/-- A strongly zero-dimensional space has cozero covering dimension `0`. -/
theorem cozeroCoveringDimLe_zero_of_stronglyZeroDimensional (h : StronglyZeroDimensional X) :
    CozeroCoveringDimLe 0 X := by
  intro k U hUo hUcov
  obtain ⟨W, hWcov, hWo, hWU⟩ :=
    exists_iUnion_eq_closure_subset hUo (fun _ => toFinite _) hUcov
  obtain ⟨V, hVcov, -, hVW⟩ :=
    exists_iUnion_eq_closure_subset hWo (fun _ => toFinite _) hWcov
  have hφ : ∀ i, ∃ φ : C(StoneCech X, ℝ), EqOn φ 0 (W i)ᶜ ∧ EqOn φ 1 (closure (V i)) ∧
      ∀ x, φ x ∈ Icc (0 : ℝ) 1 := fun i =>
    exists_continuous_zero_one_of_isClosed (hWo i).isClosed_compl isClosed_closure
      (disjoint_compl_left_iff_subset.2 (hVW i))
  choose φ hφ0 hφ1 _ using hφ
  let u : C(X, StoneCech X) := ⟨stoneCechUnit, continuous_stoneCechUnit⟩
  have hφW : ∀ i p, φ i p ≠ 0 → p ∈ W i := fun i p hp => by
    by_contra hpW
    exact hp (hφ0 i hpW)
  obtain ⟨m, D, hD, hDcov⟩ := h k (fun i => (φ i).comp u) (by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hVcov ▸ mem_univ (stoneCechUnit x) :
      stoneCechUnit x ∈ ⋃ i, V i)
    refine mem_iUnion.2 ⟨i, ?_⟩
    change φ i (stoneCechUnit x) ≠ 0
    rw [hφ1 i (subset_closure hi)]
    exact one_ne_zero)
  choose idx hidx using fun j => (hD j).2
  obtain ⟨Φ, hΦc, hΦD⟩ := exists_continuous_fin_of_clopen_cover D (fun j => (hD j).1) hDcov
  let Ψ : StoneCech X → Fin m := stoneCechExtend hΦc
  have hΨc : Continuous Ψ := continuous_stoneCechExtend hΦc
  refine ⟨m, fun j => Ψ ⁻¹' {j}, fun j => ⟨(isOpen_discrete _).preimage hΨc, idx j, ?_⟩, ?_, ?_⟩
  · -- the fibre over `j` lies in the closure of the image of `D j`
    have hsub : Ψ ⁻¹' {j} ⊆ closure (Ψ ⁻¹' {j} ∩ range stoneCechUnit) :=
      denseRange_stoneCechUnit.open_subset_closure_inter ((isOpen_discrete _).preimage hΨc)
    refine hsub.trans ((closure_mono ?_).trans (hWU (idx j)))
    rintro _ ⟨hp, x, rfl⟩
    have hΦx : Φ x = j := by
      have := hp
      simp only [mem_preimage, mem_singleton_iff, Ψ, stoneCechExtend_stoneCechUnit] at this
      exact this
    have hx : x ∈ D j := hΦx ▸ hΦD x
    exact hφW _ _ (hidx j hx)
  · exact eq_univ_of_forall fun p => mem_iUnion.2 ⟨Ψ p, rfl⟩
  · intro p
    have : {j : Fin m | p ∈ Ψ ⁻¹' {j}} = {Ψ p} := by
      ext j
      simp [eq_comm]
    rw [this, ncard_singleton]

/-- A space of cozero covering dimension `0` is strongly zero-dimensional. -/
theorem stronglyZeroDimensional_of_cozeroCoveringDimLe_zero (h : CozeroCoveringDimLe 0 X) :
    StronglyZeroDimensional X := by
  intro k f hf
  -- the normalised partition of unity
  let S : X → ℝ := fun x => ∑ j, |f j x|
  have hSpos : ∀ x, 0 < S x := by
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hf ▸ mem_univ x : x ∈ ⋃ i, {x | f i x ≠ 0})
    exact lt_of_lt_of_le (abs_pos.2 hi)
      (Finset.single_le_sum (fun j _ => abs_nonneg (f j x)) (Finset.mem_univ i))
  have hSc : Continuous S := continuous_finsetSum _ fun j _ => (f j).continuous.abs
  let h' : Fin k → X → ℝ := fun i x => |f i x| / S x
  have hh'c : ∀ i, Continuous (h' i) := fun i =>
    (f i).continuous.abs.div hSc fun x => (hSpos x).ne'
  have hh'mem : ∀ i x, h' i x ∈ Icc (0 : ℝ) 1 := by
    intro i x
    refine ⟨div_nonneg (abs_nonneg _) (hSpos x).le, (div_le_one (hSpos x)).2 ?_⟩
    exact Finset.single_le_sum (fun j _ => abs_nonneg (f j x)) (Finset.mem_univ i)
  let g : Fin k → X → Icc (0 : ℝ) 1 := fun i x => ⟨h' i x, hh'mem i x⟩
  have hgc : ∀ i, Continuous (g i) := fun i => (hh'c i).subtype_mk _
  let G : Fin k → StoneCech X → Icc (0 : ℝ) 1 := fun i => stoneCechExtend (hgc i)
  have hGc : ∀ i, Continuous (G i) := fun i => continuous_stoneCechExtend (hgc i)
  -- the extensions still sum to `1`
  have hsum : ∀ p, ∑ i, (G i p : ℝ) = 1 := by
    have heq : (fun p => ∑ i, (G i p : ℝ)) = fun _ => (1 : ℝ) := by
      refine stoneCech_hom_ext (continuous_finsetSum _ fun i _ =>
        continuous_subtypeVal.comp (hGc i)) continuous_const ?_
      funext x
      simp only [Function.comp_apply, G, stoneCechExtend_stoneCechUnit, g, h']
      rw [← Finset.sum_div, div_self (hSpos x).ne']
    exact fun p => congrFun heq p
  have hGcov : ⋃ i, {p | (G i p : ℝ) ≠ 0} = univ := by
    refine eq_univ_of_forall fun p => ?_
    by_contra hp
    simp only [mem_iUnion, mem_ofPred_eq, not_exists, not_not] at hp
    have := hsum p
    simp [hp] at this
  obtain ⟨m, V, hV, hVcov, hVord⟩ := h k (fun i => {p | (G i p : ℝ) ≠ 0})
    (fun i => isOpen_ne_fun (continuous_subtypeVal.comp (hGc i)) continuous_const) hGcov
  -- the refinement is pairwise disjoint
  have hdisj : ∀ a b p, p ∈ V a → p ∈ V b → a = b := by
    intro a b p ha hb
    by_contra hab
    have hsub : ({a, b} : Set (Fin m)) ⊆ {j | p ∈ V j} := by
      rintro j (rfl | rfl) <;> assumption
    have := (ncard_le_ncard hsub (toFinite _)).trans (hVord p)
    rw [ncard_pair hab] at this
    omega
  have hVclopen : ∀ j, IsClopen (V j) := by
    intro j
    refine ⟨?_, (hV j).1⟩
    have : (V j)ᶜ = ⋃ (l : Fin m) (_ : l ≠ j), V l := by
      ext p
      simp only [mem_compl_iff, mem_iUnion]
      constructor
      · intro hp
        obtain ⟨l, hl⟩ := mem_iUnion.1 (hVcov ▸ mem_univ p : p ∈ ⋃ l, V l)
        exact ⟨l, fun h => hp (h ▸ hl), hl⟩
      · rintro ⟨l, hlj, hl⟩ hp
        exact hlj (hdisj l j p hl hp)
    rw [← isOpen_compl_iff, this]
    exact isOpen_iUnion fun l => isOpen_iUnion fun _ => (hV l).1
  refine ⟨m, fun j => stoneCechUnit ⁻¹' V j,
    fun j => ⟨(hVclopen j).preimage continuous_stoneCechUnit, ?_⟩, ?_⟩
  · obtain ⟨i, hi⟩ := (hV j).2
    refine ⟨i, fun x hx => ?_⟩
    have := hi hx
    simp only [mem_ofPred_eq, G, stoneCechExtend_stoneCechUnit, g, h'] at this
    intro hfx
    apply this
    simp [hfx]
  · rw [← preimage_iUnion, hVcov, preimage_univ]

/-- The cozero covering dimension of `X` is `0` exactly when `X` is strongly zero-dimensional. -/
theorem cozeroCoveringDimLe_zero_iff : CozeroCoveringDimLe 0 X ↔ StronglyZeroDimensional X :=
  ⟨stronglyZeroDimensional_of_cozeroCoveringDimLe_zero,
    cozeroCoveringDimLe_zero_of_stronglyZeroDimensional⟩

end TopologyByExample.Dimension
