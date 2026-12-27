/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UrysohnSphere.Continuity.Extension

/-!
# A finite stabilizer inside ten factors

This is a countable-cover version of the conjugation argument of Kechris and Rosendal,
*Turbulence, amalgamation, and generic automorphisms of homogeneous structures*,
Lemmas 6.6–6.7 and 6.15. At each stage two extensions of a conjugation prescription
cannot both meet the next translate. Keeping just the extension that misses it yields
a single sequence of prescriptions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open scoped Pointwise

namespace TopologyByExample.Urysohn.FiniteAgreement

variable {D ι : Type} [MetricSpace D]

section Group

variable {G : Type} [Group G] {W : Set G}

/-- Inversion preserves every power of a symmetric set. -/
theorem inv_mem_power (hs : ∀ x ∈ W, x⁻¹ ∈ W) {n : ℕ} {x : G}
    (hx : x ∈ W ^ n) : x⁻¹ ∈ W ^ n := by
  have hw : W⁻¹ = W := Set.inv_eq_self_iff_inv_subset.mpr fun z hz ↦ by
    simpa only [inv_inv] using hs z⁻¹ (Set.mem_inv.mp hz)
  rw [← Set.mem_inv, ← inv_pow, hw]
  exact hx

private theorem diff_mem_sq (hs : ∀ x ∈ W, x⁻¹ ∈ W) {l f g : G}
    (hf : l⁻¹ * f ∈ W) (hg : l⁻¹ * g ∈ W) : f⁻¹ * g ∈ W ^ 2 := by
  rw [sq]
  simpa only [mul_inv_rev, inv_inv, mul_assoc, mul_inv_cancel_left] using
    Set.mul_mem_mul (hs _ hf) hg

/-- Two elements in the same translate carrying `x` and `y` to the same conjugate
force `y` into five factors. -/
theorem conjugate_mem_five (hs : ∀ x ∈ W, x⁻¹ ∈ W) {l f g x y z : G}
    (hf : l⁻¹ * f ∈ W) (hg : l⁻¹ * g ∈ W) (hx : x ∈ W)
    (hfx : z * f = f * x) (hgy : z * g = g * y) :
    y ∈ W ^ 5 := by
  have hz : z = f * x * f⁻¹ := eq_mul_inv_iff_mul_eq.mpr hfx
  rw [hz] at hgy
  have heq : g⁻¹ * f * x * (f⁻¹ * g) = y := by
    rw [mul_assoc, mul_assoc, ← mul_assoc x, ← mul_assoc f, ← mul_assoc f,
      hgy, inv_mul_cancel_left]
  rw [← heq, show (5 : ℕ) = 2 + 1 + 2 from rfl, pow_add, pow_add, pow_one]
  exact Set.mul_mem_mul (Set.mul_mem_mul (diff_mem_sq hs hg hf) hx) (diff_mem_sq hs hf hg)

end Group

variable {W : Set (D ≃ᵢ D)} {l : ℕ → (D ≃ᵢ D)}

/-- A generic tuple admits generic extensions by elements inside `W` and outside
`W ^ 5`, conjugate over the old coordinates by an isometry fixing `E`. -/
theorem Generic.split [Countable D] [Finite ι] {u : ι → (D ≃ᵢ D)} (hu : Generic u)
    (he : HasEPPA D) (ham : HasAmalgamation D) (hs : ∀ g ∈ W, g⁻¹ ∈ W)
    (hc : ∀ g, ∃ n, (l n)⁻¹ * g ∈ W)
    (hbad : ∀ A : Finset D, ∃ g, Fixes A g ∧ g ∉ W ^ 10) (E : Finset D) :
    ∃ x y t : D ≃ᵢ D, x ∈ W ∧ y ∉ W ^ 5 ∧ Generic (adjoin u x) ∧ Generic (adjoin u y) ∧
      Fixes E t ∧ x * t = t * y ∧ ∀ i, u i * t = t * u i := by
  have h := hu.large_adjoin he ham
  obtain ⟨r, _, hr⟩ := (large_forall fun n ↦ h.mul_left (l n)⁻¹).realize 1 ∅
  obtain ⟨m, hm⟩ := hc r
  let x := (l m)⁻¹ * r
  have hx : Generic (adjoin u x) := hr m
  obtain ⟨A, ha, hA⟩ := hx.finiteOrbit E
  obtain ⟨b, hb, hb'⟩ := hbad A
  obtain ⟨z, hz, hz₁, hz₂⟩ := (h.and (h.mul_left b)).realize x A
  have : ∃ y : D ≃ᵢ D, Agree A x y ∧ y ∉ W ^ 5 ∧ Generic (adjoin u y) := by
    by_cases hz' : z ∈ W ^ 5
    · have hbz : b * z ∉ W ^ 5 := by
        intro hmem
        apply hb'
        rw [show (10 : ℕ) = 5 + 5 from rfl, pow_add]
        exact Set.mem_mul.mpr ⟨_, hmem, _, inv_mem_power hs hz', mul_inv_cancel_right _ _⟩
      refine ⟨b * z, ?_, hbz, hz₂⟩
      intro w hw
      change x w = b (z w)
      rw [hz w hw, hb (x w) (hA none w hw)]
    · exact ⟨z, hz.symm, hz', hz₁⟩
  obtain ⟨y, hxy, hy, hy'⟩ := this
  have hay := hA.of_agree (agree_adjoin u hxy.symm)
  obtain ⟨t, ht, heq⟩ := hy'.conjugate hx hay (agree_adjoin u hxy)
  exact ⟨x, y, t, hm, hy, hx, hy', fun w hw ↦ ht w (ha hw), heq none, fun i ↦ heq (some i)⟩

