/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.Contractible
import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.Topology.CWComplex.Classical.Finite
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.TietzeExtension
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.CWComplexes.Bundle02
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.General.Bundle13
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWComplexes.Bundle02
public import TopologyByExample.Theorems.CWComplexes.Bundle03
public import TopologyByExample.Theorems.CWComplexes.Bundle04
import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.General.Bundle01
import all TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle26
import all TopologyByExample.Theorems.MetricAndDimension.Bundle06
public import TopologyByExample.Theorems.MetricAndDimension.Bundle07
import all TopologyByExample.Theorems.PolishSpacesBrouwerDim
import all TopologyByExample.Theorems.PolishSpacesCore

/-!
# `TopologyByExample.Theorems.CWComplexes.Bundle05`

Consolidated from 16 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CWSphereCochains
section _Consolidated_001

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
  simp [eval]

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
    simpa using hm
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
    simpa using hz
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
      simp [mul_add]
    rw [h]
    rfl
  map_smul' r f := by
    have h : eval (r • f) = r • eval f := by
      refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext fun t ↦ ?_
      simp [mul_left_comm]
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
  simp [sub, StdSimplex.map_comp]

/-- Restriction along the identity does nothing. -/
lemma sub_id (s : Simplex X n) : sub s id = s := by
  ext x
  simp [sub]

/-- The coboundary is the alternating sum of the face values. -/
lemma δ_apply (c : Co X n) (s : Simplex X (n + 1)) :
    δ c s = ∑ i : Fin (n + 2), (-1 : ℚ) ^ i.val * c (sub s i.succAbove) := by
  simp [δ, stdFaceMap, sub]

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

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWSphereShuffle
section _Consolidated_002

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

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CWSphereCup
section _Consolidated_003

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

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CWSphereNormalize
section _Consolidated_004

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

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CWSpherePairing
section _Consolidated_005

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

end _Consolidated_005

-- Source: TopologyByExample.Theorems.CWSphereObstruction
section _Consolidated_006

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
      simp [p, Cochain.sub, pathToSimplex, Convexity.StdSimplex.map_single, constSimplex]
    rw [hp]
    apply congrArg c
    ext x
    exact H.apply_zero (s x)
  have h₁ (s : Simplex X 2) : sh02 d (Cochain.sub p ![1]) s = pull g c s := by
    have hp : Cochain.sub p ![1] = constSimplex 0 (1 : I) := by
      ext t
      have ht : t = .single 0 := Subsingleton.elim _ _
      subst t
      simp [p, Cochain.sub, pathToSimplex, Convexity.StdSimplex.map_single, constSimplex]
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

end _Consolidated_006

-- Source: TopologyByExample.Theorems.CWSums
section _Consolidated_007

/-!
# CW structures on topological sums

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CWComplexes

open CWManifolds

/-- A sum of nonempty CW-complexes has the cell structure supplied by the summands. -/
theorem sigma_cwComplexSpace {ι : Type} {X : ι → Type} [∀ i, TopologicalSpace (X i)]
    [∀ i, Nonempty (X i)] (h : ∀ i, CWComplexSpace (X i)) : CWComplexSpace (Σ i, X i) := by
  classical
  have : ∀ i, T2Space (X i) := fun i ↦ (h i).t2
  let A (i) := range (@Sigma.mk ι X i)
  have hh (i) : Nonempty (CWComplex (A i)) := by
    let r (p : Σ i, X i) : X i := if e : p.1 = i then e ▸ p.2 else Classical.arbitrary _
    have hr : Continuous r := by
      apply continuous_sigma_iff.mpr
      intro j
      by_cases e : j = i
      · subst j
        simp only [r,dite_eq_left rfl]; exact continuous_id
      · simpa [r,Function.comp_def,e] using
          (continuous_const : Continuous (fun _ : X j ↦ Classical.arbitrary (X i)))
    exact (summand_iff ⟨Sigma.mk i,continuous_sigmaMk⟩ ⟨r,hr⟩ isClopen_range_sigmaMk
      (fun x ↦ by change r ⟨i,x⟩ = x; simp [r])).mp (h i)
  let cw : ∀ i, CWComplex (A i) := fun i ↦ Classical.choice (hh i)
  refine ⟨inferInstance,⟨⟨fun n ↦ Σ i, (cw i).cell n,fun n t ↦ (cw t.1).map n t.2,
    fun n t ↦ (cw t.1).source_eq n t.2,fun n t ↦ (cw t.1).continuousOn n t.2,
    fun n t ↦ (cw t.1).continuousOn_symm n t.2,?_,?_,?_,?_⟩⟩⟩
  · rintro ⟨n,i,a⟩ _ ⟨m,j,b⟩ _ hne
    by_cases e : i = j
    · subst j
      exact (cw i).pairwiseDisjoint' (mem_univ ⟨n,a⟩) (mem_univ ⟨m,b⟩)
        (fun h ↦ hne (congrArg (fun p : Σ k, (cw i).cell k ↦
          (⟨p.1,i,p.2⟩ : Σ k, Σ t, (cw t).cell k)) h))
    have hd : Disjoint (A i) (A j) := by
      rw [disjoint_left]
      rintro _ ⟨x,rfl⟩ ⟨y,hey⟩
      exact e (congrArg Sigma.fst hey.symm)
    exact hd.mono (CWComplex.openCell_subset_complex (C := A i) n a)
        (CWComplex.openCell_subset_complex (C := A j) m b)
  · rintro n ⟨i,a⟩
    obtain ⟨J,hJ⟩ := (cw i).mapsTo' n a
    refine ⟨fun m ↦ (J m).image (Sigma.mk i), fun x hx ↦ ?_⟩
    have he := hJ hx
    simp only [mem_iUnion,exists_prop] at he ⊢
    obtain ⟨m,hm,j,hj,hx'⟩ := he
    exact ⟨m,hm,⟨i,j⟩,Finset.mem_image.mpr ⟨j,hj,rfl⟩,hx'⟩
  · intro S _ hs
    refine isClosed_sigma_iff.mpr fun i ↦ ?_
    have hA : IsClosed (S ∩ A i) := by
      refine (cw i).closed' _ inter_subset_right fun n a ↦ ?_
      erw [inter_assoc, inter_eq_self_of_subset_right
        (CWComplex.closedCell_subset_complex (C := A i) n a)]
      exact hs n ⟨i,a⟩
    have ha : Sigma.mk i ⁻¹' A i = univ := eq_univ_of_forall fun x ↦ ⟨x,rfl⟩
    simpa only [preimage_inter,ha,inter_univ] using hA.preimage (continuous_sigmaMk (i := i))
  · apply eq_univ_of_forall
    rintro ⟨i,x⟩
    obtain ⟨n,a,ha⟩ := mem_iUnion₂.mp
      ((cw i).union'.symm.subset (show ⟨i,x⟩ ∈ A i from ⟨x,rfl⟩))
    exact mem_iUnion₂.mpr ⟨n,⟨i,a⟩,ha⟩

private theorem cube (n : ℕ) : CWComplexSpace (Fin n → unitInterval) := by
  induction n with
  | zero => exact discrete_cwComplexSpace
  | succ k ih =>
    let e : (Fin (k + 1) → unitInterval) ≃ₜ (unitInterval × (Fin k → unitInterval)) :=
      { toFun := fun f ↦ (f 0, fun i ↦ f i.succ)
        invFun := fun p ↦ Fin.cases p.1 p.2
        left_inv := fun f ↦ funext fun i ↦ Fin.cases rfl (fun _ ↦ rfl) i
        right_inv := fun ⟨_, _⟩ ↦ rfl
        continuous_toFun :=
          (continuous_apply 0).prodMk (continuous_pi fun i ↦ continuous_apply i.succ)
        continuous_invFun := continuous_pi fun i ↦
          Fin.cases continuous_fst (fun j ↦ (continuous_apply j).comp continuous_snd) i }
    have := unitInterval_cwComplexSpace
    exact (Homeomorph.cwComplexSpace_iff e).mpr prod_cwComplex_of_locallyCompact_left

/-- The sum of all positive-dimensional cubes is a CW-complex. -/
theorem disjointCubes_cw : CWComplexSpace DisjointCubes :=
  sigma_cwComplexSpace (fun n ↦ cube (n + 1))

end TopologyByExample.CWComplexes

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.CWSuspensionBase
section _Consolidated_008

/-!
# The unreduced suspension of a compact Hausdorff space

A concrete model in a product of lines identifies the two end slices
separately. Its open middle is a product, and deleting either pole leaves
a contractible subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Multiply the evaluation embedding by a function vanishing at both poles. -/
def suspensionMap (p : X × I) : I × (C(X, ℝ) → ℝ) :=
  (p.2, fun f ↦ (p.2 : ℝ) * (1 - (p.2 : ℝ)) * f p.1)

/-- Collapse the top and bottom of the cylinder separately. -/
abbrev CWSuspension (X : Type*) [TopologicalSpace X] := ↥(range (suspensionMap (X := X)))

namespace CWSuspension

/-- Parametrisation of the suspension by the cylinder. -/
def q (p : X × I) : CWSuspension X := ⟨suspensionMap p, p, rfl⟩

/-- Height in the unit interval. -/
def ht (z : CWSuspension X) := z.val.1

@[simp] theorem ht_q (p : X × I) : ht (q p) = p.2 := rfl

@[fun_prop] theorem continuous_q : Continuous (q (X := X)) := by
  unfold q suspensionMap
  fun_prop

@[fun_prop] theorem continuous_ht : Continuous (ht (X := X)) :=
  continuous_fst.comp continuous_subtypeVal

theorem onto : Function.Surjective (q (X := X)) := by
  rintro ⟨_, x, rfl⟩
  exact ⟨x, rfl⟩

instance [CompactSpace X] : CompactSpace (CWSuspension X) :=
  Function.Surjective.compactSpace continuous_q onto

instance [Nonempty X] : Nonempty (CWSuspension X) := ⟨q (Classical.arbitrary X, 0)⟩

theorem bottom (x y : X) : q (x, 0) = q (y, 0) := by
  apply Subtype.ext
  simp [q, suspensionMap]

theorem top (x y : X) : q (x, 1) = q (y, 1) := by
  apply Subtype.ext
  simp [q, suspensionMap]

variable [CompactSpace X] [T2Space X]

theorem eq_iff (x y : X) (t u : I) : q (x, t) = q (y, u) ↔
    t = u ∧ (t = 0 ∨ t = 1 ∨ x = y) := by
  constructor
  · intro he
    have ht' : t = u := congrArg ht he
    subst u
    refine ⟨rfl, or_iff_not_imp_left.mpr fun h0 ↦ or_iff_not_imp_left.mpr fun h1 ↦ ?_⟩
    by_contra hn
    obtain ⟨f, hf, hg, _⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (X := X) (x := x)) (isClosed_singleton (x := y))
      (by simpa using hn)
    have hx : f x = 0 := hf rfl
    have hy : f y = 1 := hg rfl
    have a : (t : ℝ) ≠ 0 := fun h ↦ h0 (Subtype.ext h)
    have b : (1 : ℝ) - t ≠ 0 := sub_ne_zero.mpr fun h ↦ h1 (Subtype.ext h.symm)
    have hh := congrArg (fun z : CWSuspension X ↦ z.val.2 f) he
    simp [q, suspensionMap, hx, hy, a, b] at hh
  rintro ⟨rfl, rfl | rfl | rfl⟩
  · exact bottom _ _
  · exact top _ _
  · rfl

omit [T2Space X] in
theorem quotient : IsQuotientMap (q (X := X)) :=
  IsQuotientMap.of_surjective_continuous onto continuous_q


/-- A representative on the cylinder. -/
def base (z : CWSuspension X) : X := (onto z).choose.1

omit [CompactSpace X] [T2Space X] in
theorem base_spec (z : CWSuspension X) : q (base z, ht z) = z := by
  have h := (onto z).choose_spec
  rw [show ht z = (onto z).choose.2 from (congrArg ht h).symm]
  exact h

theorem base_q {x : X} {t : I} (h0 : t ≠ 0) (h1 : t ≠ 1) : base (q (x,t)) = x :=
  (((eq_iff _ _ t t).mp (base_spec (q (x,t)))).2.resolve_left h0).resolve_left h1

