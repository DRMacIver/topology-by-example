/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.Resolved.Circle
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.ArcDimension
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic

/-!
# Transfinite dimension modulo the circle

The polygonal circle is an absolute extensor for the interval and not for the square. So the
transfinite dimension modulo the circle is `0` for the interval and positive for the square. This
refutes the mapping inequality `tr-L-dim X ≤ tr-L-dim Y + n` for the projection of the square to the
interval, and the product inequality `tr-L-dim (X × Y) ≤ tr-L-dim Y + n` for the product of two
intervals, both with `n = 0`.

Every space that is weakly infinite-dimensional modulo the circle is weakly infinite-dimensional
modulo the two-point space: two partial maps to the two-point space are combined to one partial map
to the circle, and an extension of the latter over an open set yields extensions of the former over
two open sets with the same union. As the two-point space is not an absolute extensor for the
interval, an inclusion of classes of weakly infinite-dimensional spaces does not imply the
inequality of the transfinite dimensions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CircleExtensor

open QagtPartQ1

theorem coveringDimLe_interval : OpenProblems.CoveringDimLe 1 unitInterval :=
  DimBasic.coveringDimLe_iff.2 PolishSpaces.unitInterval_dimAtMostOne.out

theorem isAbsExtensor_sq_interval : IsAbsExtensor unitInterval Sq :=
  isAbsExtensor_sq coveringDimLe_interval

theorem not_isAbsExtensor_sq_prod : ¬ IsAbsExtensor (unitInterval × unitInterval) Sq := fun h ↦
  not_isAbsExtensor_sq (isAbsExtensor_of_isClosedEmbedding
    (Homeomorph.finTwoArrow (X := unitInterval)).isClosedEmbedding h)

