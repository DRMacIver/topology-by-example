/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HopfDegreeCycles
public import TopologyByExample.Theorems.HopfDegreeKan

/-!
# Vanishing on homotopy in the first possible degree

For a map to a simply connected space with vanishing integral homology
below degree n in positive degrees, triviality on integral homology in
degree n implies triviality on based n-loops. The argument adapts the
Kan comparison in `PromotedHurewiczAcyclicProof` to one image simplex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open CategoryTheory Convexity Limits Simplicial SSet

namespace TopologyByExample.HurewiczKan

open PiComparison KanHomotopy SingKan CubeSimplex CWComplexes

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {n : ℕ}

private theorem lower_relStruct [SimplyConnectedSpace Y]
    (hv : ∀ k, 1 ≤ k → k < n → Subsingleton (SingularHomology ℤ Y k))
    (y : Y) (k : ℕ) (hk : k + 1 < n)
    (s : (TopCat.toSSet.obj (TopCat.of Y)).PtSimplex (k + 1) (basePt (X := TopCat.of Y) y)) :
    Nonempty (s.RelStruct₀ .const) := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    cases k with
    | zero =>
      have h₁ : Subsingleton (HomotopyGroup.Pi 1 Y y) :=
        (HomotopyGroup.pi1EquivFundamentalGroup (x := y)).injective.subsingleton
      exact (subsingleton_homotopyGroup_iff (X := TopCat.of Y) y (n := 0)).mp h₁ s
    | succ m =>
      have : Subsingleton
          (((TopCat.toSSet.obj (TopCat.of Y)).homology intModule.{u} (m + 2) :
            ModuleCat.{u} ℤ) : Type u) :=
        hv (m + 2) (by omega) hk
      have h₀ : IsZero ((TopCat.toSSet.obj (TopCat.of Y)).homology intModule.{u} (m + 2)) :=
        ModuleCat.isZero_of_subsingleton _
      exact (π.mk_eq_one_iff s).mp (mk_eq_one_of_isZero_homology _ (exists_edge y)
        (fun i hi e ↦ ih i (by omega) (by omega) e) h₀ s)

private theorem relative_null {Z : TopCat.{u}} {z : Z} (p : GenLoop (Fin (n + 1)) Z z)
    (φ : C(StdSimplex ℝ (Fin (n + 2)), Z)) (hφ : ∀ t, φ (cubeToSimplex t) = p t)
    (hf : ∀ (j : Fin (n + 2)) w, φ (face j w) = z)
    (h : Nonempty ((ptSimplexOfMap z φ hf).RelStruct₀ .const)) :
    GenLoop.Homotopic p GenLoop.const := by
  obtain ⟨r⟩ := h
  let i : Fin (n + 2) := 0
  refine homotopic_const p φ hφ i (realize r.map) ?_ ?_
  · intro w
    rw [← realize_δ, r.δ_castSucc_map, realize_ptSimplexOfMap]
  intro j hj w
  rw [← realize_δ]
  rcases lt_or_gt_of_ne hj with hj | hj
  · rw [r.δ_map_of_lt j hj, realize_const]
  · rcases eq_or_lt_of_le (Fin.castSucc_lt_iff_succ_le.mp hj) with hj | hj
    · subst j
      rw [r.δ_succ_map]
      exact realize_const z w
    · rw [r.δ_map_of_gt j hj, realize_const]

private theorem bounds_image (f : C(X, Y)) (h : singularHomologyMap ℤ f (n + 1) = 0)
    (x : X) (φ : C(StdSimplex ℝ (Fin (n + 2)), X))
    (hf : ∀ (j : Fin (n + 2)) w, φ (face j w) = x) :
    Finsupp.single (f.comp φ) 1 - Finsupp.single (ContinuousMap.const _ (f x)) 1 ∈
      LinearMap.range (concreteBoundary ℤ Y (n + 1)) := by
  let c := ContinuousMap.const (StdSimplex ℝ (Fin (n + 2))) x
  have hz : concreteBoundary ℤ X n (Finsupp.single φ 1 - Finsupp.single c 1) = 0 := by
    rw [map_sub, sub_eq_zero, concreteBoundary_single, concreteBoundary_single]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    rw [show φ.comp (stdFaceMap j) = c.comp (stdFaceMap j) from ContinuousMap.ext (hf j)]
  have hb := mapCycle_mem_range_of_homologyMap_zero f h _ hz
  rw [map_sub, concreteMapChain_single, concreteMapChain_single] at hb
  exact hb

/-- A map to a simply connected space whose positive integral homology
vanishes below degree `n + 2` kills based `(n + 2)`-loops if it is zero on
integral homology in that degree. -/
theorem genLoopMap_null_of_homologyMap_zero [SimplyConnectedSpace Y]
    (hv : ∀ k, 1 ≤ k → k < n + 2 → Subsingleton (SingularHomology ℤ Y k))
    (f : C(X, Y)) (h : singularHomologyMap ℤ f (n + 2) = 0)
    {x : X} (p : GenLoop (Fin (n + 2)) X x) :
    GenLoop.Homotopic (genLoopMap f x p) GenLoop.const := by
  obtain ⟨φ, hφ, hφb⟩ := exists_factor p
  have hf : ∀ (j : Fin (n + 3)) w, φ (face j w) = x :=
    fun j w ↦ hφb _ j (face_weights_self j w)
  refine relative_null (Z := TopCat.of Y) (genLoopMap f x p) (f.comp φ)
    (fun t ↦ congrArg f (hφ t)) (fun j w ↦ congrArg f (hf j w)) ?_
  apply relStruct_of_boundary (X := TopCat.of Y) (f x) (lower_relStruct hv (f x))
  rw [realize_ptSimplexOfMap]
  have hc : realize (X := TopCat.of Y) (SSet.const (basePt (X := TopCat.of Y) (f x)) :
      Δ[n + 2] ⟶ TopCat.toSSet.obj (TopCat.of Y)) = ContinuousMap.const _ (f x) :=
    ContinuousMap.ext (realize_const (X := TopCat.of Y) (f x))
  rw [SSet.RelativeMorphism.const_map, hc]
  exact bounds_image f h x φ hf

end TopologyByExample.HurewiczKan

namespace TopologyByExample.CWComplexes

open CWManifolds

/-- A map to an n-sphere which kills top integral homology kills all based
n-loops. In dimension one we use the commutativity of the fundamental group
of the circle. In higher dimensions we use simple connectivity and the
vanishing of intermediate homology. -/
theorem genLoopMap_euclSphere_null_of_integral_degree_zero {X : Type} [TopologicalSpace X]
    {n : ℕ} (hn : 1 ≤ n) (f : C(X, EuclSphere n)) (h : singularHomologyMap ℤ f n = 0)
    {x : X} (p : GenLoop (Fin n) X x) :
    GenLoop.Homotopic (genLoopMap f x p) GenLoop.const := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  cases m with
  | zero =>
    have := euclSphere_pathConnected 0
    have : AbelianFundamentalGroupSpace (EuclSphere 1) :=
      (Homeomorph.abelianFundamentalGroupSpace_iff circleHomeomorphEuclSphereOne).mp
        circle_abelianFundamentalGroup
    exact genLoopMap_one_null_of_homologyMap_zero f h p
  | succ m =>
    have := euclSphere_simplyConnected m
    exact HurewiczKan.genLoopMap_null_of_homologyMap_zero
      (fun k hk hkn ↦ singularHomology_euclSphere_subsingleton ℤ (m + 2) hn k
        (by omega) hkn.ne) f h p

end TopologyByExample.CWComplexes
