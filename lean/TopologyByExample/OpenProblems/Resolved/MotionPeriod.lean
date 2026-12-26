/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.Motion
public import TopologyByExample.OpenProblems.Resolved.TorsionAction
import Mathlib.RingTheory.IntegralClosure.IsIntegral.Basic
import Mathlib.RingTheory.Finiteness.Cardinality
import Mathlib.Tactic.Abel

/-!
# Periodicity of the affine motions

Over the algebraic closure of the field with three elements any one motion
uses only finitely many displacements on the affine basis. Their coordinates
generate a finite subalgebra, and their span over it is finite and invariant
under the linear part. All iterates on the affine basis can therefore be
described by maps from this finite set to itself.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set
open TopologyByExample.OpenProblems.Resolved.TorsionAction

namespace TopologyByExample.OpenProblems.Resolved.Motion

variable {I : Type} {p : Filter I}

public theorem expansion {K : Type} [Field K] (x : V I K) :
    x = ∑ i ∈ x.support, x i • basis K i := by
  simpa only [basis, Finsupp.smul_single, smul_eq_mul, mul_one] using
    (show x = ∑ i ∈ x.support, Finsupp.single i (x i) from x.sum_single.symm)

public theorem determined {K : Type} [Field K] {g h : actionOn p K}
    (h0 : g • (0 : V I K) = h • (0 : V I K))
    (hd : ∀ i, delta g (basis K i) = delta h (basis K i)) : g = h := by
  apply faithful
  intro x
  have he : delta g x = delta h x := by
    rw [expansion x, map_sum, map_sum]
    exact Finset.sum_congr rfl fun i _ ↦ by rw [map_smul, map_smul, hd]
  rw [motion, motion h, h0, he]

private theorem finite_invariant (g : actionOn p F) :
    ∃ A : Set (V I F), A.Finite ∧ (g • (0 : V I F) ∈ A) ∧
      (∀ i, delta g (basis F i) ∈ A) ∧
      (∀ x ∈ A, ∀ y ∈ A, x + y ∈ A) ∧
      (0 : V I F) ∈ A ∧ ∀ x ∈ A, g.val.linear x ∈ A := by
  classical
  let B := insert (g • (0 : V I F)) (range fun i ↦ delta g (basis F i))
  have hb : B.Finite := (delta_finite g).insert _
  let s := ⋃ x : V I F, ⋃ _ : x ∈ B, x '' (x.support : Set I)
  have hs : s.Finite := hb.biUnion fun x _ ↦ x.support.finite_toSet.image _
  let R := Algebra.adjoin (ZMod 3) (hs.toFinset : Set F)
  have : Module.Finite (ZMod 3) R := by
    have hint : ∀ x ∈ hs.toFinset, IsIntegral (ZMod 3) x := fun x _ ↦
      (Algebra.IsAlgebraic.isAlgebraic (R := ZMod 3) x).isIntegral
    have : IsNoetherian (ZMod 3) R := isNoetherian_adjoin_finset hs.toFinset hint
    exact Module.IsNoetherian.finite (ZMod 3) R
  have : Finite R := Module.finite_of_finite (ZMod 3)
  let W := Submodule.span R B
  have : Module.Finite R W := Module.Finite.span_of_finite R hb
  have : Finite W := Module.finite_of_finite R
  have hv (i : I) : delta g (basis F i) ∈ W :=
    Submodule.subset_span (mem_insert_of_mem _ (mem_range_self i))
  refine ⟨W, Set.toFinite _, Submodule.subset_span (mem_insert _ _), hv,
    fun _ hx _ hy ↦ W.add_mem hx hy, W.zero_mem, fun x hx ↦ ?_⟩
  change x ∈ Submodule.span R B at hx
  induction hx using Submodule.span_induction with
  | mem y hy =>
    have h : delta g y ∈ W := by
      rw [expansion y, map_sum]
      refine W.sum_mem fun i hi ↦ ?_
      have hR : y i ∈ R := Algebra.subset_adjoin
        (hs.mem_toFinset.mpr (mem_biUnion hy (mem_image_of_mem y hi)))
      rw [map_smul]
      exact W.smul_mem (⟨y i, hR⟩ : R) (hv i)
    rw [delta_apply] at h
    have he := W.add_mem h (Submodule.subset_span hy)
    rw [sub_add_cancel] at he
    exact he
  | zero => simp
  | add x y _ _ hx hy => rw [map_add]; exact W.add_mem hx hy
  | smul a x _ hx =>
    change g.val.linear (a.val • x) ∈ W
    rw [map_smul]
    exact W.smul_mem a hx

private theorem period_of_eq {G : Type} [Group G] {g : G} {m n : ℕ} (hlt : m < n)
    (h : g ^ m = g ^ n) : ∃ k : ℕ, 0 < k ∧ g ^ k = 1 := by
  refine ⟨n - m, Nat.sub_pos_of_lt hlt, mul_left_cancel (a := g ^ m) ?_⟩
  rw [← pow_add, Nat.add_sub_of_le hlt.le, mul_one, h]

/-- Every motion is periodic, including those moving infinitely many basis vectors. -/
public theorem period (g : actionOn p F) : ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := by
  classical
  obtain ⟨A, hf, h0, hd, ha, hz, hl⟩ := finite_invariant g
  have : Finite A := hf.to_subtype
  let s : ℕ → A → A := Nat.rec (motive := fun _ ↦ A → A) (fun _ ↦ ⟨0, hz⟩)
    (fun _ f x ↦ ⟨x.val + g.val.linear (f x).val, ha _ x.property _ (hl _ (f x).property)⟩)
  have origin (n : ℕ) : (g ^ n) • (0 : V I F) = (s n ⟨_, h0⟩).val := by
    induction n with
    | zero => rw [pow_zero, one_smul]; rfl
    | succ n ih =>
      rw [pow_succ', mul_smul, ih]
      let x := (s n ⟨_, h0⟩).val
      change g.val x = g.val 0 + g.val.linear x
      have h : g.val (x + 0) = g.val.linear x + g.val 0 := g.val.map_vadd 0 x
      rwa [add_zero, add_comm] at h
  have image (n : ℕ) (i : I) : delta (g ^ n) (basis F i) = (s n ⟨_, hd i⟩).val := by
    induction n with
    | zero =>
      rw [pow_zero, delta_apply]
      exact sub_self _
    | succ n ih =>
      rw [pow_succ']
      let e := basis F i
      change g.val.linear ((g ^ n).val.linear e) - e =
        (g.val.linear e - e) + g.val.linear (s n ⟨_, hd i⟩).val
      rw [← ih, delta_apply, map_sub]
      unfold e
      abel
  obtain ⟨m, n, hmn, he⟩ := Finite.exists_ne_map_eq_of_infinite s
  have eq : g ^ m = g ^ n := by
    refine determined ?_ (fun i ↦ ?_)
    · rw [origin, origin, he]
    · rw [image, image, he]
  rcases lt_or_gt_of_ne hmn with hlt | hlt
  · exact period_of_eq hlt eq
  · exact period_of_eq hlt eq.symm

end TopologyByExample.OpenProblems.Resolved.Motion
