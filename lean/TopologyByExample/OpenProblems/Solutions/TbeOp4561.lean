/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Solutions.TbeOp3110

/-!
# TBE-OP-4561: The `Z`-Isbell topology `t_1^Z` on `C(Y, Z)` need not be regular

We disprove `QagtPartQ2.GeorgiouZIsbellTopologyRegular`
(Georgiou, QAGT 32(1), Question 1, p. 31): there exist a topological space `Y` (the Arens–Fort
space `ArensFort`) and a regular space `Z` (`Bool`, discrete) such that
`(C(Y, Z), zIsbellTopology Y Z)` is not regular.

## Proof

Using the Arens–Fort space `ArensFort`, Scott-open family `scottH`, and unified theorem
`TbeOp3110.not_regular_of_isSplitting_of_isOpen_openGH`:
1. Every clopen subset `S ⊆ ArensFort` lies in `zOpenSets ArensFort Bool` (preimage of `{true}`
   under `clopenInd S`). Since every `U ∈ scottH` contains `infty` and is open, it is clopen, so
   `scottH` is `Bool`-Scott-open (`IsZScottOpen ArensFort Bool scottH`), making `openGH` open in
   `zIsbellTopology ArensFort Bool`.
2. `zIsbellTopology ArensFort Bool` is splitting: given continuous `g : X × ArensFort → Bool` and a
   generator `S = {f | f ⁻¹' W ∈ K}`, every `y ∈ U₀ := {y | g (x₀, y) ∈ W}` has an open product
   neighborhood `A_y × B'_y` mapping into `W` whose second factor shrinks to a clopen neighborhood
   `B_y ∈ zOpenSets ArensFort Bool` (`{pt m n}` at grid points, `B'_y` itself at `infty`), so
   `IsZScottOpen` yields a finite subunion in `K`.
3. By `TbeOp3110.not_regular_of_isSplitting_of_isOpen_openGH`, `zIsbellTopology ArensFort Bool` is
   not regular.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4561

open TopologyByExample.OpenProblems.QagtPartQ2
open TopologyByExample.OpenProblems.Solutions.TbeOp3110
open Set Topology

/-- Every clopen subset of `ArensFort` is `Bool`-open. -/
lemma mem_zOpenSets_of_isClopen {S : Set ArensFort} (hS : IsClopen S) :
    S ∈ zOpenSets ArensFort Bool := by
  refine ⟨clopenInd S hS, {true}, isOpen_discrete _, ?_⟩
  ext y
  simp

/-- Every `Bool`-open subset of `ArensFort` is open. -/
lemma isOpen_of_mem_zOpenSets {S : Set ArensFort} (hS : S ∈ zOpenSets ArensFort Bool) :
    IsOpen S := by
  rcases hS with ⟨f, U, hU, rfl⟩
  exact f.continuous.isOpen_preimage U hU

/-- `scottH` is `Bool`-Scott-open in `ArensFort`. -/
lemma isZScottOpen_scottH : IsZScottOpen ArensFort Bool scottH := by
  refine ⟨fun W hW => mem_zOpenSets_of_isClopen (isClopen_of_isOpen_of_infty_mem hW.1 hW.2.1),
    fun W₁ W₂ hW₁ hW₂ hsub => scottH_upward W₁ hW₁ W₂ (isOpen_of_mem_zOpenSets hW₂) hsub, ?_⟩
  intro 𝒰 h𝒰 hU
  obtain ⟨ℱ, hℱsub, hℱH⟩ :=
    scottH_cover_compact 𝒰 (fun W hW => isOpen_of_mem_zOpenSets (h𝒰 W hW)) hU
  refine ⟨ℱ, fun W hW => hℱsub hW, ?_⟩
  simpa [sUnion_eq_biUnion] using hℱH

/-- `openGH` is open in `zIsbellTopology ArensFort Bool`. -/
lemma isOpen_openGH_zIsbell :
    @IsOpen C(ArensFort, Bool) (zIsbellTopology ArensFort Bool) openGH :=
  TopologicalSpace.isOpen_generateFrom_of_mem
    ⟨scottH, {true}, isZScottOpen_scottH, isOpen_discrete _, rfl⟩

