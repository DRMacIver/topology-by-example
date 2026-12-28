/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.PathFamilies

/-!
# Extending homotopy division over one closed set

For a multiplication with a strict left unit, division up to homotopy
extends over any closed piece on which the left factor is homotopic to
that unit. Transport the proposed solution back to the unit, extend the
paths there and transport forward, reversing the prescribed deformation
on the previous domain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

open scoped unitInterval

variable {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]

/-- A solution of the division problem up to homotopy on a set of parameters. -/
structure Division (μ : C(X × X, X)) (y z : Z → X) (A : Set Z)
    (d : Z → X) (H : I × Z → X) : Prop where
  /-- Continuous choice of divisor. -/
  divisor : ContinuousOn d A
  /-- Continuous witnesses to the homotopy condition. -/
  paths : ContinuousOn H (univ ×ˢ A)
  /-- Each witness starts at the product. -/
  start : ∀ b ∈ A, H (0, b) = μ (y b, d b)
  /-- Each witness ends at the prescribed value. -/
  finish : ∀ b ∈ A, H (1, b) = z b

variable {μ : C(X × X, X)} {y z d : Z → X} {A B : Set Z} {H p : I × Z → X} {e : X}

/-- Restrict homotopy division to a smaller set. -/
theorem Division.mono (h : Division μ y z A d H) (hB : B ⊆ A) : Division μ y z B d H :=
  ⟨h.divisor.mono hB, h.paths.mono (prod_mono_right hB),
    fun x hx ↦ h.start x (hB hx), fun x hx ↦ h.finish x (hB hx)⟩

variable [CompactSpace Z] [T2Space Z]

private theorem Division.initial_square (h : Division μ y z A d H)
    (hX : CompactANE X) (ha : IsClosed A) (hz : Continuous z)
    (hp : ContinuousOn p (univ ×ˢ A)) (hp₁ : ∀ b ∈ A, p (1, b) = y b) :
    ∃ S : I × I × Z → X, ContinuousOn S (univ ×ˢ univ ×ˢ A) ∧
      (∀ u : I, ∀ b ∈ A, S (u, 0, b) = μ (p (u, b), d b)) ∧
      (∀ u : I, ∀ b ∈ A, S (u, 1, b) = z b) ∧
      ∀ t : I, ∀ b ∈ A, S (1, t, b) = H (t, b) := by
  let m : I × Z → X := fun q ↦ μ (p (σ q.1, q.2), d q.2)
  have hm : ContinuousOn m (univ ×ˢ A) := μ.continuous.comp_continuousOn
    ((hp.comp (s := univ ×ˢ A) ((unitInterval.continuous_symm.comp continuous_fst).prodMk
      continuous_snd).continuousOn (fun _ ha ↦ ⟨mem_univ _, ha.2⟩)).prodMk
        (h.divisor.comp continuous_snd.continuousOn (fun _ ha ↦ ha.2)))
  have h₀ (b : Z) (hb : b ∈ A) : H (0, b) = m (0, b) := by
    simp only [m, unitInterval.symm_zero, hp₁ b hb, h.start b hb]
  obtain ⟨L, hL, h₀', hs, ht, -⟩ := hX.move_start isClosed_empty ha hm
    hz.continuousOn h.paths h₀ h.finish (S := fun q ↦ z q.2.2)
    (by simp) (by simp) (by simp) (by simp)
  refine ⟨fun q ↦ L (σ q.1, q.2), hL.comp'
    ((unitInterval.continuous_symm.comp continuous_fst).prodMk continuous_snd).continuousOn
      (fun _ ha ↦ ⟨mem_univ _, ha.2⟩), fun u b hb ↦ ?_,
    fun u b hb ↦ ht (σ u) b hb, fun t b hb ↦ ?_⟩
  · simpa only [m, unitInterval.symm_symm] using hs (σ u) b hb
  · simpa only [unitInterval.symm_one] using h₀' t b hb

