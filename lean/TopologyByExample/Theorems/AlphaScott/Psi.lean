/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScott.SpectralTest
public import TopologyByExample.Theorems.AlphaPsiTest
public import TopologyByExample.Theorems.AlphaProfile

/-!
# Realising all local α-profiles in spectral spaces under CH

Apply the spectral representation to compactified Ψ-spaces. The
singletons of natural numbers and the compact open branches separate
their points, with at most continuum many tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal Function OnePoint Topology

namespace TopologyByExample.Alpha.SpectralModel

open PsiSpace

variable {A : Set (Set ℕ)}

private def branch : PsiSpace A → Set (PsiSpace A)
  | nat n => {nat n}
  | point a => basic a ∅

private theorem mem_branch (x : PsiSpace A) : x ∈ branch x := by
  cases x with
  | nat _ => exact rfl
  | point a => exact mem_basic a ∅

private theorem eq_of_mem (x y : PsiSpace A) (hx : x ∈ branch y) (hy : y ∈ branch x) :
    x = y := by
  cases x with
  | nat _ => exact (mem_singleton_iff.mp hy).symm
  | point a =>
    cases y with
    | nat _ => exact mem_singleton_iff.mp hx
    | point b => exact congrArg point (inr_mem_basic_iff.mp hx)

private def test (p : PsiSpace A) : Set (OnePoint (PsiSpace A)) := (↑) '' branch p

private theorem clopen_test (hA : IsAlmostDisjointFamily A) (p : PsiSpace A) :
    IsClopen (test p) := by
  have : T2Space (PsiSpace A) := t2Space hA.finite_inter
  have hc : IsCompact (branch p) := by
    cases p with
    | nat _ => exact isCompact_singleton
    | point a => exact isCompact_basic a ∅
  refine ⟨isClosed_image_coe.mpr ⟨hc.isClosed, hc⟩, isOpen_image_coe.mpr ?_⟩
  cases p with
  | nat n => exact isOpen_singleton_nat n
  | point a => exact isOpen_basic a ∅

private theorem distinguish (x y : OnePoint (PsiSpace A))
    (h : ∀ p, x ∈ test p ↔ y ∈ test p) : x = y := by
  have hm (p : PsiSpace A) : ↑p ∈ test p := mem_image_of_mem _ (mem_branch p)
  have member (p q : PsiSpace A) (hp : ↑p ∈ test q) : p ∈ branch q := by
    obtain ⟨z, hz, he⟩ := hp
    exact coe_injective he ▸ hz
  cases x with
  | infty =>
    cases y with
    | infty => rfl
    | coe y => exact (infty_notMem_image_coe ((h y).mpr (hm y))).elim
  | coe x =>
    cases y with
    | infty => exact (infty_notMem_image_coe ((h x).mp (hm x))).elim
    | coe y =>
      apply congrArg
      exact eq_of_mem x y (member x y ((h y).mpr (hm y))) (member y x ((h x).mp (hm x)))

private def code : PsiSpace A → Set ℕ
  | nat n => {n}
  | point a => a.val

private theorem code_injective (hA : IsAlmostDisjointFamily A) :
    Injective (code (A := A)) := by
  have hne (a : A) (n : ℕ) : a.val ≠ {n} := fun he ↦
    hA.infinite_members _ a.property (he.symm ▸ finite_singleton n)
  rintro (n | a) (m | b) he
  · exact congrArg nat (singleton_injective he)
  · exact (hne b n he.symm).elim
  · exact (hne a m he).elim
  exact congrArg point (Subtype.ext he)

/-- Under CH, ω₁ clopen tests suffice for a compactified Ψ-space. -/
theorem tests_ch (h : continuum.{0} = ℵ₁) (hA : IsAlmostDisjointFamily A) :
    ∃ T : OmegaOne → Set (OnePoint (PsiSpace A)), (∀ i, IsClopen (T i)) ∧ Separates T := by
  have he : #OmegaOne = #(Set ℕ) := by simp [OmegaOne, h]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  let p (i : OmegaOne) := invFun (code (A := A)) (e i)
  refine ⟨fun i ↦ test (p i), fun i ↦ clopen_test hA _, fun x y hxy ↦
    distinguish x y fun a ↦ ?_⟩
  have hp : p (e.symm (code a)) = a := by
    unfold p
    rw [e.apply_symm_apply, leftInverse_invFun (code_injective hA) a]
  exact hp ▸ hxy (e.symm (code a))

/-- Under CH every local α-profile occurs in a spectral Scott B-space
with a focal point. Its maximal points form a compactified Ψ-space. -/
theorem local_model_ch {X : Type*} [TopologicalSpace X]
    (h : continuum.{0} = ℵ₁) (x : X) :
    ∃ (A : Set (Set ℕ)) (T : OmegaOne → Set (OnePoint (PsiSpace A))),
      IsAlmostDisjointFamily A ∧ SpectralSpace (Model T) ∧ T0Space (Model T) ∧
      BSpace (Model T) ∧ ScottTopologySpace (Model T) ∧ HasFocalPoint (Model T) ∧
      CompactSpace (Model T) ∧ CoherentSpace (Model T) ∧ DSpace (Model T) ∧
      WellFilteredSpace (Model T) ∧ SoberSpace (Model T) ∧ IsEmbedding (encode T) ∧
      (∀ I, I ∈ range (encode T) ↔ IsMax I) ∧
      ∀ k, Space k (Model T) ↔ Selects k x := by
  obtain ⟨u, a, -, -, ho, hx⟩ := point_model x
  obtain ⟨A, hA, hp⟩ := @Psi.represent ℕ u inferInstance inferInstance a
  obtain ⟨T, hc, hs⟩ := tests_ch h hA
  obtain ⟨hp', ht, hb, hsc, hf, hk, hh, hd, hw, hz, he, hm, -, -, -, hpr⟩ :=
    compact_model hc hs
  exact ⟨A, T, hA, hp', ht, hb, hsc, hf, hk, hh, hd, hw, hz, he, hm, fun k ↦
    ((hpr k).trans (hp k)).trans ((@space_iff_at ℕ u a ho k).symm.trans (hx k))⟩

end TopologyByExample.Alpha.SpectralModel
