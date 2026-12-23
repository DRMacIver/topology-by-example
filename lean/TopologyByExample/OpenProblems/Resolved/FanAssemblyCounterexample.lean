/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanAssembly
public import TopologyByExample.OpenProblems.Resolved.FanCompact
public import TopologyByExample.OpenProblems.Resolved.FanDensityCp
import TopologyByExample.OpenProblems.Resolved.FanAssemblyAux
import TopologyByExample.Operators.Sum

/-!
# The convergent sequence and the density space

Write `K` for a convergent sequence with its limit and `D` for the density space.
The disjoint sum `D ⊕ K` retracts onto `D`, so it cannot be a k-space. On pointwise
function spaces the sum becomes a product. The triangular homeomorphism absorbs
the difference coordinates of `D` into the null sequence from `K`. Its remaining
coordinate goes at the front of that sequence.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.FanAssembly

open TkachukCpVol4 Carry

/-- Restricting to the two summands separates the evaluations into two families. -/
def cpSum (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] :
    CpSpace (X ⊕ Y) ≃ₜ CpSpace X × CpSpace Y where
  toFun f :=
    (⟨f.val ∘ Sum.inl, f.prop.comp continuous_inl⟩, ⟨f.val ∘ Sum.inr, f.prop.comp continuous_inr⟩)
  invFun p := ⟨Sum.elim p.1.val p.2.val, p.1.prop.sumElim p.2.prop⟩
  left_inv f := by
    apply Subtype.ext
    funext z
    cases z <;> rfl
  right_inv p := rfl
  continuous_toFun := by
    have ev (z : X ⊕ Y) : Continuous (fun f : CpSpace (X ⊕ Y) ↦ f.val z) :=
      (continuous_apply z).comp continuous_subtypeVal
    exact ((continuous_pi fun x ↦ ev (.inl x)).subtype_mk _).prodMk
      ((continuous_pi fun y ↦ ev (.inr y)).subtype_mk _)
  continuous_invFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro z
    cases z with
    | inl x =>
      have hv : Continuous (fun p : CpSpace X × CpSpace Y ↦ p.1.val) :=
        continuous_subtypeVal.comp continuous_fst
      exact (continuous_apply x).comp hv
    | inr y =>
      have hv : Continuous (fun p : CpSpace X × CpSpace Y ↦ p.2.val) :=
        continuous_subtypeVal.comp continuous_snd
      exact (continuous_apply y).comp hv

private def cons (p : ℝ × Null) : ℕ → ℝ
  | 0 => p.1
  | n + 1 => p.2.val n

/-- Inserting one free coordinate preserves convergence to zero. -/
def shift : ℝ × Null ≃ₜ Null where
  toFun p := ⟨cons p, (tendsto_add_atTop_iff_nat (f := cons p) 1).mp p.2.prop⟩
  invFun x := (x.val 0, ⟨fun n ↦ x.val (n + 1), (tendsto_add_atTop_iff_nat 1).mpr x.prop⟩)
  left_inv p := rfl
  right_inv x := by
    apply Subtype.ext
    funext n
    cases n <;> rfl
  continuous_toFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro n
    cases n with
    | zero => exact continuous_fst
    | succ i =>
      have hv : Continuous (fun p : ℝ × Null ↦ p.2.val) :=
        continuous_subtypeVal.comp continuous_snd
      exact (continuous_apply i).comp hv
  continuous_invFun := by
    have ev (n : ℕ) : Continuous (fun x : Null ↦ x.val n) :=
      (continuous_apply n).comp continuous_subtypeVal
    exact (ev 0).prodMk ((continuous_pi fun i ↦ ev (i + 1)).subtype_mk _)

/-- An extra copy of the density space leaves the pointwise function space unchanged. -/
def cpHomeo (c : Codec) :
    CpSpace (FanDensity.Space ⊕ OnePoint ℕ) ≃ₜ CpSpace (OnePoint ℕ) := by
  let D : CpSpace FanDensity.Space ≃ₜ ℝ × Entries := FanDensity.homeo
  let K : CpSpace (OnePoint ℕ) ≃ₜ ℝ × Null := FanCompact.cpHomeomorph
  let absorb : Entries × Null ≃ₜ Null :=
    ((Homeomorph.refl Entries).prodCongr auxHomeo.symm).trans ((homeo c).trans auxHomeo)
  exact (cpSum _ _).trans <| (D.prodCongr K).trans <|
    (Homeomorph.prodProdProdComm ℝ Entries ℝ Null).trans <|
    ((Homeomorph.refl (ℝ × ℝ)).prodCongr absorb).trans <|
    (Homeomorph.prodAssoc ℝ ℝ Null).trans <|
    ((Homeomorph.refl ℝ).prodCongr shift).trans K.symm

/-- A compact set in the sum maps to a compact set under the retraction, so every
test for closedness on the density space pulls back to a test on the sum. -/
theorem not_kSpace (Y : Type) [TopologicalSpace Y] : ¬ IsKSpace (FanDensity.Space ⊕ Y) := by
  intro h
  apply FanDensity.not_kSpace
  intro F hF
  let r : FanDensity.Space ⊕ Y → FanDensity.Space :=
    Sum.elim id (fun _ ↦ FanDensity.Space.tip)
  have hr : Continuous r := continuous_id.sumElim continuous_const
  have hc : IsClosed (r ⁻¹' F) := by
    apply h
    intro L hL
    let j : L → (r '' L) := fun x ↦ ⟨r x.val, mem_image_of_mem r x.prop⟩
    have hj : Continuous j := (hr.comp continuous_subtypeVal).subtype_mk _
    exact (hF (r '' L) (hL.image hr)).preimage hj
  exact hc.preimage (continuous_inl (Y := Y))

private theorem t35_sum : T35Space (FanDensity.Space ⊕ OnePoint ℕ) := by
  let _ := FanDensity.t35
  let _ := FanCompact.t35
  exact ⟨⟩

/-- Tkachuk 4.2.17. -/
theorem not_preservesKOmega (c : Codec) : ¬ TEquivPreservesKOmega :=
  fun h ↦ not_kSpace _ (h _ _ FanCompact.t35 t35_sum ⟨(cpHomeo c).symm⟩ FanCompact.kOmega).2

/-- Tkachuk 4.2.18, k-space case. -/
theorem not_toCompactIsKSpace (c : Codec) : ¬ TEquivToCompactIsKSpace :=
  fun h ↦ not_kSpace _ (h _ _ t35_sum FanCompact.t35 FanCompact.compact FanCompact.t2 ⟨cpHomeo c⟩)

/-- Tkachuk 4.2.18, k-omega case. -/
theorem not_toCompactIsKOmega (c : Codec) : ¬ TEquivToCompactIsKOmega :=
  fun h ↦ not_kSpace _
    (h _ _ t35_sum FanCompact.t35 FanCompact.compact FanCompact.t2 ⟨cpHomeo c⟩).2

end TopologyByExample.OpenProblems.Solutions.FanAssembly
