/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks
public import Mathlib.Topology.Subpath

/-!
# Detecting a nontrivial second homotopy group by lifting a square

A nontrivial double loop detects essential spheres in other spaces. We only
need a lift of the square with equal vertical edges and constant top edge.
If the bottom loop contracts in the fiber, close up this lift by whiskering
the rows along the vertical edge, then capping in the fiber at either end.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open scoped unitInterval

namespace TopologyByExample.Presentation.Detection

open CWManifolds

private structure TestData where
  carrier : Type
  [top : TopologicalSpace carrier]
  [sep : T2Space carrier]
  base : carrier
  loop : Path (Path.refl base) (Path.refl base)
  essential : ¬loop.Homotopic (Path.refl (Path.refl base))

private theorem exists_testData : Nonempty TestData := by
  by_contra hex
  apply sphere_not_aspherical
  refine ⟨fun x n hn ↦ ?_⟩
  let i : Fin n := ⟨0, by omega⟩
  let M := {l : Fin n // l ≠ i}
  let j : M := ⟨⟨1, by omega⟩, by simp [i]⟩
  let A := ↥(GenLoop {l : M // l ≠ j} (EuclSphere 2) x)
  let y : A := GenLoop.const
  let e := GenLoop.loopHomeo (x := x) j
  let e' := Homeomorph.fundamentalGroupMulEquiv e GenLoop.const
  have he : e GenLoop.const = Path.refl y := by ext t u; rfl
  have htriv (g : FundamentalGroup (Path y y) (Path.refl y)) : g = 1 := by
    rcases g with ⟨p⟩
    induction p using Path.Homotopic.Quotient.ind with
    | mk γ =>
      apply congrArg CategoryTheory.End.of
      apply Path.Homotopic.Quotient.eq.mpr
      by_contra h
      exact hex ⟨{carrier := A, base := y, loop := γ, essential := h}⟩
  have hsub : Subsingleton (FundamentalGroup (Path y y) (e GenLoop.const)) := by
    rw [he]
    exact ⟨fun a b ↦ (htriv a).trans (htriv b).symm⟩
  exact ((homotopyGroupEquivFundamentalGroup (x := x) i).trans e'.toEquiv).subsingleton

private def witness : TestData := Classical.choice exists_testData

/-- A Hausdorff space admitting an essential double loop. -/
def Y := witness.carrier

@[no_expose] instance : TopologicalSpace Y := witness.top

instance : T2Space Y := witness.sep

/-- Base point of the detecting loop. -/
def y₀ : Y := witness.base

private def P : Path (Path.refl y₀) (Path.refl y₀) := witness.loop

/-- The detecting double loop, read as a square. -/
def test : C(I × I, Y) :=
  ⟨fun u ↦ P u.2 u.1, (Path.continuous_uncurry_iff.mpr P.continuous).comp continuous_swap⟩

@[simp] theorem test_zero_left (t : I) : test (0, t) = y₀ := (P t).source

@[simp] theorem test_one_left (t : I) : test (1, t) = y₀ := (P t).target

@[simp] theorem test_zero_right (s : I) : test (s, 0) = y₀ := by
  change P 0 s = _
  rw [P.source]
  rfl

@[simp] theorem test_one_right (s : I) : test (s, 1) = y₀ := by
  change P 1 s = _
  rw [P.target]
  rfl

section Rows

variable {Z : Type*} [TopologicalSpace Z] (H : C(I × I, Z))
  (hside : ∀ t, H (0, t) = H (1, t))

private def edge : Path (H (0, 0)) (H (0, 1)) :=
  ⟨⟨fun t ↦ H (0, t), by fun_prop⟩, rfl, rfl⟩

include hside in
private def row (t : I) : Path (edge H t) (edge H t) :=
  ⟨⟨fun s ↦ H (s, t), by fun_prop⟩, rfl, (hside t).symm⟩

private def strip (t : I) : Path (edge H 0) (edge H 0) :=
  let u := (edge H).subpath 0 t
  (u.trans (row H hside t)).trans u.symm

private theorem strip_continuous : Continuous (strip H hside) := by
  apply Path.continuous_uncurry_iff.mp
  let u (t : I) := (edge H).subpath 0 t
  have hu : Continuous (fun p : I × I ↦ u p.1 p.2) :=
    (edge H).subpath_continuous_family.comp
      (show Continuous (fun p : I × I ↦ ((0 : I), p)) by fun_prop)
  have hr : Continuous (fun p : I × I ↦ row H hside p.1 p.2) :=
    H.continuous.comp continuous_swap
  exact Path.trans_continuous_family _ (Path.trans_continuous_family u hu _ hr) _
    (Path.symm_continuous_family u hu)

private theorem strip_one (htop : ∀ s, H (s, 1) = H (0, 1)) :
    row H hside 1 = Path.refl (edge H 1) := by
  ext s
  exact htop s

private theorem strip_homotopic : (strip H hside 0).Homotopic (strip H hside 1) :=
  ⟨{ toContinuousMap := ⟨_, Path.continuous_uncurry_iff.mpr (strip_continuous H hside)⟩
     map_zero_left := fun _ ↦ rfl
     map_one_left := fun _ ↦ rfl
     prop' := by
       rintro t s (rfl | ht)
       · exact (strip H hside t).source.trans (strip H hside 0).source.symm
       · change s = 1 at ht
         subst s
         exact (strip H hside t).target.trans (strip H hside 0).target.symm }⟩

/-- A cylinder with constant top contracts its bottom loop as a based loop. -/
theorem null_of_square (htop : ∀ s, H (s, 1) = H (0, 1))
    (hside : ∀ t, H (0, t) = H (1, t)) {z : Z} (p : Path z z)
    (hp : ∀ s, p s = H (s, 0)) : p.Homotopic (Path.refl z) := by
  have hz : z = H (0, 0) := p.source.symm.trans (hp 0)
  subst z
  have hp' : p = row H hside 0 := by ext s; exact hp s
  rw [hp']
  have h := strip_homotopic H hside
  unfold strip at h
  simp only [Path.subpath_self, strip_one H hside htop] at h
  exact ((Path.Homotopic.trans_refl _).trans (.refl_trans _)).symm.trans (h.trans
    (((Path.Homotopic.trans_refl _).hcomp (.refl _)).trans (.trans_symm _)))

end Rows

/-- Turn a homotopy of squares relative to the boundary into a based homotopy
of loops in the based loop space. -/
private theorem homotopic_of_cube (F G : Path (Path.refl y₀) (Path.refl y₀))
    (K : C(I × I × I, Y)) (hzero : ∀ t s, K (0, t, s) = F t s)
    (hone : ∀ t s, K (1, t, s) = G t s)
    (htzero : ∀ u s, K (u, 0, s) = y₀) (htone : ∀ u s, K (u, 1, s) = y₀)
    (hszero : ∀ u t, K (u, t, 0) = y₀) (hsone : ∀ u t, K (u, t, 1) = y₀) :
    F.Homotopic G := by
  let k (p : I × I) : Path y₀ y₀ :=
    ⟨⟨fun s ↦ K (p.1, p.2, s), by fun_prop⟩, hszero _ _, hsone _ _⟩
  have hk : Continuous k :=
    Path.continuous_uncurry_iff.mp (K.continuous.comp
      (show Continuous (fun p : (I × I) × I ↦ (p.1.1, p.1.2, p.2)) by fun_prop))
  refine ⟨{ toContinuousMap := ⟨k, hk⟩
            map_zero_left := fun t ↦ Path.ext (funext (hzero t))
            map_one_left := fun t ↦ Path.ext (funext (hone t))
            prop' := ?_ }⟩
  rintro u t (rfl | ht)
  · change k (u, 0) = F 0
    rw [F.source]
    exact Path.ext (funext (htzero u))
  · change t = 1 at ht
    subst t
    change k (u, 1) = F 1
    rw [F.target]
    exact Path.ext (funext (htone u))

private def idPath : Path (0 : I) 1 := ⟨ContinuousMap.id _, rfl, rfl⟩

private def changeParams (a b : Path (0 : I) 1) :
    Path (Path.refl y₀) (Path.refl y₀) where
  toFun t := (P (b t)).reparam a a.continuous a.source a.target
  continuous_toFun := Path.continuous_uncurry_iff.mp
    ((Path.continuous_uncurry_iff.mpr P.continuous).comp
      (show Continuous (fun p : I × I ↦ (b p.1, a p.2)) by fun_prop))
  source' := by
    ext s
    change P (b 0) (a s) = _
    rw [b.source, P.source]
    rfl
  target' := by
    ext s
    change P (b 1) (a s) = _
    rw [b.target, P.target]
    rfl

private theorem changeParams_homotopic (a b : Path (0 : I) 1) :
    P.Homotopic (changeParams a b) := by
  let A := Path.Homotopy.reparam idPath a a.continuous a.source a.target
  let B := Path.Homotopy.reparam idPath b b.continuous b.source b.target
  let K : C(I × I × I, Y) :=
    ⟨fun u ↦ test (A (u.1, u.2.2), B (u.1, u.2.1)), by fun_prop⟩
  apply homotopic_of_cube _ _ K
  · intro t s
    change test (A (0, s), B (0, t)) = _
    exact congrArg test (congrArg₂ Prod.mk (A.map_zero_left s) (B.map_zero_left t))
  · intro t s
    change test (A (1, s), B (1, t)) = _
    exact congrArg test (congrArg₂ Prod.mk (A.map_one_left s) (B.map_one_left t))
  · intros; simp [K]
  · intros; simp [K]
  · intros; simp [K]
  · intros; simp [K]

section Obstruction

variable {Z : Type*} [TopologicalSpace Z] (m : C(Z, Y))

private theorem detect (a b : Path (0 : I) 1) {z : Z} (hz : m z = y₀)
    (J : Path (Path.refl z) (Path.refl z))
    (hJ : ∀ t s, m (J t s) = test (a s, b t)) : ¬AsphericalSpace Z := by
  intro hasph
  let f : GenLoop (Fin 2) Z z :=
    ⟨⟨fun p ↦ J (p 0) (p 1),
        (Path.continuous_uncurry_iff.mpr J.continuous).comp
          (show Continuous (fun p : Fin 2 → I ↦ (p 0, p 1)) by fun_prop)⟩, by
      rintro p ⟨i, hi⟩
      change J (p 0) (p 1) = z
      fin_cases i <;> rcases hi with h | h <;> simp_all only [Fin.zero_eta, Fin.mk_one,
        Path.source, Path.target, Path.refl_apply]⟩
  have hsub := hasph.out z 2 le_rfl
  have hhom : ContinuousMap.HomotopicRel f.val (GenLoop.const (x := z)).val
      (Cube.boundary (Fin 2)) :=
    Quotient.exact (@Subsingleton.elim (HomotopyGroup.Pi 2 Z z) hsub ⟦f⟧ ⟦GenLoop.const⟧)
  obtain ⟨L⟩ := hhom
  have ht : Continuous (fun p : I × I × I ↦ ![p.2.1, p.2.2]) := by
    apply continuous_pi
    intro i
    fin_cases i
    · exact continuous_snd.fst
    · exact continuous_snd.snd
  let K : C(I × I × I, Y) :=
    ⟨fun p ↦ m (L (p.1, ![p.2.1, p.2.2])),
      m.continuous.comp (L.continuous.comp (continuous_fst.prodMk ht))⟩
  have hb (u t s : I) (h : ![t, s] ∈ Cube.boundary (Fin 2)) : K (u, t, s) = y₀ := by
    change m (L (u, ![t, s])) = _
    exact (congrArg m ((L.prop' u _ h).trans (GenLoop.boundary f _ h))).trans hz
  apply witness.essential
  apply (changeParams_homotopic a b).trans
  apply homotopic_of_cube _ _ K
  · intro t s
    change m (L (0, ![t, s])) = _
    exact (congrArg m (L.map_zero_left _)).trans (hJ t s)
  · intro t s
    change m (L (1, ![t, s])) = _
    exact (congrArg m (L.map_one_left _)).trans hz
  · exact fun u s ↦ hb u 0 s ⟨0, Or.inl rfl⟩
  · exact fun u s ↦ hb u 1 s ⟨0, Or.inr rfl⟩
  · exact fun u t ↦ hb u t 0 ⟨1, Or.inl rfl⟩
  · exact fun u t ↦ hb u t 1 ⟨1, Or.inr rfl⟩

private theorem cap {x y : Z} (u : Path x y) (p : Path y y) (hu : ∀ s, m (u s) = y₀)
    {z : {z // m z = y₀}} (p' : Path z z) (hp : ∀ s, (p' s).val = p s)
    (hnull : p'.Homotopic (Path.refl z)) :
    ∃ L : Path ((u.trans p).trans u.symm) (Path.refl x), ∀ t s, m (L t s) = y₀ := by
  let F := {z // m z = y₀}
  let x' : F := ⟨x, by simpa using hu 0⟩
  let u' : Path x' z :=
    ⟨⟨fun t ↦ ⟨u t, hu t⟩, by fun_prop⟩, Subtype.ext u.source, Subtype.ext <| by
        change u 1 = z.val
        rw [u.target]
        simpa using (hp 0).symm⟩
  let q := (u'.trans p').trans u'.symm
  have hq : q.Homotopic (Path.refl x') :=
    ((((Path.Homotopic.refl u').hcomp hnull).trans (.trans_refl _)).hcomp
      (.refl _)).trans (.trans_symm _)
  let f : C(F, Z) := ⟨Subtype.val, continuous_subtypeVal⟩
  have he : q.map f.continuous = (u.trans p).trans u.symm := by
    ext s
    change (q s).val = _
    unfold q
    simp only [Path.trans_apply]
    split_ifs <;> first | rfl | apply hp
  obtain ⟨L⟩ := hq
  rw [← he]
  let G := L.map f
  exact ⟨⟨⟨G.eval, Path.continuous_uncurry_iff.mp G.continuous⟩,
    G.eval_zero, G.eval_one⟩, fun t s ↦ (L (t, s)).property⟩

/-- A lift of the detecting square with coinciding sides and constant top
gives a nontrivial sphere if its bottom loop contracts inside the fiber. -/
theorem not_aspherical_of_test (H : C(I × I, Z)) (hm : ∀ s t, m (H (s, t)) = test (s, t))
    (htop : ∀ s, H (s, 1) = H (0, 1)) (hside : ∀ t, H (0, t) = H (1, t))
    {z : {z // m z = y₀}} (p : Path z z) (hp : ∀ s, (p s).val = H (s, 0))
    (hnull : p.Homotopic (Path.refl z)) : ¬AsphericalSpace Z := by
  have he (t) : m (edge H t) = y₀ := (hm 0 t).trans (test_zero_left t)
  have hu (t s) : m (((edge H).subpath 0 t) s) = y₀ := he _
  obtain ⟨L, hL⟩ : ∃ L : Path (strip H hside 0) (Path.refl (edge H 0)),
      ∀ t s, m (L t s) = y₀ :=
    cap m _ _ (hu 0) p hp hnull
  let b : {z // m z = y₀} := ⟨edge H 1, he 1⟩
  obtain ⟨R, hR⟩ : ∃ R : Path (strip H hside 1) (Path.refl (edge H 0)),
      ∀ t s, m (R t s) = y₀ :=
    cap m _ _ (hu 1) (Path.refl b) (fun s ↦ (htop s).symm) (.refl _)
  let G : Path (strip H hside 0) (strip H hside 1) :=
    ⟨⟨strip H hside, strip_continuous H hside⟩, rfl, rfl⟩
  let α := ((Path.refl 0).trans idPath).trans (Path.refl 1)
  let β := (Path.refl 0).trans (idPath.trans (Path.refl 1))
  have hG (t s) : m (G t s) = test (α s, t) := by
    change m (strip H hside t s) = _
    unfold strip α
    simp only [Path.trans_apply]
    split_ifs
    · exact (hu _ _).trans (test_zero_left _).symm
    · exact hm _ _
    · exact (hu _ _).trans (test_one_left _).symm
  apply detect m α β (he 0) (L.symm.trans (G.trans R))
  intro t s
  unfold β
  simp only [Path.trans_apply]
  split_ifs
  · exact (hL _ _).trans (test_zero_right _).symm
  · exact hG _ _
  · exact (hR _ _).trans (test_one_right _).symm

end Obstruction

end TopologyByExample.Presentation.Detection
