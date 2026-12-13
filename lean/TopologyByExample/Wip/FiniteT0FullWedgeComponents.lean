/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Geometry.Convex.ConvexSpace.PathConnectedSpaceStdSimplex
public import TopologyByExample.Slices.FiniteT0.Aspherical.Acyclicity

/-!
# Homology of a space whose path components are weakly contractible

Every singular simplex lies in a single path component, and so do its faces. A singular cycle is
therefore the sum of its parts in finitely many path components, each of which is again a cycle,
and comes from a cycle of that path component. If every path component has trivial homotopy groups,
each part bounds, so the positive-degree singular homology of the whole space vanishes. No
assumption is made on the number of path components or on local path-connectedness.

## Main results

* `TopologyByExample.Wedge.concreteCycle_bounds_of_pathComponents`: the chain-level statement.
* `TopologyByExample.Wedge.singularHomology_isZero_succ_of_subsingleton_homotopyGroup`: if all
  homotopy groups of positive degree vanish at every point, then so does positive-degree singular
  homology.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology CategoryTheory Limits Convexity

namespace TopologyByExample.Wedge

universe u

variable {Y : Type u} [TopologicalSpace Y]

/-- The path component containing a singular simplex. -/
def simplexComponent {m : ℕ} (σ : C(StdSimplex ℝ (Fin (m + 1)), Y)) : ZerothHomotopy Y :=
  ZerothHomotopy.mk (σ (Classical.arbitrary _))

theorem mk_apply_eq_simplexComponent {m : ℕ} (σ : C(StdSimplex ℝ (Fin (m + 1)), Y))
    (t : StdSimplex ℝ (Fin (m + 1))) : ZerothHomotopy.mk (σ t) = simplexComponent σ :=
  ZerothHomotopy.sound ((PathConnectedSpace.somePath t _).map σ.continuous)

theorem simplexComponent_face {m : ℕ} (σ : C(StdSimplex ℝ (Fin (m + 2)), Y)) (i : Fin (m + 2)) :
    simplexComponent (σ.comp (stdFaceMap i)) = simplexComponent σ :=
  mk_apply_eq_simplexComponent σ _

open scoped Classical in
/-- The boundary commutes with restricting a chain to the simplices of one path component. -/
theorem concreteBoundary_filter (R : Type) [CommRing R] (m : ℕ) (T : ZerothHomotopy Y)
    (c : ConcreteChain R Y (m + 1)) :
    concreteBoundary R Y m (c.filter fun σ ↦ simplexComponent σ = T) =
      (concreteBoundary R Y m c).filter fun σ ↦ simplexComponent σ = T := by
  induction c using Finsupp.induction_linear with
  | zero => rw [Finsupp.filter_zero, map_zero, Finsupp.filter_zero]
  | add f g hf hg => rw [Finsupp.filter_add, map_add, hf, hg, map_add, Finsupp.filter_add]
  | single σ r =>
    let P : C(StdSimplex ℝ (Fin (m + 2)), Y) → Prop := fun τ ↦ simplexComponent τ = T
    let Q : C(StdSimplex ℝ (Fin (m + 1)), Y) → Prop := fun τ ↦ simplexComponent τ = T
    have hQ (i : Fin (m + 2)) : Q (σ.comp (stdFaceMap i)) ↔ P σ := by
      simp only [P, Q, simplexComponent_face]
    rw [concreteBoundary_single, Finsupp.filter_sum]
    by_cases h : P σ
    · rw [Finsupp.filter_single_of_pos P h, concreteBoundary_single]
      refine Finset.sum_congr rfl fun i _ ↦ ?_
      rw [Finsupp.filter_smul, Finsupp.filter_single_of_pos Q ((hQ i).2 h)]
    · rw [Finsupp.filter_single_of_neg P h, map_zero]
      refine (Finset.sum_eq_zero fun i _ ↦ ?_).symm
      rw [Finsupp.filter_smul, Finsupp.filter_single_of_neg Q fun h' ↦ h ((hQ i).1 h'),
        smul_zero]

