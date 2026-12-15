/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCyclicChains
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import Mathlib.Topology.Homotopy.Lifting

/-!
# Unbounded homology of a cyclic quotient of a contractible space

Lift singular simplices to the covering space and use the periodic resolution of a
finite cyclic group directly on chains. Starting with a path from a point to its
translate, alternating the norm and the generator difference advances a nonzero
homology class by two degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Convexity
open scoped unitInterval

namespace TopologyByExample.CWComplexes

universe u

/-- In a degree with trivial singular homology every concrete cycle bounds. -/
theorem concrete_boundary_exists {X : Type u} [TopologicalSpace X] {R : Type} [CommRing R]
    {n : ℕ} [Subsingleton (SingularHomology R X (n + 1))]
    (z : ConcreteChain R X (n + 1)) (hz : concreteBoundary R X n z = 0) :
    z ∈ LinearMap.range (concreteBoundary R X (n + 1)) := by
  have : Subsingleton (ConcreteHSucc R X n) :=
    (singularHomologySuccEquivConcrete R X n).symm.toEquiv.subsingleton
  have he := (concreteHSucc_mk_eq_iff R n ⟨z, hz⟩ 0).mp (Subsingleton.elim _ _)
  simpa using he

namespace CyclicChains

variable {E B G : Type u} [TopologicalSpace E] [TopologicalSpace B] [Group G]
    [MulAction G E] {q : E → B} (hq : IsQuotientCoveringMap q G)

private abbrev S (X : Type u) [TopologicalSpace X] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), X)

private abbrev Cn (X : Type u) [TopologicalSpace X] (n : ℕ) := ConcreteChain ℤ X n

private abbrev d {X : Type u} [TopologicalSpace X] (n : ℕ) := concreteBoundary ℤ X n

private def π (n : ℕ) (s : S E n) : S B n :=
  (⟨q, hq.isCoveringMap.continuous⟩ : C(E, B)).comp s

private theorem onto (n : ℕ) : Function.Surjective (π hq n) := by
  intro s
  obtain ⟨x, ⟨H⟩⟩ := id_nullhomotopic (StdSimplex ℝ (Fin (n + 1)))
  obtain ⟨y, hy⟩ := hq.surjective (s x)
  let F := s.comp H.symm.toContinuousMap
  let g := ContinuousMap.const (StdSimplex ℝ (Fin (n + 1))) y
  have h0 (a) : F (0, a) = q (g a) := (congrArg s (H.symm.map_zero_left a)).trans hy.symm
  let L := hq.isCoveringMap.liftHomotopy F g h0
  refine ⟨⟨fun a ↦ L (1, a), by fun_prop⟩, ContinuousMap.ext fun a ↦ ?_⟩
  exact (congrFun (hq.isCoveringMap.liftHomotopy_lifts F g h0) (1, a)).trans
    (congrArg s (H.symm.map_one_left a))

variable [ContinuousConstSMul G E]

private theorem orbit (n : ℕ) (a b : S E n) : π hq n a = π hq n b ↔ ∃ g : G, g • b = a := by
  constructor
  · intro h
    let x : StdSimplex ℝ (Fin (n + 1)) := .single 0
    obtain ⟨g, hg⟩ := hq.apply_eq_iff_mem_orbit.mp (DFunLike.congr_fun h x)
    refine ⟨g, DFunLike.coe_injective (hq.isCoveringMap.eq_of_comp_eq
      (g • b).continuous a.continuous (funext fun z ↦ ?_) x hg)⟩
    exact (hq.map_smul g).trans (DFunLike.congr_fun h.symm z)
  · rintro ⟨g, rfl⟩
    exact ContinuousMap.ext fun _ ↦ hq.map_smul g

omit [ContinuousConstSMul G E] in
private theorem d_project (n : ℕ) (z : Cn E (n + 1)) :
    d n (project (π hq (n + 1)) z) = project (π hq n) (d n z) :=
  LinearMap.congr_fun (concreteBoundary_comp_mapChain ℤ
    (⟨q, hq.isCoveringMap.continuous⟩ : C(E, B)) n) z

