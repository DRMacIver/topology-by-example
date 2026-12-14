/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWLocalCycles
public import TopologyByExample.Theorems.CWLocalContraction
import TopologyByExample.Theorems.CWCyclicHomology

/-!
# Local filling of rational cycles

A nullhomotopy factors the original map through a contractible space, namely the
space of paths ending at the final point. This lets us fill cycles in a larger
ball by the same argument as in a rationally acyclic space. In degree zero we
join all vertices to a common point by paths and use the augmentation condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Convexity
open scoped unitInterval

namespace TopologyByExample.CWComplexes.Lefschetz

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private abbrev aug (X : Type*) [TopologicalSpace X] : ConcreteChain ℚ X 0 →ₗ[ℚ] ℚ :=
  Finsupp.lsum ℚ (fun _ ↦ (LinearMap.id : ℚ →ₗ[ℚ] ℚ))

private lemma path_boundary (x : X) (s : C(StdSimplex ℝ (Fin 1), X)) (r : ℚ)
    (γ : Path x (s (.single 0))) :
    concreteBoundary ℚ X 0 (Finsupp.single (pathToSimplex γ) r) =
      Finsupp.single s r - Finsupp.single (constSimplex 0 x) r := by
  rw [concreteBoundary_single, Fin.sum_univ_two]
  have h0 : (pathToSimplex γ).comp (stdFaceMap (0 : Fin 2)) = s := by
    ext t
    have ht : t = .single 0 := Subsingleton.elim t _
    subst t
    simp [stdFaceMap, pathToSimplex, StdSimplex.map_single]
  have h1 : (pathToSimplex γ).comp (stdFaceMap (1 : Fin 2)) = constSimplex 0 x := by
    ext t
    have ht : t = .single 0 := Subsingleton.elim t _
    subst t
    simp [stdFaceMap, pathToSimplex, constSimplex, StdSimplex.map_single]
  simp only [h0, h1, Fin.val_zero, pow_zero, one_smul, Fin.val_one, pow_one, neg_smul,
    sub_eq_add_neg]

private lemma fill_sub_aug [PathConnectedSpace X] (x : X) (z : ConcreteChain ℚ X 0) :
    z - Finsupp.single (constSimplex 0 x) (aug X z) ∈
      LinearMap.range (concreteBoundary ℚ X 0) := by
  refine Finsupp.induction_linear z (by simp) (fun a b ha hb ↦ ?_) fun s r ↦ ?_
  · rw [map_add, Finsupp.single_add, add_sub_add_comm]
    exact Submodule.add_mem _ ha hb
  · simp only [aug, Finsupp.lsum_single, LinearMap.id_apply]
    obtain ⟨γ⟩ := PathConnectedSpace.joined x (s (.single 0))
    exact ⟨_, path_boundary x s r γ⟩

/-- Every augmented cycle in a rationally acyclic space is a boundary. -/
theorem global_fill [hX : RationallyAcyclicSpace X] (n : ℕ) (z : ConcreteChain ℚ X n)
    (h : IsCycle n z) : ∃ w, concreteBoundary ℚ X n w = z := by
  cases n with
  | zero =>
    have := hX.pathConnected
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    change aug X z = 0 at h
    simpa only [h, Finsupp.single_zero, sub_zero, LinearMap.mem_range] using fill_sub_aug x z
  | succ n =>
    have := hX.vanish (n + 1) (Nat.succ_pos n)
    exact concrete_boundary_exists z h

private lemma aug_map (f : C(X, Y)) (z : ConcreteChain ℚ X 0) :
    aug Y (concreteMapChain ℚ f 0 z) = aug X z := by
  refine Finsupp.induction_linear z (by simp) (fun _ _ ha hb ↦ by
    simp only [map_add, ha, hb]) fun s r ↦ ?_
  simp [aug]

private lemma d_map (f : C(X, Y)) (n : ℕ) (z : ConcreteChain ℚ X (n + 1)) :
    concreteBoundary ℚ Y n (concreteMapChain ℚ f _ z) =
      concreteMapChain ℚ f _ (concreteBoundary ℚ X n z) :=
  LinearMap.congr_fun (concreteBoundary_comp_mapChain ℚ f n) z

private lemma cycle_map (f : C(X, Y)) {n : ℕ} {z : ConcreteChain ℚ X n} (h : IsCycle n z) :
    IsCycle n (concreteMapChain ℚ f n z) := by
  cases n with
  | zero => exact (aug_map f z).trans h
  | succ n =>
    change concreteBoundary ℚ X n z = 0 at h
    exact (d_map f n z).trans (by rw [h, map_zero])

private abbrev incl (U : Set X) : C(U, X) := ⟨Subtype.val, continuous_subtypeVal⟩

private lemma incl_inj (U : Set X) (n : ℕ) :
    Function.Injective (fun s : C(StdSimplex ℝ (Fin (n + 1)), U) ↦ (incl U).comp s) :=
  fun _ _ he ↦ ContinuousMap.ext fun t ↦ Subtype.ext (ContinuousMap.congr_fun he t)