private theorem CompactANE.extend_from_end (hX : CompactANE X) (ha : IsClosed A)
    (hb : IsClosed B) (hz : Continuous z) {k : I × Z → X}
    (hk : ContinuousOn k (univ ×ˢ A)) (h1 : ∀ b ∈ A, k (1, b) = z b) :
    ∃ D : I × Z → X, ContinuousOn D (univ ×ˢ B) ∧
      (∀ b ∈ B, D (1, b) = z b) ∧ ∀ t : I, ∀ b ∈ A, D (t, b) = k (t, b) := by
  obtain ⟨L, hL, h₀, he⟩ := hX.deform ha hb hz.continuousOn
    (hk.comp' ((unitInterval.continuous_symm.comp continuous_fst).prodMk
      continuous_snd).continuousOn (fun _ ha ↦ ⟨mem_univ _, ha.2⟩))
    (by simpa only [comp_apply, unitInterval.symm_zero] using h1)
  refine ⟨fun q ↦ L (σ q.1, q.2), hL.comp'
    ((unitInterval.continuous_symm.comp continuous_fst).prodMk continuous_snd).continuousOn
      (fun _ hb ↦ ⟨mem_univ _, hb.2⟩), fun b hb ↦ ?_, fun t b ha ↦ ?_⟩
  · simpa only [unitInterval.symm_one] using h₀ b hb
  · simpa only [comp_apply, unitInterval.symm_symm] using he (σ t) b ha

/-- Extend a partial division over a set where the left factor deforms
to the unit. The old choices of both divisor and paths are unchanged. -/
theorem Division.extend_patch (h : Division μ y z A d H) (hX : CompactANE X)
    (he : ∀ x, μ (e, x) = x) (hz : Continuous z)
    (ha : IsClosed A) (hb : IsClosed B) (hsub : A ⊆ B)
    (hp : ContinuousOn p (univ ×ˢ B)) (hp₀ : ∀ b ∈ B, p (0, b) = e)
    (hp₁ : ∀ b ∈ B, p (1, b) = y b) :
    ∃ d' H', Division μ y z B d' H' ∧ EqOn d' d A ∧ EqOn H' H (univ ×ˢ A) := by
  obtain ⟨S, hS, hs, ht, hr⟩ := h.initial_square hX ha hz (hp.mono (prod_mono_right hsub))
    (fun b ha ↦ hp₁ b (hsub ha))
  have hk : ContinuousOn (fun q ↦ S (0, q)) (univ ×ˢ A) :=
    hS.comp' (continuous_const.prodMk continuous_id).continuousOn fun _ h ↦ ⟨mem_univ _, h⟩
  obtain ⟨D, hD, hD₁, hD₀⟩ := hX.extend_from_end ha hb hz hk (ht 0)
  let d' : Z → X := fun b ↦ D (0, b)
  have hd' : ContinuousOn d' B :=
    hD.comp (continuous_const.prodMk continuous_id).continuousOn fun _ hb ↦ ⟨mem_univ _, hb⟩
  have heq : EqOn d' d A := by
    intro b ha
    change D (0, b) = d b
    rw [hD₀ 0 b ha, hs 0 b ha, hp₀ b (hsub ha), he]
  let m : I × Z → X := fun q ↦ μ (p q, d' q.2)
  have hm : ContinuousOn m (univ ×ˢ B) := μ.continuous.comp_continuousOn
    (hp.prodMk (hd'.comp continuous_snd.continuousOn (fun _ hb ↦ hb.2)))
  have hm₀ (b : Z) (hb : b ∈ B) : D (0, b) = m (0, b) := by
    simp only [m, d', hp₀ b hb, he]
  have hs' (u : I) (b : Z) (ha : b ∈ A) : S (u, 0, b) = m (u, b) := by
    simp only [m, hs u b ha, heq ha]
  obtain ⟨L, hL, -, hL₀, hL₁, hLA⟩ := hX.move_start ha hb hm hz.continuousOn hD hm₀ hD₁
    hS hs' ht (fun t b hb ↦ (hD₀ t b hb).symm)
  refine ⟨d', fun q ↦ L (1, q), ⟨hd', hL.comp'
    (continuous_const.prodMk continuous_id).continuousOn (fun _ h ↦ ⟨mem_univ _, h⟩),
    fun b hb ↦ ?_, hL₁ 1⟩, heq, ?_⟩
  · simpa only [m, hp₁ b hb] using hL₀ 1 b hb
  · exact fun q h ↦ (hLA 1 q.1 q.2 h.2).trans (hr q.1 q.2 h.2)

end TopologyByExample.MaltsevCompact
