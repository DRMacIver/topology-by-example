/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.GroupAction.Ring
public import TopologyByExample.Theorems.CWHopfBase
import Mathlib.Tactic.TypeStar

/-!
# Augmented graded chains in a homogeneous basis

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient ring varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [ChainCoefficients]

universe u

/-- The free vector space with basis `I`. -/
abbrev V (I : Type*) := I →₀ 𝕜

/-- Basis element as a chain. -/
def e {I : Type*} (i : I) : V I := Finsupp.single i 1

variable {I J K : Type*} {W : Type*} [AddCommGroup W] [Module 𝕜 W]

@[simp]
theorem extend_e (f : I → W) (i : I) : extend f (e i) = f i := by
  simp [e]

/-- Linear induction on chains, allowing an arbitrary scalar operation. -/
@[elab_as_elim]
theorem lin {P : V I → Prop} (x : V I) (zero : P 0)
    (add : ∀ x y, P x → P y → P (x + y)) (smul : ∀ (r : 𝕜) x, P x → P (r • x))
    (basis : ∀ i, P (e i)) : P x := by
  induction x using Finsupp.induction_linear with
  | zero => exact zero
  | add => exact add _ _ ‹_› ‹_›
  | single i r => simpa [e] using smul r _ (basis i)

/-- A map applied to a pair of basis indices extends bilinearly. -/
def bil (f : I → J → W) : V I →ₗ[𝕜] V J →ₗ[𝕜] W :=
  extend fun i ↦ extend (f i)

@[simp]
theorem bil_e (f : I → J → W) (i : I) (j : J) : bil f (e i) (e j) = f i j := by
  simp [bil]

/-- Tensor of chains in the product basis. -/
def tens : V I →ₗ[𝕜] V J →ₗ[𝕜] V (I × J) := bil fun i j ↦ e (i, j)

@[simp]
theorem tens_e (i : I) (j : J) : tens (e i) (e j) = e (i, j) := by simp [tens]

/-- Linear extension from elementary tensors. -/
def lift (f : V I →ₗ[𝕜] V J →ₗ[𝕜] W) : V (I × J) →ₗ[𝕜] W :=
  extend fun p ↦ f (e p.1) (e p.2)

@[simp]
theorem lift_tens (f : V I →ₗ[𝕜] V J →ₗ[𝕜] W) (x : V I) (y : V J) :
    lift f (tens x y) = f x y := by
  induction x using lin with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | smul r a ha => simp [ha]
  | basis i =>
    induction y using lin with
    | zero => simp
    | add a b ha hb => simp [ha, hb]
    | smul r a ha => simp [ha]
    | basis j => simp [lift]

/-- Homogeneous chains. -/
def G (deg : I → ℕ) (n : ℕ) : Submodule 𝕜 (V I) := Finsupp.supported 𝕜 𝕜 {i | deg i = n}

@[simp]
theorem e_mem (deg : I → ℕ) (i : I) : e i ∈ G deg (deg i) :=
  Finsupp.single_mem_supported _ _ rfl

/-- Induction inside a homogeneous component. -/
@[elab_as_elim]
theorem glin {deg : I → ℕ} {n : ℕ} {P : V I → Prop} {x : V I} (hx : x ∈ G deg n)
    (zero : P 0) (add : ∀ x y, P x → P y → P (x + y)) (smul : ∀ (r : 𝕜) x, P x → P (r • x))
    (basis : ∀ i, deg i = n → P (e i)) : P x := by
  classical
  have he : x = ∑ i ∈ x.support, x i • e i := by
    simp only [e, Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [← Finsupp.sum, Finsupp.sum_single]
  rw [he]
  exact Finset.sum_induction _ P add zero fun i hi ↦ smul _ _ (basis i
    ((Finsupp.mem_supported 𝕜 _).mp hx hi))

/-- The standard augmentation vanishes in positive degrees. -/
def aug (deg : I → ℕ) : V I →ₗ[𝕜] 𝕜 := extend fun i ↦ if deg i = 0 then 1 else 0

@[simp]
theorem aug_e (deg : I → ℕ) (i : I) : aug deg (e i) = if deg i = 0 then 1 else 0 := by
  simp [aug]

/-- An augmented chain complex presented in a graded basis. -/
structure Chains where
  /-- Basis. -/
  B : Type u
  /-- Degree of a basis vector. -/
  g : B → ℕ
  /-- Differential. -/
  d : V B →ₗ[𝕜] V B
  /-- Differential lowers degree, and vanishes in degree zero. -/
  dg : ∀ i, d (e i) ∈ G g (g i - 1)
  /-- No outgoing differential from degree zero. -/
  dz : ∀ i, g i = 0 → d (e i) = 0
  /-- Square zero. -/
  dd : ∀ x, d (d x) = 0
  /-- Augmentation kills boundaries. -/
  ad : ∀ x, aug g (d x) = 0

namespace Chains

variable (C : Chains.{u})

/-- A cycle with zero augmentation. -/
def Cycle (x : V C.B) : Prop := C.d x = 0 ∧ aug C.g x = 0

/-- The augmented complex is exact. -/
def Acyclic : Prop := ∀ n, ∀ x ∈ G C.g n, C.Cycle x → ∃ y ∈ G C.g (n + 1), C.d y = x

theorem d_mem {n : ℕ} {x : V C.B} (hx : x ∈ G C.g n) : C.d x ∈ G C.g (n - 1) := by
  refine glin hx (by simp) (fun a b ha hb ↦ ?_) (fun r a ha ↦ ?_) (fun i hi ↦ ?_)
  · rw [map_add]
    exact Submodule.add_mem _ ha hb
  · rw [map_smul]
    exact Submodule.smul_mem _ r ha
  · exact hi ▸ C.dg i

theorem d_zero {x : V C.B} (hx : x ∈ G C.g 0) : C.d x = 0 := by
  exact glin hx (by simp) (fun _ _ ha hb ↦ by simp [ha, hb])
    (fun r _ ha ↦ by simp [ha]) C.dz

theorem aug_zero {n : ℕ} {x : V C.B} (hx : x ∈ G C.g n) (hn : n ≠ 0) :
    aug C.g x = 0 := by
  exact glin hx (by simp) (fun _ _ ha hb ↦ by simp [ha, hb])
    (fun r _ ha ↦ by simp [ha]) (fun i hi ↦ by simp [hi, hn])

end Chains

end TopologyByExample.CWComplexes.Hopf
