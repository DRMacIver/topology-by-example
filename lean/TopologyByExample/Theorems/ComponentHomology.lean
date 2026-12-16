/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakSphere
public import TopologyByExample.Theorems.PathlessDegreeZero
import all TopologyByExample.Slices.FiniteT0.Aspherical.Cone

/-!
# Coning singular simplices in their path components

If all positive homotopy groups vanish, singular simplices admit coherent cones
in their respective path components. The chosen vertex is allowed to depend on
the component, since every simplex and all its faces lie in the same one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Convexity Topology Function
open scoped unitInterval

namespace TopologyByExample.ComponentHomology

variable {X : Type*} [TopologicalSpace X]

private theorem component_pi
    (h : ∀ (x : X) (n : ℕ), 0 < n → Subsingleton (HomotopyGroup.Pi n X x))
    (x : X) (y : pathComponent x) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n (pathComponent x) y) := by
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩
  let i : C(pathComponent x, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  let extend (p : GenLoop (Fin n) (pathComponent x) y) : GenLoop (Fin n) X y.val :=
    ⟨i.comp p.val, fun t ht ↦ congrArg i (p.property t ht)⟩
  have hh : GenLoop.Homotopic (extend p) (extend q) :=
    Quotient.exact ((h y.val n hn).elim ⟦extend p⟧ ⟦extend q⟧)
  obtain ⟨H⟩ := hh
  have hm (u : I × (Fin n → I)) : H u ∈ pathComponent x := by
    let γ := H.evalAt u.2
    have hj : Joined (γ 0) (γ u.1) := ⟨γ.subpath 0 u.1⟩
    rw [γ.source] at hj
    exact hj.mem_pathComponent (p u.2).property
  exact ⟨{
    toFun := fun u ↦ ⟨H u, hm u⟩
    continuous_toFun := H.continuous.subtype_mk _
    map_zero_left := fun t ↦ Subtype.ext (H.apply_zero t)
    map_one_left := fun t ↦ Subtype.ext (H.apply_one t)
    prop' := fun s t ht ↦ Subtype.ext (H.prop' s t ht)
  }⟩

private theorem extension
    (h : ∀ (x : X) (n : ℕ), 0 < n → Subsingleton (HomotopyGroup.Pi n X x)) (x : X) :
    SimplexBoundaryExtension (pathComponent x) := by
  have := isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  exact SimplexGeometry.simplexBoundaryExtension_of_subsingleton_homotopyGroup (component_pi h x)


private def centre {n : ℕ} (s : Simplex X n) : X :=
  surjInv ZerothHomotopy.mk_surjective (ZerothHomotopy.mk (s (Classical.choice inferInstance)))

private theorem in_component {n : ℕ} (s : Simplex X n) (t : Δ n) :
    s t ∈ pathComponent (centre s) := by
  rw [← ZerothHomotopy.preimage_singleton_eq_pathComponent]
  change ZerothHomotopy.mk (s t) = ZerothHomotopy.mk (centre s)
  unfold centre
  rw [surjInv_eq (ZerothHomotopy.mk_surjective (X := X))]
  exact ZerothHomotopy.sound
    ((PathConnectedSpace.somePath _ _).map s.continuous)

private theorem centre_face {n : ℕ} (s : Simplex X (n + 1)) (i : Fin (n + 2)) :
    centre (face s i) = centre s := by
  unfold centre
  apply congrArg
  exact ZerothHomotopy.sound ((PathConnectedSpace.somePath _ _).map s.continuous)

variable (hX : ∀ x : X, SimplexBoundaryExtension (pathComponent x))

private def coneAt (x : X) {n : ℕ} (s : Simplex X n) (hs : ∀ t, s t ∈ pathComponent x) :
    Simplex X (n + 1) :=
  (⟨Subtype.val, continuous_subtypeVal⟩ : C(pathComponent x, X)).comp
    (cone (hX x) ⟨x, mem_pathComponent_self x⟩ n
      ⟨fun t ↦ ⟨s t, hs t⟩, s.continuous.subtype_mk _⟩)

private def componentCone (n : ℕ) (s : Simplex X n) : Simplex X (n + 1) :=
  coneAt hX (centre s) s (in_component s)

private theorem componentCone_zero (n : ℕ) (s : Simplex X n) :
    face (componentCone hX n s) 0 = s := by
  let x := centre s
  let t : Simplex (pathComponent x) n :=
    ⟨fun u ↦ ⟨s u, in_component s u⟩, s.continuous.subtype_mk _⟩
  exact congrArg (ContinuousMap.comp (⟨Subtype.val, continuous_subtypeVal⟩ :
    C(pathComponent x, X))) (cone_face_zero (hX x) ⟨x, mem_pathComponent_self x⟩ n t)

private theorem componentCone_succ (n : ℕ) (s : Simplex X (n + 1)) (i : Fin (n + 2)) :
    face (componentCone hX (n + 1) s) i.succ = componentCone hX n (face s i) := by
  let x := centre s
  let t : Simplex (pathComponent x) (n + 1) :=
    ⟨fun u ↦ ⟨s u, in_component s u⟩, s.continuous.subtype_mk _⟩
  have he : componentCone hX n (face s i) =
      coneAt hX x (face s i) (fun u ↦ in_component s (stdFaceMap i u)) := by
    unfold componentCone
    congr 1
    exact centre_face s i
  rw [he]
  exact congrArg (ContinuousMap.comp (⟨Subtype.val, continuous_subtypeVal⟩ :
    C(pathComponent x, X))) (cone_face_succ (hX x) ⟨x, mem_pathComponent_self x⟩ n t i)

