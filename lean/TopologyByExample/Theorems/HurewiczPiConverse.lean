/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HurewiczPiComparison

/-!
# Trivial homotopy groups give simplicial null homotopies

Let `X` be a topological space with `π_{n+1}(X, x₀)` trivial. Then every pointed
`(n + 1)`-simplex of the singular simplicial set of `X` is related, in the sense of
`SSet.PtSimplex.RelStruct` at index `0`, to the constant simplex.

The cone map `I × Δⁿ⁺¹ → Δⁿ⁺², (s, z) ↦ (s, (1 - s) z)` collapses `{1} × Δⁿ⁺¹` to the vertex `0`
and is injective elsewhere. Composed with the cube-to-simplex map it is a quotient map from
`I × Iⁿ⁺¹`, and a null homotopy, relative to the boundary, of the cube map of a pointed simplex
descends along it to an `(n + 2)`-simplex whose `0`-th face is the given simplex and whose other
faces are constant.

With `TopologyByExample.PiComparison.subsingleton_homotopyGroup_of_relStruct` this gives the
equivalence `TopologyByExample.PiComparison.subsingleton_homotopyGroup_iff`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Convexity Simplicial Topology Topology.Homotopy unitInterval
open TopologyByExample.SingKan TopologyByExample.CubeSimplex

universe u

namespace TopologyByExample.PiComparison

section Cone

variable {m : ℕ}

/-- The cone map `(s, z) ↦ (s, (1 - s) z)`. -/
noncomputable def coneMap (s : I) (z : StdSimplex ℝ (Fin (m + 1))) : StdSimplex ℝ (Fin (m + 2)) :=
  mkPoint (Fin.cases (s : ℝ) fun l ↦ (1 - s) * z.weights l)
    (fun l ↦ by
      refine Fin.cases ?_ (fun l ↦ ?_) l
      · exact unitInterval.nonneg s
      · exact mul_nonneg (by simp [unitInterval.le_one s]) (StdSimplex.weights_nonneg _))
    (by rw [Fin.sum_univ_succ]; simp [← Finset.mul_sum])

theorem coneMap_weights_zero (s : I) (z : StdSimplex ℝ (Fin (m + 1))) :
    (coneMap s z).weights 0 = s :=
  mkPoint_weights _ _ _ 0

theorem coneMap_weights_succ (s : I) (z : StdSimplex ℝ (Fin (m + 1))) (l : Fin (m + 1)) :
    (coneMap s z).weights l.succ = (1 - s) * z.weights l :=
  mkPoint_weights _ _ _ l.succ

