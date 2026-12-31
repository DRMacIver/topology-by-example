/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.Ideal
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Triple

/-!
# A root belonging to an ideal

If the only weight on an ideal is zero, the ideal lies in the
centralizer of the Cartan space. This centralizer is abelian by
maximality. A nonzero ideal in a centre-free algebra therefore has a
nonzero weight, and it contains the full corresponding root space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample.MaltsevCompact.Lie

attribute [local instance 100] LieRing.ofAssociativeRing

variable {ι : Type} [Fintype ι] [DecidableEq ι] {S : Closed ι}

attribute [local instance] tracePair

open scoped InnerProductSpace

variable {I : Submodule ℂ (Mat ι)}

namespace Cartan

variable {T : Cartan S} {X Y : Mat ι}

theorem HasWeight.zero_add (hx : T.HasWeight 0 X) (hy : T.HasWeight 0 Y) :
    T.HasWeight 0 (X + Y) := by
  refine ⟨S.cx.add_mem hx.mem hy.mem, fun A ↦ ?_⟩
  rw [lie_add, hx.bracket, hy.bracket, smul_add]

theorem HasWeight.zero_commute (hx : T.HasWeight 0 X) (hy : T.HasWeight 0 Y) :
    ⁅X, Y⁆ = (0 : Mat ι) := by
  have ha (z : ℂ) : z • X + (z • X)ᴴ ∈ T.space := by
    have h := (hx.scale z).adjoint
    rw [neg_zero] at h
    exact ((hx.scale z).zero_add h).in_space
      (by rw [conjTranspose_add, conjTranspose_conjTranspose, add_comm])
  have hb (z : ℂ) : ⁅z • X + (z • X)ᴴ, Y⁆ = (0 : Mat ι) := by
    simpa only [LinearMap.zero_apply, Complex.ofReal_zero, zero_smul] using
      hy.bracket ⟨_, ha z⟩
  have h₁ := hb 1
  rw [one_smul, add_lie] at h₁
  have h₂ := hb Complex.I
  rw [conjTranspose_smul, show star Complex.I = -Complex.I from Complex.conj_I,
    add_lie, smul_lie, smul_lie, neg_smul, ← sub_eq_add_neg, ← smul_sub] at h₂
  have he := sub_eq_zero.mp ((smul_eq_zero.mp h₂).resolve_left Complex.I_ne_zero)
  rw [← he, ← two_smul ℂ] at h₁
  exact (smul_eq_zero.mp h₁).resolve_left two_ne_zero

/-- The nonzero weight occurs inside this subspace. -/
def RootIn (T : Cartan S) (I : Submodule ℂ (Mat ι)) (α : T.Weight) : Prop :=
  α ≠ 0 ∧ ∃ X ∈ I, X ≠ 0 ∧ T.HasWeight α X

theorem RootIn.root {α : T.Weight} (ha : T.RootIn I α) : T.IsRoot α := by
  obtain ⟨ha, X, _, hn, hx⟩ := ha
  exact hx.root ha hn

end Cartan

namespace MatrixIdeal

variable (h : MatrixIdeal S I) {T : Cartan S}

include h

theorem root_in (hc : CentreFree S) (hn : I ≠ ⊥) (T : Cartan S) :
    ∃ α, T.RootIn I α := by
  by_contra he
  have hw (X) (hx : X ∈ I) : T.HasWeight 0 X := by
    refine ⟨h.le hx, fun A ↦ ?_⟩
    let W : Submodule ℂ (Mat ι) :=
      { carrier := {Y | ⁅A.val, Y⁆ = (0 : Mat ι)}
        zero_mem' := lie_zero _
        add_mem' := fun {Y Z} hy hz ↦ by
          change ⁅A.val, Y + Z⁆ = (0 : Mat ι)
          rw [lie_add, show ⁅A.val, Y⁆ = _ from hy, show ⁅A.val, Z⁆ = _ from hz, add_zero]
        smul_mem' := fun z Y hy ↦ by
          change ⁅A.val, z • Y⁆ = (0 : Mat ι)
          rw [lie_smul, show ⁅A.val, Y⁆ = _ from hy, smul_zero] }
    have hle : I ≤ W := by
      refine h.weights_span T W fun α Y hy hny hα ↦ ?_
      have ha : α = 0 := Classical.byContradiction fun hne ↦
        he ⟨α, hne, Y, hy, hny, hα⟩
      change ⁅A.val, Y⁆ = (0 : Mat ι)
      rw [hα.bracket, ha, LinearMap.zero_apply, Complex.ofReal_zero, zero_smul]
    rw [LinearMap.zero_apply, Complex.ofReal_zero, zero_smul]
    exact hle hx
  apply hn
  exact eq_bot_iff.mpr fun X hx ↦ h.centre hc hx fun Y hy ↦
    (hw Y hy).zero_commute (hw X hx)

theorem weight_mem {α : T.Weight} (ha : T.RootIn I α) {Y : Mat ι}
    (hy : T.HasWeight α Y) : Y ∈ I := by
  obtain ⟨ha, X, hx, hn, hα⟩ := ha
  let A : T.space := ⟨⁅X, Xᴴ⁆, hα.self_bracket⟩
  have hp : 0 < α A := hα.self_pos ha hn
  have ht : A.val ∈ I := h.right hx (S.cx_adjoint hα.mem)
  have he := h.right ht hy.mem
  rw [hy.bracket] at he
  exact (I.smul_mem_iff (Complex.ofReal_ne_zero.mpr hp.ne')).mp he

theorem triple_mem {α : T.Weight} (ha : T.RootIn I α) (p : Cartan.Triple α) :
    p.e ∈ I ∧ p.h.val ∈ I ∧ p.eᴴ ∈ I := by
  have he := h.weight_mem ha p.weight
  have hh : p.h.val ∈ I := by
    rw [← p.comm]
    exact h.right he (S.cx_adjoint p.weight.mem)
  have hf := h.right hh p.weight.adjoint.mem
  rw [IsSl2Triple.lie_lie_smul_f ℂ p.sl, Submodule.neg_mem_iff] at hf
  exact ⟨he, hh, (I.smul_mem_iff two_ne_zero).mp hf⟩

end MatrixIdeal

end TopologyByExample.MaltsevCompact.Lie