private def coneMap (R : Type) [CommRing R] (n : ℕ) :
    ConcreteChain R X n →ₗ[R] ConcreteChain R X (n + 1) :=
  Finsupp.lmapDomain R R (componentCone hX n)

include hX in
private theorem bounds (R : Type) [CommRing R] (n : ℕ) (c : ConcreteChain R X (n + 1))
    (hc : concreteBoundary R X n c = 0) :
    ∃ b : ConcreteChain R X (n + 2), concreteBoundary R X (n + 1) b = c := by
  have hhomotopy : (concreteBoundary R X (n + 1)).comp (coneMap hX R (n + 1)) +
      (coneMap hX R n).comp (concreteBoundary R X n) = LinearMap.id := by
    apply Finsupp.lhom_ext'
    intro s
    apply LinearMap.ext
    intro r
    simp only [LinearMap.add_apply, LinearMap.comp_apply, Finsupp.lsingle_apply,
      coneMap, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, concreteBoundary_single,
      map_sum, map_smul, LinearMap.id_apply]
    conv_lhs => arg 1; rw [Fin.sum_univ_succ]
    rw [Fin.val_zero, pow_zero, one_smul]
    change Finsupp.single (face (componentCone hX (n + 1) s) 0) r +
      (∑ i : Fin (n + 2), (-1 : R) ^ (i.val + 1) •
        Finsupp.single (face (componentCone hX (n + 1) s) i.succ) r) +
      (∑ i : Fin (n + 2), (-1 : R) ^ i.val • Finsupp.single (componentCone hX n (face s i)) r) = _
    rw [componentCone_zero, add_assoc]
    simp only [componentCone_succ, pow_succ, mul_neg_one, neg_smul, Finset.sum_neg_distrib,
      neg_add_cancel, add_zero]
  refine ⟨coneMap hX R _ c, ?_⟩
  have h := LinearMap.congr_fun hhomotopy c
  simpa only [LinearMap.add_apply, LinearMap.comp_apply, hc, map_zero, add_zero,
    LinearMap.id_apply] using h


open CategoryTheory Limits in
/-- If all positive homotopy groups vanish, so does all positive singular homology,
without assumptions on the path components. -/
theorem vanishing
    (h : ∀ (x : X) (n : ℕ), 0 < n → Subsingleton (HomotopyGroup.Pi n X x))
    (R : Type) [CommRing R] (n : ℕ) : Subsingleton (SingularHomology R X (n + 1)) := by
  apply ModuleCat.isZero_iff_subsingleton.mp
  apply (singularHomologyIsoConcrete R X (n + 1)).isZero_iff.mpr
  let K := concreteSingularChainComplex R X
  have hex : K.ExactAt (n + 1) := by
    rw [K.exactAt_iff' (n + 2) (n + 1) n (by simp) (by simp),
      ShortComplex.moduleCat_exact_iff]
    intro c hc
    change (K.d (n + 1) n) c = 0 at hc
    rw [concreteSingularChainComplex_d_succ] at hc
    obtain ⟨b, hb⟩ := bounds (extension h) R n c hc
    refine ⟨b, ?_⟩
    change K.d (n + 2) (n + 1) b = c
    rwa [concreteSingularChainComplex_d_succ]
  exact hex.isZero_homology

variable [ha : AsphericalSpace X] [hf : FiniteFundamentalGroupSpace X]
  [ht : TorsionFreeFundamentalGroupSpace X]

private theorem trivial (x : X) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n X x) := by
  by_cases he : n = 1
  · subst n
    have := hf.out x
    have : Subsingleton (FundamentalGroup X x) := by
      have h (g : FundamentalGroup X x) : g = 1 :=
        ht.out x g _ (orderOf_pos g).ne' (pow_orderOf_eq_one g)
      exact ⟨fun a b ↦ (h a).trans (h b).symm⟩
    exact (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).injective.subsingleton
  exact ha.out x n (by omega)

/-- The first integral homology group vanishes. -/
theorem trivialFirst : TrivialFirstHomologySpace X :=
  ⟨vanishing trivial ℤ 0⟩

/-- All integral homology groups are torsion-free. -/
theorem torsionFree : TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  cases n with
  | zero =>
    let e := singularHomologyZeroEquivFinsupp ℤ X
    apply e.injective
    have h : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
    rw [map_zero]
    ext i
    simpa [hk] using congrArg (fun v : ZerothHomotopy X →₀ ℤ ↦ v i) h
  | succ n =>
    exact (vanishing trivial ℤ n).elim _ _

/-- Finite generation of total homology amounts to finiteness of the set of path components. -/
theorem fg_iff : FinitelyGeneratedHomologySpace X ↔ Finite (ZerothHomotopy X) := by
  constructor
  · intro h
    have := h.fg 0
    exact (Module.finite_finsupp_self_iff.mp
      (Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℤ X))).resolve_left
        (not_subsingleton ℤ)
  intro h
  refine ⟨⟨1, ?_⟩, ?_⟩
  · rintro (_ | n) hn
    · omega
    exact vanishing trivial ℤ n
  rintro (_ | n)
  · exact Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℤ X).symm
  have := vanishing (X := X) trivial ℤ n
  exact Module.Finite.of_finite

/-- A nonempty space with all positive homotopy groups trivial has nonzero Euler characteristic. -/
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
    have := vanishing (X := X) trivial ℚ m
    simp [Module.finrank_zero_of_subsingleton]
  · intro hn
    have := hv 0 (le_of_not_gt (mt Finset.mem_range.mpr hn))
    simp [Module.finrank_zero_of_subsingleton]

end TopologyByExample.ComponentHomology
