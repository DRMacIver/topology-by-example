/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterCubeExtension
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.SetTheory.Cardinal.Aleph

/-!
# The homeomorphism group of the ultrafilter extension of a Cantor cube

The faces of the cube prescribe none of the coordinates whose small set is empty. Any
homeomorphism of the cube that changes only these central coordinates preserves every
face, and so extends to the extension space by fixing every added point. Flips of central
coordinates and permutations of them give a large non-abelian group with elements of infinite
order.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterCubeExtension

open UniformUltrafilterOmegaOne Space

/-- Extend a self-map of the cube to the extension by fixing the added points. -/
def liftMap (f : Cube → Cube) : Space → Space
  | base x => base (f x)
  | hub p => hub p

theorem continuous_liftMap {f : Cube → Cube} (hf : Continuous f)
    (hface : ∀ p, f ⁻¹' face p = face p) : Continuous (liftMap f) := by
  rw [continuous_def]
  intro U hU
  refine ⟨hU.1.preimage hf, fun p hp ↦ ?_⟩
  have h := (hU.2 p hp).preimage hf
  rwa [preimage_union, hface] at h

/-- A homeomorphism of the cube preserving every face extends to the extension. -/
def liftHomeo (e : Cube ≃ₜ Cube) (he : ∀ p, e ⁻¹' face p = face p) : Space ≃ₜ Space where
  toFun := liftMap e
  invFun := liftMap e.symm
  left_inv := by rintro (x | p) <;> simp [liftMap]
  right_inv := by rintro (x | p) <;> simp [liftMap]
  continuous_toFun := continuous_liftMap e.continuous he
  continuous_invFun := by
    refine continuous_liftMap e.symm.continuous fun p ↦ ?_
    ext x
    have := congrArg (e.symm x ∈ ·) (he p).symm
    simpa using this

@[simp] theorem liftHomeo_base (e : Cube ≃ₜ Cube) (he : ∀ p, e ⁻¹' face p = face p) (x : Cube) :
    liftHomeo e he (base x) = base (e x) := rfl

@[simp] theorem liftHomeo_hub (e : Cube ≃ₜ Cube) (he : ∀ p, e ⁻¹' face p = face p) (p : Label) :
    liftHomeo e he (hub p) = hub p := rfl

/-- A homeomorphism of the cube changing only central coordinates preserves every face. -/
theorem preimage_face_of_central (e : Cube ≃ₜ Cube)
    (h : ∀ x i, i.1.val ≠ ∅ → e x i = x i) (p : Label) : e ⁻¹' face p = face p := by
  ext x
  simp only [mem_preimage, face, mem_ofPred_eq]
  refine forall_congr' fun i ↦ ?_
  by_cases hi : p ∈ i.1.val
  · have : i.1.val ≠ ∅ := fun e ↦ by simp [e] at hi
    simp [hi, h x i this]
  · simp [hi]

/-- The central coordinate at a label. -/
def freeCoord (p : Label) : Coord := (⟨∅, notMem_ultra_of_countable countable_empty⟩, p)

open Classical in
/-- Flip the central coordinates at the given labels. -/
def flipCube (s : Set Label) : Cube ≃ₜ Cube where
  toFun x i := if i.1.val = ∅ ∧ i.2 ∈ s then !x i else x i
  invFun x i := if i.1.val = ∅ ∧ i.2 ∈ s then !x i else x i
  left_inv x := by
    ext i
    by_cases h : i.1.val = ∅ ∧ i.2 ∈ s <;> simp [h]
  right_inv x := by
    ext i
    by_cases h : i.1.val = ∅ ∧ i.2 ∈ s <;> simp [h]
  continuous_toFun := by
    refine continuous_pi fun i ↦ ?_
    by_cases h : i.1.val = ∅ ∧ i.2 ∈ s
    · simp only [h, and_self, ite_true]
      exact (continuous_of_discreteTopology (f := Bool.not)).comp (continuous_apply i)
    · simp only [h, ite_false]
      exact continuous_apply i
  continuous_invFun := by
    refine continuous_pi fun i ↦ ?_
    by_cases h : i.1.val = ∅ ∧ i.2 ∈ s
    · simp only [h, and_self, ite_true]
      exact (continuous_of_discreteTopology (f := Bool.not)).comp (continuous_apply i)
    · simp only [h, ite_false]
      exact continuous_apply i

/-- Flipping central coordinates preserves every face. -/
theorem preimage_face_flipCube (s : Set Label) (p : Label) :
    flipCube s ⁻¹' face p = face p := by
  refine preimage_face_of_central _ (fun x i hi ↦ ?_) p
  simp [flipCube, hi]

open Classical in
/-- Permute the central coordinates. -/
def permCoord (σ : Equiv.Perm Label) : Coord ≃ Coord where
  toFun i := if i.1.val = ∅ then (i.1, σ i.2) else i
  invFun i := if i.1.val = ∅ then (i.1, σ.symm i.2) else i
  left_inv i := by by_cases h : i.1.val = ∅ <;> simp [h]
  right_inv i := by by_cases h : i.1.val = ∅ <;> simp [h]

/-- Permute the central coordinates of the cube. -/
def permCube (σ : Equiv.Perm Label) : Cube ≃ₜ Cube where
  toFun x i := x (permCoord σ i)
  invFun x i := x ((permCoord σ).symm i)
  left_inv x := by ext i; simp
  right_inv x := by ext i; simp
  continuous_toFun := continuous_pi fun i ↦ continuous_apply _
  continuous_invFun := continuous_pi fun i ↦ continuous_apply _

theorem preimage_face_permCube (σ : Equiv.Perm Label) (p : Label) :
    permCube σ ⁻¹' face p = face p := by
  refine preimage_face_of_central _ (fun x i hi ↦ ?_) p
  simp [permCube, permCoord, hi]

/-- The homeomorphism of the extension flipping central coordinates. -/
def flipHomeo (s : Set Label) : Space ≃ₜ Space :=
  liftHomeo (flipCube s) (preimage_face_flipCube s)

/-- The homeomorphism of the extension permuting central coordinates. -/
def permHomeo (σ : Equiv.Perm Label) : Space ≃ₜ Space :=
  liftHomeo (permCube σ) (preimage_face_permCube σ)

/-- The cube point with every coordinate `false`. -/
def zero : Cube := fun _ ↦ false

theorem label_nonempty : Nonempty Label :=
  ⟨(Filter.nonempty_of_mem (tail_mem_ultra 0)).some⟩

@[simp] theorem flipHomeo_base (s : Set Label) (x : Cube) :
    flipHomeo s (base x) = base (flipCube s x) := rfl

@[simp] theorem permHomeo_base (σ : Equiv.Perm Label) (x : Cube) :
    permHomeo σ (base x) = base (permCube σ x) := rfl

/-- Distinct sets of labels give distinct flips. -/
theorem flipHomeo_injective : Function.Injective flipHomeo := by
  intro s t h
  ext q
  have h1 := congrArg (fun f : Space ≃ₜ Space ↦ f (base zero)) h
  have h2 := congrFun (base.inj h1) (freeCoord q)
  by_cases hs : q ∈ s <;> by_cases ht : q ∈ t <;>
    simp [flipCube, zero, freeCoord, hs, ht] at h2 ⊢

/-- The extension has an autohomeomorphism other than the identity. -/
theorem not_rigidSpace : ¬ RigidSpace Space := by
  rintro ⟨h⟩
  obtain ⟨q⟩ := label_nonempty
  have h1 := congrArg (fun f : Space ≃ₜ Space ↦ f (base zero)) (h (flipHomeo {q}))
  have h2 := congrFun (base.inj h1) (freeCoord q)
  simp [flipCube, zero, freeCoord] at h2

theorem infinite_label : Infinite Label := by
  obtain ⟨⟨a, n⟩⟩ := label_nonempty
  refine Infinite.of_injective (fun m : ℕ ↦ ((a, m) : Label)) fun m m' h ↦ ?_
  exact congrArg Prod.snd h

/-- The autohomeomorphism group is uncountable. -/
theorem not_countable_homeo : ¬ Countable (Space ≃ₜ Space) := by
  intro hc
  have hs : Countable (Set Label) := flipHomeo_injective.countable
  have := infinite_label
  have h1 : Cardinal.aleph0 ≤ Cardinal.mk Label := Cardinal.aleph0_le_mk Label
  have h2 : Cardinal.mk (Set Label) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.mpr hs
  rw [Cardinal.mk_set] at h2
  have h3 : (2 : Cardinal) ^ Cardinal.aleph0 ≤ 2 ^ Cardinal.mk Label :=
    Cardinal.power_le_power_left two_ne_zero h1
  exact (Cardinal.cantor Cardinal.aleph0).not_ge (h3.trans h2)

theorem not_countableHomeomorphismGroup : ¬ CountableHomeomorphismGroup Space :=
  fun ⟨h⟩ ↦ not_countable_homeo h

theorem not_finiteHomeomorphismGroup : ¬ FiniteHomeomorphismGroup Space :=
  fun ⟨h⟩ ↦ not_countable_homeo (@Finite.to_countable _ h)

/-- A flip of one central coordinate does not commute with the transposition of two of them. -/
theorem not_abelianHomeomorphismGroup : ¬ AbelianHomeomorphismGroup Space := by
  classical
  rintro ⟨h⟩
  obtain ⟨⟨a, n⟩⟩ := label_nonempty
  let q₁ : Label := (a, 0)
  let q₂ : Label := (a, 1)
  have hne : q₂ ≠ q₁ := fun e ↦ by simpa [q₁, q₂] using congrArg Prod.snd e
  have h1 := congrArg (fun f : Space ≃ₜ Space ↦ f (base zero))
    (h (flipHomeo {q₁}) (permHomeo (Equiv.swap q₁ q₂)))
  have h2 := congrFun (base.inj h1) (freeCoord q₂)
  simp [flipCube, permCube, permCoord, zero, freeCoord, hne] at h2

/-- The shift on `ℕ` along a bijection with `ℤ`. -/
def shiftNat : Equiv.Perm ℕ :=
  Equiv.intEquivNat.symm.trans ((Equiv.addRight (1 : ℤ)).trans Equiv.intEquivNat)

theorem shiftNat_iterate (n m : ℕ) :
    shiftNat^[n] m = Equiv.intEquivNat (Equiv.intEquivNat.symm m + n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih]
    simp [shiftNat, add_assoc]

/-- A permutation of the labels without finite orbits. -/
def shiftLabel : Equiv.Perm Label := Equiv.prodCongr (Equiv.refl _) shiftNat

theorem permCube_iterate (σ : Equiv.Perm Label) (n : ℕ) (x : Cube) :
    (permCube σ)^[n] x = fun i ↦ x ((permCoord σ)^[n] i) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih]
    rfl

theorem permHomeo_iterate_base (σ : Equiv.Perm Label) (n : ℕ) (x : Cube) :
    (permHomeo σ)^[n] (base x) = base ((permCube σ)^[n] x) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply']; rfl

theorem permCoord_iterate_freeCoord (σ : Equiv.Perm Label) (n : ℕ) (q : Label) :
    (permCoord σ)^[n] (freeCoord q) = freeCoord ((σ : Label → Label)^[n] q) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply']
    simp [permCoord, freeCoord]

/-- An autohomeomorphism of infinite order. -/
theorem not_torsionHomeomorphismGroup : ¬ TorsionHomeomorphismGroup Space := by
  classical
  rintro ⟨h⟩
  obtain ⟨q₀⟩ := label_nonempty
  obtain ⟨n, hn, hid⟩ := h (permHomeo shiftLabel)
  let x : Cube := fun i ↦ decide (i = freeCoord q₀)
  have h1 := congrArg (fun f : Space → Space ↦ f (base x)) hid
  have h2 := congrFun (base.inj ((permHomeo_iterate_base shiftLabel n x).symm.trans h1))
    (freeCoord q₀)
  simp only [permCube_iterate, x] at h2
  have h2' : (permCoord shiftLabel)^[n] (freeCoord q₀) = freeCoord q₀ := by simpa using h2
  rw [permCoord_iterate_freeCoord] at h2'
  have h3 : (shiftLabel : Label → Label)^[n] q₀ = q₀ := congrArg Prod.snd h2'
  have h4 : ∀ k : ℕ, (shiftLabel : Label → Label)^[k] q₀ = ((q₀.1, shiftNat^[k] q₀.2) : Label) := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih => rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply']; rfl
  rw [h4 n, shiftNat_iterate] at h3
  have h5 : Equiv.intEquivNat (Equiv.intEquivNat.symm q₀.2 + n) =
      Equiv.intEquivNat (Equiv.intEquivNat.symm q₀.2 + 0) := by
    simpa using congrArg Prod.snd h3
  have h6 := Equiv.intEquivNat.injective h5
  omega

end TopologyByExample.UltrafilterCubeExtension
