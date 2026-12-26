/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.BasicHomogeneity
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Basic homogeneity of Cartesian powers

If a basically homogeneous space is homeomorphic to its square, then
every power is basically homogeneous. To shrink an open set inside a
given cylinder, combine all its finitely many restricted coordinates
into a single copy of the original space and shrink there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal
open scoped Cardinal

namespace TopologyByExample.Banach

variable {X : Type*} [TopologicalSpace X]

/-- Homeomorphism to the square implies homeomorphism to all positive finite powers. -/
theorem nonempty_finite_power_of_square (e : X ≃ₜ X × X) {κ : Type*} [Finite κ] [Nonempty κ] :
    Nonempty ((κ → X) ≃ₜ X) := by
  have hf : ∀ n : ℕ, Nonempty ((Fin (n + 1) → X) ≃ₜ X) := by
    intro n
    induction n with
    | zero => exact ⟨Homeomorph.piUnique fun _ : Fin 1 ↦ X⟩
    | succ n ih =>
      obtain ⟨u⟩ := ih
      exact ⟨(Fin.appendHomeomorph _ 1).symm.trans
        ((u.prodCongr (Homeomorph.piUnique fun _ : Fin 1 ↦ X)).trans e.symm)⟩
  let := Fintype.ofFinite κ
  obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero (Fintype.card_pos (α := κ)).ne'
  obtain ⟨f⟩ := hf n
  exact ⟨(Homeomorph.piCongrLeft (Y := fun _ ↦ X) (Fintype.equivFinOfCardEq hn)).trans f⟩

/-- Homeomorphism to the countable power implies homeomorphism to the square. -/
def squareOfCountablePower (e : X ≃ₜ (ℕ → X)) : X ≃ₜ X × X :=
  (((e.trans (Homeomorph.piCongrLeft (Y := fun _ ↦ X) Equiv.natSumNatEquivNat).symm).trans
    Homeomorph.sumArrowHomeomorphProdArrow).trans (e.symm.prodCongr e.symm))

namespace BasicallyHomogeneous

/-- Arbitrary Cartesian powers of a basically homogeneous space homeomorphic
to its square are basically homogeneous. -/
theorem power (h : BasicallyHomogeneous X) (e : X ≃ₜ X × X) (ι : Type*) :
    BasicallyHomogeneous (ι → X) := by
  classical
  cases finite_or_infinite ι with
  | inl hf => exact pi fun _ ↦ h
  | inr hi =>
    obtain ⟨U, hU, hb⟩ := h.exists_open
    refine of_open (hU.prod (isOpen_univ (X := ι → X))) fun x W hW hx ↦ ?_
    obtain ⟨s, u, hu, hsub⟩ := isOpen_pi_iff.mp hW x hx
    obtain ⟨i₀⟩ := (inferInstance : Nonempty ι)
    let t := insert i₀ s
    have : Nonempty ↥t := ⟨i₀, Finset.mem_insert_self _ _⟩
    let j : s → t := fun i ↦ ⟨i, Finset.mem_insert_of_mem i.property⟩
    let V : Set (t → X) := ⋂ i : s, (fun y : t → X ↦ y (j i)) ⁻¹' u i
    have hV : IsOpen V :=
      isOpen_iInter_of_finite fun i ↦ (hu i i.property).1.preimage (continuous_apply _)
    let a : (ι → X) ≃ₜ (t → X) × (↥((↑t : Set ι)ᶜ) → X) :=
      Homeomorph.piEquivPiSubtypeProd (· ∈ t) (fun _ ↦ X)
    have hax : (a x).1 ∈ V := mem_iInter.mpr fun i ↦ (hu i i.property).2
    obtain ⟨b⟩ := nonempty_finite_power_of_square e (κ := ↥t)
    let c := Homeomorph.piCongrLeft (Y := fun _ ↦ X)
      (Cardinal.eq.mp (mk_compl_finset_of_infinite t)).some
    obtain ⟨g, hg, hgs⟩ := hb (b (a x).1) _ (hV.preimage b.symm.continuous)
      (show b.symm (b (a x).1) ∈ V by rwa [b.symm_apply_apply])
    refine ⟨a.trans ((b.trans g).prodCongr c), ⟨hg, mem_univ _⟩, fun y hy ↦ ?_⟩
    have hy' : b.symm (b (a y).1) ∈ V := hgs (show g (b (a y).1) ∈ U from hy.1)
    rw [b.symm_apply_apply] at hy'
    exact hsub fun i hi ↦ mem_iInter.mp hy' ⟨i, hi⟩

/-- In particular this applies when the space absorbs its countable power. -/
theorem power_of_countable_power (h : BasicallyHomogeneous X) (e : X ≃ₜ (ℕ → X)) (ι : Type*) :
    BasicallyHomogeneous (ι → X) := h.power (squareOfCountablePower e) ι

end BasicallyHomogeneous

end TopologyByExample.Banach