/-- A finite tuple, a conjugator and a finite domain on which it has been fixed. -/
private structure Stage (D : Type) [MetricSpace D] where
  Index : Type
  finite : Finite Index
  tuple : Index → (D ≃ᵢ D)
  generic : Generic tuple
  p : D ≃ᵢ D
  A : Finset D

namespace Stage

/-- All isometries inducing the same conjugation on this tuple. -/
private def region (s : Stage D) : Set (D ≃ᵢ D) :=
  {g | ∀ i, transport s.tuple s.p i * g = g * s.tuple i}

private theorem mem_region (s : Stage D) : s.p ∈ s.region := by
  intro i
  exact inv_mul_cancel_right (s.p * s.tuple i) _

private theorem avoid [Countable D] (he : HasEPPA D) (ham : HasAmalgamation D)
    (hs : ∀ g ∈ W, g⁻¹ ∈ W) (hc : ∀ g, ∃ n, (l n)⁻¹ * g ∈ W)
    (hbad : ∀ A : Finset D, ∃ g, Fixes A g ∧ g ∉ W ^ 10)
    (n : ℕ) (s : Stage D) (A : Finset D) :
    ∃ r : Stage D, r.A = A ∧ Agree A r.p s.p ∧ r.region ⊆ s.region ∧
      ∀ g ∈ r.region, (l n)⁻¹ * g ∉ W := by
  let := s.finite
  obtain ⟨x, y, t, hx, hy, hx', hy', ht, hxy, htu⟩ := s.generic.split he ham hs hc hbad A
  let left : Stage D := ⟨Option s.Index, inferInstance, adjoin s.tuple x, hx', s.p, A⟩
  let right : Stage D := ⟨Option s.Index, inferInstance, adjoin s.tuple y, hy', s.p * t, A⟩
  by_cases h : ∀ g ∈ left.region, (l n)⁻¹ * g ∉ W
  · exact ⟨left, rfl, fun _ _ ↦ rfl, fun _ hg i ↦ hg (some i), h⟩
  push Not at h
  obtain ⟨f, hf, hf'⟩ := h
  have hcj (a b : D ≃ᵢ D) (h : a * t = t * b) :
      s.p * t * b * (s.p * t)⁻¹ = s.p * a * s.p⁻¹ := by
    rw [mul_assoc s.p t b, ← h, ← mul_assoc s.p a, mul_inv_rev, ← mul_assoc,
      mul_inv_cancel_right]
  refine ⟨right, rfl, fun w hw ↦ congrArg s.p (ht w hw), ?_, ?_⟩
  · intro g hg i
    have h' := hg (some i)
    change s.p * t * s.tuple i * (s.p * t)⁻¹ * g = g * s.tuple i at h'
    rw [hcj _ _ (htu i)] at h'
    exact h'
  · intro g hg hg'
    have h' := hg none
    change s.p * t * y * (s.p * t)⁻¹ * g = g * y at h'
    rw [hcj x y hxy] at h'
    exact hy (conjugate_mem_five hs hf' hg' hx (hf none) h')

private theorem step [Countable D] (he : HasEPPA D) (ham : HasAmalgamation D)
    (hs : ∀ g ∈ W, g⁻¹ ∈ W) (hc : ∀ g, ∃ n, (l n)⁻¹ * g ∈ W)
    (hbad : ∀ A : Finset D, ∃ g, Fixes A g ∧ g ∉ W ^ 10)
    (n : ℕ) (s : Stage D) (E : Finset D) :
    ∃ r : Stage D, s.A ⊆ r.A ∧ Agree s.A r.p s.p ∧ E ⊆ r.A ∧ (∀ y ∈ E, r.p⁻¹ y ∈ r.A) ∧
      r.region ⊆ s.region ∧ ∀ g ∈ r.region, (l n)⁻¹ * g ∉ W := by
  classical
  let A := s.A ∪ E ∪ E.image (fun y ↦ s.p⁻¹ y)
  obtain ⟨r, hr, heq, hr', hmiss⟩ := avoid he ham hs hc hbad n s A
  have hsub : s.A ⊆ A := Finset.subset_union_left.trans Finset.subset_union_left
  refine ⟨r, hr.symm ▸ hsub, heq.mono hsub, ?_, ?_, hr', hmiss⟩
  · rw [hr]
    exact Finset.subset_union_right.trans Finset.subset_union_left
  · intro y hy
    have hin : s.p⁻¹ y ∈ A := Finset.mem_union_right _ (Finset.mem_image_of_mem _ hy)
    have hfix : r.p (s.p⁻¹ y) = y := (heq _ hin).trans (s.p.apply_inv_self y)
    rw [hr, ← hfix, IsometryEquiv.inv_apply_self]
    exact hin

end Stage

/-- In a countable metric space with finite extension of partial isometries and
amalgamation, the tenth power of any symmetric countably left syndetic set contains
a pointwise stabilizer of a finite subset. -/
theorem exists_stabilizer [Countable D] (he : HasEPPA D) (ham : HasAmalgamation D)
    (hs : ∀ g ∈ W, g⁻¹ ∈ W) (hc : ∀ g, ∃ n, (l n)⁻¹ * g ∈ W) :
    ∃ A : Finset D, ∀ g, Fixes A g → g ∈ W ^ 10 := by
  by_contra! hbad
  obtain ⟨E, hE⟩ := finite_cover D
  choose next hnext using fun n s ↦ Stage.step he ham hs hc hbad n s (E n)
  let start : Stage D := ⟨Empty, inferInstance, Empty.elim, generic_empty _, 1, ∅⟩
  let s : ℕ → Stage D := Nat.rec start next
  have hm : Monotone fun n ↦ (s n).A := monotone_nat_of_le_succ fun n ↦ (hnext n (s n)).1
  have hanti : Antitone fun n ↦ (s n).region :=
    antitone_nat_of_succ_le fun n ↦ (hnext n (s n)).2.2.2.2.1
  have hdom (x : D) : ∃ n, x ∈ (s n).A := by
    obtain ⟨n, hn⟩ := hE x
    exact ⟨n + 1, (hnext n (s n)).2.2.1 hn⟩
  obtain ⟨g, hg⟩ := exists_limit (fun n ↦ (s n).A) (fun n ↦ (s n).p)
    (fun n ↦ (hnext n (s n)).1) (fun n ↦ (hnext n (s n)).2.1) hdom
    (fun y ↦ by
      obtain ⟨n, hn⟩ := hE y
      exact ⟨n + 1, (hnext n (s n)).2.2.2.1 y hn⟩)
  have hg' (n : ℕ) : g ∈ (s n).region := by
    intro i
    apply IsometryEquiv.ext
    intro x
    obtain ⟨j, hj⟩ := hdom x
    obtain ⟨k, hk⟩ := hdom ((s n).tuple i x)
    let m := max n (max j k)
    have hm' : (s m).p ∈ (s n).region := hanti (le_max_left _ _) (s m).mem_region
    change transport _ _ _ (g x) = g ((s n).tuple i x)
    rw [hg m _ (hm (le_max_of_le_right (le_max_left _ _)) hj),
      hg m _ (hm (le_max_of_le_right (le_max_right _ _)) hk)]
    exact DFunLike.congr_fun (hm' i) x
  obtain ⟨n, hn⟩ := hc g
  exact (hnext n (s n)).2.2.2.2.2 g (hg' (n + 1)) hn

end TopologyByExample.Urysohn.FiniteAgreement