/-- A cycle all of whose simplices lie in one path component bounds, provided that path
component has the simplex boundary-extension property. -/
theorem concreteCycle_bounds_of_component (R : Type) [CommRing R] (m : ℕ) (y : Y)
    (hS : SimplexBoundaryExtension (pathComponent y))
    (c : ConcreteChain R Y (m + 1)) (hc : concreteBoundary R Y m c = 0)
    (hsupp : ∀ σ ∈ c.support, simplexComponent σ = ZerothHomotopy.mk y) :
    ∃ b : ConcreteChain R Y (m + 2), concreteBoundary R Y (m + 1) b = c := by
  let ι : C(pathComponent y, Y) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hinj (k : ℕ) : Function.Injective
      (fun σ : C(StdSimplex ℝ (Fin (k + 1)), pathComponent y) ↦ ι.comp σ) := by
    intro σ τ hστ
    ext t
    exact congrArg (fun f : C(StdSimplex ℝ (Fin (k + 1)), Y) ↦ f t) hστ
  have hrange : (c.support : Set _) ⊆
      Set.range (fun σ : C(StdSimplex ℝ (Fin (m + 2)), pathComponent y) ↦ ι.comp σ) := by
    intro σ hσ
    have hmem (t : StdSimplex ℝ (Fin (m + 2))) : σ t ∈ pathComponent y := by
      rw [← ZerothHomotopy.preimage_singleton_eq_pathComponent]
      exact (mk_apply_eq_simplexComponent σ t).trans (hsupp σ hσ)
    exact ⟨⟨fun t ↦ ⟨σ t, hmem t⟩, σ.continuous.subtype_mk _⟩, rfl⟩
  let c' : ConcreteChain R (pathComponent y) (m + 1) :=
    Finsupp.comapDomain _ c (hinj (m + 1)).injOn
  have hc' : concreteMapChain R ι (m + 1) c' = c :=
    Finsupp.mapDomain_comapDomain _ (hinj (m + 1)) c hrange
  have hcyc : concreteBoundary R (pathComponent y) m c' = 0 := by
    apply Finsupp.mapDomain_injective (hinj m)
    change concreteMapChain R ι m _ = concreteMapChain R ι m 0
    rw [map_zero, ← LinearMap.comp_apply, ← concreteBoundary_comp_mapChain, LinearMap.comp_apply,
      hc', hc]
  obtain ⟨b', hb'⟩ := concreteCycle_bounds_of_simplexBoundaryExtension R hS
    ⟨y, mem_pathComponent_self y⟩ m c' hcyc
  refine ⟨concreteMapChain R ι (m + 2) b', ?_⟩
  rw [← LinearMap.comp_apply, concreteBoundary_comp_mapChain, LinearMap.comp_apply, hb', hc']

/-- Every positive-degree cycle bounds when every path component has the simplex
boundary-extension property. -/
theorem concreteCycle_bounds_of_pathComponents (R : Type) [CommRing R] (m : ℕ)
    (hY : ∀ y : Y, SimplexBoundaryExtension (pathComponent y))
    (c : ConcreteChain R Y (m + 1)) (hc : concreteBoundary R Y m c = 0) :
    ∃ b : ConcreteChain R Y (m + 2), concreteBoundary R Y (m + 1) b = c := by
  classical
  suffices H : ∀ s : Finset (ZerothHomotopy Y), ∀ c : ConcreteChain R Y (m + 1),
      concreteBoundary R Y m c = 0 → (∀ σ ∈ c.support, simplexComponent σ ∈ s) →
      ∃ b : ConcreteChain R Y (m + 2), concreteBoundary R Y (m + 1) b = c from
    H (c.support.image simplexComponent) c hc fun σ hσ ↦ Finset.mem_image_of_mem _ hσ
  intro s
  induction s using Finset.induction_on with
  | empty =>
    intro c _ hs
    refine ⟨0, ?_⟩
    rw [map_zero, eq_comm, ← Finsupp.support_eq_empty]
    exact Finset.eq_empty_of_forall_notMem fun σ hσ ↦ Finset.notMem_empty _ (hs σ hσ)
  | insert T s hT ih =>
    intro c hc hs
    obtain ⟨y, rfl⟩ := ZerothHomotopy.mk_surjective T
    let P : C(StdSimplex ℝ (Fin (m + 2)), Y) → Prop :=
      fun σ ↦ simplexComponent σ = ZerothHomotopy.mk y
    have hsum : c.filter P + c.filter (fun σ ↦ ¬ P σ) = c := Finsupp.filter_add_filter_not c P
    have hc₁ : concreteBoundary R Y m (c.filter P) = 0 := by
      rw [concreteBoundary_filter, hc, Finsupp.filter_zero]
    have hc₂ : concreteBoundary R Y m (c.filter fun σ ↦ ¬ P σ) = 0 := by
      have h := congrArg (concreteBoundary R Y m) hsum
      rwa [map_add, hc₁, zero_add, hc] at h
    obtain ⟨b₁, hb₁⟩ := concreteCycle_bounds_of_component R m y (hY y) _ hc₁ fun σ hσ ↦ by
      rw [Finsupp.support_filter, Finset.mem_filter] at hσ
      exact hσ.2
    obtain ⟨b₂, hb₂⟩ := ih _ hc₂ fun σ hσ ↦ by
      rw [Finsupp.support_filter, Finset.mem_filter] at hσ
      exact (Finset.mem_insert.1 (hs σ hσ.1)).resolve_left hσ.2
    exact ⟨b₁ + b₂, by rw [map_add, hb₁, hb₂, hsum]⟩

/-- Positive-degree singular homology vanishes when every path component has the simplex
boundary-extension property. -/
theorem singularHomology_isZero_succ_of_pathComponents (R : Type) [CommRing R]
    (hY : ∀ y : Y, SimplexBoundaryExtension (pathComponent y)) (n : ℕ) :
    IsZero (SingularHomology R Y (n + 1)) := by
  apply (singularHomologyIsoConcrete R Y (n + 1)).isZero_iff.mpr
  let K := concreteSingularChainComplex R Y
  have hex : K.ExactAt (n + 1) := by
    rw [K.exactAt_iff' (n + 2) (n + 1) n (by simp) (by simp),
      ShortComplex.moduleCat_exact_iff]
    intro c hc
    change (K.d (n + 1) n) c = 0 at hc
    rw [concreteSingularChainComplex_d_succ] at hc
    obtain ⟨b, hb⟩ := concreteCycle_bounds_of_pathComponents R n hY c hc
    refine ⟨b, ?_⟩
    change K.d (n + 2) (n + 1) b = c
    rwa [concreteSingularChainComplex_d_succ]
  exact hex.isZero_homology

/-- The homotopy groups of a path component at a point are trivial when those of the whole
space are. -/
theorem subsingleton_homotopyGroup_pathComponent (y : Y) (s : pathComponent y) (n : ℕ)
    (h : Subsingleton (HomotopyGroup.Pi n Y s.val)) :
    Subsingleton (HomotopyGroup.Pi n (pathComponent y) s) := by
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨p, rfl⟩ := Quotient.exists_rep a
  obtain ⟨q, rfl⟩ := Quotient.exists_rep b
  let ι : C(pathComponent y, Y) := ⟨Subtype.val, continuous_subtypeVal⟩
  let p' : GenLoop (Fin n) Y s.val := ⟨ι.comp p.val, fun t ht ↦ congrArg ι (p.property t ht)⟩
  let q' : GenLoop (Fin n) Y s.val := ⟨ι.comp q.val, fun t ht ↦ congrArg ι (q.property t ht)⟩
  obtain ⟨H⟩ := Quotient.exact (h.elim (Quotient.mk _ p') (Quotient.mk _ q'))
  have : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by simp⟩)
  have hmem (z : unitInterval × (Fin n → unitInterval)) : H z ∈ pathComponent y := by
    have h0 : H (0, z.2) ∈ pathComponent y := by
      rw [ContinuousMap.HomotopyWith.apply_zero]
      exact (p z.2).property
    exact ((PathConnectedSpace.joined (0, z.2) z).map H.continuous).mem_pathComponent h0
  apply Quotient.sound
  exact ⟨{ toContinuousMap := ⟨fun z ↦ ⟨H z, hmem z⟩, H.continuous.subtype_mk _⟩
           map_zero_left := fun t ↦ Subtype.ext (H.apply_zero t)
           map_one_left := fun t ↦ Subtype.ext (H.apply_one t)
           prop' := fun t x hx ↦ Subtype.ext (H.eq_fst t hx) }⟩

/-- If every homotopy group of positive degree vanishes at every point, then so does every
positive-degree singular homology group. -/
theorem singularHomology_isZero_succ_of_subsingleton_homotopyGroup (R : Type) [CommRing R]
    (h : ∀ (y : Y) (n : ℕ), 0 < n → Subsingleton (HomotopyGroup.Pi n Y y)) (n : ℕ) :
    IsZero (SingularHomology R Y (n + 1)) := by
  refine singularHomology_isZero_succ_of_pathComponents R (fun y ↦ ?_) n
  have : PathConnectedSpace (pathComponent y) :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent)
  exact SimplexGeometry.simplexBoundaryExtension_of_subsingleton_homotopyGroup fun s k hk ↦
    subsingleton_homotopyGroup_pathComponent y s k (h s.val k hk)

end TopologyByExample.Wedge
