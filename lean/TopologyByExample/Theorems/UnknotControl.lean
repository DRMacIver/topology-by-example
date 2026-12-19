/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotCoordinates
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.TypeStar

/-!
# Finite-coordinate control and Z-sets

Compactness turns a neighbourhood of the diagonal of the Hilbert cube into
a finite list of error bounds. In particular one can use the same bounds for
the definition of a Z-set. The finite-coordinate square construction then
moves any Z-set off a face in a fresh coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set unitInterval Function

namespace TopologyByExample.Unknot

/-- A closed set avoided by a continuous map as close to the identity as
prescribed by any open cover. -/
def IsZSet {X : Type*} [TopologicalSpace X] (A : Set X) : Prop :=
  IsClosed A ∧ ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ f : X → X, Continuous f ∧ (∀ x : X, f x ∉ A) ∧
      ∀ x : X, ∃ U ∈ 𝒰, x ∈ U ∧ f x ∈ U

/-- Closeness on the specified finite set of coordinates. -/
def Close (D : Finset ℕ) (ε : ℝ) (x y : Cube) : Prop :=
  ∀ i ∈ D, |(x i : ℝ) - y i| < ε

variable {D E : Finset ℕ} {ε δ : ℝ} {x y z : Cube}

theorem Close.symm (h : Close D ε x y) : Close D ε y x := fun i hi ↦
  (abs_sub_comm _ _).trans_lt (h i hi)

theorem Close.mono (h : Close D ε x y) (hD : E ⊆ D) (hε : ε ≤ δ) : Close E δ x y :=
  fun i hi ↦ (h i (hD hi)).trans_le hε

