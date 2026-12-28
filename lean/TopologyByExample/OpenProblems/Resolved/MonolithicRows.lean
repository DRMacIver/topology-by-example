/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.Consolidated.TbeOp0838
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Tactic.Choose

/-!
# A cube subspace with discrete initial segments and separable small projections

Take κ to be the third successor of the continuum. A column (a,b)
picks out just b among the rows up to a. Beyond a, its values are
free. Every set of at most ℵ₁ columns is therefore eventually free.

We arrange that each such projection has a countable dense sample
among the rows. Three successive reductions of bounded sets to the
preceding cardinal suffice to inject the given columns into a set of
size continuum. There are only κ possible reduction maps, so we can
repeat the samples for every map cofinally often.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Order Topology TopologicalSpace
open Cardinal hiding univ
open TopologyByExample.OpenProblems.Solutions.TbeOp0838

namespace TopologyByExample.OpenProblems.Resolved.MonolithicCube

/-- The first coordinate is the cutoff and the second is the marked row. -/
public abbrev Label := Index × Index

private theorem shrink {μ : Cardinal.{0}} [Large (succ μ)] (hμ : ℵ₁ ≤ μ) :
    ∃ g : Ix (succ μ) → Ix (succ μ) → Ix μ, ∀ S : Set (Ix (succ μ)), #S ≤ ℵ₁ →
      ∃ a, InjOn (g a) S := by
  classical
  have hn : Nonempty (Ix μ) := nonempty_ord_toType
    (aleph0_pos.trans (aleph0_lt_aleph_one.trans_le hμ)).ne'
  let g (a x : Ix (succ μ)) := if hx : x < a then code a ⟨x, hx⟩ else Classical.choice hn
  refine ⟨g, fun S hs ↦ ?_⟩
  obtain ⟨a, ha⟩ := gt_small (hs.trans_lt (hμ.trans_lt (lt_succ _)))
  refine ⟨a, fun x hx y hy h ↦ ?_⟩
  simp only [g, dite_eq_left (ha x hx), dite_eq_left (ha y hy)] at h
  exact congrArg Subtype.val ((code a).injective h)

private abbrev Maps := Index × Ix M × Ix K

private theorem projections :
    ∃ g : Maps → Label → Ix 𝔠, ∀ S : Set Label, #S ≤ ℵ₁ → ∃ a, InjOn (g a) S := by
  obtain ⟨e⟩ : Nonempty (Label ↪ Index) := by
    apply (le_def _ _).mp
    simp only [Label, Index, mk_prod, lift_id, mk_ix, mul_eq_self large_L.le, le_refl]
  obtain ⟨f, hf⟩ := shrink (μ := M) (aleph_one_le_iff.mpr large_M)
  obtain ⟨g, hg⟩ := shrink (μ := K) (aleph_one_le_iff.mpr large_K)
  obtain ⟨h, hh⟩ := shrink (μ := 𝔠) (aleph_one_le_iff.mpr aleph0_lt_continuum)
  refine ⟨fun a x ↦ h a.2.2 (g a.2.1 (f a.1 (e x))), fun S hs ↦ ?_⟩
  have h1 : #(e '' S) ≤ ℵ₁ := mk_image_le.trans hs
  obtain ⟨i, hi⟩ := hf _ h1
  have h2 : #(f i '' (e '' S)) ≤ ℵ₁ := mk_image_le.trans h1
  obtain ⟨j, hj⟩ := hg _ h2
  obtain ⟨k, hk⟩ := hh (g j '' (f i '' (e '' S))) (mk_image_le.trans h2)
  refine ⟨(i, j, k), fun x hx y hy he ↦ ?_⟩
  have step (x) (hx : x ∈ S) := mem_image_of_mem (f i) (mem_image_of_mem e hx)
  exact e.injective (hi (mem_image_of_mem e hx) (mem_image_of_mem e hy) (hj (step x hx)
    (step y hy) (hk (mem_image_of_mem (g j) (step x hx)) (mem_image_of_mem (g j) (step y hy)) he)))

