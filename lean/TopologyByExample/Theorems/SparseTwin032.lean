/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.SparseTwin032`

Sparse DAG bundle of 8 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CWCyclicChains
section _Consolidated_001

/-!
# Cyclic periodicity on free permutation modules

On a free cyclic set the generator difference and the sum of the translates form
an exact periodic complex. We retain the orbit projection for use on singular chains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.CyclicChains

variable {G A B : Type*} [Group G] [MulAction G A]

/-- Translate a chain by a group element. -/
def translate (g : G) : (A →₀ ℤ) →ₗ[ℤ] (A →₀ ℤ) :=
  Finsupp.lmapDomain ℤ ℤ (g • ·)

/-- The generator difference. -/
def diff (g : G) : (A →₀ ℤ) →ₗ[ℤ] (A →₀ ℤ) := translate g - LinearMap.id

theorem translate_mul (g h : G) (x : A →₀ ℤ) :
    translate (g * h) x = translate g (translate h x) := by
  simp only [translate, Finsupp.lmapDomain_apply, ← Finsupp.mapDomain_comp, Function.comp_def,
    mul_smul]

theorem translate_one (x : A →₀ ℤ) : translate (1 : G) x = x := by
  simp only [translate, one_smul, Finsupp.lmapDomain_apply, Finsupp.mapDomain_fun_id]

theorem translate_apply (g : G) (x : A →₀ ℤ) (a : A) :
    translate g x a = x (g⁻¹ • a) := by
  have he := Finsupp.mapDomain_apply_of_injective (MulAction.injective g) x (g⁻¹ • a)
  rw [smul_inv_smul] at he
  exact he

variable {g : G} (hg : ∀ h : G, h ∈ Submonoid.powers g)
include hg in
theorem invariant {x : A →₀ ℤ} (hx : diff g x = 0) (h : G) : translate h x = x := by
  obtain ⟨n, rfl⟩ := hg h
  dsimp only
  induction n with
  | zero => rw [pow_zero, translate_one]
  | succ n ih =>
    rw [pow_succ', translate_mul, ih]
    exact sub_eq_zero.mp hx

include hg in
theorem diff_mem (x : A →₀ ℤ) (h : G) :
    translate h x - x ∈ LinearMap.range (diff g) := by
  obtain ⟨n, rfl⟩ := hg h
  dsimp only
  induction n with
  | zero => rw [pow_zero, translate_one, sub_self]; exact Submodule.zero_mem _
  | succ n ih =>
    rw [pow_succ', translate_mul, ← sub_add_sub_cancel _ (translate (g ^ n) x) x]
    exact Submodule.add_mem _ ⟨_, rfl⟩ ih

variable (π : A → B)

/-- Map a chain to its orbit space. -/
def project : (A →₀ ℤ) →ₗ[ℤ] (B →₀ ℤ) := Finsupp.lmapDomain ℤ ℤ π

theorem project_surjective (hs : Function.Surjective π) : Function.Surjective (project π) := by
  obtain ⟨s, h⟩ := hs.hasRightInverse
  intro x
  refine ⟨project s x, ?_⟩
  simp only [project, Finsupp.lmapDomain_apply, ← Finsupp.mapDomain_comp,
    h.comp_eq_id, Finsupp.mapDomain_id]

variable (horb : ∀ a b, π a = π b ↔ ∃ h : G, h • b = a)

include horb in
theorem project_translate (h : G) (x : A →₀ ℤ) :
    project π (translate h x) = project π x := by
  have he : π ∘ (h • ·) = π := funext fun a ↦ (horb _ _).mpr ⟨h, rfl⟩
  simp only [project, translate, Finsupp.lmapDomain_apply, ← Finsupp.mapDomain_comp, he]

include hg horb in
theorem ker_project (hs : Function.Surjective π) {x : A →₀ ℤ} (hx : project π x = 0) :
    x ∈ LinearMap.range (diff g) := by
  obtain ⟨s, h⟩ := hs.hasRightInverse
  suffices ∀ y, y - project s (project π y) ∈ LinearMap.range (diff g) by
    simpa only [LinearMap.mem_range, hx, map_zero, sub_zero] using this x
  intro y
  induction y using Finsupp.induction_linear with
  | zero => simp only [map_zero, sub_self, zero_mem]
  | add a b ha hb =>
    rw [map_add, map_add, add_sub_add_comm]
    exact Submodule.add_mem _ ha hb
  | single a c =>
    obtain ⟨t, ht⟩ := (horb a (s (π a))).mp (h (π a)).symm
    simpa [translate, project, Finsupp.lmapDomain_apply, ht] using
      diff_mem hg (Finsupp.single (s (π a)) c) t

variable (G) [Fintype G]

/-- Norm for a finite group action. -/
def norm : (A →₀ ℤ) →ₗ[ℤ] (A →₀ ℤ) :=
  ∑ h : G, translate h

variable {G}

theorem diff_norm (g : G) (x : A →₀ ℤ) : diff g (norm G x) = 0 := by
  simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, norm, LinearMap.sum_apply, map_sum,
    ← translate_mul, Finset.sum_sub_distrib, sub_eq_zero]
  exact Equiv.sum_comp (Equiv.mulLeft g) (fun h ↦ translate h x)

theorem norm_diff (g : G) (x : A →₀ ℤ) : norm G (diff g x) = 0 := by
  simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub, norm, LinearMap.sum_apply,
    ← translate_mul, sub_eq_zero]
  exact Equiv.sum_comp (Equiv.mulRight g) (fun h ↦ translate h x)

include horb in
theorem project_norm (x : A →₀ ℤ) :
    project π (norm G x) = Fintype.card G • project π x := by
  simp only [norm, LinearMap.sum_apply, map_sum, project_translate π horb, Finset.sum_const,
      Finset.card_univ]

include hg horb in
theorem ker_diff [IsCancelSMul G A] (hs : Function.Surjective π)
    {x : A →₀ ℤ} (hx : diff g x = 0) : x ∈ LinearMap.range (norm G) := by
  classical
  obtain ⟨s, h⟩ := hs.hasRightInverse
  let P := fun a ↦ a = s (π a)
  refine ⟨x.filter P, ?_⟩
  ext a
  obtain ⟨t, ht⟩ := (horb a (s (π a))).mp (h (π a)).symm
  have hπ (k : G) : π (k⁻¹ • a) = π a := (horb _ _).mpr ⟨_, rfl⟩
  simp only [norm, LinearMap.sum_apply, Finset.sum_apply', translate_apply]
  rw [Finset.sum_eq_single t]
  · rw [Finsupp.filter_apply_pos]
    · rw [← translate_apply, invariant hg hx]
    · unfold P
      rw [hπ, inv_smul_eq_iff, ht]
  · intro k _ hk
    apply Finsupp.filter_apply_neg
    unfold P
    rw [hπ, inv_smul_eq_iff]
    exact fun he ↦ hk (IsCancelSMul.right_cancel _ _ _ (he.symm.trans ht.symm))
  · simp only [Finset.mem_univ, not_true_eq_false, IsEmpty.forall_iff]

end TopologyByExample.CWComplexes.CyclicChains

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWCyclicHomology
section _Consolidated_002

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
  simpa only [LinearMap.mem_range, ZeroMemClass.coe_zero, sub_zero] using he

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
  | zero => simp only [Nat.reduceAdd, map_zero]
  | add a b ha hb => rw [map_add, map_add, ha, hb, add_zero]
  | single s c =>
    unfold d
    rw [concreteBoundary_zero_single, map_sub]
    simp only [aug, Nat.reduceAdd, Fin.isValue, Finsupp.coe_lsum, LinearMap.id_coe, id_eq,
        Finsupp.sum_single_index, sub_self]

private theorem aug_norm (x : Cn E 0) : aug (norm G x) = Fintype.card G • aug x := by
  have ha (g : G) : aug (translate g x) = aug x := by
    induction x using Finsupp.induction_linear with
    | zero => simp only [Nat.reduceAdd, map_zero]
    | add a b ha hb => rw [map_add, map_add, ha, hb, map_add]
    | single s c => simp only [aug, Nat.reduceAdd, translate, Finsupp.lmapDomain_apply,
        Finsupp.mapDomain_single, Finsupp.coe_lsum, LinearMap.id_coe, id_eq,
        Finsupp.sum_single_index]
  simp only [Nat.reduceAdd, norm, LinearMap.sum_apply, map_sum, ha, Finset.sum_const,
      Finset.card_univ, Int.nsmul_eq_mul]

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
  have ha : aug a = 1 := by simp only [aug, Nat.reduceAdd, Finsupp.coe_lsum, LinearMap.id_coe,
      id_eq, Finsupp.sum_single_index, a]
  rw [h, map_add, aug_d, zero_add, aug_norm, nsmul_eq_mul] at ha
  have hdiv : (Fintype.card G : ℤ) ∣ 1 := ⟨_, ha.symm⟩
  have hn := Int.natCast_dvd_natCast.mp (show (Fintype.card G : ℤ) ∣ (↑(1 : ℕ) : ℤ) by
    simpa only [Nat.cast_one] using hdiv)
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

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CWSphereCochains
section _Consolidated_003

/-!
# Rational singular cochains

In positive degrees the cochain complex dual to rational singular chains is
exact precisely when rational homology vanishes. We work with functions on
singular simplices and record the low-dimensional coboundaries explicitly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Convexity Set

namespace TopologyByExample.CWComplexes.Cochain

/-- A singular simplex. -/
abbrev Simplex (X : Type*) [TopologicalSpace X] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), X)

variable {X : Type*} [TopologicalSpace X] {n m : ℕ}

/-- Rational cochains as functions on simplices. -/
abbrev Co (X : Type*) [TopologicalSpace X] (n : ℕ) := Simplex X n → ℚ

/-- The linear functional corresponding to a cochain. -/
def eval (c : Co X n) : ConcreteChain ℚ X n →ₗ[ℚ] ℚ :=
  Finsupp.lsum ℚ fun s ↦ LinearMap.smulRight LinearMap.id (c s)

/-- A single simplex contributes its coefficient times its cochain value. -/
@[simp]
lemma eval_single (c : Co X n) (s : Simplex X n) (r : ℚ) :
    eval c (Finsupp.single s r) = r * c s := by
  simp only [eval, Finsupp.coe_lsum, LinearMap.coe_smulRight, LinearMap.id_coe, id_eq, smul_eq_mul,
      zero_mul, Finsupp.sum_single_index]

/-- Every linear functional is determined by its values on individual simplices. -/
lemma eval_coord (f : ConcreteChain ℚ X n →ₗ[ℚ] ℚ) :
    eval (fun s ↦ f (Finsupp.single s 1)) = f := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
  simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, eval_single]
  rw [← smul_eq_mul, ← map_smul, Finsupp.smul_single, smul_eq_mul, mul_one]

/-- The singular coboundary operator. -/
def δ (c : Co X n) : Co X (n + 1) :=
  fun s ↦ eval c (concreteBoundary ℚ X n (Finsupp.single s 1))

/-- The coboundary is dual to the boundary. -/
lemma eval_δ (c : Co X n) : eval (δ c) = (eval c).comp (concreteBoundary ℚ X n) :=
  eval_coord ((eval c).comp (concreteBoundary ℚ X n))

/-- Cocycles annihilate boundaries. -/
lemma δ_eq_zero_iff (c : Co X n) :
    δ c = 0 ↔ LinearMap.range (concreteBoundary ℚ X n) ≤ LinearMap.ker (eval c) := by
  constructor
  · rintro h _ ⟨z, rfl⟩
    change (eval c).comp (concreteBoundary ℚ X n) z = 0
    rw [← eval_δ, h]
    exact LinearMap.congr_fun (eval_coord (0 : ConcreteChain ℚ X (n + 1) →ₗ[ℚ] ℚ)) z
  · exact fun h ↦ funext fun _ ↦ h ⟨_, rfl⟩

private lemma factor {V W : Type*} [AddCommGroup V] [Module ℚ V]
    [AddCommGroup W] [Module ℚ W] (f : V →ₗ[ℚ] W) (g : V →ₗ[ℚ] ℚ)
    (h : LinearMap.ker f ≤ LinearMap.ker g) : ∃ k : W →ₗ[ℚ] ℚ, k.comp f = g := by
  obtain ⟨i, hi⟩ := f.rangeRestrict.exists_rightInverse_of_surjective f.range_rangeRestrict
  obtain ⟨k, hk⟩ := (g.comp i).exists_extend
  refine ⟨k, LinearMap.ext fun x ↦ ?_⟩
  have ha : f (i (f.rangeRestrict x)) = f x :=
    congrArg Subtype.val (LinearMap.congr_fun hi (f.rangeRestrict x))
  have hb : g (i (f.rangeRestrict x) - x) = 0 :=
    h (by rw [LinearMap.mem_ker, map_sub, ha, sub_self])
  rw [map_sub, sub_eq_zero] at hb
  exact (LinearMap.congr_fun hk (f.rangeRestrict x)).trans hb

/-- Over the rationals, vanishing in positive degree makes every cocycle exact. -/
theorem primitive (h : Subsingleton (SingularHomology ℚ X (n + 1)))
    (c : Co X (n + 1)) (hc : δ c = 0) : ∃ b : Co X n, δ b = c := by
  have hs := (singularHomologySuccEquivConcrete ℚ X n).symm.toEquiv.subsingleton
  have hker : LinearMap.ker (concreteBoundary ℚ X n) ≤ LinearMap.ker (eval c) := by
    intro z hz
    apply (δ_eq_zero_iff c).mp hc
    have hm := (concreteHSucc_mk_eq_iff ℚ n (⟨z, hz⟩ : concreteZSucc ℚ X n) 0).mp
      (Subsingleton.elim _ _)
    simpa only [LinearMap.mem_range, ZeroMemClass.coe_zero, sub_zero] using hm
  obtain ⟨k, hk⟩ := factor _ _ hker
  refine ⟨fun s ↦ k (Finsupp.single s 1), funext fun s ↦ ?_⟩
  rw [δ, eval_coord]
  exact (LinearMap.congr_fun hk (Finsupp.single s 1)).trans (by simp)

/-- A nonzero positive-degree homology group is detected by a cocycle on a cycle. -/
theorem detect (h : Nontrivial (SingularHomology ℚ X (n + 1))) :
    ∃ (c : Co X (n + 1)) (z : concreteZSucc ℚ X n), δ c = 0 ∧ eval c z.val ≠ 0 := by
  have := (singularHomologySuccEquivConcrete ℚ X n).symm.toEquiv.nontrivial
  obtain ⟨x, hx⟩ := exists_ne (0 : ConcreteHSucc ℚ X n)
  obtain ⟨z, rfl⟩ := (concreteBSucc ℚ X n).mkQ_surjective x
  have hn : z.val ∉ LinearMap.range (concreteBoundary ℚ X (n + 1)) := by
    intro hz
    apply hx
    apply (concreteHSucc_mk_eq_iff ℚ n z 0).mpr
    simpa only [ZeroMemClass.coe_zero, sub_zero, LinearMap.mem_range] using hz
  obtain ⟨f, hf, hk⟩ := Submodule.exists_le_ker_of_notMem hn
  refine ⟨fun s ↦ f (Finsupp.single s 1), z, ?_, ?_⟩
  · rw [δ_eq_zero_iff, eval_coord]
    exact hk
  · rw [eval_coord]
    exact hf

/-- Evaluation on a cycle annihilates coboundaries. -/
lemma eval_cycle (z : concreteZSucc ℚ X n) (b : Co X n) : eval (δ b) z.val = 0 := by
  rw [eval_δ, LinearMap.comp_apply, LinearMap.mem_ker.mp z.property, map_zero]

/-- Evaluation on a fixed cycle as a linear functional on cochains. -/
def pair (z : concreteZSucc ℚ X n) : Co X (n + 1) →ₗ[ℚ] ℚ where
  toFun c := eval c z.val
  map_add' f g := by
    have h : eval (f + g) = eval f + eval g := by
      refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun r ↦ ?_
      simp only [LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply, eval_single,
          Pi.add_apply, mul_add, LinearMap.coe_add]
    rw [h]
    rfl
  map_smul' r f := by
    have h : eval (r • f) = r • eval f := by
      refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun t ↦ ?_
      simp only [LinearMap.coe_comp, Function.comp_apply, Finsupp.lsingle_apply, eval_single,
          Pi.smul_apply, smul_eq_mul, mul_left_comm, LinearMap.coe_smul]
    rw [h]
    rfl

/-- The relation satisfied by a functional arising from a cycle. -/
theorem pair_δ (z : concreteZSucc ℚ X n) (b : Co X n) : pair z (δ b) = 0 :=
  eval_cycle z b

/-- Restriction to an ordered list of vertices, allowing repetitions. -/
def sub (s : Simplex X n) (i : Fin (m + 1) → Fin (n + 1)) : Simplex X m :=
  s.comp ⟨StdSimplex.map i, StdSimplex.continuous_map ℝ i⟩

/-- Successive restrictions compose. -/
lemma sub_sub {k : ℕ} (s : Simplex X n) (i : Fin (m + 1) → Fin (n + 1))
    (j : Fin (k + 1) → Fin (m + 1)) : sub (sub s i) j = sub s (i ∘ j) := by
  ext x
  simp only [sub, ContinuousMap.comp_assoc, ContinuousMap.comp_apply, ContinuousMap.coe_mk,
      StdSimplex.map_comp]

/-- Restriction along the identity does nothing. -/
lemma sub_id (s : Simplex X n) : sub s id = s := by
  ext x
  simp only [sub, ContinuousMap.comp_apply, ContinuousMap.coe_mk, StdSimplex.map_id]

/-- The coboundary is the alternating sum of the face values. -/
lemma δ_apply (c : Co X n) (s : Simplex X (n + 1)) :
    δ c s = ∑ i : Fin (n + 2), (-1 : ℚ) ^ i.val * c (sub s i.succAbove) := by
  simp only [δ, concreteBoundary_single, stdFaceMap, Finsupp.smul_single, smul_eq_mul, mul_one,
      map_sum, eval_single, sub]

/-- Coboundary in degree 0. -/
lemma delta0 (c : Co X 0) (s : Simplex X 1) :
    δ c s = c (sub s ![1]) - c (sub s ![0]) := by
  have h0 : (Fin.succAbove (0 : Fin 2)) = ![1] := by decide
  have h1 : (Fin.succAbove (1 : Fin 2)) = ![0] := by decide
  rw [δ_apply, Fin.sum_univ_succ]
  norm_num [Fin.sum_univ_succ, h0, h1]
  ring

/-- Coboundary in degree 1. -/
lemma delta1 (c : Co X 1) (s : Simplex X 2) :
    δ c s = c (sub s ![1, 2]) - c (sub s ![0, 2]) +
      c (sub s ![0, 1]) := by
  have h0 : (Fin.succAbove (0 : Fin 3)) = ![1, 2] := by decide
  have h1 : (Fin.succAbove (1 : Fin 3)) = ![0, 2] := by decide
  have h2 : (Fin.succAbove (2 : Fin 3)) = ![0, 1] := by decide
  rw [δ_apply, Fin.sum_univ_succ]
  norm_num [Fin.sum_univ_succ, h0, h1, h2]
  ring

/-- Coboundary in degree 2. -/
lemma delta2 (c : Co X 2) (s : Simplex X 3) :
    δ c s = c (sub s ![1, 2, 3]) - c (sub s ![0, 2, 3]) +
      c (sub s ![0, 1, 3]) - c (sub s ![0, 1, 2]) := by
  have h0 : (Fin.succAbove (0 : Fin 4)) = ![1, 2, 3] := by decide
  have h1 : (Fin.succAbove (1 : Fin 4)) = ![0, 2, 3] := by decide
  have h2 : (Fin.succAbove (2 : Fin 4)) = ![0, 1, 3] := by decide
  have h3 : (Fin.succAbove (3 : Fin 4)) = ![0, 1, 2] := by decide
  rw [δ_apply, Fin.sum_univ_succ]
  norm_num [Fin.sum_univ_succ, h0, h1, h2, h3]
  ring

/-- Coboundary in degree 3. -/
lemma delta3 (c : Co X 3) (s : Simplex X 4) :
    δ c s = c (sub s ![1, 2, 3, 4]) - c (sub s ![0, 2, 3, 4]) +
      c (sub s ![0, 1, 3, 4]) - c (sub s ![0, 1, 2, 4]) +
      c (sub s ![0, 1, 2, 3]) := by
  have h0 : (Fin.succAbove (0 : Fin 5)) = ![1, 2, 3, 4] := by decide
  have h1 : (Fin.succAbove (1 : Fin 5)) = ![0, 2, 3, 4] := by decide
  have h2 : (Fin.succAbove (2 : Fin 5)) = ![0, 1, 3, 4] := by decide
  have h3 : (Fin.succAbove (3 : Fin 5)) = ![0, 1, 2, 4] := by decide
  have h4 : (Fin.succAbove (4 : Fin 5)) = ![0, 1, 2, 3] := by decide
  rw [δ_apply, Fin.sum_univ_succ]
  norm_num [Fin.sum_univ_succ, h0, h1, h2, h3, h4]
  ring

/-- Coboundary in degree 4. -/
lemma delta4 (c : Co X 4) (s : Simplex X 5) :
    δ c s = c (sub s ![1, 2, 3, 4, 5]) - c (sub s ![0, 2, 3, 4, 5]) +
      c (sub s ![0, 1, 3, 4, 5]) - c (sub s ![0, 1, 2, 4, 5]) +
      c (sub s ![0, 1, 2, 3, 5]) - c (sub s ![0, 1, 2, 3, 4]) := by
  have h0 : (Fin.succAbove (0 : Fin 6)) = ![1, 2, 3, 4, 5] := by decide
  have h1 : (Fin.succAbove (1 : Fin 6)) = ![0, 2, 3, 4, 5] := by decide
  have h2 : (Fin.succAbove (2 : Fin 6)) = ![0, 1, 3, 4, 5] := by decide
  have h3 : (Fin.succAbove (3 : Fin 6)) = ![0, 1, 2, 4, 5] := by decide
  have h4 : (Fin.succAbove (4 : Fin 6)) = ![0, 1, 2, 3, 5] := by decide
  have h5 : (Fin.succAbove (5 : Fin 6)) = ![0, 1, 2, 3, 4] := by decide
  rw [δ_apply, Fin.sum_univ_succ]
  norm_num [Fin.sum_univ_succ, h0, h1, h2, h3, h4, h5]
  ring

/-- Composition with a vector of length 1. -/
lemma comp1 {α β : Type*} (f : α → β) (a : α) :
    f ∘ ![a] = ![f a] := by
  funext i
  fin_cases i
  rfl

/-- Composition with a vector of length 2. -/
lemma comp2 {α β : Type*} (f : α → β) (a b : α) :
    f ∘ ![a, b] = ![f a, f b] := by
  funext i
  fin_cases i <;> rfl

/-- Composition with a vector of length 3. -/
lemma comp3 {α β : Type*} (f : α → β) (a b c : α) :
    f ∘ ![a, b, c] = ![f a, f b, f c] := by
  funext i
  fin_cases i <;> rfl

/-- Composition with a vector of length 4. -/
lemma comp4 {α β : Type*} (f : α → β) (a b c d : α) :
    f ∘ ![a, b, c, d] = ![f a, f b, f c, f d] := by
  funext i
  fin_cases i <;> rfl

end TopologyByExample.CWComplexes.Cochain

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CWSphereShuffle
section _Consolidated_004

/-!
# Products of singular simplices in degrees at most two

Evaluate cochains on the signed shuffles in a product of simplices. The
coboundary identities come from cancelling the internal faces in pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Cochain

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {n m : ℕ}

/-- Restriction of a pair of simplices. -/
lemma sub_prod (s : Simplex X n) (t : Simplex Y n) (i : Fin (m + 1) → Fin (n + 1)) :
    sub (s.prodMk t) i = (sub s i).prodMk (sub t i) := rfl

/-- Compose a vertex map with a restriction to one vertex. -/
lemma subsub1 (s : Simplex X n) (i : Fin (m + 1) → Fin (n + 1))
    (a : Fin (m + 1)) :
    sub (sub s i) ![a] = sub s ![i a] := by
  rw [sub_sub, comp1]

/-- Compose a vertex map with a restriction to 2 vertices. -/
lemma subsub2 (s : Simplex X n) (i : Fin (m + 1) → Fin (n + 1))
    (a b : Fin (m + 1)) :
    sub (sub s i) ![a, b] = sub s ![i a, i b] := by
  rw [sub_sub, comp2]

/-- Compose a vertex map with a restriction to 3 vertices. -/
lemma subsub3 (s : Simplex X n) (i : Fin (m + 1) → Fin (n + 1))
    (a b c : Fin (m + 1)) :
    sub (sub s i) ![a, b, c] = sub s ![i a, i b, i c] := by
  rw [sub_sub, comp3]

/-- Compose a vertex map with a restriction to 4 vertices. -/
lemma subsub4 (s : Simplex X n) (i : Fin (m + 1) → Fin (n + 1))
    (a b c d : Fin (m + 1)) :
    sub (sub s i) ![a, b, c, d] = sub s ![i a, i b, i c, i d] := by
  rw [sub_sub, comp4]

/-- Identity restriction to one vertex. -/
lemma sub_id1 (s : Simplex X 0) : sub s ![0] = s := by
  rw [show (![0] : Fin 1 → Fin 1) = id by decide, sub_id]

/-- Identity restriction to 2 vertices. -/
lemma sub_id2 (s : Simplex X 1) : sub s ![0, 1] = s := by
  rw [show (![0, 1] : Fin 2 → Fin 2) = id by decide, sub_id]

/-- Identity restriction to 3 vertices. -/
lemma sub_id3 (s : Simplex X 2) : sub s ![0, 1, 2] = s := by
  rw [show (![0, 1, 2] : Fin 3 → Fin 3) = id by decide, sub_id]

/-- Evaluation on the signed (1,0)-shuffles. -/
def sh10 (c : Co (X × Y) 1) (s : Simplex X 1) (t : Simplex Y 0) : ℚ :=
  c (s.prodMk (sub t ![0, 0]))

/-- Evaluation on the signed (0,1)-shuffles. -/
def sh01 (c : Co (X × Y) 1) (s : Simplex X 0) (t : Simplex Y 1) : ℚ :=
  c ((sub s ![0, 0]).prodMk t)

/-- Evaluation on the signed (2,0)-shuffles. -/
def sh20 (c : Co (X × Y) 2) (s : Simplex X 2) (t : Simplex Y 0) : ℚ :=
  c (s.prodMk (sub t ![0, 0, 0]))

/-- Evaluation on the signed (1,1)-shuffles. -/
def sh11 (c : Co (X × Y) 2) (s : Simplex X 1) (t : Simplex Y 1) : ℚ :=
  c ((sub s ![0, 1, 1]).prodMk (sub t ![0, 0, 1])) -
    c ((sub s ![0, 0, 1]).prodMk (sub t ![0, 1, 1]))

/-- Evaluation on the signed (0,2)-shuffles. -/
def sh02 (c : Co (X × Y) 2) (s : Simplex X 0) (t : Simplex Y 2) : ℚ :=
  c ((sub s ![0, 0, 0]).prodMk t)

/-- Evaluation on the signed (2,1)-shuffles. -/
def sh21 (c : Co (X × Y) 3) (s : Simplex X 2) (t : Simplex Y 1) : ℚ :=
  c ((sub s ![0, 1, 2, 2]).prodMk (sub t ![0, 0, 0, 1])) -
    c ((sub s ![0, 1, 1, 2]).prodMk (sub t ![0, 0, 1, 1])) +
    c ((sub s ![0, 0, 1, 2]).prodMk (sub t ![0, 1, 1, 1]))

/-- Evaluation on the signed (1,2)-shuffles. -/
def sh12 (c : Co (X × Y) 3) (s : Simplex X 1) (t : Simplex Y 2) : ℚ :=
  c ((sub s ![0, 1, 1, 1]).prodMk (sub t ![0, 0, 1, 2])) -
    c ((sub s ![0, 0, 1, 1]).prodMk (sub t ![0, 1, 1, 2])) +
    c ((sub s ![0, 0, 0, 1]).prodMk (sub t ![0, 1, 2, 2]))

/-- Evaluation on the signed (2,2)-shuffles. -/
def sh22 (c : Co (X × Y) 4) (s : Simplex X 2) (t : Simplex Y 2) : ℚ :=
  c ((sub s ![0, 1, 2, 2, 2]).prodMk (sub t ![0, 0, 0, 1, 2])) -
    c ((sub s ![0, 1, 1, 2, 2]).prodMk (sub t ![0, 0, 1, 1, 2])) +
    c ((sub s ![0, 1, 1, 1, 2]).prodMk (sub t ![0, 0, 1, 2, 2])) +
    c ((sub s ![0, 0, 1, 2, 2]).prodMk (sub t ![0, 1, 1, 1, 2])) -
    c ((sub s ![0, 0, 1, 1, 2]).prodMk (sub t ![0, 1, 1, 2, 2])) +
    c ((sub s ![0, 0, 0, 1, 2]).prodMk (sub t ![0, 1, 2, 2, 2]))

/-- The boundary rule for the (1,1)-shuffle. -/
lemma sh11_δ (c : Co (X × Y) 1) (s : Simplex X 1) (t : Simplex Y 1) :
    sh11 (δ c) s t = δ (fun u ↦ sh01 c u t) s -
      δ (sh10 c s) t := by
  simp only [sh11, sh01, sh10, delta0, delta1, sub_prod,
    subsub2]
  simp only [Matrix.cons_val, sub_id2]
  ring

/-- The boundary rule for the (2,0)-shuffle. -/
lemma sh20_δ (c : Co (X × Y) 1) (s : Simplex X 2) (t : Simplex Y 0) :
    sh20 (δ c) s t = δ (fun u ↦ sh10 c u t) s := by
  simp only [sh20, sh10, delta1, sub_prod,
    subsub2]
  simp only [Matrix.cons_val]

/-- The boundary rule for the (0,2)-shuffle. -/
lemma sh02_δ (c : Co (X × Y) 1) (s : Simplex X 0) (t : Simplex Y 2) :
    sh02 (δ c) s t = δ (sh01 c s) t := by
  simp only [sh02, sh01, delta1, sub_prod,
    subsub2]
  simp only [Matrix.cons_val]

/-- The boundary rule for the (2,1)-shuffle. -/
lemma sh21_δ (c : Co (X × Y) 2) (s : Simplex X 2) (t : Simplex Y 1) :
    sh21 (δ c) s t = δ (fun u ↦ sh11 c u t) s +
      δ (sh20 c s) t := by
  simp only [sh21, sh11, sh20, delta0, delta1, delta2, sub_prod,
    subsub3]
  simp only [Matrix.cons_val, sub_id3]
  ring

/-- The boundary rule for the (1,2)-shuffle. -/
lemma sh12_δ (c : Co (X × Y) 2) (s : Simplex X 1) (t : Simplex Y 2) :
    sh12 (δ c) s t = δ (fun u ↦ sh02 c u t) s -
      δ (sh11 c s) t := by
  simp only [sh12, sh02, sh11, delta0, delta1, delta2, sub_prod,
    subsub3]
  simp only [Matrix.cons_val, sub_id3]
  ring

/-- The boundary rule for the (2,2)-shuffle. -/
lemma sh22_δ (c : Co (X × Y) 3) (s : Simplex X 2) (t : Simplex Y 2) :
    sh22 (δ c) s t = δ (fun u ↦ sh12 c u t) s +
      δ (sh21 c s) t := by
  simp only [sh22, sh12, sh21, delta1, delta3, sub_prod,
    subsub4]
  simp only [Matrix.cons_val]
  ring

end TopologyByExample.CWComplexes.Cochain

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.CWSphereCup
section _Consolidated_005

/-!
# Cup squares of rational two-cocycles

The Alexander–Whitney formula defines the square. An explicit primitive
accounts for its change under a coboundary. On the product of two triangles
the formula has three terms, according to where each shuffle is at its midpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Cochain

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {n : ℕ}

/-- Pull a cochain back along a continuous map. -/
def pull (f : C(X, Y)) (c : Co Y n) : Co X n := fun s ↦ c (f.comp s)

/-- Pullbacks commute with coboundaries. -/
lemma pull_δ (f : C(X, Y)) (c : Co Y n) : pull f (δ c) = δ (pull f c) := by
  funext s
  rw [δ_apply, pull, δ_apply]
  rfl

/-- The pullback of a cocycle is closed. -/
lemma pull_closed (f : C(X, Y)) {c : Co Y n} (hc : δ c = 0) : δ (pull f c) = 0 := by
  rw [← pull_δ, hc]
  rfl

/-- Change a cocycle by a coboundary. -/
def adjust (c : Co X 2) (l : Co X 1) : Co X 2 := c - δ l

/-- Adjustment preserves cocycles. -/
lemma adjust_closed {c : Co X 2} (hc : δ c = 0) (l : Co X 1) :
    δ (adjust c l) = 0 := by
  funext s
  have h : δ c s = 0 := congrFun hc s
  rw [delta2] at h
  simp only [adjust, delta2, Pi.sub_apply, delta1, subsub2, Matrix.cons_val, Pi.zero_apply]
  linarith

/-- The Alexander–Whitney cup square of a two-cochain. -/
def square (c : Co X 2) : Co X 4 :=
  fun s ↦ c (sub s ![0, 1, 2]) * c (sub s ![2, 3, 4])

/-- The cup square of a cocycle is closed. -/
lemma square_closed {c : Co X 2} (hc : δ c = 0) : δ (square c) = 0 := by
  funext s
  have h₁ : δ c (sub s ![0, 1, 2, 3]) = 0 := congrFun hc _
  have h₂ : δ c (sub s ![2, 3, 4, 5]) = 0 := congrFun hc _
  simp only [delta4, square, delta2, subsub3, Matrix.cons_val, Pi.zero_apply] at *
  linear_combination c (sub s ![3, 4, 5]) * h₁ + c (sub s ![0, 1, 2]) * h₂

/-- Pullback of a cup square. -/
lemma pull_square (f : C(X, Y)) (c : Co Y 2) : pull f (square c) = square (pull f c) := rfl

private def leftTerm (l : Co X 1) (c : Co X 2) : Co X 3 :=
  fun s ↦ l (sub s ![0, 1]) * c (sub s ![1, 2, 3])

private def rightTerm (c : Co X 2) (l : Co X 1) : Co X 3 :=
  fun s ↦ c (sub s ![0, 1, 2]) * l (sub s ![2, 3])

private lemma leftTerm_δ (l : Co X 1) {c : Co X 2} (hc : δ c = 0) (s : Simplex X 4) :
    δ (leftTerm l c) s = δ l (sub s ![0, 1, 2]) * c (sub s ![2, 3, 4]) := by
  have h : δ c (sub s ![1, 2, 3, 4]) = 0 := congrFun hc _
  simp only [leftTerm, delta3, delta2, delta1, subsub2, subsub3, Matrix.cons_val] at h ⊢
  linear_combination -l (sub s ![0, 1]) * h

private lemma rightTerm_δ (l : Co X 1) {c : Co X 2} (hc : δ c = 0) (s : Simplex X 4) :
    δ (rightTerm c l) s = c (sub s ![0, 1, 2]) * δ l (sub s ![2, 3, 4]) := by
  have h : δ c (sub s ![0, 1, 2, 3]) = 0 := congrFun hc _
  simp only [rightTerm, delta3, delta2, delta1, subsub2, subsub3, Matrix.cons_val] at h ⊢
  linear_combination l (sub s ![3, 4]) * h

private lemma delta3_sub (c b : Co X 3) (s : Simplex X 4) :
    δ (c - b) s = δ c s - δ b s := by
  simp only [delta3, Pi.sub_apply]
  ring

/-- If the square bounds, then so does the square after adjustment. -/
theorem adjust_square {c : Co X 2} (hc : δ c = 0) (l : Co X 1)
    (hb : ∃ a : Co X 3, δ a = square c) : ∃ a : Co X 3, δ a = square (adjust c l) := by
  obtain ⟨a, ha⟩ := hb
  refine ⟨a - leftTerm l c - rightTerm (adjust c l) l, funext fun s ↦ ?_⟩
  rw [delta3_sub, delta3_sub, ha, leftTerm_δ l hc, rightTerm_δ l (adjust_closed hc l)]
  simp only [adjust, square, Pi.sub_apply]
  ring

/-- Split the six shuffles according to the three possible midpoints. -/
theorem sh22_square (c : Co (X × Y) 2) (s : Simplex X 2) (t : Simplex Y 2) :
    sh22 (square c) s t =
      sh20 c s (sub t ![0]) * sh02 c (sub s ![2]) t +
      sh02 c (sub s ![0]) t * sh20 c s (sub t ![2]) -
      sh11 c (sub s ![0, 1]) (sub t ![0, 1]) * sh11 c (sub s ![1, 2]) (sub t ![1, 2]) := by
  simp only [sh22, square, sh11, sh20, sh02, sub_prod, subsub3, Matrix.cons_val, sub_id3]
  ring

end TopologyByExample.CWComplexes.Cochain

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.CWSphereNormalize
section _Consolidated_006

/-!
# Normalising a degree-two cocycle on a product

First arrange that the restriction to horizontal slices is independent of
the second coordinate. The value on a mixed square is then a one-cocycle
in its first argument. When first homology vanishes, a second adjustment
kills this term. No choice of paths needs to vary continuously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.CWComplexes.Cochain

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An oriented edge between any two vertices of the singular complex. -/
lemma edge [PathConnectedSpace X] (u v : Simplex X 0) :
    ∃ s : Simplex X 1, sub s ![0] = u ∧ sub s ![1] = v := by
  obtain ⟨γ⟩ := PathConnectedSpace.joined (u (.single 0)) (v (.single 0))
  refine ⟨pathToSimplex γ, ?_, ?_⟩
  all_goals
    ext t
    have ht : t = .single 0 := Subsingleton.elim _ _
    subst t
    simp [sub, pathToSimplex, StdSimplex.map_single]

/-- A cocycle evaluated on horizontal triangles changes by a coboundary along an edge. -/
lemma horizontal {c : Co (X × Y) 2} (hc : δ c = 0) (s : Simplex X 2) (t : Simplex Y 1) :
    δ (fun u ↦ sh11 c u t) s = sh20 c s (sub t ![0]) - sh20 c s (sub t ![1]) := by
  have h := sh21_δ c s t
  rw [hc, delta0] at h
  simp only [sh21, Pi.zero_apply, sub_zero, add_zero] at h
  linarith

/-- The analogue for vertical triangles. -/
lemma vertical {c : Co (X × Y) 2} (hc : δ c = 0) (s : Simplex X 1) (t : Simplex Y 2) :
    δ (sh11 c s) t = sh02 c (sub s ![1]) t - sh02 c (sub s ![0]) t := by
  have h := sh12_δ c s t
  rw [hc, delta0] at h
  simp only [sh12, Pi.zero_apply, sub_zero, add_zero] at h
  linarith

/-- First adjustment, using a path from each second-coordinate vertex to the basepoint. -/
theorem horizontal_adjust [PathConnectedSpace Y] (b : Simplex Y 0)
    {c : Co (X × Y) 2} (hc : δ c = 0) :
    ∃ l : Co (X × Y) 1, ∀ s t, sh20 (adjust c l) s t = sh20 c s b := by
  choose p h₀ h₁ using fun t ↦ edge t b
  let l : Co (X × Y) 1 := fun z ↦ sh11 c (ContinuousMap.fst.comp z)
    (p (sub (ContinuousMap.snd.comp z) ![0]))
  have hl (s : Simplex X 1) (t : Simplex Y 0) : sh10 l s t = sh11 c s (p t) := by
    change sh11 c s (p (sub (sub t ![0, 0]) ![0])) = _
    rw [subsub1]
    exact congrArg (fun v ↦ sh11 c s (p v)) (sub_id1 t)
  refine ⟨l, fun s t ↦ ?_⟩
  change sh20 c s t - sh20 (δ l) s t = _
  rw [sh20_δ]
  simp only [hl]
  rw [horizontal hc, h₀, h₁]
  ring

private lemma constant_right {c : Co (X × Y) 2} (hc : δ c = 0)
    (hh : ∀ s t t', sh20 c s t = sh20 c s t') (s : Simplex X 1) (t t' : Simplex Y 0) :
    sh11 c s (sub t ![0, 0]) = sh11 c s (sub t' ![0, 0]) := by
  have h (u : Simplex Y 0) : sh11 c s (sub u ![0, 0]) =
      sh20 c (sub s ![1, 1, 1]) u - sh20 c (sub s ![0, 0, 0]) u := by
    have h' := vertical hc s (sub u ![0, 0, 0])
    simp only [delta1, sh02, subsub2, subsub3, Matrix.cons_val, sub_self, zero_add] at h'
    exact h'
  rw [h t, h t', hh _ t t', hh _ t t']

private lemma adjust_mixed (c : Co (X × Y) 2) (l : Co (X × Y) 1)
    (s : Simplex X 1) (t : Simplex Y 1) :
    sh11 (adjust c l) s t = sh11 c s t - sh11 (δ l) s t := by
  simp only [adjust, sh11, Pi.sub_apply]
  ring

/-- A second adjustment kills the mixed square when the first homology of the
first factor vanishes. -/
theorem mixed_adjust [PathConnectedSpace X] (a : Simplex X 0)
    (h : Subsingleton (SingularHomology ℚ X 1))
    {c : Co (X × Y) 2} (hc : δ c = 0) (hh : ∀ s t t', sh20 c s t = sh20 c s t') :
    ∃ l : Co (X × Y) 1, ∀ s t, sh11 (adjust c l) s t = 0 := by
  choose p h₀ h₁ using edge a
  let l : Co (X × Y) 1 := fun z ↦ sh11 c (p (sub (ContinuousMap.fst.comp z) ![0]))
    (ContinuousMap.snd.comp z)
  have hl (s : Simplex X 0) (t : Simplex Y 1) : sh01 l s t = sh11 c (p s) t := by
    change sh11 c (p (sub (sub s ![0, 0]) ![0])) t = _
    rw [subsub1]
    exact congrArg (fun v ↦ sh11 c (p v) t) (sub_id1 s)
  refine ⟨l, fun s t ↦ ?_⟩
  have hconst : sh10 l s (sub t ![1]) = sh10 l s (sub t ![0]) :=
    constant_right hc hh (p (sub s ![0])) (sub t ![1]) (sub t ![0])
  have hclosed : δ (fun u ↦ sh11 c u t) = 0 := by
    funext u
    rw [horizontal hc, hh _ (sub t ![0]) (sub t ![1]), sub_self]
    rfl
  obtain ⟨b, hb⟩ := primitive (n := 0) h _ hclosed
  have hb' (u : Simplex X 1) : sh11 c u t = b (sub u ![1]) - b (sub u ![0]) := by
    exact (congrFun hb u).symm.trans (delta0 b u)
  rw [adjust_mixed, sh11_δ, delta0, delta0, hconst, hl, hl, hb', hb', hb', h₀, h₀, h₁, h₁]
  ring

end TopologyByExample.CWComplexes.Cochain

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.CWSpherePairing
section _Consolidated_007

/-!
# Pairing the cup square with a product of two-cycles

On a product with vanishing first rational homology in the first factor,
the cup square of a two-cocycle pairs against the product of two-cycles
as twice the product of the two axis pairings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Cochain

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Evaluation of a four-cochain on the signed shuffle product of two-cycles. -/
def pairProd (z : concreteZSucc ℚ X 1) (w : concreteZSucc ℚ Y 1) (d : Co (X × Y) 4) : ℚ :=
  pair z (fun s ↦ pair w (sh22 d s))

/-- The shuffle product of two cycles annihilates coboundaries. -/
lemma pairProd_δ (z : concreteZSucc ℚ X 1) (w : concreteZSucc ℚ Y 1) (d : Co (X × Y) 3) :
    pairProd z w (δ d) = 0 := by
  have he (s : Simplex X 2) :
      sh22 (δ d) s = (fun t ↦ δ (fun u ↦ sh12 d u t) s) + δ (sh21 d s) :=
    funext fun t ↦ sh22_δ d s t
  have he' : (fun s ↦ pair w (sh22 (δ d) s)) = δ (fun u ↦ pair w (sh12 d u)) := by
    funext s
    rw [he, map_add, pair_δ, add_zero, delta1]
    simp only [delta1]
    rw [← map_sub, ← map_add]
    rfl
  rw [pairProd, he', pair_δ]

private lemma eval_horizontal (z : concreteZSucc ℚ X 1) (y : Simplex Y 0)
    (c : Co (X × Y) 2) (l : Co (X × Y) 1) :
    pair z (fun s ↦ sh20 (adjust c l) s y) = pair z (fun s ↦ sh20 c s y) := by
  have he : (fun s ↦ sh20 (adjust c l) s y) =
      (fun s ↦ sh20 c s y) - δ (fun u ↦ sh10 l u y) := by
    funext s
    rw [Pi.sub_apply, ← sh20_δ]
    rfl
  rw [he, map_sub, pair_δ, sub_zero]

private lemma eval_vertical (w : concreteZSucc ℚ Y 1) (x : Simplex X 0)
    (c : Co (X × Y) 2) (l : Co (X × Y) 1) :
    pair w (sh02 (adjust c l) x) = pair w (sh02 c x) := by
  have he : sh02 (adjust c l) x = sh02 c x - δ (sh01 l x) := by
    funext t
    rw [Pi.sub_apply, ← sh02_δ]
    rfl
  rw [he, map_sub, pair_δ, sub_zero]

private lemma normalized [PathConnectedSpace X] [PathConnectedSpace Y]
    (x : Simplex X 0) (y : Simplex Y 0)
    {c : Co (X × Y) 2} (hc : δ c = 0) (hm : ∀ s t, sh11 c s t = 0)
    (s : Simplex X 2) (t : Simplex Y 2) :
    sh22 (square c) s t = 2 * sh20 c s y * sh02 c x t := by
  have hh (b : Simplex Y 0) : sh20 c s b = sh20 c s y := by
    obtain ⟨p, h₀, h₁⟩ := edge b y
    have h := horizontal hc s p
    simp only [delta1, hm, h₀, h₁, sub_zero, add_zero] at h
    exact sub_eq_zero.mp h.symm
  have hv (a : Simplex X 0) : sh02 c a t = sh02 c x t := by
    obtain ⟨p, h₀, h₁⟩ := edge x a
    have h := vertical hc p t
    simp only [delta1, hm, h₀, h₁, sub_zero, add_zero] at h
    exact sub_eq_zero.mp h.symm
  rw [sh22_square, hm, zero_mul, sub_zero, hh (sub t ![0]), hv (sub s ![2]),
    hv (sub s ![0]), hh (sub t ![2])]
  ring

private lemma normalized_pair [PathConnectedSpace X] [PathConnectedSpace Y]
    (x : Simplex X 0) (y : Simplex Y 0)
    {c : Co (X × Y) 2} (hc : δ c = 0) (hm : ∀ s t, sh11 c s t = 0)
    (z : concreteZSucc ℚ X 1) (w : concreteZSucc ℚ Y 1) :
    pairProd z w (square c) = 2 * pair z (fun s ↦ sh20 c s y) * pair w (sh02 c x) := by
  have h (s : Simplex X 2) :
      sh22 (square c) s = (2 * sh20 c s y) • sh02 c x :=
    funext fun t ↦ normalized x y hc hm s t
  have h' : (fun s ↦ pair w (sh22 (square c) s)) =
      (2 * pair w (sh02 c x)) • (fun s ↦ sh20 c s y) := by
    funext s
    rw [h, map_smul, Pi.smul_apply, smul_eq_mul, smul_eq_mul]
    ring
  rw [pairProd, h', map_smul, smul_eq_mul]
  ring

/-- An exact cup square forces the product of the axis pairings to vanish. -/
theorem product_zero [PathConnectedSpace X] [PathConnectedSpace Y]
    (x : Simplex X 0) (y : Simplex Y 0) (h : Subsingleton (SingularHomology ℚ X 1))
    {c : Co (X × Y) 2} (hc : δ c = 0) (hb : ∃ a : Co (X × Y) 3, δ a = square c)
    (z : concreteZSucc ℚ X 1) (w : concreteZSucc ℚ Y 1) :
    pair z (fun s ↦ sh20 c s y) * pair w (sh02 c x) = 0 := by
  obtain ⟨l, hl⟩ := horizontal_adjust y hc
  obtain ⟨k, hk⟩ := mixed_adjust x h (adjust_closed hc l)
    (fun s t t' ↦ (hl s t).trans (hl s t').symm)
  obtain ⟨b, hb'⟩ := adjust_square (adjust_closed hc l) k (adjust_square hc l hb)
  have he := normalized_pair x y (adjust_closed (adjust_closed hc l) k) hk z w
  rw [← hb', pairProd_δ, eval_horizontal, eval_horizontal, eval_vertical, eval_vertical,
    mul_assoc] at he
  exact (mul_eq_zero.mp he.symm).resolve_left (by norm_num)

end TopologyByExample.CWComplexes.Cochain

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.CWSphereObstruction
section _Consolidated_008

/-!
# A degree-two obstruction to an H-space structure

For a path connected H-space with zero first rational homology, a nonzero
degree-two class has nonzero square. Applying this to the two-sphere
rules out even a multiplication whose two unit laws hold only up to homotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open scoped unitInterval

namespace TopologyByExample.CWComplexes

open Cochain

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A cocycle has the same pairing against cycles transported by homotopic maps.
The three tetrahedra of a triangular prism supply the coboundary. -/
theorem pair_homotopy {f g : C(X, Y)} (H : f.Homotopy g) {c : Co Y 2} (hc : δ c = 0)
    (z : concreteZSucc ℚ X 1) : pair z (pull f c) = pair z (pull g c) := by
  let p : Simplex I 1 := pathToSimplex (⟨ContinuousMap.id _, rfl, rfl⟩ : Path (0 : I) 1)
  let d := pull H.toContinuousMap c
  have h₀ (s : Simplex X 2) : sh02 d (Cochain.sub p ![0]) s = pull f c s := by
    have hp : Cochain.sub p ![0] = constSimplex 0 (0 : I) := by
      ext t
      have ht : t = .single 0 := Subsingleton.elim _ _
      subst t
      simp only [Nat.reduceAdd, sub, pathToSimplex, ContinuousMap.id_comp, Fin.isValue,
          ContinuousMap.comp_apply, ContinuousMap.coe_mk, Convexity.StdSimplex.map_single,
          Matrix.cons_val_fin_one, Homeomorph.coe_toContinuousMap,
          Convexity.StdSimplex.homeomorphI_single_zero, Set.Icc.coe_zero, constSimplex,
          ContinuousMap.const_zero, ContinuousMap.zero_apply, p]
    rw [hp]
    apply congrArg c
    ext x
    exact H.apply_zero (s x)
  have h₁ (s : Simplex X 2) : sh02 d (Cochain.sub p ![1]) s = pull g c s := by
    have hp : Cochain.sub p ![1] = constSimplex 0 (1 : I) := by
      ext t
      have ht : t = .single 0 := Subsingleton.elim _ _
      subst t
      simp only [Nat.reduceAdd, sub, pathToSimplex, ContinuousMap.id_comp, Fin.isValue,
          ContinuousMap.comp_apply, ContinuousMap.coe_mk, Convexity.StdSimplex.map_single,
          Matrix.cons_val_fin_one, Homeomorph.coe_toContinuousMap,
          Convexity.StdSimplex.homeomorphI_single_one, Set.Icc.coe_one, constSimplex,
          ContinuousMap.const_one, ContinuousMap.one_apply, p]
    rw [hp]
    apply congrArg c
    ext x
    exact H.apply_one (s x)
  have he : δ (sh11 d p) = pull g c - pull f c := by
    funext s
    rw [vertical (pull_closed _ hc), h₁, h₀]
    rfl
  have h := pair_δ z (sh11 d p)
  rw [he, map_sub, sub_eq_zero] at h
  exact h.symm

/-- A two-cocycle detected on a cycle of a path connected H-space with
vanishing first rational homology has non-exact square. -/
theorem hSpace_square_not_exact [PathConnectedSpace X] [hh : AdmitsHSpaceStructure X]
    (h : Subsingleton (SingularHomology ℚ X 1)) {c : Co X 2} (hc : δ c = 0)
    (z : concreteZSucc ℚ X 1) (hz : pair z c ≠ 0) : ¬∃ b : Co X 3, δ b = square c := by
  rintro ⟨b, hb⟩
  obtain ⟨m⟩ := hh.out
  let e := constSimplex 0 m.e
  have hprod := product_zero e e h (pull_closed m.hmul hc)
    ⟨pull m.hmul b, by rw [← pull_δ, hb, pull_square]⟩ z z
  have hl : pair z (fun s ↦ sh20 (pull m.hmul c) s e) = pair z c :=
    pair_homotopy m.hmulE.toHomotopy hc z
  have hr : pair z (sh02 (pull m.hmul c) e) = pair z c :=
    pair_homotopy m.eHmul.toHomotopy hc z
  rw [hl, hr] at hprod
  exact mul_ne_zero hz hz hprod

/-- A path connected H-space with trivial rational first and fourth homology
has trivial rational second homology. -/
theorem hSpace_trivial_h2 [PathConnectedSpace X] [AdmitsHSpaceStructure X]
    (h₁ : Subsingleton (SingularHomology ℚ X 1))
    (h₄ : Subsingleton (SingularHomology ℚ X 4)) :
    Subsingleton (SingularHomology ℚ X 2) := by
  by_contra! hn
  obtain ⟨c, z, hc, hz⟩ := detect (n := 1) hn
  exact hSpace_square_not_exact h₁ hc z hz (primitive h₄ _ (square_closed hc))

/-- The two-sphere has no H-space structure. -/
theorem sphere_not_hSpace : ¬AdmitsHSpaceStructure (EuclSphere 2) := by
  intro h
  have := CWManifolds.sphere_simplyConnected
  have hs := singularHomologySphereEquiv ℚ
  have := hSpace_trivial_h2 hs.2.1 (hs.2.2.2 4 (by decide))
  exact not_subsingleton ℚ hs.2.2.1.symm.toEquiv.subsingleton

end TopologyByExample.CWComplexes

end
end _Consolidated_008