theorem Close.trans (h : Close D ε x y) (h' : Close D δ y z) : Close D (ε + δ) x z :=
  fun i hi ↦ (abs_sub_le _ _ _).trans_lt (add_lt_add (h i hi) (h' i hi))

theorem Close.refl (D : Finset ℕ) (hε : 0 < ε) (x : Cube) : Close D ε x x :=
  fun _ _ ↦ by simpa

theorem isOpen_close {X : Type*} [TopologicalSpace X] {f g : X → Cube} (hf : Continuous f)
    (hg : Continuous g) (D : Finset ℕ) (ε : ℝ) : IsOpen {x | Close D ε (f x) (g x)} := by
  simp only [Close, ofPred_forall]
  refine isOpen_biInter_finset fun i _ ↦ isOpen_lt ?_ continuous_const
  fun_prop

/-- The diagonal of the compact cube has a basis of finite-coordinate neighbourhoods. -/
theorem close_of_diagonal {W : Set (Cube × Cube)} (hW : IsOpen W) (hd : ∀ x, (x, x) ∈ W) :
    ∃ D : Finset ℕ, ∃ ε : ℝ, 0 < ε ∧ ∀ x y, Close D ε x y → (x, y) ∈ W := by
  let U := fun a : Finset ℕ × {r : ℝ // 0 < r} ↦
    {p : Cube × Cube | ∃ i ∈ a.1, a.2.val < |(p.1 i : ℝ) - p.2 i|}
  have hU (a) : IsOpen (U a) := by
    simp only [U, ofPred_exists]
    apply isOpen_iUnion
    intro i
    by_cases hi : i ∈ a.1
    · simp only [hi, true_and]
      exact isOpen_lt continuous_const (by fun_prop)
    · simp [hi]
  have hdir : Directed (· ⊆ ·) U := by
    have hm (a b) (ha : a.1 ⊆ b.1) (hb : b.2.val ≤ a.2.val) : U a ⊆ U b := by
      rintro p ⟨i, hi, hp⟩
      exact ⟨i, ha hi, hb.trans_lt hp⟩
    intro a b
    exact ⟨(a.1 ∪ b.1, ⟨min a.2.val b.2.val, lt_min a.2.property b.2.property⟩),
      hm _ _ Finset.subset_union_left (min_le_left _ _),
      hm _ _ Finset.subset_union_right (min_le_right _ _)⟩
  have hcov : Wᶜ ⊆ ⋃ a, U a := by
    rintro ⟨x,y⟩ hp
    have hne : x ≠ y := by rintro rfl; exact hp (hd _)
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
    have hn := abs_pos.mpr (sub_ne_zero.mpr (show (x i : ℝ) ≠ y i from
      fun he ↦ hi (Subtype.ext he)))
    exact mem_iUnion.mpr ⟨({i}, ⟨_, half_pos hn⟩), i, Finset.mem_singleton_self _,
      half_lt_self hn⟩
  obtain ⟨⟨D, ε, hε⟩, h⟩ := hW.isClosed_compl.isCompact.elim_directed_cover U hU hcov hdir
  refine ⟨D, ε, hε, fun x y hxy ↦ by_contra fun hn ↦ ?_⟩
  obtain ⟨i, hi, hlt⟩ := h (show (x, y) ∈ Wᶜ from hn)
  exact (hxy i hi).asymm hlt

/-- Uniform continuity in finite-coordinate form. -/
theorem continuous_control {F : Cube → Cube} (hF : Continuous F) (D : Finset ℕ)
    (hε : 0 < ε) : ∃ E : Finset ℕ, ∃ δ : ℝ, 0 < δ ∧
      ∀ x y, Close E δ x y → Close D ε (F x) (F y) :=
  close_of_diagonal (isOpen_close (hF.comp continuous_fst) (hF.comp continuous_snd) D ε)
    (fun _ ↦ Close.refl D hε _)

/-- A compact set disjoint from a closed set has a finite-coordinate neighbourhood
disjoint from it. -/
theorem separation {A K : Set Cube} (hA : IsClosed A) (hK : IsCompact K) (hd : Disjoint K A) :
    ∃ D : Finset ℕ, ∃ ε : ℝ, 0 < ε ∧ ∀ x ∈ K, ∀ y, Close D ε x y → y ∉ A := by
  obtain ⟨D, ε, hε, h⟩ := close_of_diagonal (hK.isClosed.prod hA).isOpen_compl
    (fun _ h ↦ Set.disjoint_left.mp hd h.1 h.2)
  exact ⟨D, ε, hε, fun x hx y hxy hy ↦ h x y hxy ⟨hx,hy⟩⟩

/-- Characterize Z-sets by finite-coordinate motions. -/
theorem isZSet_iff {A : Set Cube} : IsZSet A ↔ IsClosed A ∧
    ∀ D : Finset ℕ, ∀ ε : ℝ, 0 < ε → ∃ F : Cube → Cube, Continuous F ∧
      (∀ x, F x ∉ A) ∧ ∀ x, Close D ε (F x) x := by
  constructor
  · rintro ⟨hA, h⟩
    refine ⟨hA, fun D ε hε ↦ ?_⟩
    let V := fun y : Cube ↦ {x | Close D (ε / 2) x y}
    have ho : ∀ U ∈ range V, IsOpen U := by
      rintro _ ⟨y, rfl⟩
      exact isOpen_close continuous_id continuous_const _ _
    have hc : ⋃₀ range V = univ := eq_univ_of_forall fun x ↦
      mem_sUnion.mpr ⟨V x, mem_range_self x, Close.refl D (half_pos hε) _⟩
    obtain ⟨F, hF, hm, hcl⟩ := h _ ho hc
    refine ⟨F, hF, hm, fun x ↦ ?_⟩
    obtain ⟨_, ⟨y, rfl⟩, hx, hy⟩ := hcl x
    simpa only [add_halves] using Close.trans hy (Close.symm hx)
  · rintro ⟨hA, h⟩
    refine ⟨hA, fun 𝒰 ho hc ↦ ?_⟩
    let W : Set (Cube × Cube) := ⋃ U ∈ 𝒰, U ×ˢ U
    have hW : IsOpen W := isOpen_biUnion fun U hu ↦ (ho U hu).prod (ho U hu)
    have hd (x) : (x, x) ∈ W := by
      obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ 𝒰)
      exact mem_biUnion hu ⟨hx,hx⟩
    obtain ⟨D, ε, hε, hcl⟩ := close_of_diagonal hW hd
    obtain ⟨F, hF, hm, hF'⟩ := h D ε hε
    refine ⟨F, hF, hm, fun x ↦ ?_⟩
    simpa only [W, mem_iUnion, mem_prod, exists_prop] using hcl _ _ (hF' x).symm

/-- A union of two Z-sets in the cube is a Z-set. -/
theorem IsZSet.union {A B : Set Cube} (hA : IsZSet A) (hB : IsZSet B) : IsZSet (A ∪ B) := by
  rw [isZSet_iff] at *
  refine ⟨hA.1.union hB.1, fun D ε hε ↦ ?_⟩
  obtain ⟨F, hF, hFA, hFx⟩ := hA.2 D _ (half_pos hε)
  obtain ⟨E, δ, hδ, hm⟩ := separation hA.1 (isCompact_range hF)
    (Set.disjoint_left.mpr (by rintro _ ⟨x, rfl⟩; exact hFA x))
  obtain ⟨G, hG, hGB, hGx⟩ := hB.2 (D ∪ E) _ (lt_min (half_pos hε) hδ)
  refine ⟨G ∘ F, hG.comp hF, fun x ↦ ?_, fun x ↦ ?_⟩
  · exact fun h ↦ h.elim (hm _ (mem_range_self x) _
      ((hGx (F x)).symm.mono Finset.subset_union_right (min_le_right _ _))) (hGB _)
  · simpa only [add_halves, comp_apply] using
      ((hGx (F x)).mono Finset.subset_union_left (min_le_left _ _)).trans (hFx x)

/-- Homeomorphisms take Z-sets to Z-sets. -/
theorem IsZSet.image {A : Set Cube} (hA : IsZSet A) (h : Cube ≃ₜ Cube) : IsZSet (h '' A) := by
  rw [isZSet_iff] at *
  refine ⟨h.isClosedMap _ hA.1, fun D ε hε ↦ ?_⟩
  obtain ⟨E, δ, hδ, hm⟩ := continuous_control h.continuous D hε
  obtain ⟨F, hF, hFA, hFx⟩ := hA.2 E δ hδ
  refine ⟨h ∘ F ∘ h.symm, h.continuous.comp (hF.comp h.symm.continuous), fun x ↦ ?_, fun x ↦ ?_⟩
  · rintro ⟨y, hy, he⟩
    exact hFA _ ((h.injective he) ▸ hy)
  · simpa only [Homeomorph.apply_symm_apply, comp_apply] using hm _ _ (hFx (h.symm x))

theorem isZSet_singleton (x : Cube) : IsZSet {x} := by
  rw [isZSet_iff]
  refine ⟨isClosed_singleton, fun D ε hε ↦ ?_⟩
  obtain ⟨k, hk⟩ := D.exists_nat_subset_range
  obtain ⟨t, ht⟩ := exists_ne (x k)
  refine ⟨fun y ↦ update y k t, continuous_id.update _ continuous_const, fun y hy ↦ ?_,
    fun y i hi ↦ ?_⟩
  · exact ht (by simpa using congrFun (mem_singleton_iff.mp hy) k)
  · have h := Finset.mem_range.mp (hk hi)
    simpa only [update_of_ne h.ne, sub_self, abs_zero]

/-- Approximate a continuous map on a face, with control on the whole cube.
Only sufficiently late coordinates are used for the face. -/
theorem approximate_on_face {F : Cube → Cube} (hF : Continuous F)
    (hD : D ⊆ E) (hm : ∀ x, Close D δ (F x) x) (hε : 0 < ε) :
    ∃ B : Finset ℕ, E ⊆ B ∧ ∀ k ∉ B, ∃ h : Cube ≃ₜ Cube,
      (∀ x, Close D δ (h x) x) ∧ ∀ x, x k = 0 → Close E ε (h x) (F x) := by
  obtain ⟨B, ρ, hρ, hB⟩ := continuous_control hF E (half_pos hε)
  let α := min (min (ε / 8) (ρ / 4)) (1 / 2)
  have hα : 0 < α := lt_min (lt_min (by positivity) (by positivity)) (by norm_num)
  have hα' : α < 1 := (min_le_right _ _).trans_lt (by norm_num)
  have h₁ : α ≤ ε / 8 := (min_le_left _ _).trans (min_le_left _ _)
  have h₂ : α ≤ ρ / 4 := (min_le_left _ _).trans (min_le_right _ _)
  refine ⟨E ∪ B, Finset.subset_union_left, fun k hk ↦ ?_⟩
  obtain ⟨h, hh⟩ := approximate_face hD Finset.subset_union_left hk hα hα' hF
  refine ⟨h, fun x i hi ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨z, hz, -⟩ := hh x
    exact (hz i hi).trans_lt (hm z i hi)
  · obtain ⟨z, -, hz⟩ := hh x
    obtain ⟨h₃,h₄⟩ := hz hx
    have hzx : Close B ρ z x := fun i hi ↦
      (h₃ i (Finset.mem_union_right _ hi)).trans_lt (by linarith)
    have hhz : Close E (ε / 2) (h x) (F z) := fun i hi ↦ (h₄ _ hi).trans_lt (by linarith)
    simpa only [add_halves] using hhz.trans (hB _ _ hzx)

/-- An arbitrarily small motion takes a Z-set off a face in a fresh coordinate. -/
theorem IsZSet.off_face {A : Set Cube} (hA : IsZSet A) (D : Finset ℕ) (hδ : 0 < δ) :
    ∃ k ∉ D, ∃ h : Cube ≃ₜ Cube, (∀ x, Close D δ (h x) x) ∧ ∀ x ∈ A, h x k ≠ 0 := by
  obtain ⟨F, hF, hFA, hFx⟩ := (isZSet_iff.mp hA).2 D _ hδ
  obtain ⟨E, ε, hε, hm⟩ := separation hA.1 (isCompact_range hF)
    (Set.disjoint_left.mpr (by rintro _ ⟨x, rfl⟩; exact hFA x))
  obtain ⟨B, hB, ht⟩ := approximate_on_face hF (E := D ∪ E) Finset.subset_union_left hFx hε
  obtain ⟨k, hk⟩ := B.exists_nat_subset_range
  have hkB : k ∉ B := fun h ↦ (Nat.lt_irrefl k) (Finset.mem_range.mp (hk h))
  obtain ⟨h, hh, hh'⟩ := ht k hkB
  refine ⟨k, fun h ↦ hkB (hB (Finset.mem_union_left _ h)), h.symm, fun x ↦ ?_, fun x hx he ↦ ?_⟩
  · simpa only [Homeomorph.apply_symm_apply] using (hh (h.symm x)).symm
  · have h₁ := (hh' (h.symm x) he).symm.mono Finset.subset_union_right le_rfl
    rw [Homeomorph.apply_symm_apply] at h₁
    exact hm _ (mem_range_self _) _ h₁ hx

end TopologyByExample.Unknot