private theorem d_translate (n : ℕ) (z : Cn E (n + 1)) (g : G) :
    d n (translate g z) = translate g (d n z) :=
  LinearMap.congr_fun (concreteBoundary_comp_mapChain ℤ
    (⟨(g • ·), continuous_const_smul g⟩ : C(E, E)) n) z

private theorem d_diff (n : ℕ) (z : Cn E (n + 1)) (g : G) :
    d n (diff g z) = diff g (d n z) := by
  simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub, d_translate]

private theorem d_norm [Fintype G] (n : ℕ) (z : Cn E (n + 1)) :
    d n (norm G z) = norm G (d n z) := by
  simp only [norm, LinearMap.sum_apply, map_sum, d_translate]

private theorem dd (n : ℕ) (z : Cn E (n + 2)) : d n (d (n + 1) z) = 0 :=
  LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary ℤ E n) z

section FiniteAction

variable [Fintype G] {g : G} (hg : ∀ t : G, t ∈ Submonoid.powers g)

include hg in
private theorem descend {n : ℕ} (z : Cn E (n + 1)) (a : Cn E n)
    (hz : d n z = diff g a)
    (hb : project (π hq (n + 1)) z ∈ LinearMap.range (d (X := B) (n + 1))) :
    ∃ b : Cn E (n + 1), ∃ y : Cn E n, a = d n b + norm G y := by
  obtain ⟨c, hc⟩ := hb
  obtain ⟨l, rfl⟩ := project_surjective _ (onto hq (n + 2)) c
  have h0 : project (π hq (n + 1)) (z - d (n + 1) l) = 0 := by
    rw [map_sub, ← d_project, hc, sub_self]
  obtain ⟨b, hb⟩ := ker_project hg _ (orbit hq _) (onto hq _) h0
  have he : diff g (a - d n b) = 0 := by
    rw [map_sub, ← d_diff, hb, map_sub, dd, sub_zero, hz, sub_self]
  have := hq.isCancelSMul
  have : IsCancelSMul G (S E n) :=
    ⟨fun i j s h ↦ IsCancelSMul.right_cancel i j (s (.single 0))
      (DFunLike.congr_fun h (.single 0))⟩
  obtain ⟨y, hy⟩ := ker_diff hg _ (orbit hq _) (onto hq _) he
  exact ⟨b, y, by rw [hy, add_sub_cancel]⟩

private def aug : Cn E 0 →ₗ[ℤ] ℤ := Finsupp.lsum ℤ fun _ ↦ LinearMap.id

private theorem aug_d (x : Cn E 1) : aug (d 0 x) = 0 := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => rw [map_add, map_add, ha, hb, add_zero]
  | single s c =>
    unfold d
    rw [concreteBoundary_zero_single, map_sub]
    simp [aug]

private theorem aug_norm (x : Cn E 0) : aug (norm G x) = Fintype.card G • aug x := by
  have ha (g : G) : aug (translate g x) = aug x := by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb => rw [map_add, map_add, ha, hb, map_add]
    | single s c => simp [translate, Finsupp.lmapDomain_apply, aug]
  simp [norm, LinearMap.sum_apply, ha]

private def Detected (n : ℕ) (g : G) : Prop :=
  ∃ z : Cn E (n + 1), (∃ a, d n z = diff g a) ∧
    project (π hq (n + 1)) z ∉ LinearMap.range (d (X := B) (n + 1))

end FiniteAction

variable [ContractibleSpace E] {g : G} (hg : ∀ t : G, t ∈ Submonoid.powers g)

