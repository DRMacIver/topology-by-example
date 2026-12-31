/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.ShortWeight
public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.Perpendicular

/-!
# A highest vector of weight one or two

On any stable subspace the diagonal generator acts symmetrically.
If the action is nontrivial then some weight is nonzero, and raising
from negative weights gives a positive one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample.MaltsevCompact.Lie

attribute [local instance 100] LieRing.ofAssociativeRing

variable {ι : Type} [Fintype ι] [DecidableEq ι] {S : Closed ι}

namespace Action

variable (R : Action S 1)

attribute [local instance] tracePair

open SpecialTwo Standard
open scoped InnerProductSpace

variable {R} {I W : Submodule ℂ (Mat ι)}

theorem Stable.perp (hi : R.Stable I) (hw : R.Stable W) : R.Stable (I ⊓ Wᗮ) := by
  intro X v hv
  refine ⟨hi X hv.1, bracket_orthogonal ?_ hv.2⟩
  rw [← R.adj]
  exact hw Xᴴ

theorem Short.mono (ht : R.Short I) (h : W ≤ I) : R.Short W :=
  fun _ hv ↦ ht (h hv)

theorem Stable.scales (hs : R.Stable I) (h : ∃ x ∈ I, ⁅R.hh, x⁆ ≠ 0) :
    ∃ v ∈ I, v ≠ 0 ∧ ∃ z : ℂ, z ≠ 0 ∧ ⁅R.hh, v⁆ = z • v := by
  let f : Module.End ℂ I :=
    { toFun x := ⟨⁅R.hh, x.val⁆, hs (coroot 1 0) x.property⟩
      map_add' x y := Subtype.ext (lie_add _ _ _)
      map_smul' z x := Subtype.ext (lie_smul _ _ _) }
  have hf : f.IsSymmetric := by
    intro x y
    change inner ℂ (⁅R.hh, x.val⁆ : Mat ι) y.val = inner ℂ x.val (⁅R.hh, y.val⁆ : Mat ι)
    rw [inner_bracket, R.hh_adj]
  have ht : ⨆ z, Module.End.eigenspace f z = ⊤ :=
    Submodule.orthogonal_eq_bot_iff.mp hf.orthogonalComplement_iSup_eigenspaces_eq_bot
  by_contra hn
  obtain ⟨x, hx, hne⟩ := h
  have hk : ⨆ z, Module.End.eigenspace f z ≤ LinearMap.ker f := by
    refine iSup_le fun z v hv ↦ LinearMap.mem_ker.mpr ?_
    have he := Module.End.mem_eigenspace_iff.mp hv
    by_cases h₁ : z = 0
    · rw [he, h₁, zero_smul]
    by_cases h₂ : v.val = 0
    · rw [show v = 0 from Subtype.ext h₂, map_zero]
    exact (hn ⟨_, v.property, h₂, z, h₁, congrArg Subtype.val he⟩).elim
  rw [ht] at hk
  exact hne (congrArg Subtype.val (LinearMap.mem_ker.mp (hk
    (show (⟨x, hx⟩ : I) ∈ ⊤ from Submodule.mem_top))))

theorem positive (hs : R.Stable I) (ht : R.Short I) (h : ∃ x ∈ I, ⁅R.hh, x⁆ ≠ 0) :
    ∃ v ∈ I, v ≠ 0 ∧ (⁅R.hh, v⁆ = (1 : ℂ) • v ∨ ⁅R.hh, v⁆ = (2 : ℂ) • v) := by
  obtain ⟨v, hi, hn, z, hz, hv⟩ := hs.scales h
  rcases ht hi hn z hv with rfl | rfl | rfl | rfl | rfl
  · refine ⟨_, hs (mu 1 0 1) (hs (mu 1 0 1) hi), raise_twice hs ht hi hn hv,
      Or.inr ?_⟩
    simpa only [add_neg_cancel, add_zero, ee] using shift_up (shift_up hv)
  · refine ⟨_, hs (mu 1 0 1) hi, (raise_low hs ht hi hn (Or.inl rfl) hv).1,
      Or.inl ?_⟩
    simpa only [show (2 + -1 : ℂ) = 1 by norm_num, ee] using shift_up hv
  · exact (hz rfl).elim
  · exact ⟨_, hi, hn, Or.inl hv⟩
  · exact ⟨_, hi, hn, Or.inr hv⟩

theorem annihilate (hs : R.Stable I) (ho : R.ρ 1 = 0)
    (h : ¬ ∃ x ∈ I, ⁅R.hh, x⁆ ≠ 0) (X : Mat₂) {v : Mat ι} (hv : v ∈ I) :
    ⁅R.ρ X, v⁆ = 0 := by
  have he (x) (hx : x ∈ I) : ⁅R.hh, x⁆ = 0 := by
    exact Classical.byContradiction fun hn ↦ h ⟨x, hx, hn⟩
  have hp : ⁅R.ee, v⁆ = 0 := by
    apply (smul_eq_zero.mp (show (2 : ℂ) • ⁅R.ee, v⁆ = 0 from ?_)).resolve_left
      (by norm_num)
    rw [← smul_lie, ← R.hh_ee, lie_lie, he ⁅R.ee, v⁆ (hs (mu 1 0 1) hv),
      he _ hv, lie_zero, sub_zero]
  have hq : ⁅R.ff, v⁆ = 0 := by
    apply (smul_eq_zero.mp (show (-2 : ℂ) • ⁅R.ff, v⁆ = 0 from ?_)).resolve_left
      (by norm_num)
    rw [← smul_lie, ← R.hh_ff, lie_lie, he ⁅R.ff, v⁆ (hs (mu 1 1 0) hv),
      he _ hv, lie_zero, sub_zero]
  rw [R.expand ho, add_lie, add_lie, smul_lie, smul_lie, smul_lie, he _ hv, hp, hq,
    smul_zero, smul_zero, smul_zero, add_zero, add_zero]

end Action

end TopologyByExample.MaltsevCompact.Lie