private lemma restrict_cycle (U : Set X) {n : ℕ} (z : ConcreteChain ℚ X n)
    (hc : IsCycle n z) (hs : ∀ s ∈ z.support, ∀ t, s t ∈ U) :
    ∃ w : ConcreteChain ℚ U n, concreteMapChain ℚ (incl U) n w = z ∧ IsCycle n w := by
  have hr : ∃ w, concreteMapChain ℚ (incl U) n w = z := by
    apply (Finsupp.mem_range_mapDomain_iff _ (incl_inj U n) z).mpr
    intro s hn
    by_contra h
    exact hn ⟨⟨fun t ↦ ⟨s t, hs s (Finsupp.mem_support_iff.mpr h) t⟩,
      s.continuous.subtype_mk _⟩, rfl⟩
  obtain ⟨w, rfl⟩ := hr
  refine ⟨w, rfl, ?_⟩
  cases n with
  | zero => exact (aug_map (incl U) w).symm.trans hc
  | succ n =>
    have hi : Function.Injective (concreteMapChain ℚ (incl U) n) :=
      Finsupp.mapDomain_injective (incl_inj U n)
    apply hi
    rw [← d_map, map_zero]
    exact hc

private abbrev endingAt (y : Y) := {p : C(I, Y) // p 1 = y}

private lemma ending_contractible (y : Y) : ContractibleSpace (endingAt y) := by
  let F : C((I × endingAt y) × I, Y) :=
    ⟨fun p ↦ p.1.2.val (max p.1.1 p.2), by fun_prop⟩
  have hF (p : I × endingAt y) : F.curry p 1 = y := by
    change p.2.val (max p.1 1) = y
    rw [max_eq_right unitInterval.le_one']
    exact p.2.property
  refine (contractible_iff_id_nullhomotopic _).mpr
    ⟨⟨ContinuousMap.const I y, rfl⟩, ⟨{
      toFun := fun p ↦ ⟨F.curry p, hF p⟩
      continuous_toFun := F.curry.continuous.subtype_mk _
      map_zero_left := ?_
      map_one_left := ?_ }⟩⟩
  · intro p
    apply Subtype.ext
    apply ContinuousMap.ext
    intro t
    change p.val (max 0 t) = p.val t
    rw [max_eq_right unitInterval.nonneg']
  · intro p
    apply Subtype.ext
    apply ContinuousMap.ext
    intro t
    change p.val (max 1 t) = y
    rw [max_eq_left unitInterval.le_one']
    exact p.property

private lemma fill_map {f : C(X, Y)} (hf : f.Nullhomotopic)
    {n : ℕ} {z : ConcreteChain ℚ X n} (hc : IsCycle n z) :
    ∃ w, concreteBoundary ℚ Y n w = concreteMapChain ℚ f n z := by
  obtain ⟨y, ⟨H⟩⟩ := hf
  let F : C(X × I, Y) := ⟨fun p ↦ H (p.2, p.1), H.continuous.comp continuous_swap⟩
  let a : C(X, endingAt y) := ⟨fun x ↦ ⟨F.curry x, H.map_one_left x⟩,
    F.curry.continuous.subtype_mk _⟩
  let b : C(endingAt y, Y) := ⟨fun p ↦ p.val 0, by fun_prop⟩
  have he : b.comp a = f := ContinuousMap.ext fun x ↦ H.map_zero_left x
  have := ending_contractible y
  have : RationallyAcyclicSpace (endingAt y) := contractible_rationallyAcyclic
  obtain ⟨w, hw⟩ := global_fill _ _ (cycle_map a hc)
  refine ⟨concreteMapChain ℚ b _ w, ?_⟩
  rw [d_map, hw, ← LinearMap.comp_apply, ← concreteMapChain_comp, he]

/-- For each prescribed radius the augmented cycles supported in a sufficiently
small concentric ball bound inside the prescribed ball, uniformly in the centre. -/
theorem local_fill {Z : Type*} [MetricSpace Z] [CompactSpace Z] [CWComplexSpace Z]
    (n : ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (x : Z) (z : ConcreteChain ℚ Z n), IsCycle n z → Near x δ z →
      ∃ w, concreteBoundary ℚ Z n w = z ∧ Near x ε w := by
  classical
  obtain ⟨δ, hδ, hball⟩ := uniform_local_contraction (Z := Z) hε
  refine ⟨δ, hδ, fun x z hc hs ↦ ?_⟩
  obtain ⟨hsub, hh⟩ := hball x
  obtain ⟨u, hu, hcu⟩ := restrict_cycle (Metric.ball x δ) z hc hs
  obtain ⟨w, hw⟩ := fill_map hh hcu
  refine ⟨concreteMapChain ℚ (incl (Metric.ball x ε)) _ w, ?_, ?_⟩
  · rw [d_map, hw, ← LinearMap.comp_apply, ← concreteMapChain_comp]
    exact hu
  · intro s hs t
    simp only [concreteMapChain, Finsupp.lmapDomain_apply] at hs
    obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hs)
    exact (a t).property

end TopologyByExample.CWComplexes.Lefschetz