private theorem schedule :
    ∃ f : Index → Maps × ℕ, ∀ p b, ∃ x, b ≤ x ∧ f x = p := by
  have hK : K ≤ M := le_succ _
  have hM : M ≤ L := le_succ _
  have hmaps : L * (M * K) ≤ L := by
    exact mul_le_of_le large_L.le le_rfl (mul_le_of_le large_L.le hM (hK.trans hM))
  obtain ⟨e⟩ : Nonempty ((Index × Maps × ℕ) ↪ Index) := by
    apply (le_def _ _).mp
    simp only [mk_prod, lift_id, mk_nat, Index, mk_ix]
    exact mul_le_of_le large_L.le le_rfl (mul_le_of_le large_L.le hmaps large_L.le)
  let f (x : Index) := (Function.invFun e x).2
  have h (x p) : f (e (x, p)) = p := by
    dsimp only [f]
    rw [Function.leftInverse_invFun e.injective (x, p)]
  refine ⟨f, fun p b ↦ ?_⟩
  by_contra! hn
  have low (x : Index) : e (x, p) < b := lt_of_not_ge fun he ↦ hn _ he (h x p)
  let j (x : Index) : Iio b := ⟨e (x, p), low x⟩
  have hj : Function.Injective j := by
    intro x y hxy
    have he : e (x, p) = e (y, p) := congrArg Subtype.val hxy
    exact (Prod.mk.inj (e.injective he)).1
  exact (mk_Iio_ix_lt b).not_ge ((mk_ix L).symm.le.trans (mk_le_of_injective hj))

/-- Discrete markers coexist with dense samples in all projections of
size at most ℵ₁. -/
public theorem rows :
    ∃ r : Index → Label → Bool,
      (∀ a b x, x ≤ a → (r x (a, b) = true ↔ x = b)) ∧
      ∀ S : Set Label, #S ≤ ℵ₁ →
        ∃ D : Set Index, D.Countable ∧ Dense ((fun x (a : S) ↦ r x a.val) '' D) := by
  classical
  obtain ⟨e⟩ : Nonempty (Ix 𝔠 ↪ (ℕ → Bool)) := by
    apply (le_def _ _).mp
    simp only [mk_ix, mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0, le_refl]
  have : SeparableSpace (Ix 𝔠 → Bool) :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨d, hd⟩ := exists_dense_seq (Ix 𝔠 → Bool)
  obtain ⟨g, hg⟩ := projections
  obtain ⟨f, hf⟩ := schedule
  let r (x : Index) (l : Label) :=
    if x ≤ l.1 then decide (x = l.2) else d (f x).2 (g (f x).1 l)
  refine ⟨r, fun a b x hx ↦ by simp only [r, ite_eq_left hx, decide_eq_true_eq], fun S hs ↦ ?_⟩
  obtain ⟨i, hi⟩ := hg S hs
  have hL : ℵ₁ < L := (aleph_one_le_iff.mpr large_M).trans_lt (lt_succ _)
  obtain ⟨b, hb⟩ := gt_small (S := Prod.fst '' S) ((mk_image_le.trans hs).trans_lt hL)
  choose s hsb hsf using fun n ↦ hf (i, n) b
  let j (a : S) := g i a.val
  have hj : Function.Injective j := fun a c he ↦ Subtype.ext (hi a.property c.property he)
  let π (z : Ix 𝔠 → Bool) (a : S) := z (j a)
  have hc : Continuous π := continuous_pi fun a ↦ continuous_apply (j a)
  have hπ : Function.Surjective π := fun y ↦
    ⟨Function.extend j y (fun _ ↦ false), funext fun a ↦ hj.extend_apply _ _ a⟩
  have hden : Dense (range (π ∘ d)) := hπ.denseRange.comp hd hc
  refine ⟨range s, countable_range _, hden.mono ?_⟩
  rintro _ ⟨n, rfl⟩
  refine ⟨s n, mem_range_self _, funext fun a ↦ ?_⟩
  have hlt := (hb _ (mem_image_of_mem Prod.fst a.property)).trans_le (hsb n)
  simp only [r, ite_eq_right hlt.not_ge, hsf n, Function.comp_apply, π, j]

end TopologyByExample.OpenProblems.Resolved.MonolithicCube
