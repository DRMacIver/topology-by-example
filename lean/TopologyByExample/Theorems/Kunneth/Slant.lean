/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Kunneth.Splitting
import Mathlib.LinearAlgebra.Isomorphisms

/-!
# Pairing the second factor of a singular cross product

A linear form on the second chain complex vanishing on boundaries
contracts the tensor differential to the first differential. Composing
with the inverse chain equivalence gives a map on homology without
a freeness assumption on the first factor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.Kunneth

open CWComplexes.Hopf CWComplexes.Hopf.Splitting

universe u

set_option linter.concreteInstances false

variable [ChainCoefficients]

variable {A B : Chains.{u}} (p : V B.B →ₗ[𝕜] 𝕜)

/-- Contract the second factor against a functional. -/
def contract (A : Chains.{u}) : V (A.B × B.B) →ₗ[𝕜] V A.B :=
  lift (((LinearMap.lsmul 𝕜 (V A.B)).comp p).flip)

theorem contract_tens (x : V A.B) (y : V B.B) :
    contract p A (tens x y) = p y • x := by rw [contract, lift_tens]; rfl

variable (hp : ∀ y, p (B.d y) = 0)

include hp in
theorem contract_d (x : V (A.B × B.B)) :
    contract p A ((tensor A B).d x) = A.d (contract p A x) := by
  induction x using lin with
  | zero => simp only [map_zero]
  | add _ _ ha hb => simp only [map_add, ha, hb]
  | smul _ _ ha => simp only [map_smul, ha]
  | basis z =>
    obtain ⟨i, j⟩ := z
    rw [← tens_e, d_tens, map_add, contract_tens, contract_tens, hp, zero_smul,
      add_zero, contract_tens, map_smul]

/-- The induced contraction of total cycles. -/
def contractCycle (hp : ∀ y, p (B.d y) = 0) :
    Cycles (tensor A B) →ₗ[𝕜] Cycles A :=
  ((contract p A).comp (Cycles _).subtype).codRestrict _ fun x ↦ by
    change A.d (contract p A x.val) = 0
    rw [← contract_d p hp, show (tensor A B).d x.val = 0 from x.property, map_zero]

theorem contractCycle_apply (x : Cycles (tensor A B)) :
    (contractCycle p hp x).val = contract p A x.val := rfl

theorem contractCycle_tens (x : Cycles A) (y : Cycles B) :
    contractCycle p hp (tensorCycle x y) = p y.val • x :=
  Subtype.ext (contract_tens p x.val y.val)

variable (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
  (q' : V (SX Y) →ₗ[𝕜] 𝕜) (hq : ∀ y, q' ((sing Y).d y) = 0)

/-- Slant by a cocycle on the second space, followed by projection to
degree i homology of the first space. -/
def slantCycles (i : ℕ) : Cycles (sing (X × Y)) →ₗ[𝕜] SingularHomology 𝕜 X i :=
  (readClass X i).comp ((contractCycle (A := sing X) (B := sing Y) q' hq).comp
    (cyclesMap (reverse X Y)))

theorem slantCycles_zero (i : ℕ) (z : Cycles (sing (X × Y))) {w : V (SX (X × Y))}
    (hw : (sing (X × Y)).d w = z.val) : slantCycles X Y q' hq i z = 0 := by
  apply readClass_zero X i _ (w := contract (B := sing Y) q' (sing X) ((reverse X Y).app w))
  change _ = contract (B := sing Y) q' (sing X) ((reverse X Y).app z.val)
  rw [← contract_d (A := sing X) (B := sing Y) q' hq, (reverse X Y).d, hw]

/-- Descend the slant to classes of a given total degree. -/
def slant (n i : ℕ) :
    SingularHomology 𝕜 (X × Y) n →ₗ[𝕜] SingularHomology 𝕜 X i :=
  (q _ n).liftOfSurjective (onto _ n)
    ⟨(slantCycles X Y q' hq i).comp (includeCycle _ n), fun z hz ↦ by
      obtain ⟨w, hw⟩ := include_boundary _ n z hz
      exact slantCycles_zero X Y q' hq i _ hw⟩

theorem slant_read (n i : ℕ) (z : Cycles (sing (X × Y)))
    (hz : z.val ∈ G (sing (X × Y)).g n) :
    slant X Y q' hq n i (readClass _ n z) = slantCycles X Y q' hq i z := by
  change slant X Y q' hq n i (q _ n (projectCycle _ n z)) = _
  rw [slant, LinearMap.equivOfSurjective_apply, LinearMap.comp_apply, include_project _ _ _ hz]

theorem slantCycles_forward (i : ℕ) (z : Cycles (tensor (sing X) (sing Y))) :
    slantCycles X Y q' hq i (cyclesMap (forward X Y) z) =
      readClass X i (contractCycle (B := sing Y) q' hq z) := by
  obtain ⟨w, hw⟩ := reverse_forward X Y (x := z.val) z.property
  apply readClass_congr X i _ _ (w := contract (B := sing Y) q' (sing X) w)
  rw [← contract_d (A := sing X) (B := sing Y) q' hq, hw, map_sub]
  rfl

end TopologyByExample.Kunneth