include hg in
private theorem start [Finite G] [Nontrivial G] : Detected hq 0 g := by
  let := Fintype.ofFinite G
  obtain ⟨x⟩ := (inferInstance : Nonempty E)
  let a : Cn E 0 := Finsupp.single (constSimplex 0 x) 1
  let z := pathChain (PathConnectedSpace.somePath x (g • x))
  have hz : d 0 z = diff g a := by
    rw [show d 0 z = _ from concreteBoundary_zero_pathChain _]
    simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, a, translate,
      Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]
    rfl
  refine ⟨z, ⟨a, hz⟩, fun hb ↦ ?_⟩
  obtain ⟨b, y, h⟩ := descend hq hg z a hz hb
  have ha : aug a = 1 := by simp [a, aug]
  rw [h, map_add, aug_d, zero_add, aug_norm, nsmul_eq_mul] at ha
  have hdiv : (Fintype.card G : ℤ) ∣ 1 := ⟨_, ha.symm⟩
  have hn := Int.natCast_dvd_natCast.mp (show (Fintype.card G : ℤ) ∣ (↑(1 : ℕ) : ℤ) by
    simpa using hdiv)
  exact (Fintype.one_lt_card (α := G)).ne' (Nat.eq_one_of_dvd_one hn)

include hg in
private theorem step [Finite G] {n : ℕ} (h : Detected hq n g) : Detected hq (n + 2) g := by
  let := Fintype.ofFinite G
  obtain ⟨z, ⟨a, ha⟩, hn⟩ := h
  have : Subsingleton (SingularHomology ℤ E (n + 1)) :=
    contractible_singularHomology_subsingleton ℤ (Nat.succ_pos _)
  obtain ⟨b, hb⟩ := concrete_boundary_exists (norm G z) (by
    change d n (norm G z) = 0
    rw [d_norm, ha, norm_diff])
  have : Subsingleton (SingularHomology ℤ E (n + 2)) :=
    contractible_singularHomology_subsingleton ℤ (Nat.succ_pos _)
  change d (n + 1) b = norm G z at hb
  obtain ⟨w, hw⟩ := concrete_boundary_exists (diff g b) (by
    change d (n + 1) (diff g b) = 0
    rw [d_diff, hb, diff_norm])
  refine ⟨w, ⟨b, hw⟩, fun hw' ↦ ?_⟩
  obtain ⟨c, y, he⟩ := descend hq hg w b hw hw'
  rw [he, map_add, dd, zero_add, d_norm] at hb
  have hp := congrArg (project (π hq (n + 1))) hb
  rw [project_norm _ (orbit hq _), project_norm _ (orbit hq _)] at hp
  apply hn
  exact ⟨project (π hq (n + 2)) y, (d_project hq _ _).trans
    (nsmul_right_injective Fintype.card_ne_zero hp)⟩

omit [ContractibleSpace E] in
private theorem nontrivial_of_detected {n : ℕ} (h : Detected hq n g) :
    Nontrivial (SingularHomology ℤ B (n + 1)) := by
  obtain ⟨z, ⟨a, ha⟩, hn⟩ := h
  by_contra! hsub
  apply hn
  apply concrete_boundary_exists
  change d n (project (π hq (n + 1)) z) = 0
  rw [d_project, ha]
  simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub,
    project_translate _ (orbit hq _), sub_self]

end CyclicChains

open CyclicChains

/-- A contractible space modulo a nontrivial finite cyclic covering action has
nonzero integral homology in arbitrarily high degrees. -/
theorem cyclic_quotient_unbounded {E B G : Type u} [TopologicalSpace E] [TopologicalSpace B]
    [ContractibleSpace E] [Group G] [Finite G] [IsCyclic G] [Nontrivial G] [MulAction G E]
    {q : E → B} (hq : IsQuotientCoveringMap q G) (N : ℕ) :
    ∃ n > N, Nontrivial (SingularHomology ℤ B n) := by
  have := hq.toContinuousConstSMul
  obtain ⟨g, hg⟩ := IsCyclic.exists_monoid_generator (α := G)
  have h (k : ℕ) : Detected hq (k * 2) g := by
    induction k with
    | zero => exact start hq hg
    | succ k ih => rw [Nat.succ_mul]; exact step hq hg ih
  exact ⟨N * 2 + 1, by omega, nontrivial_of_detected hq (h N)⟩

end TopologyByExample.CWComplexes