theorem continuous_coneMap :
    Continuous fun p : I × StdSimplex ℝ (Fin (m + 1)) ↦ coneMap p.1 p.2 :=
  continuous_of_weights fun l ↦ by
    refine Fin.cases ?_ (fun l ↦ ?_) l
    · simp only [coneMap_weights_zero]
      exact continuous_subtypeVal.comp continuous_fst
    · simp only [coneMap_weights_succ]
      exact (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
        ((StdSimplex.continuous_weights_apply ℝ l).comp continuous_snd)

theorem coneMap_zero (z : StdSimplex ℝ (Fin (m + 1))) : coneMap 0 z = face 0 z := by
  refine ext_weights fun l ↦ ?_
  refine Fin.cases ?_ (fun l ↦ ?_) l
  · rw [coneMap_weights_zero, face_weights_self]
    rfl
  · rw [coneMap_weights_succ, ← Fin.succAbove_zero, face_weights_succAbove]
    simp

theorem surjective_coneMap :
    Function.Surjective fun p : I × StdSimplex ℝ (Fin (m + 1)) ↦ coneMap p.1 p.2 := by
  intro y
  have h0 := y.nonneg 0
  have hs := sum_weights y
  rw [Fin.sum_univ_succ] at hs
  have hle : y.weights 0 ≤ 1 := by
    have : 0 ≤ ∑ l : Fin (m + 1), y.weights l.succ :=
      Finset.sum_nonneg fun l _ ↦ y.nonneg _
    linarith
  let s : I := ⟨y.weights 0, h0, hle⟩
  by_cases h1 : y.weights 0 = 1
  · refine ⟨(s, Classical.arbitrary _), ext_weights fun l ↦ ?_⟩
    refine Fin.cases ?_ (fun l ↦ ?_) l
    · rw [coneMap_weights_zero]
    · rw [coneMap_weights_succ]
      have hrest : ∀ l : Fin (m + 1), y.weights l.succ = 0 := by
        have := Finset.sum_eq_zero_iff_of_nonneg (s := Finset.univ)
          (f := fun l : Fin (m + 1) ↦ y.weights l.succ) (fun l _ ↦ y.nonneg _)
        intro l
        exact this.mp (by linarith) l (Finset.mem_univ l)
      change (1 - y.weights 0) * _ = _
      rw [h1, hrest]
      ring
  · have hpos : 0 < 1 - y.weights 0 := by
      rcases hle.lt_or_eq with h | h
      · linarith
      · exact absurd h h1
    let z : StdSimplex ℝ (Fin (m + 1)) :=
      mkPoint (fun l ↦ y.weights l.succ / (1 - y.weights 0))
        (fun l ↦ div_nonneg (y.nonneg _) hpos.le)
        (by
          simp_rw [div_eq_mul_inv]
          rw [← Finset.sum_mul, show ∑ l : Fin (m + 1), y.weights l.succ = 1 - y.weights 0 by
            linarith, mul_inv_cancel₀ hpos.ne'])
    refine ⟨(s, z), ext_weights fun l ↦ ?_⟩
    refine Fin.cases ?_ (fun l ↦ ?_) l
    · rw [coneMap_weights_zero]
    · rw [coneMap_weights_succ]
      change (1 - y.weights 0) * z.weights l = _
      simp only [z, mkPoint_weights]
      field_simp

end Cone

variable {X : TopCat.{u}} (x₀ : X)

/-- A pointed simplex realises to a generalized loop through the cube-to-simplex map. -/
noncomputable def genLoopOf {n : ℕ} (φ : C(StdSimplex ℝ (Fin (n + 2)), X))
    (hφ : ∀ (j : Fin (n + 2)) z, φ (face j z) = x₀) : Ω^ (Fin (n + 1)) X x₀ :=
  ⟨φ.comp ⟨cubeToSimplex, continuous_cubeToSimplex⟩, fun t ht ↦ by
    obtain ⟨k, hk⟩ := exists_weights_eq_zero ht
    exact apply_eq_of_weights_eq_zero (hφ k) hk⟩

/-- A null homotopy of the loop of a pointed simplex descends to a simplex whose `0`-th face is
the given one and whose other faces are constant. -/
theorem exists_cone_filler {n : ℕ} (φ : C(StdSimplex ℝ (Fin (n + 2)), X))
    (hφ : ∀ (j : Fin (n + 2)) z, φ (face j z) = x₀)
    (hγ : GenLoop.Homotopic (genLoopOf x₀ φ hφ) GenLoop.const) :
    ∃ τ : C(StdSimplex ℝ (Fin (n + 3)), X), (∀ z, τ (face 0 z) = φ z) ∧
      ∀ j : Fin (n + 3), j ≠ 0 → ∀ z, τ (face j z) = x₀ := by
  obtain ⟨F⟩ := hγ
  let G : C(I × (Fin (n + 1) → I), StdSimplex ℝ (Fin (n + 3))) :=
    ⟨fun p ↦ coneMap p.1 (cubeToSimplex p.2), continuous_coneMap.comp
      (continuous_fst.prodMk (continuous_cubeToSimplex.comp continuous_snd))⟩
  have hG : Function.Surjective G := by
    intro y
    obtain ⟨⟨s, z⟩, rfl⟩ := surjective_coneMap y
    obtain ⟨t, rfl⟩ := surjective_cubeToSimplex z
    exact ⟨(s, t), rfl⟩
  have hq : IsQuotientMap G := .of_surjective_continuous hG G.continuous
  have hF1 : ∀ t, F (1, t) = x₀ := fun t ↦ F.apply_one t
  have hFb : ∀ s t, t ∈ Cube.boundary (Fin (n + 1)) → F (s, t) = x₀ := fun s t ht ↦
    (F.eq_fst s ht).trans ((genLoopOf x₀ φ hφ).property t ht)
  have hFx : ∀ s t, (s = 1 ∨ t ∈ Cube.boundary (Fin (n + 1))) → F (s, t) = x₀ := by
    rintro s t (rfl | ht)
    exacts [hF1 t, hFb s t ht]
  have hf : Function.FactorsThrough F.toContinuousMap G := by
    rintro ⟨s, t⟩ ⟨s', t'⟩ h
    have h0 := congrArg (fun y ↦ y.weights 0) h
    simp only [G, ContinuousMap.coe_mk, coneMap_weights_zero] at h0
    obtain rfl : s = s' := Subtype.ext h0
    by_cases hs : s = 1
    · exact (hFx s t (Or.inl hs)).trans (hFx s t' (Or.inl hs)).symm
    have hs' : (1 - s : ℝ) ≠ 0 := by
      intro h'
      exact hs (Subtype.ext (by simp only [Set.Icc.coe_one]; linarith))
    have hc : cubeToSimplex t = cubeToSimplex t' := by
      refine ext_weights fun l ↦ mul_left_cancel₀ hs' ?_
      have := congrArg (fun y ↦ y.weights l.succ) h
      simpa only [G, ContinuousMap.coe_mk, coneMap_weights_succ] using this
    by_cases ht : t ∈ Cube.boundary (Fin (n + 1))
    · by_cases ht' : t' ∈ Cube.boundary (Fin (n + 1))
      · exact (hFx s t (Or.inr ht)).trans (hFx s t' (Or.inr ht')).symm
      · rw [eq_of_cubeToSimplex_eq hc.symm ht']
    · rw [eq_of_cubeToSimplex_eq hc ht]
  have hl : ∀ p, hq.lift F.toContinuousMap hf (G p) = F p :=
    fun p ↦ DFunLike.congr_fun (hq.lift_comp F.toContinuousMap hf) p
  refine ⟨hq.lift F.toContinuousMap hf, fun z ↦ ?_, fun j hj z ↦ ?_⟩
  · obtain ⟨t, rfl⟩ := surjective_cubeToSimplex z
    rw [← coneMap_zero]
    exact (hl (0, t)).trans (F.apply_zero t)
  · obtain ⟨⟨s, t⟩, hst⟩ := hG (face j z)
    rw [← hst, hl]
    obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq hj
    rw [Fin.succAbove_zero] at hst
    have hw : (G (s, t)).weights j.succ = 0 := by rw [hst, face_weights_self]
    simp only [G, ContinuousMap.coe_mk, coneMap_weights_succ, mul_eq_zero, sub_eq_zero] at hw
    refine hFx s t (hw.imp (fun h ↦ Subtype.ext h.symm) mem_boundary_of_weights_eq_zero)

/-- If `π_{n+1}(X, x₀)` is trivial, every pointed `(n + 1)`-simplex of the singular simplicial
set is related to the constant simplex. -/
theorem nonempty_relStruct_of_subsingleton {n : ℕ}
    (h : Subsingleton (HomotopyGroup.Pi (n + 1) X x₀))
    (s : (TopCat.toSSet.obj X).PtSimplex (n + 1) (basePt x₀)) :
    Nonempty (s.RelStruct .const 0) := by
  let φ := realize s.map
  have hφ : ∀ (j : Fin (n + 2)) z, φ (face j z) = x₀ := fun j z ↦ by
    rw [← realize_δ, s.δ_map, realize_const]
  have hγ : GenLoop.Homotopic (genLoopOf x₀ φ hφ) GenLoop.const :=
    Quotient.exact (h.elim (Quotient.mk _ (genLoopOf x₀ φ hφ)) (Quotient.mk _ GenLoop.const))
  obtain ⟨τ, hτ0, hτ⟩ := exists_cone_filler x₀ φ hφ hγ
  let M : Δ[n + 2] ⟶ TopCat.toSSet.obj X := SSet.yonedaEquiv.symm ((X.toSSetObjEquiv _).symm τ)
  have hM : ∀ (j : Fin (n + 3)) z, realize (SSet.stdSimplex.δ j ≫ M) z = τ (face j z) :=
    fun j z ↦ by rw [realize_δ, realize_symm]
  have hconst : ∀ j : Fin (n + 3), j ≠ 0 →
      SSet.stdSimplex.δ j ≫ M = SSet.const (basePt x₀) := fun j hj ↦ by
    apply realize_injective
    ext z
    rw [hM, hτ j hj, realize_const]
  exact ⟨{
    map := M
    δ_castSucc_map := by
      apply realize_injective
      ext z
      rw [hM]
      exact hτ0 z
    δ_succ_map := hconst _ (Fin.succ_ne_zero _)
    δ_map_of_lt := fun j hj ↦ absurd hj (Fin.not_lt_zero _)
    δ_map_of_gt := fun j hj ↦ hconst j (ne_of_gt (lt_trans (Fin.succ_pos _) hj)) }⟩

/-- The homotopy group `π_{n+1}(X, x₀)` is trivial exactly when every pointed `(n + 1)`-simplex
of the singular simplicial set is related to the constant simplex. -/
theorem subsingleton_homotopyGroup_iff {n : ℕ} :
    Subsingleton (HomotopyGroup.Pi (n + 1) X x₀) ↔
      ∀ s : (TopCat.toSSet.obj X).PtSimplex (n + 1) (basePt x₀),
        Nonempty (s.RelStruct .const 0) :=
  ⟨nonempty_relStruct_of_subsingleton x₀, subsingleton_homotopyGroup_of_relStruct x₀ 0⟩

assert_standard_axioms subsingleton_homotopyGroup_iff

end TopologyByExample.PiComparison
