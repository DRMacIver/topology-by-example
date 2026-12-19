/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.InductiveDimension.Functions
public import TopologyByExample.Spaces.RSWPol
import all TopologyByExample.Spaces.RSWPol
import all TopologyByExample.Theorems.PolishSpacesCore
import all TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# `TopologyByExample.Spaces.FiniteRSWSum`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.FiniteRSW
section _Consolidated_001

/-!
# Finite-coordinate sections of the Rubin–Schori–Walsh space

Remove the isolated seeds and require the selected points to vanish
beyond the first coordinates. The opposite face argument still works:
encode additional open sets forcing every unused coordinate to be zero.

This file was written by Codex (OpenAI's AI model), adapting the RSWPol
argument by Gemini (Google's AI model), under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

open Set Topology TopologicalSpace Function unitInterval

namespace TopologyByExample.FiniteRSW

open RSWPol PolishSpaces

/-- The selected points supported in the first
`N` coordinates of the Hilbert cube. -/
@[expose] public noncomputable def sectionSet (N : ℕ) : Set AmbY :=
  RSWSet ∩ ({y | y.2.2.val = 0} ∩ {y | ∀ i ≥ N, y.1 i = 0})

/-- The finite-coordinate section as a subspace of the coding space. -/
public abbrev Cut (N : ℕ) := ↥(sectionSet N)

variable (N : ℕ)

public instance : Nonempty (Cut N) :=
  ⟨⟨_, Or.inl zeroPt_mem_M₀, rfl, fun _ _ ↦ rfl⟩⟩

public instance : IsCompletelyMetrizableSpace (Cut N) := by
  have ho : IsClosed {y : AmbY | y.2.2.val = 0} :=
    isClosed_eq (continuous_subtypeVal.comp continuous_snd.snd) continuous_const
  have hc : IsClosed {y : AmbY | ∀ i ≥ N, y.1 i = 0} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      isClosed_eq ((continuous_apply i).comp continuous_fst) continuous_const
  exact (isGδ_RSWSet.inter (ho.isGδ.inter hc.isGδ)).isCompletelyMetrizableSpace

public instance : TotallyDisconnectedSpace (Cut N) := by
  have := rswSpace_totallyDisconnected
  exact totallyDisconnectedSpace_subtype_iff.mpr
    (fun S h ↦ (totallyDisconnectedSpace_subtype_iff.mp rswSpace_totallyDisconnected) S
      (h.trans inter_subset_left))

/-- The first `N` pairs of opposite faces are essential, so the section with
`n+1` coordinates has dimension strictly greater than `n`. -/
public theorem not_coveringDimLe (n : ℕ) : ¬CoveringDimLe (Cut (n + 1)) n := by
  classical
  intro hd
  let A : ℕ → Set (Cut (n + 1)) := fun i ↦ {y | y.val.1 i = 0}
  let B : ℕ → Set (Cut (n + 1)) := fun i ↦ {y | y.val.1 i = 1}
  have hAB (i : ℕ) : IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i) := by
    have hc : Continuous (fun y : Cut (n + 1) ↦ y.val.1 i) :=
      (continuous_apply i).comp (continuous_fst.comp continuous_subtypeVal)
    exact ⟨isClosed_eq hc continuous_const, isClosed_eq hc continuous_const,
      disjoint_left.mpr fun _ ha hb ↦ zero_ne_one (α := unitInterval) (ha.symm.trans hb)⟩
  have : Nonempty (SepSeq A B) := (nonempty_sepSeq A B hAB).to_subtype
  obtain ⟨g, δ, hδ, hg⟩ := (dense_avoidCenter hd A B (Finset.range (n + 1))
    (Finset.card_range _)).nonempty
  have hext (i : ℕ) : ∃ UV : Set AmbY × Set AmbY,
      IsOpen UV.1 ∧ IsOpen UV.2 ∧ Disjoint UV.1 UV.2 ∧
      Disjoint UV.1 {y | y.1 i = 1} ∧ Disjoint UV.2 {y | y.1 i = 0} ∧
      (∀ y : Cut (n + 1), y.val ∉ UV.1 ∪ UV.2 → g.val i y = 1 / 2) := by
    have hu := isOpen_lt (g.val i).continuous (continuous_const (y := 1 / 2))
    have hv := isOpen_lt (continuous_const (y := 1 / 2)) (g.val i).continuous
    obtain ⟨U, V, hU, hV, hdj, hpreU, hpreV⟩ := extend_disjoint_open hu hv
      (disjoint_left.mpr fun _ h₁ h₂ ↦ lt_asymm h₁ h₂)
    have hc : Continuous (fun y : AmbY ↦ y.1 i) := (continuous_apply i).comp continuous_fst
    refine ⟨(U ∩ {y | y.1 i ≠ 1}, V ∩ {y | y.1 i ≠ 0}),
      hU.inter (isClosed_eq hc continuous_const).isOpen_compl,
      hV.inter (isClosed_eq hc continuous_const).isOpen_compl,
      hdj.mono inter_subset_left inter_subset_left,
      disjoint_left.mpr fun _ h ↦ h.2, disjoint_left.mpr fun _ h ↦ h.2, ?_⟩
    intro y hy
    apply le_antisymm
    · by_contra! h
      apply hy
      right
      exact ⟨show y ∈ Subtype.val ⁻¹' V by rwa [hpreV], fun h0 ↦ by
        rw [(g.property i).2.1 y h0] at h; norm_num at h⟩
    · by_contra! h
      apply hy
      left
      exact ⟨show y ∈ Subtype.val ⁻¹' U by rwa [hpreU], fun h1 ↦ by
        rw [(g.property i).2.2 y h1] at h; norm_num at h⟩
  choose UV hU hV hdj hUB hVA hmid using hext
  let Utilde (i : ℕ) : Set AmbY := if i ≤ n then (UV i).1 else ∅
  let Vtilde (i : ℕ) : Set AmbY := if i ≤ n then (UV i).2 else {y | y.1 i ≠ 0}
  have hUo (i) : IsOpen (Utilde i) := by
    unfold Utilde
    split
    · exact hU i
    exact isOpen_empty
  have hVo (i) : IsOpen (Vtilde i) := by
    unfold Vtilde
    split
    · exact hV i
    exact (isClosed_eq ((continuous_apply i).comp continuous_fst) continuous_const).isOpen_compl
  let cstar : CantorCode := fun a ↦
    if a.2.2 then decide (basisW a.2.1 ⊆ Vtilde a.1) else decide (basisW a.2.1 ⊆ Utilde a.1)
  have hsliceU : ∀ n x, x ∈ sliceU cstar n ↔ (x, cstar, s₀) ∈ Utilde n := by
    intro n x
    simp only [sliceU, cstar, Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq]
    exact ⟨fun ⟨k, hsub, hmem⟩ ↦ hsub hmem, fun hx ↦ by
      obtain ⟨k, hmem, hsub⟩ := exists_basisW_subset (hUo n) hx
      exact ⟨k, hsub, hmem⟩⟩
  have hsliceV : ∀ n x, x ∈ sliceV cstar n ↔ (x, cstar, s₀) ∈ Vtilde n := by
    intro n x
    simp only [sliceV, cstar, ↓reduceIte, decide_eq_true_eq]
    exact ⟨fun ⟨k, hsub, hmem⟩ ↦ hsub hmem, fun hx ↦ by
      obtain ⟨k, hmem, hsub⟩ := exists_basisW_subset (hVo n) hx
      exact ⟨k, hsub, hmem⟩⟩
  have hcstar : cstar ∈ CGood := by
    intro i
    refine ⟨disjoint_left.mpr fun x hu hv ↦ ?_, disjoint_left.mpr fun x hu hb ↦ ?_,
      disjoint_left.mpr fun x hv ha ↦ ?_⟩
    · rw [hsliceU] at hu
      rw [hsliceV] at hv
      by_cases hi : i ≤ n
      · simp only [Utilde, ite_eq_left hi] at hu
        simp only [Vtilde, ite_eq_left hi] at hv
        exact disjoint_left.mp (hdj i) hu hv
      simp [Utilde, hi] at hu
    · rw [hsliceU] at hu
      by_cases hi : i ≤ n
      · simp only [Utilde, ite_eq_left hi] at hu
        exact disjoint_left.mp (hUB i) hu hb
      simp [Utilde, hi] at hu
    · rw [hsliceV] at hv
      by_cases hi : i ≤ n
      · simp only [Vtilde, ite_eq_left hi] at hv
        exact disjoint_left.mp (hVA i) hv ha
      simp only [Vtilde, ite_eq_right hi] at hv
      exact hv ha
  obtain ⟨x, hx⟩ := exists_isLexMin (isClosed_iInter (isClosed_sliceL cstar))
    (nonempty_fiber hcstar)
  have miss (i : ℕ) : (x, cstar, s₀) ∉ Utilde i ∪ Vtilde i := by
    rintro (h | h)
    · exact mem_iInter.mp hx.1 i (Or.inl ((hsliceU i x).mpr h))
    exact mem_iInter.mp hx.1 i (Or.inr ((hsliceV i x).mpr h))
  have ht (i : ℕ) (hi : i ≥ n + 1) : x i = 0 := by
    by_contra h
    exact miss i (Or.inr (by simp only [Vtilde, ite_eq_right (by omega : ¬i ≤ n)]; exact h))
  let y : Cut (n + 1) := ⟨(x, cstar, s₀), Or.inl ⟨rfl, hcstar, hx⟩, rfl, ht⟩
  obtain ⟨i, hi, hi'⟩ := hg y
  have hle : i ≤ n := Nat.le_of_lt_succ (Finset.mem_range.mp hi)
  have hmiss := miss i
  simp only [Utilde, Vtilde, ite_eq_left hle] at hmiss
  rw [hmid i y hmiss, sub_self, abs_zero] at hi'
  exact hδ.not_ge hi'

private noncomputable def part (b : Bool) : Set unitInterval :=
  if b then {x | Irrational (x : ℝ)} else {x | (x : ℝ) ∈ range ((↑) : ℚ → ℝ)}

private theorem zd_part (b : Bool) : ZeroDimensionalSpace (part b) := by
  apply zeroDimensional_of_embedding_real_dense_compl
    (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
  cases b
  · apply dense_irrational.mono
    rintro _ h ⟨x, rfl⟩
    exact h x.property
  · apply (Rat.denseRange_cast (𝕜 := ℝ)).mono
    rintro _ h ⟨x, rfl⟩
    exact (show Irrational (x.val : ℝ) from x.property) h

/-- Splitting the first coordinates into rational and irrational parts gives
a finite cover by zero-dimensional subspaces. -/
public theorem finite_cover :
    ∃ (ι : Type) (_ : Finite ι) (U : ι → Set (Cut N)),
      (⋃ i, U i) = univ ∧ ∀ i, ZeroDimensionalSpace (U i) := by
  classical
  let U (a : Fin N → Bool) := {x : Cut N | ∀ i : Fin N, x.val.1 i ∈ part (a i)}
  refine ⟨Fin N → Bool, inferInstance, U, eq_univ_of_forall fun x ↦ ?_, fun a ↦ ?_⟩
  · refine mem_iUnion.mpr ⟨fun i ↦ decide (Irrational (x.val.1 i : ℝ)), fun i ↦ ?_⟩
    by_cases h : Irrational (x.val.1 i : ℝ)
    · simp only [h, decide_true]; exact h
    simp only [h, decide_false]
    exact not_not.mp h
  let Y := ((i : Fin N) → part (a i)) × CantorCode
  have : ∀ i : Fin N, ZeroDimensionalSpace (part (a i)) := fun _ ↦ zd_part _
  have : ZeroDimensionalSpace Y := by unfold Y; infer_instance
  let f (x : U a) : Y := (fun i ↦ ⟨x.val.val.1 i, x.property i⟩, x.val.val.2.1)
  let g (t : Y) : AmbY := (padCube N fun i ↦ (t.1 i).val, t.2, s₀)
  have hf : Continuous f :=
    (continuous_pi fun i ↦ ((continuous_apply i.val).comp
      (continuous_subtypeVal.comp continuous_subtypeVal).fst).subtype_mk _).prodMk
      (continuous_subtypeVal.comp continuous_subtypeVal).snd.fst
  have hg : Continuous g :=
    ((continuous_padCube N).comp (continuous_pi fun i ↦ continuous_subtypeVal.comp
      ((continuous_apply i).comp continuous_fst))).prodMk (continuous_snd.prodMk continuous_const)
  have he : g ∘ f = fun x : U a ↦ x.val.val := by
    funext x
    apply Prod.ext
    · funext i
      by_cases hi : i < N
      · simp [g, f, padCube, hi]
      simpa [g, f, padCube, hi] using (x.val.property.2.2 i (le_of_not_gt hi)).symm
    exact Prod.ext rfl (Subtype.ext x.val.property.2.1.symm)
  have hi : IsInducing (g ∘ f) := by
    rw [he]
    exact IsInducing.subtypeVal.comp IsInducing.subtypeVal
  exact (IsInducing.of_comp hf hg hi).hasSmallInductiveDimensionLT inferInstance

end TopologyByExample.FiniteRSW

end _Consolidated_001

-- Source: TopologyByExample.Spaces.FiniteRSWSum
section _Consolidated_002

/-!
# The disjoint sum of finite-coordinate sections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRSW

/-- Sections of all positive coordinate lengths as clopen summands. -/
abbrev SumSpace := Σ n : ℕ, Cut (n + 1)

instance (N : ℕ) : CountableDimensionalSpace (Cut N) := by
  obtain ⟨ι, hf, U, hu, hz⟩ := finite_cover N
  obtain ⟨i, _⟩ := mem_iUnion.mp (hu.symm ▸ mem_univ (Classical.arbitrary (Cut N)) :
    Classical.arbitrary (Cut N) ∈ ⋃ i, U i)
  have : Nonempty ι := ⟨i⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  exact ⟨U ∘ e, (he.iUnion_comp U).trans hu, fun n ↦ hz (e n)⟩

/-- The sum is countable-dimensional by assembling the zero-dimensional covers
of its clopen summands. -/
instance : CountableDimensionalSpace SumSpace := by
  choose A ha hz using fun n ↦ CountableDimensionalSpace.out (X := Cut (n + 1))
  let C (p : ℕ × ℕ) : Set SumSpace := Sigma.mk p.1 '' A p.1 p.2
  let B (k : ℕ) : Set SumSpace := C (Nat.unpair k)
  refine ⟨B, eq_univ_of_forall ?_, fun k ↦ ?_⟩
  · rintro ⟨n, x⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp (show x ∈ ⋃ j, A n j by rw [ha]; trivial)
    have h : (⟨n, x⟩ : SumSpace) ∈ Sigma.mk n '' A n m := mem_image_of_mem _ hm
    exact mem_iUnion.mpr ⟨Nat.pair n m, by unfold B; rw [Nat.unpair_pair]; exact h⟩
  have : ZeroDimensionalSpace (A (Nat.unpair k).1 (Nat.unpair k).2) := hz _ _
  have hi : IsEmbedding (@Sigma.mk ℕ (fun n ↦ Cut (n + 1)) (Nat.unpair k).1) :=
    IsEmbedding.sigmaMk
  exact (Homeomorph.zeroDimensionalSpace_iff
    (hi.homeomorphImage (A (Nat.unpair k).1 (Nat.unpair k).2))).mp this

/-- No finite dimension bound can hold on all of the closed summands. -/
theorem not_finiteDimensional : ¬ FiniteDimensionalSpace SumSpace := by
  intro h
  obtain ⟨n, hn⟩ := h.out
  exact not_coveringDimLe n (PolishSpaces.coveringDimLe_of_isClosedEmbedding
    (IsClosedEmbedding.sigmaMk (i := n)) hn)

private theorem separated {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TotallySeparatedSpace Y] {f : X → Y} (hc : Continuous f) (hi : Injective f) :
    TotallySeparatedSpace X := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y hxy
  obtain ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated (hi.ne hxy)
  exact ⟨f ⁻¹' U, hU.preimage hc, hx, hy⟩

private def includeCut (N : ℕ) (x : Cut N) : RSWSpace := ⟨x.val, x.property.1⟩

private theorem continuous_includeCut (N : ℕ) : Continuous (includeCut N) :=
  continuous_subtypeVal.subtype_mk _

/-- Total separation is inherited from the Rubin–Schori–Walsh space. -/
theorem cut_totallySeparated (N : ℕ) : TotallySeparatedSpace (Cut N) := by
  have := rswSpace_totallySeparated
  exact separated (continuous_includeCut N) fun _ _ h ↦
    Subtype.ext (congrArg (fun t : RSWSpace ↦ t.val) h)

/-- A continuous injection to the product of a discrete space with the
original Rubin–Schori–Walsh space witnesses total separation. -/
theorem sum_totallySeparated : TotallySeparatedSpace SumSpace := by
  have := rswSpace_totallySeparated
  let f (x : SumSpace) : ℕ × RSWSpace := (x.1, includeCut _ x.2)
  have hc : Continuous f := continuous_sigma_iff.mpr
    fun n ↦ continuous_const.prodMk (continuous_includeCut _)
  apply separated hc
  rintro ⟨m, x⟩ ⟨n, y⟩ h
  have he : m = n := congrArg Prod.fst h
  subst n
  have he : x = y := Subtype.ext (congrArg (fun t : ℕ × RSWSpace ↦ t.2.val) h)
  rw [he]

/-- The two-coordinate section is totally separated. -/
theorem cut_two_totallySeparated : TotallySeparatedSpace (Cut 2) := cut_totallySeparated 2

/-- The two-coordinate section is infinite: a finite T₁ space is discrete, so it would have
covering dimension `0`. -/
theorem cut_two_infinite : Infinite (Cut 2) := by
  by_contra h
  rw [not_infinite_iff_finite] at h
  exact not_coveringDimLe 1
    (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero.mono (Nat.zero_le 1))

end TopologyByExample.FiniteRSW

end
end _Consolidated_002