/-- `zIsbellTopology ArensFort Bool` is a splitting topology. -/
lemma isSplitting_zIsbell : IsSplitting (zIsbellTopology ArensFort Bool) := by
  classical
  intro X _ g hg
  rw [continuous_generateFrom_iff]
  rintro S ⟨H, W, ⟨hHz, hHup, hHcomp⟩, hW, rfl⟩
  rw [isOpen_iff_forall_mem_open]
  intro x₀ hx₀
  let U₀ : Set ArensFort := {y : ArensFort | g (x₀, y) ∈ W}
  have hU₀ : U₀ ∈ H := hx₀
  have hnbhd : ∀ y : U₀, ∃ A : Set X, ∃ B : Set ArensFort,
      IsOpen A ∧ x₀ ∈ A ∧ B ∈ zOpenSets ArensFort Bool ∧ y.val ∈ B ∧
      ∀ a ∈ A, ∀ b ∈ B, g (a, b) ∈ W := by
    intro y
    have hmem : (x₀, y.val) ∈ g ⁻¹' W := y.property
    obtain ⟨A, B', hAo, hB'o, hxA, hyB', hAB'⟩ :=
      isOpen_prod_iff.mp (hg.isOpen_preimage W hW) x₀ y.val hmem
    cases hy : y.val with
    | infty =>
      have hinfB' : ArensFort.infty ∈ B' := hy ▸ hyB'
      refine ⟨A, B', hAo, hxA,
        mem_zOpenSets_of_isClopen (isClopen_of_isOpen_of_infty_mem hB'o hinfB'), hinfB',
        fun a ha b hb => hAB' ⟨ha, hb⟩⟩
    | pt m n =>
      refine ⟨A, {ArensFort.pt m n}, hAo, hxA,
        mem_zOpenSets_of_isClopen (isClopen_singleton_pt m n), rfl, ?_⟩
      intro a ha b hb
      rw [mem_singleton_iff] at hb
      exact hAB' ⟨ha, by rw [hb, ← hy]; exact hyB'⟩
  choose A B hAo hxA hBz hyB hAB using hnbhd
  let 𝒰 : Set (Set ArensFort) := range B
  have h𝒰z : ∀ U ∈ 𝒰, U ∈ zOpenSets ArensFort Bool := by
    rintro _ ⟨y, rfl⟩; exact hBz y
  have hU₀eq : ⋃₀ 𝒰 = U₀ := by
    ext y
    constructor
    · rintro ⟨_, ⟨y', rfl⟩, hyB'⟩
      exact hAB y' x₀ (hxA y') y hyB'
    · intro hy
      exact ⟨B ⟨y, hy⟩, ⟨⟨y, hy⟩, rfl⟩, hyB ⟨y, hy⟩⟩
  obtain ⟨ℱ, hℱsub, hℱH⟩ := hHcomp 𝒰 h𝒰z (hU₀eq.symm ▸ hU₀)
  have hpick : ∀ U : ℱ, ∃ y : U₀, B y = U.val := fun U => hℱsub U.val U.property
  choose yOf hyOf using hpick
  let Aint : Set X := ⋂ U : ℱ, A (yOf U)
  refine ⟨Aint, ?_, isOpen_iInter_of_finite (fun U => hAo (yOf U)),
    mem_iInter.mpr (fun U => hxA (yOf U))⟩
  intro x hx
  have hsub : (⋃ U ∈ ℱ, U) ⊆ {y : ArensFort | g (x, y) ∈ W} := by
    rintro y hy
    simp only [mem_iUnion] at hy
    rcases hy with ⟨U, hUmem, hyU⟩
    have hxA' : x ∈ A (yOf ⟨U, hUmem⟩) := mem_iInter.mp hx ⟨U, hUmem⟩
    have hyB' : y ∈ B (yOf ⟨U, hUmem⟩) := by rwa [hyOf ⟨U, hUmem⟩]
    exact hAB (yOf ⟨U, hUmem⟩) x hxA' y hyB'
  let fx : C(ArensFort, Bool) := ⟨fun y => g (x, y),
    hg.comp ((continuous_const : Continuous fun _ : ArensFort => x).prodMk continuous_id)⟩
  have hUxz : {y : ArensFort | g (x, y) ∈ W} ∈ zOpenSets ArensFort Bool :=
    ⟨fx, W, hW, rfl⟩
  exact hHup _ _ hℱH hUxz hsub

/-- Disproof of `QagtPartQ2.GeorgiouZIsbellTopologyRegular` (TBE-OP-4561). -/
theorem disproved : ¬ GeorgiouZIsbellTopologyRegular := by
  intro h
  exact not_regular_of_isSplitting_of_isOpen_openGH (zIsbellTopology ArensFort Bool)
    isSplitting_zIsbell isOpen_openGH_zIsbell (h ArensFort Bool inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp4561