/-- The mapping inequality fails for the projection of the square to the interval. -/
theorem op4238 : ¬ FedorchukTrLDimMapInequalityCompacta := by
  intro h
  have := h Sq (unitInterval × unitInterval) unitInterval Prod.fst 0 0 isCompactPolyhedron_sq
    inferInstance inferInstance inferInstance inferInstance continuous_fst (fun y ↦ ?_)
    (trLDimLe_of_isAbsExtensor isAbsExtensor_sq_interval 0)
  · rw [Nat.cast_zero, add_zero] at this
    exact not_isAbsExtensor_sq_prod (isAbsExtensor_of_trLDimLe this)
  · have hc : Continuous fun z : (Prod.fst ⁻¹' {y} : Set (unitInterval × unitInterval)) ↦ z.val.2 :=
      continuous_subtypeVal.snd
    have hcl : IsClosed (Prod.fst ⁻¹' {y} : Set (unitInterval × unitInterval)) :=
      isClosed_singleton.preimage continuous_fst
    have := isCompact_iff_compactSpace.1 hcl.isCompact
    refine isAbsExtensor_of_isClosedEmbedding (hc.isClosedEmbedding fun z w hzw ↦ ?_)
      isAbsExtensor_sq_interval
    have hz : z.val.1 = y := z.property
    have hw : w.val.1 = y := w.property
    exact Subtype.ext (Prod.ext (hz.trans hw.symm) hzw)

/-- The product inequality fails for the product of two intervals. -/
theorem op4239 : ¬ FedorchukTrLDimProductLDimFactor := by
  intro h
  have := h Sq unitInterval unitInterval 0 0 isCompactPolyhedron_sq
    inferInstance inferInstance inferInstance inferInstance isAbsExtensor_sq_interval
    (trLDimLe_of_isAbsExtensor isAbsExtensor_sq_interval 0)
  rw [Nat.cast_zero, add_zero] at this
  exact not_isAbsExtensor_sq_prod (isAbsExtensor_of_trLDimLe this)

/-! ### The two-point space -/

/-- The complex with two vertices and no edge. -/
def twoPoints : Set (Finset (Fin 2)) := {s | ¬ (0 ∈ s ∧ 1 ∈ s)}

theorem isCompactPolyhedron_bool : IsCompactPolyhedron Bool := by
  refine ⟨2, twoPoints, ⟨by norm_num, fun i ↦ ?_, fun s hs t ht h ↦ hs ⟨ht h.1, ht h.2⟩⟩, ⟨?_⟩⟩
  · fin_cases i <;> simp [twoPoints]
  · let f : Bool → GeomRealization twoPoints := fun b ↦
      ⟨Pi.single (cond b 1 0) 1, fun i ↦ by
        rw [Pi.single_apply]; split_ifs <;> norm_num, by simp, {cond b 1 0}, by
        cases b <;> simp [twoPoints], fun i hi ↦ by
        rw [Pi.single_apply] at hi
        simpa using hi⟩
    have hf : Function.Bijective f := by
      constructor
      · intro a b hab
        have := congrFun (congrArg Subtype.val hab) 0
        cases a <;> cases b <;> simp [f] at this ⊢
      · rintro ⟨x, h0, hs, s, hsK, hx⟩
        rw [Fin.sum_univ_two] at hs
        by_cases h : x 0 = 0
        · refine ⟨true, Subtype.ext (funext fun i ↦ ?_)⟩
          fin_cases i
          · simp [f, h]
          · simp only [f]
            simp
            linarith
        · have h1 : x 1 = 0 := by
            by_contra h1
            exact hsK ⟨hx 0 h, hx 1 h1⟩
          refine ⟨false, Subtype.ext (funext fun i ↦ ?_)⟩
          fin_cases i
          · simp only [f]
            simp
            linarith
          · simp [f, h1]
    exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f hf)
      continuous_of_discreteTopology

theorem not_isAbsExtensor_bool : ¬ IsAbsExtensor unitInterval Bool := by
  intro h
  let F : Set unitInterval := {0, 1}
  have hF : F.Finite := (finite_singleton 1).insert 0
  have := hF.to_subtype
  obtain ⟨g, hg, he⟩ := h F hF.isClosed (fun x ↦ decide (x.val = 1)) continuous_of_discreteTopology
  have h0 := he ⟨0, by simp [F]⟩
  have h1 := he ⟨1, by simp [F]⟩
  have hc := Continuous.isConst_of_preconnectedSpace hg 0 1
  simp only at h0 h1
  rw [hc, h1] at h0
  simp at h0

private theorem step {Y : Type} [TopologicalSpace Y] {F : Fin 2 → Set Y} {f : ∀ i, F i → Bool}
    {u : Fin 2 → Y → ℝ} (huf : ∀ i (x : F i), u i x.val = cond (f i x) 1 (-1))
    {U : Set Y} (hU : IsOpen U) {g : U → Sq} (hg : Continuous g)
    (hFU : ∀ i, F i ⊆ U)
    (hgu : ∀ i (x : Y) (_ : x ∈ F i) (hu : x ∈ U), ∃ r : ℝ, 0 < r ∧
      (g ⟨x, hu⟩).val.1 = u 0 x * r ∧ (g ⟨x, hu⟩).val.2 = u 1 x * r) :
    ∃ V : Fin 2 → Set Y, (∀ i, IsOpen (V i) ∧ F i ⊆ V i) ∧ U ⊆ V 0 ∪ V 1 ∧
      ∀ i, ∃ k : V i → Bool, Continuous k ∧
        ∀ (x : Y) (hx : x ∈ F i) (hu : x ∈ V i), k ⟨x, hu⟩ = f i ⟨x, hx⟩ := by
  let c : Fin 2 → U → ℝ := ![fun y ↦ (g y).val.1, fun y ↦ (g y).val.2]
  have hc : ∀ i, Continuous (c i) := by
    intro i
    fin_cases i
    · exact (continuous_subtypeVal.comp hg).fst
    · exact (continuous_subtypeVal.comp hg).snd
  have hcu : ∀ i j (x : Y) (_ : x ∈ F i) (hu : x ∈ U), ∃ r : ℝ, 0 < r ∧
      c j ⟨x, hu⟩ = u j x * r := by
    intro i j x hx hu
    obtain ⟨r, hr, h0, h1⟩ := hgu i x hx hu
    refine ⟨r, hr, ?_⟩
    fin_cases j
    · exact h0
    · exact h1
  have hV : ∀ i, (Subtype.val '' {y : U | c i y ≠ 0}) ⊆ U := fun i ↦ by
    rintro _ ⟨y, -, rfl⟩
    exact y.property
  refine ⟨fun i ↦ Subtype.val '' {y : U | c i y ≠ 0}, fun i ↦ ⟨?_, fun x hx ↦ ?_⟩,
    fun x hx ↦ ?_, fun i ↦ ?_⟩
  · exact hU.isOpenEmbedding_subtypeVal.isOpenMap _ (isOpen_ne_fun (hc i) continuous_const)
  · obtain ⟨r, hr, h⟩ := hcu i i x hx (hFU i hx)
    refine ⟨⟨x, hFU i hx⟩, ?_, rfl⟩
    change c i _ ≠ 0
    rw [h, huf i ⟨x, hx⟩]
    cases f i ⟨x, hx⟩ <;> simp [hr.ne']
  · by_cases h : c 0 ⟨x, hx⟩ = 0
    · refine Or.inr ⟨⟨x, hx⟩, fun h' ↦ ?_, rfl⟩
      have h0 : (g ⟨x, hx⟩).val.1 = 0 := h
      have h1 : (g ⟨x, hx⟩).val.2 = 0 := h'
      have h2 : |(g ⟨x, hx⟩).val.1| + |(g ⟨x, hx⟩).val.2| = 1 := (g ⟨x, hx⟩).property
      rw [h0, h1] at h2
      norm_num at h2
    · exact Or.inl ⟨⟨x, hx⟩, h, rfl⟩
  · let k : (Subtype.val '' {y : U | c i y ≠ 0} : Set Y) → ℝ := fun x ↦ c i ⟨x.val, hV i x.property⟩
    have hk : Continuous k := (hc i).comp (continuous_subtypeVal.subtype_mk _)
    have hk0 : ∀ x, k x ≠ 0 := by
      rintro ⟨_, y, hy, rfl⟩
      exact hy
    refine ⟨fun x ↦ decide (0 < k x), ?_, fun x hx hu ↦ ?_⟩
    · refine continuous_bool_rng (b := true) |>.2 ?_
      have : (fun x ↦ decide (0 < k x)) ⁻¹' {true} = {x | 0 < k x} := by
        ext x
        simp
      rw [this]
      refine ⟨?_, isOpen_lt continuous_const hk⟩
      have : {x | 0 < k x} = {x | 0 ≤ k x} := by
        ext x
        exact ⟨fun h : 0 < k x ↦ h.le, fun h ↦ lt_of_le_of_ne h (hk0 x).symm⟩
      rw [this]
      exact isClosed_le continuous_const hk
    · obtain ⟨r, hr, h⟩ := hcu i i x hx (hV i hu)
      change decide (0 < c i ⟨x, _⟩) = _
      rw [h, huf i ⟨x, hx⟩]
      cases f i ⟨x, hx⟩ <;> simp [hr, hr.le]

/-- Weak infinite-dimensionality modulo the circle implies weak infinite-dimensionality modulo the
two-point space. -/
theorem isLWid_bool_of_sq {Y : Type} [TopologicalSpace Y] (h : IsLWid Sq Y) : IsLWid Bool Y := by
  obtain ⟨hN, hT, h⟩ := h
  refine ⟨hN, hT, fun F f hFf ↦ ?_⟩
  have hu : ∀ n, ∃ u : C(Y, ℝ), ∀ x : F n, u x.val = cond (f n x) 1 (-1) := by
    intro n
    have hc : Continuous fun x : F n ↦ (cond (f n x) 1 (-1) : ℝ) :=
      (continuous_of_discreteTopology (f := fun b : Bool ↦ (cond b 1 (-1) : ℝ))).comp (hFf n).2
    obtain ⟨u, hu⟩ := ContinuousMap.exists_restrict_eq (hFf n).1 ⟨_, hc⟩
    exact ⟨u, fun x ↦ congrArg (fun k ↦ k x) hu⟩
  choose u hu using hu
  let w : ℕ → Y → ℝ × ℝ := fun n y ↦ (u (2 * n) y, u (2 * n + 1) y)
  have hw : ∀ n, Continuous (w n) := fun n ↦
    (u (2 * n)).continuous.prodMk (u (2 * n + 1)).continuous
  let C : ℕ → Set Y := fun n ↦ F (2 * n) ∪ F (2 * n + 1)
  have hone : ∀ n (x : F n), |u n x.val| = 1 := fun n x ↦ by
    rw [hu n x]
    cases f n x <;> simp
  have hw0 : ∀ n (y : C n), w n y.val ≠ 0 := by
    rintro n ⟨y, hy | hy⟩ h0
    · have h1 : u (2 * n) y = 0 := congrArg Prod.fst h0
      have := hone _ ⟨y, hy⟩
      rw [h1, abs_zero] at this
      norm_num at this
    · have h1 : u (2 * n + 1) y = 0 := congrArg Prod.snd h0
      have := hone _ ⟨y, hy⟩
      rw [h1, abs_zero] at this
      norm_num at this
  obtain ⟨k, idx, hidx, U, hUo, hUc, hg⟩ := h C (fun n y ↦ radial (w n y.val) (hw0 n y))
    fun n ↦ ⟨(hFf _).1.union (hFf _).1,
      continuous_radial ((hw n).comp continuous_subtypeVal) (hw0 n)⟩
  choose g hgc hge using hg
  let ix : Fin k → Fin 2 → ℕ := fun j i ↦ 2 * idx j + i
  have hstep : ∀ j : Fin k, ∃ V : Fin 2 → Set Y, (∀ i, IsOpen (V i) ∧ F (ix j i) ⊆ V i) ∧
      U j ⊆ V 0 ∪ V 1 ∧ ∀ i, ∃ k : V i → Bool, Continuous k ∧
        ∀ (x : Y) (hx : x ∈ F (ix j i)) (hu : x ∈ V i), k ⟨x, hu⟩ = f (ix j i) ⟨x, hx⟩ := by
    intro j
    have hC : ∀ i, F (ix j i) ⊆ C (idx j) := by
      intro i
      fin_cases i
      · exact subset_union_left
      · exact subset_union_right
    refine step (u := fun i ↦ u (ix j i)) (fun i x ↦ hu _ x) (hUo j).1 (hgc j)
      (fun i ↦ (hC i).trans (hUo j).2) fun i x hx hxU ↦ ?_
    refine ⟨(|(w (idx j) x).1| + |(w (idx j) x).2|)⁻¹,
      inv_pos.2 (abs_add_abs_pos (hw0 _ ⟨x, hC i hx⟩)), ?_, ?_⟩
    · rw [hge j x (hC i hx) hxU]
      rfl
    · rw [hge j x (hC i hx) hxU]
      rfl
  choose V hVo hVc hVg using hstep
  let e : Fin (k * 2) ≃ Fin k × Fin 2 := finProdFinEquiv.symm
  refine ⟨k * 2, fun m ↦ ix (e m).1 (e m).2, ?_, fun m ↦ V (e m).1 (e m).2,
    fun m ↦ hVo _ _, ?_, fun m ↦ hVg _ _⟩
  · intro m m' hmm
    have hmm' : 2 * idx (e m).1 + (e m).2.val = 2 * idx (e m').1 + (e m').2.val := hmm
    have h1 := (e m).2.isLt
    have h2 := (e m').2.isLt
    refine e.injective (Prod.ext (hidx (by omega)) (Fin.ext (by omega)))
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hUc ▸ mem_univ x)
    rcases hVc j hj with h | h
    · exact mem_iUnion.2 ⟨e.symm (j, 0), by rw [e.apply_symm_apply]; exact h⟩
    · exact mem_iUnion.2 ⟨e.symm (j, 1), by rw [e.apply_symm_apply]; exact h⟩

/-- An inclusion of classes of weakly infinite-dimensional spaces does not imply the inequality of
the transfinite dimensions. -/
theorem op4711 : ¬ FedorchukWidInclusionImpliesTrLDimInequality := by
  intro h
  exact not_isAbsExtensor_bool (isAbsExtensor_of_trLDimLe
    (h Bool Sq isCompactPolyhedron_bool isCompactPolyhedron_sq (fun Y _ ↦ isLWid_bool_of_sq)
      unitInterval 0 inferInstance inferInstance
      (trLDimLe_of_isAbsExtensor isAbsExtensor_sq_interval 0)))

end TopologyByExample.OpenProblems.Resolved.CircleExtensor
