/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Subspaces.SupportRefinement
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# One-point compactifications of subspaces of Corson and Eberlein compacta

Refine the cover by relatively compact open sets using cozero sets. The
resulting functions, called markers here, have compact support. Adjoin
the constant function one to the original coordinate functions and
multiply each of them by each marker. These products extend by zero at
infinity. They recover the markers, and any nonzero marker lets us read
off the original coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample.Subspaces

universe u

variable {X : Type u} {Y Γ I : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace OnePointSupport

private def neighbourhoods (Y : Type*) [TopologicalSpace Y] :=
  {U : Set Y | IsOpen U ∧ IsCompact (closure U)}

private theorem cover [LocallyCompactSpace Y] [T2Space Y] :
    ⋃₀ neighbourhoods Y = univ := by
  refine eq_univ_of_forall fun y ↦ ?_
  obtain ⟨K, hk, hy⟩ := exists_compact_mem_nhds y
  exact mem_sUnion.mpr ⟨interior K, ⟨isOpen_interior, hk.of_isClosed_subset isClosed_closure
    (closure_minimal interior_subset hk.isClosed)⟩, mem_interior_iff_mem_nhds.mpr hy⟩

private def extend (e : Y → Γ → ℝ) (m : I → Y → ℝ) (x : OnePoint Y) (p : I × Option Γ) :
    ℝ := x.elim 0 fun y ↦ m p.1 y * p.2.elim 1 (e y)

private theorem embedding {e : Y → Γ → ℝ} (he : IsEmbedding e)
    {W : I → Set Y} (hw : ∀ i, IsCozero (W i)) (hk : ∀ i, IsCompact (closure (W i)))
    (hcov : ∀ y, ∃ i, y ∈ W i) (n : I → ℕ) :
    ∃ m : I → Y → ℝ, IsEmbedding (extend e m) ∧
      (∀ i y, m i y ≠ 0 ↔ y ∈ W i) ∧ ∀ i y, |m i y| ≤ 1 / ((n i : ℝ) + 1) := by
  classical
  choose g hg hzero using fun i ↦ show ZeroSets.IsZeroSet (W i)ᶜ from hw i
  let m (i) (y) := min 1 |g i y| / ((n i : ℝ) + 1)
  have hm (i) : Continuous (m i) :=
    (continuous_const.min (hg i).abs).div_const _
  have hn (i y) : m i y ≠ 0 ↔ y ∈ W i := by
    have eq : g i y = 0 ↔ y ∉ W i :=
      show y ∈ (g i) ⁻¹' {0} ↔ y ∈ (W i)ᶜ by rw [hzero]
    by_cases h : y ∈ W i
    · have h' : g i y ≠ 0 := fun he ↦ eq.mp he h
      exact iff_of_true (div_ne_zero (lt_min zero_lt_one (abs_pos.mpr h')).ne'
        (by positivity)) h
    · simp [m, eq.mpr h, h]
  have hcont : Continuous (extend e m) := by
    refine continuous_pi fun p ↦ (OnePoint.continuous_iff _).mpr ⟨?_, ?_⟩
    · refine tendsto_const_nhds.congr' ?_
      filter_upwards [compl_mem_coclosedCompact.mpr (hk p.1)] with y hy
      have h : m p.1 y = 0 := not_ne_iff.mp fun h ↦ hy ((hn _ _).mp h)
      change 0 = m p.1 y * _
      rw [h, zero_mul]
    · have h' : Continuous (fun y ↦ p.2.elim (1 : ℝ) (e y)) := by
        cases p.2 with
        | none => exact continuous_const
        | some j => exact (continuous_apply j).comp he.continuous
      exact (hm p.1).mul h'
  have ne (y : Y) : extend e m y ≠ extend e m ∞ := by
    obtain ⟨i, hi⟩ := hcov y
    intro h
    have he : m i y * 1 = 0 := congrFun h (i, none)
    exact (hn i y).mpr hi (by rwa [mul_one] at he)
  have hinj : Function.Injective (extend e m) := by
    rintro ( _ | y ) ( _ | z ) h
    · rfl
    · exact (ne z h.symm).elim
    · exact (ne y h).elim
    · obtain ⟨i, hi⟩ := hcov y
      have eq : m i y * 1 = m i z * 1 := congrFun h (i, none)
      simp only [mul_one] at eq
      refine congrArg OnePoint.some (he.injective (funext fun j ↦ mul_left_cancel₀
        ((hn i y).mpr hi) ?_))
      have hj : m i y * e y j = m i z * e z j := congrFun h (i, some j)
      exact hj.trans (congrArg (· * e z j) eq.symm)
  refine ⟨m, (hcont.isClosedEmbedding hinj).isEmbedding, hn, fun i y ↦ ?_⟩
  rw [abs_of_nonneg (show 0 ≤ m i y by dsimp [m]; positivity)]
  exact div_le_div_of_nonneg_right (min_le_left _ _) (by positivity)

private theorem compact_trace {f : Y → X} (hf : Continuous f) {V : Set X}
    (hs : ∃ U ∈ neighbourhoods Y, f ⁻¹' closure V ⊆ U) :
    IsCompact (closure (f ⁻¹' V)) := by
  obtain ⟨U, hu, h⟩ := hs
  exact hu.2.of_isClosed_subset isClosed_closure
    ((hf.closure_preimage_subset _).trans (h.trans subset_closure))

-- A large product has a large second factor. For each of the finitely
-- many possible second factors, only finitely many layers can contribute.
omit [TopologicalSpace Y] in
private theorem above {m : I → Y → ℝ} {e : Y → Γ → ℝ} {n : I → ℕ} (y : Y)
    (he : ∀ ε : ℝ, 0 < ε → {j | ε ≤ |e y j|}.Finite)
    (hm : ∀ i, |m i y| ≤ 1 / ((n i : ℝ) + 1))
    (hl : ∀ k, {i | n i = k ∧ m i y ≠ 0}.Finite)
    (ε : ℝ) (hε : 0 < ε) : {p | ε ≤ |extend e m y p|}.Finite := by
  let d (j : Option Γ) := j.elim (1 : ℝ) (e y)
  have hd : {j | ε ≤ |d j|}.Finite := by
    refine (((he ε hε).image some).insert none).subset ?_
    rintro (_ | j) h
    · exact .inl rfl
    · exact .inr ⟨j, h, rfl⟩
  have hf (j) (hj : ε ≤ |d j|) : {i | ε ≤ |m i y| * |d j|}.Finite := by
    have hpos := hε.trans_le hj
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (div_pos hε hpos)
    refine ((finite_Iio N).biUnion fun k _ ↦ hl k).subset fun i hi ↦ ?_
    change ε ≤ |m i y| * |d j| at hi
    refine mem_iUnion₂.mpr ⟨n i, ?_, rfl, fun h ↦ ?_⟩
    · change n i < N
      by_contra! h
      exact hN.not_ge (((div_le_iff₀ hpos).mpr hi).trans ((hm i).trans
        (one_div_le_one_div_of_le (by positivity) (by gcongr))))
    · rw [h, abs_zero, zero_mul] at hi
      exact hε.not_ge hi
  refine (hd.biUnion fun j hj ↦ (hf j hj).image (fun i ↦ (i, j))).subset ?_
  rintro ⟨i, j⟩ h
  change ε ≤ |m i y * d j| at h
  rw [abs_mul] at h
  have hle : |m i y| ≤ 1 := (hm i).trans
    (div_le_self zero_le_one (by simp))
  exact mem_iUnion₂.mpr ⟨j, h.trans (mul_le_of_le_one_left (abs_nonneg _) hle), i, h, rfl⟩

private theorem corson [h : CorsonCompactSpace X] {Z : Type u} [TopologicalSpace Z]
    [LocallyCompactSpace Z] {f : Z → X} (hf : IsEmbedding f) : CorsonCompactSpace (OnePoint Z) := by
  obtain ⟨_, _, Γ, e, he, hs⟩ := h.out
  have := hf.t2Space
  obtain ⟨W, hw, hcov, hp⟩ := cozero_refinement_of_corson hf
    (A := neighbourhoods Z) (fun _ h ↦ h.1) cover
  let U (i : W) := f ⁻¹' i.val
  have ho (i) : IsCozero (U i) := (hw _ i.property).1.preimage hf.continuous
  have hk (i) : IsCompact (closure (U i)) := compact_trace hf.continuous (hw _ i.property).2
  have hc (y) : ∃ i, y ∈ U i := by
    obtain ⟨V, hv, hy⟩ := mem_sUnion.mp (hcov (mem_range_self y))
    exact ⟨⟨V, hv⟩, hy⟩
  obtain ⟨m, h₁, h₂, -⟩ := embedding (he.comp hf) ho hk hc (fun _ ↦ 0)
  refine ⟨inferInstance, inferInstance, W × Option Γ, _, h₁, ?_⟩
  rintro (_ | y)
  · exact countable_empty.mono fun _ h ↦ (h rfl).elim
  have hc' : {i : W | y ∈ U i}.Countable := by
    apply countable_of_injective_of_countable_image Subtype.val_injective.injOn
    refine (hp (f y)).mono ?_
    rintro _ ⟨i, hi, rfl⟩
    exact ⟨i.property, hi⟩
  refine (hc'.prod (((hs (f y)).image some).insert none)).mono ?_
  rintro ⟨i, j⟩ hj
  change m i y * j.elim (1 : ℝ) (e (f y)) ≠ 0 at hj
  refine ⟨(h₂ i y).mp (left_ne_zero_of_mul hj), ?_⟩
  cases j with
  | none => exact .inl rfl
  | some j => exact .inr ⟨j, right_ne_zero_of_mul hj, rfl⟩

private theorem eberlein [h : EberleinCompactSpace X] {Z : Type u} [TopologicalSpace Z]
    [LocallyCompactSpace Z] {f : Z → X} (hf : IsEmbedding f) :
    EberleinCompactSpace (OnePoint Z) := by
  obtain ⟨_, _, Γ, e, he, hs⟩ := h.out
  have := hf.t2Space
  obtain ⟨W, hw, hcov, hp⟩ := cozero_refinement_of_eberlein hf
    (A := neighbourhoods Z) (fun _ h ↦ h.1) cover
  let J := Σ k, W k
  let U (i : J) := f ⁻¹' i.2.val
  have ho (i) : IsCozero (U i) := (hw _ _ i.2.property).1.preimage hf.continuous
  have hk (i) : IsCompact (closure (U i)) :=
    compact_trace hf.continuous (hw _ _ i.2.property).2
  have hc (y) : ∃ i, y ∈ U i := by
    obtain ⟨k, hk⟩ := mem_iUnion.mp (hcov (mem_range_self y))
    obtain ⟨V, hv, hy⟩ := mem_sUnion.mp hk
    exact ⟨⟨k, V, hv⟩, hy⟩
  obtain ⟨m, h₁, h₂, h₃⟩ := embedding (he.comp hf) ho hk hc Sigma.fst
  refine ⟨inferInstance, inferInstance, J × Option Γ, _, h₁, ?_⟩
  rintro (_ | y)
  · intro ε hε
    refine finite_empty.subset fun _ h ↦ ?_
    change ε ≤ |(0 : ℝ)| at h
    exact (hε.not_ge (by rwa [abs_zero] at h)).elim
  · refine above (n := Sigma.fst) y (hs (f y)) (fun i ↦ h₃ i y) fun k ↦ ?_
    let v (p : J) := p.2.val
    refine Set.Finite.of_finite_image (f := v) ((hp (f y) k).subset ?_) ?_
    · rintro _ ⟨⟨j, V, hv⟩, ⟨rfl, h⟩, rfl⟩
      exact ⟨hv, (h₂ _ _).mp h⟩
    · rintro ⟨j, V⟩ ⟨rfl, -⟩ ⟨l, W⟩ ⟨heq, -⟩ h
      change l = j at heq
      subst l
      exact congrArg (Sigma.mk j) (Subtype.ext h)

end OnePointSupport

variable [LocallyCompactSpace Y] {f : Y → X}

/-- A locally compact subspace of a Corson compactum has a Corson
one-point compactification. -/
theorem corson_onePoint_of_locallyCompact [CorsonCompactSpace X] (hf : IsEmbedding f) :
    CorsonCompactSpace (OnePoint Y) := by
  have := hf.toHomeomorph.locallyCompactSpace_iff.mp (inferInstance : LocallyCompactSpace Y)
  exact (Homeomorph.corsonCompactSpace_iff hf.toHomeomorph.onePointCongr).mpr
    (OnePointSupport.corson IsEmbedding.subtypeVal)

/-- A locally compact subspace of an Eberlein compactum has an Eberlein
one-point compactification. -/
theorem eberlein_onePoint_of_locallyCompact [EberleinCompactSpace X] (hf : IsEmbedding f) :
    EberleinCompactSpace (OnePoint Y) := by
  have := hf.toHomeomorph.locallyCompactSpace_iff.mp (inferInstance : LocallyCompactSpace Y)
  exact (Homeomorph.eberleinCompactSpace_iff hf.toHomeomorph.onePointCongr).mpr
    (OnePointSupport.eberlein IsEmbedding.subtypeVal)

end TopologyByExample.Subspaces
