/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart01
import all TopologyByExample.Slices.FiniteT0.BundlePart01
public import TopologyByExample.Theorems.SingularHomologyHurewicz
import all TopologyByExample.Theorems.SingularHomologyHurewicz
public import TopologyByExample.Theorems.TinyBundle041
public import TopologyByExample.Theorems.Connectedness

/-!
# Averaging cones for aspherical spaces with finite fundamental groups

Mark a simplex by a homotopy class of paths to one vertex, transporting this
choice along the simplex. Each face restriction permutes the finite sets of
marks. The resulting average of cones is a rational contracting homotopy.

The triangle parametrisation, cone recursion and componentwise choices adapt
the proofs in `SingularHomologyHurewicz`, `FiniteT0.BundlePart01` and `ComponentHomology`.
Written with Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public noncomputable section

open Set Topology Convexity CategoryTheory
open scoped unitInterval

namespace TopologyByExample.AveragedCones

variable {X : Type*} [TopologicalSpace X]

private theorem triangle {x y z : X} (γ₁ : Path x y) (γ₂ : Path y z) (δ : Path x z)
    (H : Path.Homotopy (γ₁.trans γ₂) δ) :
    ∃ S : Simplex X 2, face S 0 = pathToSimplex γ₂ ∧ face S 1 = pathToSimplex δ ∧
      face S 2 = pathToSimplex γ₁ := by
  have hsum3 : ∀ u : StdSimplex ℝ (Fin 3), u.weights 0 + u.weights 1 + u.weights 2 = 1 := by
    intro u
    have := u.total_of_fintype
    rw [Fin.sum_univ_three] at this
    exact this
  let τ : C(StdSimplex ℝ (Fin 3), unitInterval) :=
    ⟨fun u ↦ ⟨u.weights 1 / 2 + u.weights 2,
        add_nonneg (div_nonneg (u.weights_nonneg 1) (by norm_num)) (u.weights_nonneg 2),
        by linarith [hsum3 u, u.weights_nonneg 0, u.weights_nonneg 1]⟩,
      Continuous.subtype_mk
        (((continuous_stdSimplex_weights_apply 1).div_const 2).add
          (continuous_stdSimplex_weights_apply 2)) _⟩
  let s : C(StdSimplex ℝ (Fin 3), X) := (γ₁.trans γ₂).toContinuousMap.comp τ
  have hs0 : s.comp (stdFaceMap 0) = pathToSimplex γ₂ := by
    ext t
    have h0 := weights_stdFaceMap_zero t
    have htot := t.total_fin_two
    have hval : (τ (stdFaceMap 0 t) : ℝ) = (1 + t.weights 1) / 2 := by
      change (stdFaceMap 0 t).weights 1 / 2 + (stdFaceMap 0 t).weights 2 = (1 + t.weights 1) / 2
      linarith [h0.2.1, h0.2.2, htot]
    change (γ₁.trans γ₂) (τ (stdFaceMap 0 t)) = γ₂ (StdSimplex.homeomorphI t)
    rw [Path.trans_apply]
    split_ifs with hle
    · have ht0 : t.weights 1 = 0 := by
        have := t.weights_nonneg 1
        linarith
      have harg1 : (⟨2 * (τ (stdFaceMap 0 t) : ℝ), by
          constructor <;>
            linarith [unitInterval.nonneg (τ (stdFaceMap 0 t))]⟩ : unitInterval) = 1 := by
        apply Subtype.ext
        change 2 * (τ (stdFaceMap 0 t) : ℝ) = 1
        linarith
      have harg2 : StdSimplex.homeomorphI t = 0 := by
        apply Subtype.ext
        rw [StdSimplex.homeomorphI_apply_coe]
        exact ht0
      rw [harg1, harg2, γ₁.target, γ₂.source]
    · congr 1
      apply Subtype.ext
      rw [StdSimplex.homeomorphI_apply_coe]
      change 2 * (τ (stdFaceMap 0 t) : ℝ) - 1 = t.weights 1
      linarith
  have hs1 : s.comp (stdFaceMap 1) = pathToSimplex (γ₁.trans γ₂) := by
    ext t
    have h1 := weights_stdFaceMap_one t
    change (γ₁.trans γ₂) (τ (stdFaceMap 1 t)) =
      (γ₁.trans γ₂) (StdSimplex.homeomorphI t)
    congr 1
    apply Subtype.ext
    rw [StdSimplex.homeomorphI_apply_coe]
    change (stdFaceMap 1 t).weights 1 / 2 + (stdFaceMap 1 t).weights 2 = t.weights 1
    linarith [h1.2.1, h1.2.2]
  have hs2 : s.comp (stdFaceMap 2) = pathToSimplex γ₁ := by
    ext t
    have h2 := weights_stdFaceMap_two t
    have hval : (τ (stdFaceMap 2 t) : ℝ) = t.weights 1 / 2 := by
      change (stdFaceMap 2 t).weights 1 / 2 + (stdFaceMap 2 t).weights 2 = t.weights 1 / 2
      linarith [h2.2.1, h2.2.2]
    change (γ₁.trans γ₂) (τ (stdFaceMap 2 t)) = γ₁ (StdSimplex.homeomorphI t)
    rw [Path.trans_apply]
    split_ifs with hle
    · congr 1
      apply Subtype.ext
      rw [StdSimplex.homeomorphI_apply_coe]
      change 2 * (τ (stdFaceMap 2 t) : ℝ) = t.weights 1
      linarith
    · exfalso
      exact hle (by linarith [t.weights_apply_le_one 1])
  let a (t : Δ 2) := t.weights 0 * t.weights 2
  let d (t : Δ 2) := a t + t.weights 1
  have hpos (t) : 0 ≤ a t := mul_nonneg (t.weights_nonneg _) (t.weights_nonneg _)
  have hle (t) : a t ≤ d t := le_add_of_nonneg_right (t.weights_nonneg _)
  let v (t : Δ 2) : I := ⟨a t / d t, div_nonneg (hpos t) ((hpos t).trans (hle t)), by
    rcases ((hpos t).trans (hle t)).eq_or_lt with he | he
    · rw [← he, div_zero]; exact zero_le_one
    exact (div_le_one he).mpr (hle t)⟩
  have edge (t : Δ 2) (hd : d t = 0) : τ t = 0 ∨ τ t = 1 := by
    have ha : a t = 0 := le_antisymm ((hle t).trans_eq hd) (hpos t)
    have hb : t.weights 1 = 0 := by unfold d at hd; linarith
    rcases mul_eq_zero.mp ha with h | h
    · right
      apply Subtype.ext
      change t.weights 1 / 2 + t.weights 2 = 1
      linarith [hsum3 t]
    left
    apply Subtype.ext
    change t.weights 1 / 2 + t.weights 2 = 0
    linarith
  have same (t : Δ 2) (hd : d t = 0) (p q : I) : H (p, τ t) = H (q, τ t) := by
    rcases edge t hd with h | h <;> simp [h]
  have cont : Continuous fun t ↦ H (v t, τ t) := by
    rw [continuous_iff_continuousAt]
    intro t
    by_cases hd : d t = 0
    · rw [ContinuousAt, Filter.tendsto_def]
      intro U₀ hU₀
      obtain ⟨U, hUU, ho, hu⟩ := mem_nhds_iff.mp hU₀
      have hsub : (univ : Set I) ×ˢ {τ t} ⊆ H ⁻¹' U := by
        rintro ⟨p, b⟩ ⟨_, rfl : b = τ t⟩
        change H (p, τ t) ∈ U
        rw [same t hd p (v t)]
        exact hu
      obtain ⟨W, V, _, hv, hw, ht, hh⟩ := generalized_tube_lemma isCompact_univ
        isCompact_singleton (ho.preimage H.continuous) hsub
      filter_upwards [τ.continuous.continuousAt.preimage_mem_nhds (hv.mem_nhds (ht rfl))]
        with w hw'
      exact hUU (hh (show (v w, τ w) ∈ W ×ˢ V from ⟨hw (mem_univ _), hw'⟩))
    have ha := (continuous_stdSimplex_weights_apply (n := 2) 0).mul
      (continuous_stdSimplex_weights_apply 2)
    have hv : ContinuousAt v t :=
      (ha.continuousAt.div (ha.add (continuous_stdSimplex_weights_apply 1)).continuousAt
        hd).codRestrict _
    exact H.continuous.continuousAt.comp (hv.prodMk_nhds τ.continuous.continuousAt)
  refine ⟨⟨_, cont⟩, ContinuousMap.ext fun t ↦ ?_, ContinuousMap.ext fun t ↦ ?_,
    ContinuousMap.ext fun t ↦ ?_⟩
  · have hv : v (stdFaceMap 0 t) = 0 := by
      apply Subtype.ext
      simp [v, a, (weights_stdFaceMap_zero t).1]
    change H (v _, τ _) = _
    rw [hv, H.apply_zero]
    exact DFunLike.congr_fun hs0 t
  · let w := stdFaceMap (1 : Fin 3) t
    have he : H (v w, τ w) = H (1, τ w) := by
      by_cases hd : d w = 0
      · exact same w hd _ _
      have eq : d w = a w := add_eq_left.mpr (weights_stdFaceMap_one t).2.1
      have hv : v w = 1 := Subtype.ext (show a w / d w = 1 by rw [← eq, div_self hd])
      rw [hv]
    have hτ : τ w = StdSimplex.homeomorphI t := by
      apply Subtype.ext
      rw [StdSimplex.homeomorphI_apply_coe]
      change w.weights 1 / 2 + w.weights 2 = t.weights 1
      rw [(weights_stdFaceMap_one t).2.1, (weights_stdFaceMap_one t).2.2, zero_div, zero_add]
    change H (v w, τ w) = δ _
    rw [he, H.apply_one, hτ]
    rfl
  · have hv : v (stdFaceMap 2 t) = 0 := by
      apply Subtype.ext
      simp [v, a, (weights_stdFaceMap_two t).2.2]
    change H (v _, τ _) = _
    rw [hv, H.apply_zero]
    exact DFunLike.congr_fun hs2 t

open Path.Homotopic.Quotient

private abbrev P {Y : Type*} [TopologicalSpace Y] (a b : Y) := Path.Homotopic.Quotient a b

private def tr {n : ℕ} (s : Simplex X n) (a b : Δ n) : P (s a) (s b) :=
  (mk (PathConnectedSpace.somePath a b)).map s

private theorem tr_path {n : ℕ} (s : Simplex X n) {a b : Δ n} (p : Path a b) :
    tr s a b = mk (p.map s.continuous) := by
  rw [mk_map, tr, Subsingleton.elim (mk (PathConnectedSpace.somePath a b)) (mk p)]

private theorem tr_comp {m n : ℕ} (s : Simplex X n) (f : C(Δ m, Δ n)) (a b : Δ m) :
    tr (s.comp f) a b = tr s (f a) (f b) := by
  unfold tr
  rw [map_comp, Subsingleton.elim ((mk (PathConnectedSpace.somePath a b)).map f)
    (mk (PathConnectedSpace.somePath _ _))]

private theorem tr_refl {n : ℕ} (s : Simplex X n) (a : Δ n) : tr s a a = refl (s a) := by
  rw [tr_path s (Path.refl a)]
  rfl

private theorem tr_trans {n : ℕ} (s : Simplex X n) (a b c : Δ n) :
    (tr s a b).trans (tr s b c) = tr s a c := by
  let p := PathConnectedSpace.somePath a b
  let q := PathConnectedSpace.somePath b c
  rw [tr_path s p, tr_path s q, tr_path s (p.trans q), Path.map_trans, mk_trans]

private def Mark {n : ℕ} (x : X) (s : Simplex X n) :=
  {f : ∀ t, P x (s t) // ∀ a b, (f a).trans (tr s a b) = f b}

private def atPoint {n : ℕ} {x : X} (s : Simplex X n) (a : Δ n) :
    Mark x s ≃ P x (s a) where
  toFun f := f.val a
  invFun p := ⟨fun t ↦ p.trans (tr s a t), fun b c ↦ by rw [trans_assoc, tr_trans]⟩
  left_inv f := Subtype.ext (funext fun t ↦ f.property a t)
  right_inv p := by simp [tr_refl]

private def res {m n : ℕ} {x : X} {s : Simplex X n} (u : Mark x s)
    (f : C(Δ m, Δ n)) : Mark x (s.comp f) :=
  ⟨fun t ↦ u.val (f t), fun a b ↦ by rw [tr_comp]; exact u.property _ _⟩

private theorem res_bijective {m n : ℕ} {x : X} (s : Simplex X n) (f : C(Δ m, Δ n)) :
    Function.Bijective (fun u : Mark x s ↦ res u f) := by
  let a : Δ m := StdSimplex.single 0
  constructor
  · intro u v h
    apply (atPoint s (f a)).injective
    exact congrArg (fun w : Mark x (s.comp f) ↦ w.val a) h
  intro w
  obtain ⟨u, hu⟩ := (atPoint (x := x) s (f a)).surjective (w.val a)
  exact ⟨u, (atPoint (s.comp f) a).injective hu⟩

private def representative {x y : X} (p : P x y) : Path x y := (mk_surjective p).choose

private theorem representative_mk {x y : X} (p : P x y) : mk (representative p) = p :=
  (mk_surjective p).choose_spec

private def edge {x : X} (s : Simplex X 0) (u : Mark x s) : Simplex X 1 :=
  pathToSimplex (representative (u.val (.single 0)))

private def faceMark {n : ℕ} {x : X} {s : Simplex X (n + 1)}
    (u : Mark x s) (i : Fin (n + 2)) : Mark x (face s i) :=
  res u (stdFaceMap i)

private theorem triangle_mark {x : X} (s : Simplex X 1) (u : Mark x s) :
    ∃ S : Simplex X 2, face S 0 = s ∧
      ∀ i, face S i.succ = edge (face s i) (faceMark u i) := by
  have ht : tr s (.single 0) (.single 1) = mk (simplexToPath s) := by
    exact tr_path s (simplexToPath (ContinuousMap.id (Δ 1)))
  have he : (representative (u.val (.single 0)) |>.trans (simplexToPath s)).Homotopic
      (representative (u.val (.single 1))) := by
    apply Path.Homotopic.Quotient.eq.mp
    rw [mk_trans, representative_mk, representative_mk, ← ht, u.property]
  obtain ⟨S, h0, h1, h2⟩ := triangle _ _ _ he.some
  rw [pathToSimplex_simplexToPath] at h0
  refine ⟨S, h0, fun i ↦ ?_⟩
  change face S i.succ = pathToSimplex (representative
    (u.val (stdFaceMap i (.single 0))))
  fin_cases i
  · refine h1.trans (congrArg (fun t : Δ 1 ↦ pathToSimplex (representative (u.val t))) ?_)
    simp [stdFaceMap, StdSimplex.map_single]
  · refine h2.trans (congrArg (fun t : Δ 1 ↦ pathToSimplex (representative (u.val t))) ?_)
    simp [stdFaceMap, StdSimplex.map_single]

private abbrev CMap (x : X) (n : ℕ) := ∀ s : Simplex X n, Mark x s → Simplex X (n + 1)

private def Level (x : X) (n : ℕ) :=
  {c : CMap x (n + 1) // (∀ s u, face (c s u) 0 = s) ∧
    ∃ p : CMap x n, ∀ s u i, face (c s u) i.succ = p (face s i) (faceMark u i)}

private def firstLevel (x : X) : Level x 0 :=
  ⟨fun s u ↦ (triangle_mark s u).choose, fun s u ↦ (triangle_mark s u).choose_spec.1,
    ⟨edge, fun s u i ↦ (triangle_mark s u).choose_spec.2 i⟩⟩

private def nextFaces {x : X} {n : ℕ} (c : Level x n) (s : Simplex X (n + 2))
    (u : Mark x s) : Fin (n + 4) → Simplex X (n + 2) :=
  Fin.cases s (fun i ↦ c.val (face s i) (faceMark u i))

private theorem mark_swap {x : X} {n : ℕ} (s : Simplex X (n + 2)) (u : Mark x s)
    (p : CMap x n) (i : Fin (n + 3)) (j : Fin (n + 2)) :
    p (face (face s i) j) (faceMark (faceMark u i) j) =
      p (face (face s (i.succAbove j)) (j.predAbove i))
        (faceMark (faceMark u (i.succAbove j)) (j.predAbove i)) := by
  let k (f : C(Δ n, Δ (n + 2))) := p (s.comp f) (res u f)
  exact congrArg k (stdFaceMap_comp_swap i j)

private theorem compatible {x : X} {n : ℕ} (c : Level x n) (s : Simplex X (n + 2))
    (u : Mark x s) : FaceCompatible (nextFaces c s u) := by
  apply faceCompatible_of_faces
  intro i j
  cases i using Fin.cases with
  | zero =>
    simpa only [nextFaces, Fin.cases_zero, Fin.succAbove_zero, Fin.cases_succ,
      Fin.predAbove_right_zero] using (c.property.1 (face s j) (faceMark u j)).symm
  | succ i =>
    cases j using Fin.cases with
    | zero =>
      simpa only [nextFaces, Fin.cases_succ, Fin.cases_zero, Fin.succ_succAbove_zero,
        Fin.predAbove_zero_succ] using c.property.1 (face s i) (faceMark u i)
    | succ j =>
      simp only [Fin.succ_succAbove_succ, Fin.succ_predAbove_succ, nextFaces, Fin.cases_succ]
      obtain ⟨p, hp⟩ := c.property.2
      rw [hp, hp, mark_swap s u p i j]

open SimplexGeometry Metric in
private theorem fill [h : AsphericalSpace X] {m : ℕ} (g : Fin (m + 4) → Simplex X (m + 2))
    (hg : FaceCompatible g) : ∃ S : Simplex X (m + 3), ∀ i, face S i = g i := by
  let f := glueFaces g hg
  let n := m + 1
  obtain ⟨e, he⟩ := exists_ball_homeomorph (n + 1)
  let inc := SphereExtension.inclusion (E := E (n + 1))
  let b : simplexBoundary (n + 2) ≃ₜ sphere (0 : E (n + 1)) 1 :=
    { toFun := fun s ↦ ⟨(e s.val).val, (he s.val).mp s.property⟩
      invFun := fun z ↦ ⟨e.symm (inc z), (he _).mpr (by
        rw [e.apply_symm_apply]
        exact z.property)⟩
      left_inv := fun s ↦ Subtype.ext (by
        change e.symm ⟨(e s.val).val, _⟩ = s.val
        exact e.symm_apply_apply _)
      right_inv := fun z ↦ Subtype.ext (by
        change (e (e.symm (inc z))).val = z.val
        rw [e.apply_symm_apply]
        rfl)
      continuous_toFun :=
        (continuous_subtypeVal.comp (e.continuous.comp continuous_subtypeVal)).subtype_mk _
      continuous_invFun := (e.symm.continuous.comp inc.continuous).subtype_mk _ }
  obtain ⟨F, hF⟩ := SphereExtension.exists_extension (f.comp b.symm.toContinuousMap)
    (fun x ↦ h.out x (n + 1) (by unfold n; omega))
  have hf (s : simplexBoundary (n + 2)) : F (e s.val) = f s := by
    have hEq : inc (b s) = e s.val := rfl
    have hh := DFunLike.congr_fun hF (b s)
    change F (inc (b s)) = f (b.symm (b s)) at hh
    change F (e s.val) = f s
    simpa only [hEq, b.symm_apply_apply] using hh
  refine ⟨F.comp e.toContinuousMap, fun i ↦ ContinuousMap.ext fun t ↦ ?_⟩
  exact (hf ⟨stdFaceMap i t, ⟨i, weights_face_ne i t⟩⟩).trans (glueFaces_apply g hg i t)

variable [AsphericalSpace X]

private def advance {x : X} {n : ℕ} (c : Level x n) : Level x (n + 1) :=
  ⟨fun s u ↦ (fill _ (compatible c s u)).choose,
    fun s u ↦ (fill _ (compatible c s u)).choose_spec 0,
    ⟨c.val, fun s u i ↦ (fill _ (compatible c s u)).choose_spec i.succ⟩⟩

private def level (x : X) : (n : ℕ) → Level x n
  | 0 => firstLevel x
  | n + 1 => advance (level x n)

private def markedCone (x : X) : (n : ℕ) → CMap x n
  | 0 => edge
  | n + 1 => (level x n).val

private theorem cone_zero (x : X) {n : ℕ} (s : Simplex X (n + 1)) (u : Mark x s) :
    face (markedCone x (n + 1) s u) 0 = s := (level x n).property.1 s u

private theorem cone_succ (x : X) {n : ℕ} (s : Simplex X (n + 1)) (u : Mark x s)
    (i : Fin (n + 2)) :
    face (markedCone x (n + 1) s u) i.succ = markedCone x n (face s i) (faceMark u i) := by
  cases n with
  | zero => exact (triangle_mark s u).choose_spec.2 i
  | succ n => exact (fill _ (compatible (level x n) s u)).choose_spec i.succ

variable [hf : FiniteFundamentalGroupSpace X]

omit [AsphericalSpace X] in
private theorem finite_marks {n : ℕ} (x : X) (s : Simplex X n) : Finite (Mark x s) := by
  let a : Δ n := StdSimplex.single 0
  have := hf.out x
  have : Finite (P x x) := Finite.of_injective FundamentalGroup.fromPath
    (fun _ _ h ↦ congrArg FundamentalGroup.toPath h)
  by_cases h : Nonempty (P x (s a))
  · let p := h.some
    apply Finite.of_injective (fun u : Mark x s ↦ (u.val a).trans p.symm)
    intro u v heq
    apply (atPoint s a).injective
    change u.val a = v.val a
    simpa only [trans_assoc, symm_trans, trans_refl] using
      congrArg (fun w : P x x ↦ w.trans p) heq
  have : IsEmpty (Mark x s) := ⟨fun u ↦ h ⟨u.val a⟩⟩
  infer_instance

private local instance {n : ℕ} (x : X) (s : Simplex X n) : Fintype (Mark x s) :=
  @Fintype.ofFinite _ (finite_marks x s)

open Function

private def centre {n : ℕ} (s : Simplex X n) : X :=
  surjInv ZerothHomotopy.mk_surjective (ZerothHomotopy.mk (s (Classical.choice inferInstance)))

omit [AsphericalSpace X] hf in
private theorem in_component {n : ℕ} (s : Simplex X n) (t : Δ n) :
    s t ∈ pathComponent (centre s) := by
  rw [← ZerothHomotopy.preimage_singleton_eq_pathComponent]
  change ZerothHomotopy.mk (s t) = ZerothHomotopy.mk (centre s)
  unfold centre
  rw [surjInv_eq (ZerothHomotopy.mk_surjective (X := X))]
  exact ZerothHomotopy.sound
    ((PathConnectedSpace.somePath _ _).map s.continuous)

omit [AsphericalSpace X] hf in
private theorem centre_face {n : ℕ} (s : Simplex X (n + 1)) (i : Fin (n + 2)) :
    centre (face s i) = centre s := by
  unfold centre
  apply congrArg
  exact ZerothHomotopy.sound ((PathConnectedSpace.somePath _ _).map s.continuous)


private def avg {n : ℕ} (x : X) (s : Simplex X n) : ℚ →ₗ[ℚ] ConcreteChain ℚ X (n + 1) :=
  (Fintype.card (Mark x s) : ℚ)⁻¹ • ∑ u : Mark x s, Finsupp.lsingle (markedCone x n s u)

private theorem avg_apply {n : ℕ} (x : X) (s : Simplex X n) (r : ℚ) :
    avg x s r = (Fintype.card (Mark x s) : ℚ)⁻¹ •
      ∑ u : Mark x s, Finsupp.single (markedCone x n s u) r := by
  simp only [avg, LinearMap.smul_apply, LinearMap.sum_apply, Finsupp.lsingle_apply]

private theorem avg_face {n : ℕ} (s : Simplex X (n + 1)) (r : ℚ) (i : Fin (n + 2)) :
    avg (centre (face s i)) (face s i) r =
      (Fintype.card (Mark (centre s) s) : ℚ)⁻¹ •
        ∑ u : Mark (centre s) s, Finsupp.single (markedCone (centre s) n
          (face s i) (faceMark u i)) r := by
  let e : Mark (centre s) s ≃ Mark (centre s) (face s i) :=
    Equiv.ofBijective _ (res_bijective s (stdFaceMap i))
  rw [centre_face, avg_apply, Fintype.card_congr e]
  exact congrArg (_ • ·) (Fintype.sum_equiv e _ _ (fun u ↦ rfl)).symm

omit hf in
private theorem boundary_single {n : ℕ} (s : Simplex X (n + 1)) (r : ℚ)
    (u : Mark (centre s) s) :
    concreteBoundary ℚ X (n + 1) (Finsupp.single (markedCone (centre s) (n + 1) s u) r) +
      (∑ i : Fin (n + 2), (-1 : ℚ) ^ i.val • Finsupp.single
        (markedCone (centre s) n (face s i) (faceMark u i)) r) = Finsupp.single s r := by
  rw [concreteBoundary_single, Fin.sum_univ_succ, Fin.val_zero, pow_zero, one_smul]
  change Finsupp.single (face (markedCone (centre s) (n + 1) s u) 0) r +
      (∑ i : Fin (n + 2), (-1 : ℚ) ^ (i.val + 1) •
        Finsupp.single (face (markedCone (centre s) (n + 1) s u) i.succ) r) + _ = _
  rw [cone_zero, add_assoc]
  simp only [cone_succ, pow_succ, mul_neg_one, neg_smul, Finset.sum_neg_distrib,
    neg_add_cancel, add_zero]

private def avgMap (n : ℕ) : ConcreteChain ℚ X n →ₗ[ℚ] ConcreteChain ℚ X (n + 1) :=
  Finsupp.lsum ℚ fun s ↦ avg (centre s) s

private theorem bounds (n : ℕ) (c : ConcreteChain ℚ X (n + 1))
    (hc : concreteBoundary ℚ X n c = 0) :
    ∃ b : ConcreteChain ℚ X (n + 2), concreteBoundary ℚ X (n + 1) b = c := by
  have hhomotopy : (concreteBoundary ℚ X (n + 1)).comp (avgMap (n + 1)) +
      (avgMap n).comp (concreteBoundary ℚ X n) = LinearMap.id := by
    apply Finsupp.lhom_ext'
    intro s
    apply LinearMap.ext
    intro r
    have hm : Nonempty (Mark (centre s) s) :=
      ⟨(atPoint s (.single 0)).symm (mk (in_component s (.single 0)).somePath)⟩
    have hc : (Fintype.card (Mark (centre s) s) : ℚ) ≠ 0 := by
      exact_mod_cast Fintype.card_ne_zero
    simp only [LinearMap.add_apply, LinearMap.comp_apply, Finsupp.lsingle_apply,
      avgMap, Finsupp.lsum_single, concreteBoundary_single, map_sum, map_smul, LinearMap.id_apply]
    rw [avg_apply, map_smul, map_sum]
    change _ + (∑ i : Fin (n + 2), (-1 : ℚ) ^ i.val •
      avg (centre (face s i)) (face s i) r) = _
    simp_rw [avg_face]
    conv_lhs =>
      arg 2
      enter [2, i]
      rw [smul_comm, Finset.smul_sum]
    rw [← Finset.smul_sum, ← smul_add]
    conv_lhs =>
      arg 2
      arg 2
      rw [Finset.sum_comm]
    rw [← Finset.sum_add_distrib]
    simp only [boundary_single, Finset.sum_const, Finset.card_univ, ← Nat.cast_smul_eq_nsmul ℚ,
      inv_smul_smul₀ hc]
  refine ⟨avgMap _ c, ?_⟩
  have h := LinearMap.congr_fun hhomotopy c
  simpa only [LinearMap.add_apply, LinearMap.comp_apply, hc, map_zero, add_zero,
    LinearMap.id_apply] using h

open CategoryTheory Limits in
/-- Finite fundamental groups and asphericity force positive rational homology to vanish. -/
theorem vanishing (n : ℕ) : Subsingleton (SingularHomology ℚ X (n + 1)) := by
  apply ModuleCat.isZero_iff_subsingleton.mp
  apply (singularHomologyIsoConcrete ℚ X (n + 1)).isZero_iff.mpr
  let K := concreteSingularChainComplex ℚ X
  have hex : K.ExactAt (n + 1) := by
    rw [K.exactAt_iff' (n + 2) (n + 1) n (by simp) (by simp),
      ShortComplex.moduleCat_exact_iff]
    intro c hc
    change (K.d (n + 1) n) c = 0 at hc
    rw [concreteSingularChainComplex_d_succ] at hc
    obtain ⟨b, hb⟩ := bounds n c hc
    refine ⟨b, ?_⟩
    change K.d (n + 2) (n + 1) b = c
    rwa [concreteSingularChainComplex_d_succ]
  exact hex.isZero_homology

/-- A path-connected aspherical space with finite fundamental group is rationally acyclic. -/
theorem rationallyAcyclic [Nonempty X] [PathPreconnectedSpace X] : RationallyAcyclicSpace X := by
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  refine ⟨this, fun n hn ↦ ?_⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
  exact vanishing m

/-- If nonempty the space cannot have Euler characteristic zero. -/
theorem not_euler [Nonempty X] : ¬EulerCharacteristicZeroSpace X := by
  rintro ⟨N, hv, hf, he⟩
  have : Finite (ZerothHomotopy X) := by
    have := hf 0
    exact (Module.finite_finsupp_self_iff.mp
      (Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℚ X))).resolve_left
        (not_subsingleton ℚ)
  have hpos : 0 < Module.finrank ℚ (SingularHomology ℚ X 0) := by
    let := Fintype.ofFinite (ZerothHomotopy X)
    rw [(singularHomologyZeroEquivFinsupp ℚ X).finrank_eq, Module.finrank_finsupp_self]
    exact Fintype.card_pos
  rw [Finset.sum_eq_single 0] at he
  · simp only [pow_zero, one_mul, Int.natCast_eq_zero] at he
    exact hpos.ne' he
  · intro n _ hn
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
    have := vanishing (X := X) m
    simp [Module.finrank_zero_of_subsingleton]
  · intro hn
    have := hv 0 (le_of_not_gt (mt Finset.mem_range.mpr hn))
    simp [Module.finrank_zero_of_subsingleton]

end TopologyByExample.AveragedCones