/-- The complement of a horizontal slice. -/
def away (a : I) : Set (CWSuspension X) := {z | ht z ≠ a}

omit [CompactSpace X] [T2Space X] in
theorem open_away (a : I) : IsOpen (away (X := X) a) :=
  isOpen_ne_fun continuous_ht continuous_const

private theorem shrink [Nonempty X] (a b : I) (hne : b ≠ a) (hb : b = 0 ∨ b = 1)
    (hab : ∀ t : I, t ≠ a → t ≠ b → t ≠ 0 ∧ t ≠ 1)
    (f : I × I → I) (hf : Continuous f) (ha : ∀ s t, t ≠ a → f (s,t) ≠ a)
    (hfix : ∀ s, f (s,b) = b) (h0 : ∀ t, f (0,t) = t) (h1 : ∀ t, f (1,t) = b) :
    ContractibleSpace (away (X := X) a) := by
  let x := Classical.arbitrary X
  have hp : ∀ y z : X, q (y,b) = q (z,b) := fun y z ↦
    (eq_iff _ _ _ _).mpr ⟨rfl, hb.imp_right Or.inl⟩
  let U := away (X := X) a
  let F : I × U → U := fun p ↦
    ⟨q (base p.2.val, f (p.1, ht p.2.val)), ha _ _ p.2.property⟩
  have hc : Continuous F := by
    apply (quotient.restrictPreimage_isOpen (open_away a)).continuous_lift_prod_right
    apply Continuous.subtype_mk
    have he : (fun p : I × (q ⁻¹' U) ↦
        q (base (q p.2.val), f (p.1, ht (q p.2.val)))) =
        fun p ↦ q (p.2.val.1, f (p.1, p.2.val.2)) := by
      funext p
      obtain ⟨s, ⟨⟨y,t⟩, ht'⟩⟩ := p
      change q (base (q (y,t)), f (s,t)) = q (y,f (s,t))
      by_cases h : t = b
      · rw [h, hfix]; exact hp _ _
      · obtain ⟨hu,hv⟩ := hab t ht' h
        rw [base_q hu hv]
    change Continuous (fun p : I × (q ⁻¹' U) ↦ q (base (q p.2.val), f (p.1, ht (q p.2.val))))
    rw [he]
    fun_prop
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨⟨q (x,b), hne⟩, ⟨{
    toFun := F
    continuous_toFun := hc
    map_zero_left := ?_
    map_one_left := ?_ }⟩⟩
  · intro z
    exact Subtype.ext (by change q (base z.val, f (0, ht z.val)) = z.val; rw [h0, base_spec])
  · intro z
    apply Subtype.ext
    simp only [F, h1]
    exact hp _ _


open unitInterval

private theorem mul_ne_one (s t : I) (h : t ≠ 1) : s * t ≠ 1 := by
  intro he
  exact h (le_antisymm t.prop.2 (he ▸ unitInterval.mul_le_right (x := s) (y := t)))

theorem lower_contractible [Nonempty X] : ContractibleSpace (away (X := X) 1) :=
  shrink 1 0 zero_ne_one (.inl rfl) (fun _ u v ↦ ⟨v,u⟩)
    (fun p ↦ σ p.1 * p.2) (by fun_prop)
    (fun _ _ h ↦ mul_ne_one _ _ h) (by simp) (by simp) (by simp)

theorem upper_contractible [Nonempty X] : ContractibleSpace (away (X := X) 0) :=
  shrink 0 1 one_ne_zero (.inr rfl) (fun _ u v ↦ ⟨u,v⟩)
    (fun p ↦ σ (σ p.1 * σ p.2)) (by fun_prop)
    (fun _ _ h he ↦ mul_ne_one _ _ (mt symm_eq_one.mp h) (symm_eq_zero.mp he))
    (by simp) (by simp) (by simp)

omit [CompactSpace X] [T2Space X] in
theorem cover : away (X := X) 1 ∪ away 0 = univ := by
  apply eq_univ_of_forall
  intro z
  change ht z ≠ 1 ∨ ht z ≠ 0
  by_cases h : ht z = 1 <;> simp [h]

theorem continuous_base : Continuous (fun z : (away (X := X) 1 ∩ away 0 :
    Set (CWSuspension X)) ↦ base z.val) := by
  let U : Set (CWSuspension X) := away 1 ∩ away 0
  apply (quotient.restrictPreimage_isOpen ((open_away 1).inter (open_away 0))).continuous_iff.mpr
  have he : (fun p : (q ⁻¹' U) ↦ base (q p.val)) = fun p ↦ p.val.1 := by
    funext p
    exact base_q p.property.2 p.property.1
  change Continuous (fun p : (q ⁻¹' U) ↦ base (q p.val))
  rw [he]
  fun_prop


/-- The overlap of the two cones is the cylinder with its ends removed. -/
def middle : (away (X := X) 1 ∩ away 0 : Set (CWSuspension X)) ≃ₜ X × Ioo (0 : ℝ) 1 where
  toFun z := (base z.val, ⟨ht z.val,
    lt_of_le_of_ne (ht z.val).prop.1 (fun h ↦ z.property.2 (Subtype.ext h.symm)),
    lt_of_le_of_ne (ht z.val).prop.2 (fun h ↦ z.property.1 (Subtype.ext h))⟩)
  invFun p := ⟨q (p.1, ⟨p.2.val, p.2.property.1.le, p.2.property.2.le⟩),
    fun h ↦ p.2.property.2.ne (congrArg Subtype.val h),
    fun h ↦ p.2.property.1.ne' (congrArg Subtype.val h)⟩
  left_inv z := Subtype.ext (base_spec z.val)
  right_inv p := Prod.ext (base_q
    (fun h ↦ p.2.property.1.ne' (congrArg Subtype.val h))
    (fun h ↦ p.2.property.2.ne (congrArg Subtype.val h))) rfl
  continuous_toFun := continuous_base.prodMk (by fun_prop)
  continuous_invFun := by fun_prop

universe u
variable {Y : Type u} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]

/-- The intersection of the cones retracts onto the equator. -/
def middleEquiv : ContinuousMap.HomotopyEquiv
    (away (X := Y) 1 ∩ away 0 : Set (CWSuspension Y)) Y := by
  letI : ContractibleSpace (ULift.{u} (Ioo (0 : ℝ) 1)) :=
    Homeomorph.ulift.contractibleSpace_iff.mpr
      ((convex_Ioo (0 : ℝ) 1).contractibleSpace (nonempty_Ioo.mpr zero_lt_one))
  exact (middle.trans ((Homeomorph.refl Y).prodCongr Homeomorph.ulift.symm)).toHomotopyEquiv.trans
    CWComplexes.prodHomotopyEquivOfContractibleRight


theorem simplyConnected [PathConnectedSpace X] : SimplyConnectedSpace (CWSuspension X) := by
  let := lower_contractible (X := X)
  let := upper_contractible (X := X)
  let : ContractibleSpace (Ioo (0 : ℝ) 1) :=
    (convex_Ioo (0 : ℝ) 1).contractibleSpace (nonempty_Ioo.mpr zero_lt_one)
  let := (middle (X := X)).symm.surjective.pathConnectedSpace middle.symm.continuous
  exact CWManifolds.simplyConnected_of_open_simplyConnected_cover
    (open_away 1) (open_away 0) cover

/-- Suspension shifts positive-dimensional homology up by one. -/
def shift (R : Type) [CommRing R] [Nonempty X] {n : ℕ} (hn : 1 ≤ n) :
    SingularHomology R (CWSuspension X) (n+1) ≃ₗ[R] SingularHomology R X n := by
  letI := lower_contractible (X := X)
  letI := upper_contractible (X := X)
  exact (mayerVietorisIsoOfContractibleCover R (open_away 1) (open_away 0) cover hn).trans
    (homotopyEquivSingularHomologyEquiv R middleEquiv n)

end CWSuspension
end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.CWSuspensionCells
section _Consolidated_009

/-!
# Finite cell structures on suspensions

Give the poles two vertices and suspend each cell of the base.
The first coordinate of the parameter cube measures height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Metric
open scoped unitInterval

namespace TopologyByExample.CWSuspension

universe u
variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [Nonempty X] [CWComplex (univ : Set X)]

open RelCWComplex

private def Cell (X : Type u) [TopologicalSpace X] [CWComplex (univ : Set X)] : ℕ → Type u
  | 0 => ULift Bool
  | n+1 => cell (univ : Set X) n

private def level (r : ℝ) : I := projIcc 0 1 zero_le_one ((r+1)/2)

private def pt : {n : ℕ} → Cell X n → (Fin n → ℝ) → CWSuspension X
  | 0, i, _ => q (Classical.arbitrary X, if (show ULift Bool from i).down then 1 else 0)
  | n+1, i, v => q (RelCWComplex.map (C := (univ : Set X)) n i (Fin.tail v), level (v 0))


variable {n m : ℕ}

private lemma cube (v : Fin (n + 1) → ℝ) :
    v ∈ ball 0 1 ↔ (-1 < v 0 ∧ v 0 < 1) ∧ Fin.tail v ∈ ball 0 1 := by
  simp only [mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one, Real.norm_eq_abs,
    abs_lt, Fin.forall_fin_succ, Fin.tail]

private lemma closed_cube (v : Fin (n + 1) → ℝ) :
    v ∈ closedBall 0 1 ↔ (-1 ≤ v 0 ∧ v 0 ≤ 1) ∧ Fin.tail v ∈ closedBall 0 1 := by
  simp only [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one,
    Real.norm_eq_abs, abs_le, Fin.forall_fin_succ, Fin.tail]

private lemma level_val {r : ℝ} (h : -1 ≤ r ∧ r ≤ 1) : (level r : ℝ) = (r+1)/2 := by
  rw [level, projIcc_of_mem _ (show (r+1)/2 ∈ Icc (0:ℝ) 1 from ⟨by linarith, by linarith⟩)]

private lemma inner {r : ℝ} (h : -1 < r ∧ r < 1) : level r ≠ 0 ∧ level r ≠ 1 := by
  have he := level_val ⟨h.1.le, h.2.le⟩
  constructor <;> intro e <;> rw [e] at he <;> simp at he <;> linarith

private lemma same (i : Cell X n) (j : Cell X m) {v : Fin n → ℝ} {w : Fin m → ℝ}
    (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1) (he : pt i v = pt j w) :
    (⟨n,i⟩ : Σ l, Cell X l) = ⟨m,j⟩ := by
  cases n <;> cases m
  · change ULift Bool at i j
    have := congrArg ht he
    cases i with | up a =>
      cases j with | up b => cases a <;> cases b <;> simp [pt] at this ⊢
  · have h := inner ((cube w).mp hw).1
    have := congrArg ht he
    simp only [pt, ht_q] at this
    split at this <;> grind
  · have h := inner ((cube v).mp hv).1
    have := congrArg ht he
    simp only [pt, ht_q] at this
    split at this <;> grind
  · rename_i a b
    have h := inner ((cube v).mp hv).1
    have hx := (((eq_iff _ _ _ _).mp he).2.resolve_left h.1).resolve_left h.2
    have he' : (⟨a,i⟩ : Σ l, cell (univ : Set X) l) = ⟨b,j⟩ :=
      eq_of_not_disjoint_openCell (not_disjoint_iff.mpr
        ⟨_, ⟨_, ((cube v).mp hv).2, hx⟩, ⟨_, ((cube w).mp hw).2, rfl⟩⟩)
    exact congrArg (fun p : Σ l, cell (univ : Set X) l ↦
      (⟨p.1+1,p.2⟩ : Σ l, Cell X l)) he'


private lemma inject (i : Cell X n) : InjOn (pt i) (ball 0 1) := by
  intro v hv w hw he
  cases n with
  | zero => exact Subsingleton.elim _ _
  | succ n =>
    obtain ⟨av,bv⟩ := (cube v).mp hv
    obtain ⟨aw,bw⟩ := (cube w).mp hw
    obtain ⟨h,k⟩ := (eq_iff _ _ _ _).mp he
    have h0 := congrArg Subtype.val h
    rw [level_val ⟨av.1.le,av.2.le⟩, level_val ⟨aw.1.le,aw.2.le⟩] at h0
    have h1 : v 0 = w 0 := by linarith
    have h2 : Fin.tail v = Fin.tail w := by
      change cell (univ : Set X) n at i
      apply (RelCWComplex.map (C := (univ : Set X)) n i).injOn
      · rwa [source_eq]
      · rwa [source_eq]
      exact (k.resolve_left (inner av).1).resolve_left (inner av).2
    exact (Fin.cons_self_tail v).symm.trans (by rw [h1, h2, Fin.cons_self_tail])

private def chart (i : Cell X n) : PartialEquiv (Fin n → ℝ) (CWSuspension X) :=
  (inject i).toPartialEquiv _ _

omit [CompactSpace X] [T2Space X] in
private lemma pt_cont (i : Cell X n) : ContinuousOn (pt i) (closedBall 0 1) := by
  cases n with
  | zero => exact continuousOn_const
  | succ n =>
    apply continuous_q.comp_continuousOn
    apply ContinuousOn.prodMk
    · apply (RelCWComplex.continuousOn n i).comp
      · exact (continuous_pi fun j ↦ continuous_apply j.succ).continuousOn
      · exact fun v hv ↦ ((closed_cube v).mp hv).2
    · unfold level
      fun_prop

private def Lower (n : ℕ) (z : CWSuspension X) : Prop :=
  ∃ m < n, ∃ (j : Cell X m) (w : Fin m → ℝ), w ∈ ball 0 1 ∧ pt j w = z


omit [CompactSpace X] in
private lemma side (i : Cell X (n + 1)) (v : Fin (n + 1) → ℝ)
    (hv : v ∈ sphere 0 1) : Lower (n + 1) (pt i v) := by
  obtain ⟨ha,hb⟩ := (closed_cube v).mp (sphere_subset_closedBall hv)
  have ht := level_val ha
  rcases ha.1.eq_or_lt with he | hl
  · have h : level (v 0) = 0 := Subtype.ext (by rw [ht, ← he]; norm_num)
    refine ⟨0, Nat.zero_lt_succ _, ULift.up false, 0, mem_ball_self zero_lt_one, ?_⟩
    simp only [pt, h, Bool.false_eq_true, ↓reduceIte]
    exact bottom _ _
  rcases ha.2.eq_or_lt with he | hr
  · have h : level (v 0) = 1 := Subtype.ext (by rw [ht, he]; norm_num)
    refine ⟨0, Nat.zero_lt_succ _, ULift.up true, 0, mem_ball_self zero_lt_one, ?_⟩
    simp only [pt, h, ↓reduceIte]
    exact top _ _
  have hu : Fin.tail v ∈ sphere 0 1 := by
    apply le_antisymm (mem_closedBall.mp hb)
    exact le_of_not_gt fun h ↦ (mem_sphere.mp hv).not_lt
      (mem_ball.mp ((cube v).mpr ⟨⟨hl,hr⟩,h⟩))
  change cell (univ : Set X) n at i
  have hs := cellFrontier_subset_skeletonLT n i ⟨Fin.tail v, hu, rfl⟩
  obtain ⟨m,hm,j,w,hw,he⟩ := CWComplex.mem_skeletonLT_iff.mp hs
  refine ⟨m+1, Nat.succ_lt_succ (by exact_mod_cast hm), j, Fin.cons (v 0) w, ?_, ?_⟩
  · rw [cube, Fin.cons_zero, Fin.tail_cons]
    exact ⟨⟨hl,hr⟩,hw⟩
  · simp only [pt, Fin.tail_cons, Fin.cons_zero, he]

omit [CompactSpace X] in
private lemma boundary (i : Cell X n) (v : Fin n → ℝ)
    (hv : v ∈ sphere 0 1) : Lower n (pt i v) := by
  cases n with
  | zero => rw [Subsingleton.elim v 0, mem_sphere, dist_self] at hv; exact (zero_ne_one hv).elim
  | succ k => exact side i v hv

private lemma chart_symm (i : Cell X n) : ContinuousOn (chart i).symm (chart i).target := by
  rw [continuousOn_iff_isClosed]
  intro S hs
  refine ⟨chart i '' (closedBall 0 1 ∩ S),
    (((isCompact_closedBall _ _).inter_right hs).image_of_continuousOn
      ((pt_cont i).mono inter_subset_left)).isClosed, ?_⟩
  ext z
  constructor
  · rintro ⟨hz, ht⟩
    exact ⟨⟨_, ⟨ball_subset_closedBall ((chart i).map_target ht), hz⟩,
      (chart i).right_inv ht⟩, ht⟩
  · rintro ⟨⟨v, ⟨hv, hS⟩, rfl⟩, ht⟩
    have hv' : v ∈ ball 0 1 := by
      rcases (mem_closedBall.mp hv).lt_or_eq with h | h
      · exact h
      obtain ⟨m, hm, j, w, hw, he⟩ := boundary i v h
      obtain ⟨u, hu, hu'⟩ := (show chart i v ∈ pt i '' ball 0 1 from ht)
      have he' := same j i hw hu (he.trans hu'.symm)
      exact (hm.ne (congrArg Sigma.fst he')).elim
    exact ⟨by simpa only [mem_preimage, (chart i).left_inv hv'] using hS, ht⟩

/-- Suspend every cell of the base, adjoining two vertices. -/
@[instance_reducible] private def cells : CWComplex (univ : Set (CWSuspension X)) := by
  letI := CWComplexes.cw_compact_finiteCells (X := X)
  refine CWComplex.mkFinite _ (Cell X) (fun _ i ↦ chart i) ?_ ?_ (fun _ _ ↦ rfl)
    (fun _ i ↦ pt_cont i) (fun _ i ↦ chart_symm i) ?_ ?_ ?_
  · obtain ⟨N,hN⟩ := Filter.eventually_atTop.mp
      (CWComplex.FiniteDimensional.eventually_isEmpty_cell (D := ∅) (C := (univ : Set X)))
    refine Filter.eventually_atTop.mpr ⟨N+1, fun n hn ↦ ?_⟩
    cases n with
    | zero => omega
    | succ n => exact hN n (by omega)
  · intro n
    cases n with
    | zero => exact inferInstanceAs (_root_.Finite (ULift.{u} Bool))
    | succ n => exact CWComplex.FiniteType.finite_cell (D := ∅) (C := (univ : Set X)) n
  · rintro ⟨n,i⟩ _ ⟨m,j⟩ _ hn
    apply disjoint_left.mpr
    rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
    exact hn (same i j hv hw he.symm)
  · intro n i v hv
    obtain ⟨m,hm,j,w,hw,he⟩ := boundary i v hv
    exact mem_iUnion₂.mpr ⟨m, hm, mem_iUnion.mpr ⟨j, _, ball_subset_closedBall hw, he⟩⟩
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨⟨x,t⟩,rfl⟩ := onto z
    obtain ⟨n,i,w,hw,rfl⟩ := mem_iUnion₂.mp
      (show x ∈ ⋃ n, ⋃ j : cell (univ : Set X) n, openCell n j by
        rw [CWComplex.iUnion_openCell_eq_complex]; trivial)
    let r : ℝ := 2 * t - 1
    have hr : -1 ≤ r ∧ r ≤ 1 := by
      unfold r
      constructor <;> linarith [t.prop.1,t.prop.2]
    refine mem_iUnion₂.mpr ⟨n+1,i,Fin.cons r w,?_,?_⟩
    · rw [closed_cube,Fin.cons_zero,Fin.tail_cons]
      exact ⟨hr,ball_subset_closedBall hw⟩
    · change pt (X := X) (n := n+1) i (Fin.cons r w) = _
      have h : level r = t := Subtype.ext (by rw [level_val hr]; unfold r; ring)
      simp only [pt, Fin.tail_cons, Fin.cons_zero, h]

theorem cw : CWComplexSpace (CWSuspension X) := ⟨inferInstance, ⟨cells⟩⟩

end TopologyByExample.CWSuspension

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.CWThetaDim
section _Consolidated_010

/-!
# Covering dimension of finite graphs

Choose one member of a finite open cover at each vertex and remove the vertex from
the other members. Shrink the resulting cover independently on each closed edge.
The shrunk covers automatically agree at the vertices, so they glue.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.CWComplexes.FinGraph

/-- A finite multigraph, allowing loops and isolated vertices, has dimension at most one. -/
theorem dimAtMostOneSpace (G : FinGraph) : DimAtMostOneSpace G.Space := by
  classical
  constructor
  intro m U hU hcov
  have hv : ∀ v : G.V, ∃ j, Space.vtx v ∈ U j :=
    fun v ↦ mem_iUnion.mp (hcov.symm ▸ mem_univ _)
  choose label hlabel using hv
  let A (j : Fin m) := U j \ Space.vtx '' {v : G.V | label v ≠ j}
  have hA : ∀ j, IsOpen (A j) := fun j ↦
    (hU j).sdiff ((Set.toFinite _).image _).isClosed
  have hAvert (v : G.V) (j : Fin m) : Space.vtx v ∈ A j ↔ label v = j := by
    simp only [A, mem_sdiff, mem_image, mem_ofPred_eq, Space.vtx.injEq, exists_eq_right,
      not_not, and_iff_right_iff_imp]
    rintro rfl
    exact hlabel v
  have hAcov : ⋃ j, A j = univ := by
    apply eq_univ_of_forall
    rintro (v | ⟨e, r⟩)
    · exact mem_iUnion.mpr ⟨label v, (hAvert v _).mpr rfl⟩
    · obtain ⟨j, hj⟩ := mem_iUnion.mp (show Space.edgePt e r ∈ ⋃ j, U j from
        hcov.symm ▸ mem_univ _)
      exact mem_iUnion.mpr ⟨j, hj, by simp⟩
  have href (e : G.E) := PolishSpaces.unitInterval_dimAtMostOne.out m
    (fun j ↦ G.edge e ⁻¹' A j) (fun j ↦ (hA j).preimage (continuous_edge e))
    (by rw [← preimage_iUnion, hAcov, preimage_univ])
  choose W hWo hWs hWc hWd using href
  have hvertex (e : G.E) (t : I) (v : G.V) (ht : G.edge e t = Space.vtx v) (j : Fin m) :
      t ∈ W e j ↔ label v = j := by
    have h (k : Fin m) (hk : t ∈ W e k) : label v = k := by
      apply (hAvert v k).mp
      rw [← ht]
      exact hWs e k hk
    refine ⟨h j, fun hj ↦ ?_⟩
    obtain ⟨k, hk⟩ := mem_iUnion.mp (show t ∈ ⋃ k, W e k by rw [hWc]; trivial)
    rwa [← hj, h k hk]
  let V (j : Fin m) : Set G.Space := {x | match x with
    | .vtx v => label v = j
    | .edgePt e r => (⟨r.val, r.property.1.le, r.property.2.le⟩ : I) ∈ W e j}
  have hglue (e : G.E) (j : Fin m) : G.edge e ⁻¹' V j = W e j := by
    ext t
    rw [mem_preimage]
    rcases unitInterval_cases t with rfl | rfl | ⟨h0, h1⟩
    · rw [edge_zero]
      exact (hvertex e 0 _ (edge_zero e) j).symm
    · rw [edge_one]
      exact (hvertex e 1 _ (edge_one e) j).symm
    · rw [edge_of_mem_Ioo e h0 h1]
      rfl
  refine ⟨V, fun j ↦ (isOpen_iff _).mpr fun e ↦ by rw [hglue]; exact hWo e j, ?_, ?_, ?_⟩
  · intro j x hx
    cases x with
    | vtx v =>
      change label v = j at hx
      exact hx ▸ hlabel v
    | edgePt e r =>
      let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
      have ht : G.edge e t ∈ A j := hWs e j (show t ∈ W e j from hx)
      rw [edge_of_mem_Ioo e r.property.1 r.property.2] at ht
      exact ht.1
  · apply eq_univ_of_forall
    intro x
    cases x with
    | vtx v => exact mem_iUnion.mpr ⟨label v, rfl⟩
    | edgePt e r =>
      let t : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
      obtain ⟨j, hj⟩ := mem_iUnion.mp (show t ∈ ⋃ j, W e j by rw [hWc]; trivial)
      exact mem_iUnion.mpr ⟨j, hj⟩
  · intro x
    cases x with
    | vtx v =>
      change {j | label v = j}.ncard ≤ _
      simp [eq_comm]
    | edgePt e r => exact hWd e ⟨r.val, r.property.1.le, r.property.2.le⟩

end TopologyByExample.CWComplexes.FinGraph

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.CWTorsion
section _Consolidated_011

/-!
# Fundamental groups of compact connected aspherical CW complexes

A nontrivial torsion element would give an intermediate cover with nonzero
integral homology in arbitrarily high degrees. This contradicts the homology
bound for covers of compact CW complexes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes

universe u

/-- Every compact connected aspherical CW complex has torsion-free fundamental group. -/
theorem cw_compact_connected_aspherical_torsionFree {X : Type u} [TopologicalSpace X]
    [CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [AsphericalSpace X] :
    TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x g n hn hg ↦ ?_⟩
  by_contra hne
  let a := MulOpposite.op g
  have ha : a ≠ 1 := fun he ↦ hne (congrArg MulOpposite.unop he)
  have hpow : a ^ n = 1 := by
    change MulOpposite.op g ^ n = 1
    rw [← MulOpposite.op_pow, hg, MulOpposite.op_one]
  have hf := isOfFinOrder_iff_pow_eq_one.mpr ⟨n, Nat.pos_of_ne_zero hn, hpow⟩
  let H := Subgroup.zpowers a
  have : Finite H := hf.finite_zpowers
  have : Nontrivial H := H.nontrivial_iff_ne_bot.mpr (Subgroup.zpowers_ne_bot.mpr ha)
  have : Nonempty X := ⟨x⟩
  have := cw_locallyPathConnected (X := X)
  have := cw_connected_nonempty_pathConnected (X := X)
  have := contractible_pathCover x
  have hp := PathCover.quotientCover (x := x) cw_compact_semilocallySimple
  obtain ⟨B, t, q, r, hq, hr, _⟩ := intermediate_cover H hp
  obtain ⟨N, hN⟩ := covering_compact_cw_vanishing hr
  obtain ⟨m, hm, hnt⟩ := cyclic_quotient_unbounded hq N
  obtain ⟨a, b, hab⟩ := hnt.exists_pair_ne
  exact hab ((hN m hm).elim a b)

end TopologyByExample.CWComplexes

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.CWTorus
section _Consolidated_012

/-!
# Abelian aspherical compact CW complexes

The fundamental group is free abelian of finite rank. Comparing the universal
cover with the coordinatewise exponential covering identifies the homotopy type
with that of a finite product of circles, including the point in rank zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter Function TopologyByExample.CWManifolds

namespace TopologyByExample.CWComplexes

universe u

private lemma pi_cover {E X G : Type*} [TopologicalSpace E] [TopologicalSpace X]
    [Group G] [MulAction G E] {p : E → X} (hp : IsQuotientCoveringMap p G) (n : ℕ) :
    IsQuotientCoveringMap (fun y : Fin n → E ↦ p ∘ y) (Fin n → G) := by
  have := hp.toContinuousConstSMul
  have hc : Continuous (fun y : Fin n → E ↦ p ∘ y) :=
    continuous_pi fun i ↦ hp.continuous.comp (continuous_apply i)
  have ho : IsOpenMap (fun y : Fin n → E ↦ p ∘ y) :=
    IsOpenMap.piMap (f := fun _ : Fin n ↦ p)
      (fun _ ↦ hp.isCoveringMap.isOpenMap) (Eventually.of_forall fun _ ↦ hp.surjective)
  have hs : Surjective (fun y : Fin n → E ↦ p ∘ y) := by
    intro y
    choose z hz using fun i ↦ hp.surjective (y i)
    exact ⟨z, funext hz⟩
  refine { toIsQuotientMap := ho.isQuotientMap hc hs
           continuous_const_smul := ?_
           apply_eq_iff_mem_orbit := ?_
           disjoint := ?_ }
  · intro g
    exact continuous_pi fun i ↦ (continuous_const_smul (g i)).comp (continuous_apply i)
  · intro a b
    constructor
    · intro h
      choose g hg using fun i ↦ hp.apply_eq_iff_mem_orbit.mp (congrFun h i)
      exact ⟨g, funext hg⟩
    · rintro ⟨g, rfl⟩
      exact funext fun i ↦ hp.map_smul (g i)
  · intro e
    choose U hu hd using fun i ↦ hp.disjoint (e i)
    refine ⟨univ.pi U, ?_, ?_⟩
    · rw [nhds_pi]
      exact Filter.pi_mem_pi (finite_univ) fun i _ ↦ hu i
    · rintro g ⟨_, ⟨d, h, rfl⟩, h'⟩
      exact funext fun i ↦ hd i (g i) ⟨_, ⟨d i, h i (mem_univ _), rfl⟩, h' i (mem_univ _)⟩

private abbrev Period := Multiplicative (AddSubgroup.zmultiples (2 * Real.pi))

private def periodEquiv (n : ℕ) : Multiplicative (Fin n → ℤ) ≃* (Fin n → Period) := by
  let e : Multiplicative (Fin n → ℤ) ≃* (Fin n → Multiplicative ℤ) :=
    { toFun := fun a i ↦ Multiplicative.ofAdd (a.toAdd i)
      invFun := fun a ↦ Multiplicative.ofAdd fun i ↦ (a i).toAdd
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      map_mul' := fun _ _ ↦ rfl }
  exact e.trans (MulEquiv.piCongrRight fun _ ↦
    (AddSubgroup.zmultiplesEquivInt (show 2 * Real.pi ≠ 0 by positivity)).symm.toMultiplicative)

private lemma free_abelian {M : Type*} [AddCommGroup M] [m : Module ℤ M]
    [Module.Finite ℤ M] (h : ∀ a : M, ∀ n : ℕ, n ≠ 0 → n • a = 0 → a = 0) :
    ∃ n : ℕ, Nonempty (M ≃+ (Fin n → ℤ)) := by
  have : Module.IsTorsionFree ℤ M := by
    rw [Module.isTorsionFree_iff_smul_eq_zero]
    intro r a hra
    have hm : m = AddCommGroup.toIntModule M := Subsingleton.elim _ _
    subst m
    by_cases hr : r = 0
    · exact Or.inl hr
    right
    apply h a r.natAbs (by omega)
    rw [← natCast_zsmul, Int.natCast_natAbs]
    rcases le_total 0 r with hr | hr
    · rw [abs_of_nonneg hr, hra]
    · rw [abs_of_nonpos hr, neg_smul, hra, neg_zero]
  have : Module.Free ℤ M := Module.free_of_finite_type_torsion_free'
  exact ⟨_, ⟨(Module.finBasis ℤ M).equivFun.toAddEquiv⟩⟩

variable {X : Type u} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]
    [PreconnectedSpace X] [AsphericalSpace X] [AbelianFundamentalGroupSpace X]

private lemma deck_equiv (x : X) :
    ∃ n : ℕ, Nonempty ((FundamentalGroup X x)ᵐᵒᵖ ≃* (Fin n → Period)) := by
  have : Nonempty X := ⟨x⟩
  have := cw_connected_nonempty_pathConnected (X := X)
  have := (cw_compact_finitelyGeneratedHomology (X := X)).fg 1
  let e := abelianFundamentalGroupMulEquivH1 x
  have h (a : SingularHomology ℤ X 1) (n : ℕ) (hn : n ≠ 0) (ha : n • a = 0) : a = 0 := by
    have hh : (Multiplicative.ofAdd a) ^ n = 1 := ha
    have h1 := (cw_compact_connected_aspherical_torsionFree (X := X)).out x
      (e.symm (Multiplicative.ofAdd a)) n hn (by rw [← map_pow, hh, map_one])
    exact Multiplicative.ofAdd.injective (e.symm.injective (h1.trans (map_one e.symm).symm))
  obtain ⟨n, ⟨b⟩⟩ := free_abelian h
  let f := (MulEquiv.op e).trans MulOpposite.opMulEquiv.symm
  exact ⟨n, ⟨(f.trans b.toMultiplicative).trans (periodEquiv n)⟩⟩

/-- A nonempty compact connected aspherical CW complex with abelian fundamental
group has the homotopy type of a finite-dimensional torus. -/
theorem cw_abelian_aspherical_torus [Nonempty X] :
    ∃ n : ℕ, Nonempty (ContinuousMap.HomotopyEquiv X (Fin n → Circle)) := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have := cw_t2 (X := X)
  have := cw_locallyPathConnected (X := X)
  have := cw_connected_nonempty_pathConnected (X := X)
  have := contractible_pathCover x
  have hp := PathCover.quotientCover (x := x) cw_compact_semilocallySimple
  obtain ⟨n, ⟨f⟩⟩ := deck_equiv x
  have hq := pi_cover Circle.isAddQuotientCoveringMap_exp.toMultiplicative n
  exact ⟨n, homotopyEquiv_of_regularCovers hp hq f⟩

private def torusSucc (n : ℕ) : (Fin (n + 1) → Circle) ≃ₜ Circle × (Fin n → Circle) where
  toEquiv := (Fin.consEquiv fun _ : Fin (n + 1) ↦ Circle).symm
  continuous_toFun := (continuous_apply 0).prodMk (continuous_pi fun i ↦ continuous_apply i.succ)
  continuous_invFun := by
    apply continuous_pi
    intro i
    cases i using Fin.cases with
    | zero => exact continuous_fst
    | succ i => exact (continuous_apply i).comp continuous_snd

/-- The homology of a finite product of circles is torsion-free. -/
theorem torus_torsionFreeHomology (n : ℕ) : TorsionFreeHomologySpace (Fin n → Circle) := by
  induction n with
  | zero => exact subsingleton_torsionFreeHomology
  | succ n ih =>
    exact (Homeomorph.torsionFreeHomologySpace_iff (torusSucc n)).mpr
      (circleProd_torsionFreeHomology _)

/-- The Euler characteristic of a positive-dimensional torus is zero. -/
theorem torus_eulerZero (n : ℕ) : EulerCharacteristicZeroSpace (Fin (n + 1) → Circle) := by
  induction n with
  | zero =>
    exact (Homeomorph.eulerCharacteristicZeroSpace_iff
      (Homeomorph.piUnique (fun _ : Fin 1 ↦ Circle))).mpr circle_eulerCharacteristicZero
  | succ n ih =>
    exact (Homeomorph.eulerCharacteristicZeroSpace_iff (torusSucc (n + 1))).mpr
      (circleProd_eulerCharacteristicZero_of_eulerCharacteristicZero _)

/-- Every compact connected aspherical CW complex with abelian fundamental group
has torsion-free integral homology. -/
theorem cw_abelian_aspherical_torsionFreeHomology : TorsionFreeHomologySpace X := by
  rcases isEmpty_or_nonempty X with _ | _
  · exact subsingleton_torsionFreeHomology
  obtain ⟨n, ⟨f⟩⟩ := cw_abelian_aspherical_torus (X := X)
  let e : ULift.{u} (Fin n → Circle) ≃ₜ (Fin n → Circle) := Homeomorph.ulift
  exact (torsionFreeHomologySpace_iff_of_homotopyEquiv
    (f.trans e.symm.toHomotopyEquiv)).mpr
    ((Homeomorph.torsionFreeHomologySpace_iff e).mpr (torus_torsionFreeHomology n))

/-- If noncontractible, a compact connected aspherical CW complex with abelian
fundamental group has Euler characteristic zero. -/
theorem cw_abelian_aspherical_eulerZero (hn : ¬ContractibleSpace X) :
    EulerCharacteristicZeroSpace X := by
  rcases isEmpty_or_nonempty X with _ | _
  · exact subsingleton_not_contractible_eulerCharacteristicZero hn
  obtain ⟨n, ⟨f⟩⟩ := cw_abelian_aspherical_torus (X := X)
  match n with
  | 0 =>
    have : ContractibleSpace (Fin 0 → Circle) := nonempty_subsingleton_contractible
    exact (hn (contractibleSpace_of_homotopyEquiv f)).elim
  | n + 1 =>
    let e : ULift.{u} (Fin (n + 1) → Circle) ≃ₜ (Fin (n + 1) → Circle) := Homeomorph.ulift
    exact (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
      (f.trans e.symm.toHomotopyEquiv)).mpr
      ((Homeomorph.eulerCharacteristicZeroSpace_iff e).mpr (torus_eulerZero n))

/-- A compact connected aspherical CW complex with abelian fundamental group and
at least two points admits an H-space structure. -/
theorem cw_abelian_aspherical_hSpace (h : ¬Subsingleton X) : AdmitsHSpaceStructure X := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp h
  obtain ⟨_, ⟨f⟩⟩ := cw_abelian_aspherical_torus (X := X)
  exact cw_compact_hSpace_of_group_homotopyEquiv f

end TopologyByExample.CWComplexes

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.CWTwinCells
section _Consolidated_013

/-!
# The CW structure of a finite multigraph

The vertices are the zero-cells and the directed edges give characteristic maps of
the one-cells. Their endpoints may coincide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.CWComplexes.FinGraph

variable {G : FinGraph}

private def vertexCell (v : G.V) : PartialEquiv (Fin 0 → ℝ) G.Space where
  toFun _ := Space.vtx v
  invFun _ := 0
  source := ball 0 1
  target := {Space.vtx v}
  map_source' _ _ := rfl
  map_target' _ _ := by simp
  left_inv' _ _ := Subsingleton.elim _ _
  right_inv' _ hx := hx.symm

private def edgeParam (v : Fin 1 → ℝ) : I :=
  projIcc (0 : ℝ) 1 zero_le_one ((v 0 + 1) / 2)

private lemma edgeParam_mem {v : Fin 1 → ℝ} (h : v ∈ ball 0 1) :
    0 < (edgeParam v).val ∧ (edgeParam v).val < 1 ∧ (edgeParam v).val = (v 0 + 1) / 2 := by
  rw [mem_ball, dist_zero_right] at h
  obtain ⟨hl, hr⟩ := abs_lt.mp (show |v 0| < 1 from (norm_le_pi_norm v 0).trans_lt h)
  have hm : (v 0 + 1) / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  rw [edgeParam, projIcc_of_mem zero_le_one hm]
  exact ⟨by dsimp; linarith, by dsimp; linarith, rfl⟩

private def edgeCell (e : G.E) : PartialEquiv (Fin 1 → ℝ) G.Space where
  toFun v := G.edge e (edgeParam v)
  invFun
    | .vtx _ => 0
    | .edgePt _ r => fun _ ↦ 2 * r.val - 1
  source := ball 0 1
  target := G.openEdge e
  map_source' _ hv := by
    obtain ⟨h₀, h₁, _⟩ := edgeParam_mem hv
    exact ⟨_, edge_of_mem_Ioo e h₀ h₁⟩
  map_target' := by
    rintro _ ⟨r, rfl⟩
    rw [mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one]
    intro _
    exact abs_lt.mpr ⟨by linarith [r.property.1], by linarith [r.property.2]⟩
  left_inv' v hv := by
    obtain ⟨h₀, h₁, he⟩ := edgeParam_mem hv
    rw [edge_of_mem_Ioo e h₀ h₁]
    ext i
    rw [Fin.eq_zero i]
    change 2 * (edgeParam v).val - 1 = v 0
    linarith
  right_inv' := by
    rintro _ ⟨r, rfl⟩
    change G.edge e (projIcc _ _ _ ((2 * r.val - 1 + 1) / 2)) = _
    rw [show (2 * r.val - 1 + 1) / 2 = r.val by ring,
      projIcc_of_mem zero_le_one (Ioo_subset_Icc_self r.property)]
    exact edge_of_mem_Ioo e r.property.1 r.property.2

private lemma continuousOn_edgeCell_symm (e : G.E) :
    ContinuousOn (edgeCell e).symm (G.openEdge e) := by
  rw [continuousOn_open_iff (isOpen_openEdge e)]
  intro W hW
  rw [isOpen_iff]
  intro f
  have heq : G.edge f ⁻¹' (G.openEdge e ∩ (edgeCell e).symm ⁻¹' W) =
      (G.edge f ⁻¹' G.openEdge e) ∩ (fun t : I ↦ fun _ : Fin 1 ↦ 2 * t.val - 1) ⁻¹' W := by
    ext t
    simp only [mem_preimage, mem_inter_iff]
    apply and_congr_right
    rintro ⟨r, hr⟩
    rcases unitInterval_cases t with rfl | rfl | ⟨h₀, h₁⟩
    · rw [edge_zero] at hr
      exact nomatch hr
    · rw [edge_one] at hr
      exact nomatch hr
    · rw [edge_of_mem_Ioo f h₀ h₁]
      rfl
  rw [heq]
  exact ((isOpen_openEdge e).preimage (continuous_edge f)).inter
    (hW.preimage (continuous_pi fun _ ↦
      (continuous_const.mul continuous_subtypeVal).sub continuous_const))

private def cells (G : FinGraph) : ℕ → Type
  | 0 => G.V
  | 1 => G.E
  | _ + 2 => PEmpty

private def characteristic (G : FinGraph) :
    (n : ℕ) → cells G n → PartialEquiv (Fin n → ℝ) G.Space
  | 0 => vertexCell
  | 1 => edgeCell
  | _ + 2 => fun i ↦ i.elim

private lemma boundary_edge (e : G.E) {v : Fin 1 → ℝ} (hv : v ∈ sphere 0 1) :
    ∃ w : G.V, Space.vtx w = edgeCell e v := by
  rw [mem_sphere, dist_zero_right] at hv
  have hv₀ : |v 0| = 1 := by
    rw [← hv]
    refine le_antisymm (norm_le_pi_norm v 0) ?_
    rw [pi_norm_le_iff_of_nonneg (abs_nonneg _)]
    intro j
    rw [Fin.eq_zero j]
    rfl
  change ∃ w : G.V, Space.vtx w = G.edge e (projIcc _ _ _ ((v 0 + 1) / 2))
  rcases (abs_eq zero_le_one).mp hv₀ with h | h
  · rw [show (v 0 + 1) / 2 = 1 by linarith, projIcc_right]
    exact ⟨_, (edge_one e).symm⟩
  · rw [show (v 0 + 1) / 2 = 0 by linarith, projIcc_left]
    exact ⟨_, (edge_zero e).symm⟩

private lemma source_characteristic (n : ℕ) (c : cells G n) :
    (characteristic G n c).source = ball 0 1 := by
  rcases n with _ | _ | n
  · rfl
  · rfl
  · exact c.elim

private lemma unique_cell (n m : ℕ) (c : cells G n) (d : cells G m) (x : G.Space)
    (hc : x ∈ (characteristic G n c).target) (hd : x ∈ (characteristic G m d).target) :
    (⟨n, c⟩ : Σ k, cells G k) = ⟨m, d⟩ := by
  rcases n with _ | _ | n <;> rcases m with _ | _ | m
  · change x = Space.vtx c at hc
    change x = Space.vtx d at hd
    exact congrArg (Sigma.mk 0) (Space.vtx.inj (hc.symm.trans hd))
  · obtain ⟨r, hr⟩ := hd
    change x = Space.vtx c at hc
    rw [hc] at hr
    exact nomatch hr
  · exact d.elim
  · obtain ⟨r, hr⟩ := hc
    change x = Space.vtx d at hd
    rw [hd] at hr
    exact nomatch hr
  · obtain ⟨r, hr⟩ := hc
    obtain ⟨s, hs⟩ := hd
    exact congrArg (Sigma.mk 1) (Space.edgePt.inj (hr.symm.trans hs)).1
  · exact d.elim
  all_goals exact c.elim

/-- Every finite multigraph, including graphs with loops and isolated vertices, has
a CW realization with one cell for each vertex and one for each edge. -/
theorem markedVertices (G : FinGraph) :
    ∃ c : Topology.CWComplex (univ : Set G.Space), ∀ u : G.V, ∃ i, c.map 0 i 0 = Space.vtx u := by
  refine ⟨Topology.CWComplex.mkFinite univ (cells G) (characteristic G)
    ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_, fun u ↦ ⟨u, rfl⟩⟩
  · filter_upwards [eventually_ge_atTop 2] with n hn
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hn
    rw [Nat.add_comm]
    exact inferInstanceAs (IsEmpty PEmpty)
  · rintro (_ | _ | n)
    · exact inferInstanceAs (Finite G.V)
    · exact inferInstanceAs (Finite G.E)
    · exact inferInstanceAs (Finite PEmpty)
  · exact source_characteristic
  · rintro (_ | _ | n) c
    · exact continuousOn_const
    · exact ((continuous_edge (G := G) c).comp (continuous_projIcc.comp
        (((continuous_apply 0).add continuous_const).div_const 2))).continuousOn
    · exact c.elim
  · rintro (_ | _ | n) c
    · exact continuousOn_const
    · exact continuousOn_edgeCell_symm (G := G) c
    · exact c.elim
  · rintro ⟨n, c⟩ _ ⟨m, d⟩ _ hne
    dsimp only [Function.onFun]
    rw [Set.disjoint_left]
    rintro x ⟨v, hv, hx⟩ ⟨w, hw, hy⟩
    apply hne
    apply unique_cell n m c d x
    · rw [← hx]
      exact (characteristic G n c).map_source ((source_characteristic n c).symm ▸ hv)
    · rw [← hy]
      exact (characteristic G m d).map_source ((source_characteristic m d).symm ▸ hw)
  · rintro (_ | _ | n) c v hv
    · rw [mem_sphere, dist_zero_right, show v = 0 from Subsingleton.elim _ _, norm_zero] at hv
      exact (zero_ne_one hv).elim
    · obtain ⟨w, hw⟩ := boundary_edge (G := G) c hv
      exact mem_iUnion.mpr ⟨0, mem_iUnion.mpr ⟨Nat.zero_lt_one,
        mem_iUnion.mpr ⟨w, 0, by simp, hw⟩⟩⟩
    · exact c.elim
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    cases x with
    | vtx v => exact ⟨0, v, 0, by simp, rfl⟩
    | edgePt e r =>
      have hx : Space.edgePt e r ∈ (edgeCell (G := G) e).target := ⟨r, rfl⟩
      exact ⟨1, e, _, ball_subset_closedBall ((edgeCell e).map_target hx),
        (edgeCell e).right_inv hx⟩

/-- The realization of every finite multigraph is a CW-complex. -/
theorem cwComplexSpace (G : FinGraph) : CWComplexSpace G.Space :=
  ⟨inferInstance, ⟨G.markedVertices.choose⟩⟩

end TopologyByExample.CWComplexes.FinGraph

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.CellDimension
section _Consolidated_014

/-!
# Countable-dimensional decompositions

A fixed compact piece of the open unit ball gives a closed product of copies
of that piece in all open cells of the given dimension. In locally finite
spaces the decomposition instead uses sizes of least neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- On a level of constant finite least-neighbourhood size the specialisation
preorder is symmetric, making all open sets relatively clopen. -/
theorem LocallyFiniteSpace.countableDimensional [h : LocallyFiniteSpace X] :
    CountableDimensionalSpace X := by
  have : AlexandrovDiscrete X := alexandrov
  let S (x : X) := {y | y ⤳ x}
  have hf (x : X) : (S x).Finite := by
    obtain ⟨U, hu, hfin⟩ := h.out x
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact hfin.subset fun y hy ↦ hv (Specializes.mem_open hy ho hx)
  let A (n : ℕ) := {x | (S x).ncard = n}
  refine ⟨A, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨(S x).ncard, rfl⟩, fun n ↦ ?_⟩
  have sym (x y : A n) (hxy : x ⤳ y) : y ⤳ x := by
    have hs : S x ⊆ S y := fun z hz ↦ Specializes.trans hz (hxy.map continuous_subtypeVal)
    have he := eq_of_subset_of_ncard_le hs
      (show (S y).ncard ≤ (S x).ncard from (y.property.trans x.property.symm).le) (hf y)
    apply IsInducing.subtypeVal.specializes_iff.mp
    exact (show y.val ∈ S x by rw [he]; exact specializes_rfl)
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ho ↦ ho.isOpen) fun x U hx ho ↦ ?_
  have hc : IsClosed U := isOpen_compl_iff.mp <| isOpen_iff_forall_specializes.mpr
    fun y z hyz hz hy ↦ hz ((sym y z hyz).mem_open ho hy)
  exact ⟨U, ⟨hc, ho⟩, hx, subset_rfl⟩

namespace CWComplexes

open PolishSpaces

private theorem compact_layer [T2Space X] [cw : Topology.CWComplex (univ : Set X)]
    (n : ℕ) (K : Set (Fin n → ℝ)) (hk : IsCompact K) (hs : K ⊆ Metric.ball 0 1) :
    IsClosed (⋃ i : cw.cell n, cw.map n i '' K) ∧
      ∃ _ : TopologicalSpace (cw.cell n), DiscreteTopology (cw.cell n) ∧
        Nonempty ((cw.cell n × K) ≃ₜ (⋃ i : cw.cell n, cw.map n i '' K)) := by
  let : TopologicalSpace (cw.cell n) := ⊥
  have : DiscreteTopology (cw.cell n) := ⟨rfl⟩
  let f : cw.cell n × K → X := fun p ↦ cw.map n p.1 p.2
  have hc : Continuous f := by
    rw [continuous_prod_of_discrete_left]
    exact fun i ↦ ((cw.continuousOn n i).mono
      (hs.trans Metric.ball_subset_closedBall)).domRestrict
  let cell (m : ℕ) (i : cw.cell m) :=
    Topology.RelCWComplex.openCell (C := (univ : Set X)) (D := ∅) m i
  have mem (i : cw.cell n) (x : K) : f (i, x) ∈ cell n i :=
    mem_image_of_mem _ (hs x.property)
  have same (i : cw.cell n) (x : K) {m : ℕ} (j : cw.cell m)
      (he : f (i, x) ∈ cell m j) : (⟨n, i⟩ : Σ k, cw.cell k) = ⟨m, j⟩ := by
    by_contra hn
    exact disjoint_left.mp (cw.pairwiseDisjoint' (mem_univ _) (mem_univ _) hn) (mem i x) he
  have hi : Function.Injective f := by
    rintro ⟨i, x⟩ ⟨j, y⟩ he
    have he' : i = j := eq_of_heq (Sigma.mk.inj (same i x j (he.symm ▸ mem j y))).2
    subst j
    congr 1
    have ht (z : K) : z.val ∈ (cw.map n i).source := by rw [cw.source_eq]; exact hs z.property
    exact Subtype.ext ((cw.map n i).injOn (ht x) (ht y) he)
  have hclosed : IsClosedMap f := by
    intro S hS
    refine Topology.CWComplex.isClosed_of_isClosed_inter_openCell_or_isClosed_inter_closedCell
      (subset_univ _) fun m _ j ↦ Or.inl ?_
    change IsClosed (f '' S ∩ cell m j)
    by_cases hmn : m = n
    · subst m
      let g : K → cw.cell n × K := Prod.mk j
      have hg : Continuous g := continuous_const.prodMk continuous_id
      have he : f '' S ∩ cell n j = (f ∘ g) '' (g ⁻¹' S) := by
        ext z
        constructor
        · rintro ⟨⟨⟨i, x⟩, hm, rfl⟩, hx⟩
          obtain rfl : i = j := eq_of_heq (Sigma.mk.inj (same i x j hx)).2
          exact ⟨x, hm, rfl⟩
        rintro ⟨x, hx, rfl⟩
        exact ⟨mem_image_of_mem f hx, mem j x⟩
      rw [he]
      have : CompactSpace K := isCompact_iff_compactSpace.mp hk
      exact (((hS.preimage hg).isCompact).image (hc.comp hg)).isClosed
    have he : f '' S ∩ cell m j = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      rintro _ ⟨⟨⟨i, x⟩, _, rfl⟩, hx⟩
      exact hmn (Sigma.mk.inj (same i x j hx)).1.symm
    rw [he]
    exact isClosed_empty
  have he := IsClosedEmbedding.of_continuous_injective_isClosedMap hc hi hclosed
  have hr : (⋃ i : cw.cell n, cw.map n i '' K) = range f := by
    ext x
    constructor
    · intro hx
      obtain ⟨i, y, hy, rfl⟩ := mem_iUnion.mp hx
      exact ⟨(i, ⟨y, hy⟩), rfl⟩
    rintro ⟨⟨i, y⟩, rfl⟩
    exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ y.property⟩
  rw [hr]
  exact ⟨he.isClosed_range, inferInstance, inferInstance, ⟨he.isEmbedding.toHomeomorph⟩⟩

/-- A CW-complex is a countable union of closed subspaces, each a discrete
sum of copies of a compact Euclidean subspace. -/
theorem closed_layer_cover [T2Space X] [cw : Topology.CWComplex (univ : Set X)] :
    ∃ D : ℕ → Set X, univ ⊆ ⋃ k, D k ∧ ∀ k, IsClosed (D k) ∧
      ∃ (n : ℕ) (K : Set (Fin n → ℝ)), IsCompact K ∧
        ∃ _ : TopologicalSpace (cw.cell n), DiscreteTopology (cw.cell n) ∧
          Nonempty ((cw.cell n × K) ≃ₜ D k) := by
  have aux (n : ℕ) : IsSigmaCompact (Metric.ball (0 : Fin n → ℝ) 1) := by
    have : LocallyCompactSpace (Metric.ball (0 : Fin n → ℝ) 1) :=
      Metric.isOpen_ball.isOpenEmbedding_subtypeVal.locallyCompactSpace
    exact isSigmaCompact_iff_sigmaCompactSpace.mpr inferInstance
  choose K hk he using aux
  let L (p : ℕ × ℕ) := ⋃ i : cw.cell p.1, cw.map p.1 i '' K p.1 p.2
  refine ⟨fun k ↦ L (Nat.unpair k), ?_, ?_⟩
  · intro x _
    have hcov := Topology.CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
    obtain ⟨n, i, y, hy, rfl⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x)
    obtain ⟨k, hk⟩ := mem_iUnion.mp ((he n).symm.subset hy)
    refine mem_iUnion.mpr ⟨Nat.pair n k, ?_⟩
    rw [Nat.unpair_pair]
    exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ hk⟩
  intro k
  let p := Nat.unpair k
  obtain ⟨hc, he'⟩ := compact_layer (X := X) p.1 (K p.1 p.2) (hk _ _)
    ((subset_iUnion _ _).trans (he _).subset)
  exact ⟨hc, p.1, K p.1 p.2, hk _ _, he'⟩

/-- Compact exhaustions in all dimensions give countably many countable-dimensional
subspaces covering a CW-complex. -/
theorem countableDimensional [h : CWComplexSpace X] : CountableDimensionalSpace X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  obtain ⟨D, hd, he⟩ := closed_layer_cover (X := X)
  apply CountableDimensionalSpace.of_cover D hd
  intro k
  obtain ⟨_, n, K, _, t, ht, ⟨e⟩⟩ := he k
  have : EuclideanEmbeddable K := ⟨Fin n, inferInstance, _, IsEmbedding.subtypeVal⟩
  have : CountableDimensionalSpace K := EuclideanEmbeddable.countableDimensional
  have : CountableDimensionalSpace (cw.cell n) := zeroDimensional_countableDimensional
  exact (Homeomorph.countableDimensionalSpace_iff e).mp prod_countableDimensional

end CWComplexes

end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.CWWeakDimension
section _Consolidated_015

/-!
# Weak infinite dimension of CW-complexes

Disjoint sums admit partitions component by component. For a countable
closed cover, give each closed piece its own infinite subsequence of pairs
and extend the chosen separations using complete normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace WeaklyInfiniteDimensionalSpace

private theorem split [WeaklyInfiniteDimensionalSpace X] (A B : ℕ → Set X)
    (h : ∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) :
    ∃ U V : ℕ → Set X, (∀ n, IsOpen (U n) ∧ IsOpen (V n) ∧ Disjoint (U n) (V n) ∧
      A n ⊆ U n ∧ B n ⊆ V n) ∧ ∀ x, ∃ n, x ∈ U n ∪ V n := by
  obtain ⟨L, hl, he⟩ := out A B h
  choose U V hu hv hd ha hb hc using fun n ↦ (hl n).2
  refine ⟨U, V, fun n ↦ ⟨hu n, hv n, hd n, ha n, hb n⟩, fun x ↦ ?_⟩
  by_contra! hh
  have hx : x ∈ ⋂ n, L n := mem_iInter.mpr fun n ↦ by
    by_contra hn
    exact hh n ((hc n).symm ▸ (show x ∈ (L n)ᶜ from hn))
  exact (he ▸ hx : x ∈ (∅ : Set X))

private theorem gather (A B : ℕ → Set X) (U V : ℕ → Set X)
    (ho : ∀ n, IsOpen (U n) ∧ IsOpen (V n) ∧ Disjoint (U n) (V n) ∧ A n ⊆ U n ∧ B n ⊆ V n)
    (hc : ∀ x, ∃ n, x ∈ U n ∪ V n) :
    ∃ L : ℕ → Set X, (∀ n, IsPartitionBetween (L n) (A n) (B n)) ∧ ⋂ n, L n = ∅ := by
  refine ⟨fun n ↦ (U n ∪ V n)ᶜ, fun n ↦ ?_, eq_empty_iff_forall_notMem.mpr ?_⟩
  · obtain ⟨hu, hv, hd, ha, hb⟩ := ho n
    exact ⟨(hu.union hv).isClosed_compl, _, _, hu, hv, hd, ha, hb, (compl_compl _).symm⟩
  · intro x hx
    obtain ⟨n, hn⟩ := hc x
    exact mem_iInter.mp hx n hn

private theorem strip [DiscreteTopology X] (U : X → Set Y) (h : ∀ x, IsOpen (U x)) :
    IsOpen {p : X × Y | p.2 ∈ U p.1} := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro ⟨x, y⟩ hy
  refine ⟨{x} ×ˢ U x, ?_, (isOpen_discrete _).prod (h x), rfl, hy⟩
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  obtain rfl : a = x := ha
  exact hb

/-- The product with a discrete space preserves weak infinite dimension. -/
theorem discrete_prod [DiscreteTopology X] [WeaklyInfiniteDimensionalSpace Y] :
    WeaklyInfiniteDimensionalSpace (X × Y) := by
  constructor
  intro A B h
  have hc (x : X) : Continuous (Prod.mk x : Y → X × Y) := continuous_const.prodMk continuous_id
  choose U V ho hcov using fun x ↦ split (fun n ↦ Prod.mk x ⁻¹' A n) (fun n ↦ Prod.mk x ⁻¹' B n)
    fun n ↦ ⟨(h n).1.preimage (hc x), (h n).2.1.preimage (hc x), (h n).2.2.preimage _⟩
  exact gather A B (fun n ↦ {p | p.2 ∈ U p.1 n}) (fun n ↦ {p | p.2 ∈ V p.1 n})
    (fun n ↦ ⟨strip _ fun x ↦ (ho x n).1, strip _ fun x ↦ (ho x n).2.1,
      disjoint_left.mpr fun {p} hx hy ↦ disjoint_left.mp (ho p.1 n).2.2.1 hx hy,
      fun p hx ↦ (ho p.1 n).2.2.2.1 hx, fun p hx ↦ (ho p.1 n).2.2.2.2 hx⟩)
    fun p ↦ hcov p.1 p.2

private theorem extend [CompletelyNormalSpace X] {S A B : Set X} (hs : IsClosed S)
    (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B) {P Q : Set S}
    (hp : IsOpen P) (hq : IsOpen Q) (hpq : Disjoint P Q)
    (hap : Subtype.val ⁻¹' A ⊆ P) (hbq : Subtype.val ⁻¹' B ⊆ Q) :
    ∃ U V : Set X, (IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ A ⊆ U ∧ B ⊆ V) ∧
      ∀ x ∈ P ∪ Q, x.val ∈ U ∪ V := by
  have aux (C D : Set X) (hc : IsClosed C) (hcd : Disjoint C D) (R T : Set S)
      (ht : IsOpen T) (hrt : Disjoint R T) (hcr : Subtype.val ⁻¹' C ⊆ R)
      (hdt : Subtype.val ⁻¹' D ⊆ T) :
      Disjoint (closure (C ∪ Subtype.val '' R)) (D ∪ Subtype.val '' T) := by
    rw [closure_union, hc.closure_eq, hs.isClosedEmbedding_subtypeVal.closure_image_eq]
    refine Disjoint.union_left (Disjoint.union_right hcd ?_) (Disjoint.union_right ?_ ?_)
    · apply disjoint_left.mpr
      rintro _ hx ⟨y, hy, rfl⟩
      exact disjoint_left.mp hrt (hcr (a := y) hx) hy
    · apply disjoint_left.mpr
      rintro _ ⟨y, hy, rfl⟩ hx
      exact disjoint_left.mp (hrt.closure_left ht) hy (hdt hx)
    exact Set.disjoint_image_of_injective Subtype.val_injective (hrt.closure_left ht)
  have sep : SeparatedNhds (A ∪ Subtype.val '' P) (B ∪ Subtype.val '' Q) :=
    separatedNhds_iff_disjoint.mpr (completely_normal (aux A B ha hd P Q hq hpq hap hbq)
      (aux B A hb hd.symm Q P hp hpq.symm hbq hap).symm)
  obtain ⟨U, V, hu, hv, au, bv, duv⟩ := sep
  refine ⟨U, V, ⟨hu, hv, duv, subset_union_left.trans au, subset_union_left.trans bv⟩, ?_⟩
  rintro x (hx | hx)
  · exact .inl (au (.inr (mem_image_of_mem _ hx)))
  · exact .inr (bv (.inr (mem_image_of_mem _ hx)))

/-- In a completely normal space, weak infinite dimension passes from a
countable closed cover to the whole space. -/
theorem of_closed_cover [CompletelyNormalSpace X] (D : ℕ → Set X) (hc : univ ⊆ ⋃ k, D k)
    (hd : ∀ k, IsClosed (D k)) (hw : ∀ k, WeaklyInfiniteDimensionalSpace (D k)) :
    WeaklyInfiniteDimensionalSpace X := by
  constructor
  intro A B h
  have step (k : ℕ) : ∃ U V : ℕ → Set X, (∀ n, IsOpen (U n) ∧ IsOpen (V n) ∧
      Disjoint (U n) (V n) ∧ A (Nat.pair k n) ⊆ U n ∧ B (Nat.pair k n) ⊆ V n) ∧
      ∀ x ∈ D k, ∃ n, x ∈ U n ∪ V n := by
    let f : D k → X := Subtype.val
    have hf : Continuous f := continuous_subtypeVal
    have := hw k
    obtain ⟨P, Q, ho, he⟩ := split (fun n ↦ f ⁻¹' A (Nat.pair k n))
      (fun n ↦ f ⁻¹' B (Nat.pair k n)) fun n ↦ ⟨(h _).1.preimage hf,
        (h _).2.1.preimage hf, (h _).2.2.preimage _⟩
    choose U V hu hcov using fun n ↦ extend (hd k) (h (Nat.pair k n)).1 (h _).2.1 (h _).2.2
      (ho n).1 (ho n).2.1 (ho n).2.2.1 (ho n).2.2.2.1 (ho n).2.2.2.2
    refine ⟨U, V, hu, fun x hx ↦ ?_⟩
    obtain ⟨n, hn⟩ := he ⟨x, hx⟩
    exact ⟨n, hcov n _ hn⟩
  choose U V ho he using step
  refine gather A B (fun m ↦ U m.unpair.1 m.unpair.2) (fun m ↦ V m.unpair.1 m.unpair.2) ?_ ?_
  · intro m
    simpa only [Nat.pair_unpair] using ho m.unpair.1 m.unpair.2
  intro x
  obtain ⟨k, hx⟩ := mem_iUnion.mp (hc (mem_univ x))
  obtain ⟨n, hn⟩ := he k x hx
  exact ⟨Nat.pair k n, by simpa only [Nat.unpair_pair] using hn⟩

end WeaklyInfiniteDimensionalSpace

/-- Every CW-complex is weakly infinite-dimensional. -/
theorem CWComplexes.weaklyInfiniteDimensional [h : CWComplexSpace X] :
    WeaklyInfiniteDimensionalSpace X := by
  have : T2Space X := h.t2
  have : PerfectlyNormalSpace X := CWComplexes.cw_perfectlyNormal
  obtain ⟨cw⟩ := h.cw
  let : Topology.CWComplex (univ : Set X) := cw
  obtain ⟨D, hd, he⟩ := CWComplexes.closed_layer_cover (X := X)
  apply WeaklyInfiniteDimensionalSpace.of_closed_cover D hd (fun k ↦ (he k).1)
  intro k
  obtain ⟨_, n, K, _, t, ht, ⟨e⟩⟩ := he k
  have : EuclideanEmbeddable K := ⟨Fin n, inferInstance, _, IsEmbedding.subtypeVal⟩
  have : CountableDimensionalSpace K := EuclideanEmbeddable.countableDimensional
  have : WeaklyInfiniteDimensionalSpace K :=
    PolishSpaces.countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
  exact (Homeomorph.weaklyInfiniteDimensionalSpace_iff e).mp
    WeaklyInfiniteDimensionalSpace.discrete_prod

end TopologyByExample

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.ManifoldDimension
section _Consolidated_016

/-!
# Euclidean embeddings and finite covering dimension

Separate the rationality patterns of the coordinates in a Euclidean
embedding. In a second-countable manifold these patterns can be
combined across countably many charts by the closed sum theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

open PolishSpaces

namespace EuclideanEmbeddable

variable {X : Type*} [TopologicalSpace X]

private def coordinate : Bool → Set ℝ
  | true => range ((↑) : ℚ → ℝ)
  | false => (range ((↑) : ℚ → ℝ))ᶜ

private theorem coord_zero (b) : ZeroDimensionalSpace (coordinate b) := by
  apply zeroDimensional_of_embedding_real_dense_compl IsEmbedding.subtypeVal
  rw [Subtype.range_coe]
  cases b with
  | false => rw [coordinate, compl_compl]; exact Rat.denseRange_cast
  | true => exact dense_irrational

/-- The rationality patterns in a product of real lines give a cover
by zero-dimensional subspaces. -/
theorem patterns {ι : Type} {f : X → ι → ℝ} (hf : IsEmbedding f) :
    ∃ A : (ι → Bool) → Set X, (⋃ i, A i) = univ ∧ ∀ i, ZeroDimensionalSpace (A i) := by
  classical
  let A (p : ι → Bool) := {x | ∀ i, f x i ∈ coordinate (p i)}
  refine ⟨A, eq_univ_of_forall fun x ↦ ?_, fun p ↦ ?_⟩
  · choose p hp using fun i ↦ (show ∃ b, f x i ∈ coordinate b by
      by_cases h : f x i ∈ coordinate true
      · exact ⟨true, h⟩
      exact ⟨false, h⟩)
    exact mem_iUnion.mpr ⟨p, hp⟩
  have : ∀ i, ZeroDimensionalSpace (coordinate (p i)) := fun i ↦ coord_zero _
  have : ZeroDimensionalSpace (∀ i, coordinate (p i)) :=
    OpenProblems.Solutions.ClopenTranslationSwap.zeroDimensionalSpace_pi
  let g : A p → ∀ i, coordinate (p i) := fun x i ↦ ⟨f x.val i, x.property i⟩
  have hg : IsInducing g := (IsInducing.piMap (fun i ↦
    IsInducing.subtypeVal (t := coordinate (p i)))).of_comp_iff.mp
      (hf.toIsInducing.comp IsInducing.subtypeVal)
  exact zeroDimensionalSpace_of_isInducing hg

/-- Subspaces of Euclidean spaces have finite covering dimension. -/
theorem finite_dimensional [h : EuclideanEmbeddable X] : FiniteDimensionalSpace X := by
  obtain ⟨ι, hi, f, hf⟩ := h.out
  apply (Homeomorph.finiteDimensionalSpace_iff hf.toHomeomorph).mpr
  have : Fintype ι := Fintype.ofFinite _
  obtain ⟨A, ha, hz⟩ := patterns (f := (Subtype.val : range f → ι → ℝ))
    IsEmbedding.subtypeVal
  exact finiteDimensional_of_finite_zero_cover A ha hz

/-- For a countable open cover with the same layers on each member,
assign every point to its first covering set and combine corresponding layers. -/
theorem combine {Y : Type*} [MetricSpace Y] [SecondCountableTopology Y]
    {J : Type} (U : ℕ → Set Y) (ho : ∀ i, IsOpen (U i)) (hc : ∀ y, ∃ i, y ∈ U i)
    (A : ∀ i, J → Set (U i)) (ha : ∀ i, (⋃ j, A i j) = univ)
    (hz : ∀ i j, ZeroDimensionalSpace (A i j)) :
    ∃ D : J → Set Y, (⋃ i, D i) = univ ∧ ∀ i, ZeroDimensionalSpace (D i) := by
  classical
  let w (y : Y) := Nat.find (hc y)
  have hw (y) : y ∈ U (w y) := Nat.find_spec (hc y)
  let D (j : J) := {y | (⟨y, hw y⟩ : U (w y)) ∈ A (w y) j}
  refine ⟨D, eq_univ_of_forall fun y ↦ ?_, fun j ↦ ?_⟩
  · obtain ⟨j, hj⟩ := mem_iUnion.mp
      (show (⟨y, hw y⟩ : U (w y)) ∈ ⋃ j, A (w y) j by rw [ha]; trivial)
    exact mem_iUnion.mpr ⟨j, hj⟩
  choose F hF hf hcov _ using fun i ↦ (ho i).exists_iUnion_isClosed
  let B (i k : ℕ) := F i k \ ⋃ n < i, U n
  let C (n : ℕ) := (Subtype.val : D j → Y) ⁻¹' B n.unpair.1 n.unpair.2
  have first (y : Y) (i k) (hy : y ∈ B i k) : w y = i :=
    (Nat.find_eq_iff (hc y)).mpr ⟨hf i k hy.1, fun n hn h ↦ hy.2 (mem_iUnion₂.mpr ⟨n, hn, h⟩)⟩
  refine zeroDimensionalSpace_of_countable_isClosed_union C (fun n ↦ ?_) ?_ fun n ↦ ?_
  · exact ((hF _ _).sdiff (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho i)).preimage
      continuous_subtypeVal
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨k, hk⟩ := mem_iUnion.mp (show y.val ∈ ⋃ k, F (w y.val) k by rw [hcov]; exact hw _)
    refine mem_iUnion.mpr ⟨Nat.pair (w y.val) k, ?_⟩
    simp only [C, Nat.unpair_pair, mem_preimage]
    refine ⟨hk, fun h ↦ ?_⟩
    obtain ⟨i, hi, hy⟩ := mem_iUnion₂.mp h
    exact Nat.find_min (hc y.val) hi hy
  let i := n.unpair.1
  have hmem (y : C n) : ∃ h : y.val.val ∈ U i, (⟨y.val.val, h⟩ : U i) ∈ A i j := by
    have he : w y.val.val = i := first _ _ n.unpair.2 y.property
    rw [← he]
    exact ⟨hw _, y.val.property⟩
  let f : C n → A i j := fun y ↦ ⟨⟨y.val.val, (hmem y).choose⟩, (hmem y).choose_spec⟩
  have hg : IsInducing ((Subtype.val : U i → Y) ∘ (Subtype.val : A i j → U i)) :=
    IsInducing.subtypeVal.comp IsInducing.subtypeVal
  have : ZeroDimensionalSpace (A i j) := hz i j
  have he : IsInducing ((Subtype.val : D j → Y) ∘ (Subtype.val : C n → D j)) :=
    IsInducing.subtypeVal.comp IsInducing.subtypeVal
  exact zeroDimensionalSpace_of_isInducing ((hg.of_comp_iff (f := f)).mp he)

private theorem thicken [CompletelyNormalSpace X] {S : Set X} {P : Set S}
    (hp : IsClopen P) : ∃ O : Set X, IsOpen O ∧ (∀ y ∈ P, y.val ∈ O) ∧
      ∀ y : S, y.val ∈ closure O → y ∈ P := by
  have hd : SeparatedNhds (Subtype.val '' P) (Subtype.val '' Pᶜ) := by
    rw [separatedNhds_iff_disjoint]
    apply completely_normal
    · refine disjoint_left.mpr ?_
      rintro _ hx ⟨y, hy, rfl⟩
      exact hy (hp.1.closure_eq ▸ closure_subtype.mpr hx)
    refine disjoint_left.mpr ?_
    rintro _ ⟨x, hx, rfl⟩ hy
    exact (show x ∈ Pᶜ from hp.compl.1.closure_eq ▸ closure_subtype.mpr hy) hx
  obtain ⟨O, V, ho, hv, hs, ht, hd⟩ := hd
  refine ⟨O, ho, fun y hy ↦ hs (mem_image_of_mem _ hy), fun y hy ↦ ?_⟩
  by_contra hn
  obtain ⟨x, hv, ho⟩ := mem_closure_iff.mp hy V hv (ht (mem_image_of_mem _ hn))
  exact disjoint_left.mp hd ho hv

/-- Near a zero-dimensional subspace of a regular second-countable space, any
countable open cover admits a disjoint open refinement covering the subspace. -/
theorem disjoint_cover [RegularSpace X] [SecondCountableTopology X] (S : Set X)
    [ZeroDimensionalSpace S] (U : ℕ → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ G : ℕ → Set X, (∀ i, IsOpen (G i)) ∧ (∀ i, ∃ j, G i ⊆ U j) ∧
      (∀ i j, i ≠ j → Disjoint (G i) (G j)) ∧ S ⊆ ⋃ i, G i := by
  classical
  rcases isEmpty_or_nonempty S with hs | hs
  · exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun _ ↦ ⟨0, empty_subset _⟩, by simp,
      fun x hx ↦ isEmptyElim (⟨x, hx⟩ : S)⟩
  choose j hj using fun x : S ↦ hc x.val
  choose P hp hx ht using fun x : S ↦
    exists_isClopen_mem_of_isOpen ((ho (j x)).preimage continuous_subtypeVal) (x := x) (hj x)
  obtain ⟨f, hf⟩ := isLindelof_univ.indexed_countable_subcover P (fun x ↦ (hp x).2)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  choose O hO hs hv using fun i ↦ thicken (hp (f i))
  let G (i : ℕ) := (O i ∩ U (j (f i))) \ ⋃ k < i, closure (O k)
  have hd (i k : ℕ) (hik : i < k) : Disjoint (G i) (G k) :=
    disjoint_left.mpr fun _ hi hk ↦ hk.2 (mem_iUnion₂.mpr ⟨i, hik, subset_closure hi.1.1⟩)
  refine ⟨G, fun i ↦ ?_, fun i ↦ ⟨j (f i), sdiff_subset.trans inter_subset_right⟩, ?_, ?_⟩
  · exact ((hO i).inter (ho _)).sdiff ((finite_Iio i).isClosed_biUnion
      (fun _ _ ↦ isClosed_closure))
  · intro i k h
    exact (lt_or_gt_of_ne h).elim (hd i k) (fun e ↦ (hd k i e).symm)
  intro x h
  let y : S := ⟨x, h⟩
  have he : ∃ i, y ∈ P (f i) := mem_iUnion.mp (hf (mem_univ y))
  let i := Nat.find he
  have hi : y ∈ P (f i) := Nat.find_spec he
  refine mem_iUnion.mpr ⟨i, ⟨hs i _ hi, ht _ hi⟩, fun h ↦ ?_⟩
  obtain ⟨k, hk, hy⟩ := mem_iUnion₂.mp h
  exact Nat.find_min he hk (hv k y hy)

/-- A disjoint open union of countably many subspaces of the same Euclidean
space embeds with one additional real coordinate. -/
theorem disjoint_union {ι : Type} [Finite ι] (G : ℕ → Set X) (ho : ∀ i, IsOpen (G i))
    (hd : ∀ i j, i ≠ j → Disjoint (G i) (G j)) (f : ∀ i, G i → ι → ℝ)
    (hf : ∀ i, IsEmbedding (f i)) : EuclideanEmbeddable (⋃ i, G i) := by
  let e : (⋃ i, G i) ≃ₜ Σ i, G i :=
    _root_.Homeomorph.Set.iUnion fun i ↦ ⟨G i, (ho i).mem_nhdsSet.mpr Subset.rfl,
      fun j h ↦ hd i j h.symm⟩
  have he : IsEmbedding (Sigma.map id f : (Σ i, G i) → Σ _ : ℕ, ι → ℝ) :=
    (isEmbedding_sigmaMap Function.injective_id).mpr hf
  let h : (Σ _ : ℕ, ι → ℝ) ≃ₜ ℕ × (ι → ℝ) :=
    { Equiv.sigmaEquivProd ℕ (ι → ℝ) with
      continuous_toFun := continuous_sigma fun _ ↦ continuous_const.prodMk continuous_id
      continuous_invFun := by
        rw [continuous_prod_of_discrete_left]
        exact fun i ↦ continuous_sigmaMk (σ := fun _ : ℕ ↦ ι → ℝ) (i := i) }
  have : EmbeddableInRealLine ℕ := zeroDimensional_secondCountable_t1_embeddableInRealLine
  exact of_embedding (h.isEmbedding.comp (he.comp e.isEmbedding))
    (.prod of_real_line ⟨ι, inferInstance, id, IsEmbedding.id⟩)

/-- A finite open cover by Euclidean subspaces of a normal Hausdorff space
gives a single Euclidean embedding. -/
theorem finite_open_cover [NormalSpace X] [T1Space X] {I : Type} [Finite I]
    (U : I → Set X) (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ)
    (he : ∀ i, EuclideanEmbeddable (U i)) : EuclideanEmbeddable X := by
  classical
  obtain ⟨V, hv, hv', hs⟩ := exists_iUnion_eq_closure_subset ho (fun _ ↦ toFinite _) hc
  obtain ⟨K, hk, hk', ht⟩ := exists_iUnion_eq_closed_subset hv' (fun _ ↦ toFinite _) hv
  choose a ha hb _ using fun i ↦ exists_continuous_zero_one_of_isClosed
    (hv' i).isClosed_compl (hk' i) (disjoint_compl_left.mono_right (ht i))
  choose J hJ f hf using fun i ↦ (of_embedding (IsEmbedding.inclusion (hs i)) (he i)).out
  choose g hg using fun i ↦ ContinuousMap.exists_extension'
    (isClosed_closure (s := V i)).isClosedEmbedding_subtypeVal ⟨f i, (hf i).continuous⟩
  let L := I ⊕ Σ i, J i
  let F (x : X) : L → ℝ
    | .inl i => a i x
    | .inr ⟨i, k⟩ => g i x k
  have cont : Continuous F := by
    apply continuous_pi
    rintro (i | ⟨i, k⟩)
    · exact (a i).continuous
    exact (continuous_apply k).comp (g i).continuous
  have hind : IsInducing F := by
    rw [isInducing_iff]
    refine le_antisymm cont.le_induced ?_
    intro O hO
    apply (@isOpen_iff_forall_mem_open X (induced F inferInstance) O).mpr
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, K i by rw [hk]; trivial)
    obtain ⟨W, hw, heq⟩ := (hf i).isInducing.isOpen_iff.mp
      (hO.preimage (continuous_subtypeVal (p := fun y ↦ y ∈ closure (V i))))
    let B (z : L → ℝ) (k : J i) := z (.inr ⟨i, k⟩)
    let Q := {z : L → ℝ | z (.inl i) ≠ 0} ∩ B ⁻¹' W
    have hQ : IsOpen Q := (isOpen_ne_fun (continuous_apply _) continuous_const).inter
      (hw.preimage (continuous_pi fun k ↦ continuous_apply _))
    have iff (y : X) (hy : y ∈ closure (V i)) : B (F y) ∈ W ↔ y ∈ O := by
      have he : B (F y) = f i ⟨y, hy⟩ := congrFun (hg i) ⟨y, hy⟩
      rw [he]
      exact Set.ext_iff.mp heq ⟨y, hy⟩
    refine ⟨F ⁻¹' Q, fun y hy ↦ ?_, isOpen_induced_iff.mpr ⟨_, hQ, rfl⟩,
      fun h ↦ one_ne_zero ((show a i x = 1 from hb i hi).symm.trans h),
      (iff x (subset_closure (ht i hi))).mpr hx⟩
    have hy' : y ∈ V i := by_contra fun h ↦ hy.1 (ha i h)
    exact (iff y (subset_closure hy')).mp hy.2
  exact ⟨L, inferInstance, F, hind, hind.injective⟩

/-- A second-countable metric space covered by countably many open sets
embedding in the same Euclidean space itself embeds in a Euclidean space. -/
theorem countable_cover {Y : Type*} [MetricSpace Y] [SecondCountableTopology Y]
    {ι : Type} [Finite ι] (U : ℕ → Set Y) (ho : ∀ i, IsOpen (U i)) (hc : ∀ y, ∃ i, y ∈ U i)
    (f : ∀ i, U i → ι → ℝ) (hf : ∀ i, IsEmbedding (f i)) :
    EuclideanEmbeddable Y := by
  classical
  choose A ha hz using fun i ↦ patterns (hf i)
  obtain ⟨D, hd, hz⟩ := combine U ho hc A ha hz
  choose G hg hs hdis hcov using fun j ↦ disjoint_cover (D j) U ho hc
  refine finite_open_cover (fun j ↦ ⋃ i, G j i) (fun j ↦ isOpen_iUnion (hg j))
    (eq_univ_of_forall fun x ↦ ?_) fun j ↦ ?_
  · obtain ⟨j, hj⟩ := mem_iUnion.mp (show x ∈ ⋃ j, D j by rw [hd]; trivial)
    exact mem_iUnion.mpr ⟨j, hcov j hj⟩
  choose k hk using hs j
  exact disjoint_union (G j) (hg j) (hdis j)
    (fun i ↦ f (k i) ∘ inclusion (hk i))
    (fun i ↦ (hf (k i)).comp (IsEmbedding.inclusion (hk i)))

private theorem charts [T3Space X] [SecondCountableTopology X] {M : Type}
    [TopologicalSpace M] (h : ∀ x : X, LocalModels.At x M) (he : EuclideanEmbeddable M) :
    EuclideanEmbeddable X := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he =>
    exact ⟨Unit, inferInstance, fun _ _ ↦ 0, .of_subsingleton _⟩
  | inr hn =>
    have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
    let := metrizableSpaceMetric X
    obtain ⟨ι, hi, f, hf⟩ := he.out
    choose e he using (show ∀ x : X, ∃ e : OpenPartialHomeomorph X M, x ∈ e.source from h)
    obtain ⟨g, hg⟩ := isLindelof_univ.indexed_countable_subcover (fun x ↦ (e x).source)
      (fun x ↦ (e x).open_source) (fun x _ ↦ mem_iUnion.mpr ⟨x, he x⟩)
    let u (i : ℕ) := e (g i)
    exact countable_cover (fun i ↦ (u i).source) (fun i ↦ (u i).open_source)
      (fun x ↦ mem_iUnion.mp (hg (mem_univ x)))
      (fun i ↦ f ∘ Subtype.val ∘ (u i).toHomeomorphSourceTarget)
      (fun i ↦ hf.comp (IsEmbedding.subtypeVal.comp (u i).toHomeomorphSourceTarget.isEmbedding))

/-- A topological manifold with boundary embeds in a finite-dimensional
Euclidean space. -/
theorem manifold (h : LocalModels.Manifold true X) : EuclideanEmbeddable X := by
  unfold LocalModels.Manifold at h
  obtain ⟨hf, ht, hc⟩ := h
  have : LocallyCompactSpace X := LocalModels.compact_of_half hf.variable
  obtain ⟨n, hn⟩ := hf.out
  have hp (k) : EuclideanEmbeddable (Fin k → ℝ) := ⟨Fin k, inferInstance, id, IsEmbedding.id⟩
  cases n with
  | zero => exact charts hn (hp 0)
  | succ k =>
    exact charts (M := (Fin k → ℝ) × Ici (0 : ℝ)) hn
      (.prod (hp k) (.of_embedding IsEmbedding.subtypeVal .real))

end EuclideanEmbeddable

end TopologyByExample

end

end _Consolidated_016
