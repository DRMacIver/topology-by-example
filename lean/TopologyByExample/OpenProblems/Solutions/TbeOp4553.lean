/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.TbeOp4552

/-!
# TBE-OP-4553: Universal normal `T₁`-space of weak density at most `τ`

We prove `QagtPartQ3.BeshimovUniversalNormalSpaceBoundedWeakDensity`
(Beshimov et al., QAGT 44(1), Problem 2.29, p. 10): for every infinite cardinal `τ`, there exists a
normal `T₁`-space `T` of weak density at most `τ` into which every normal `T₁`-space `X` of weak
density at most `τ` embeds topologically.

## Proof

Given `τ : Cardinal.{0}` with `ℵ₀ ≤ τ`, let `K := τ.out`, `J := K → Bool`, and take the same
Tychonoff cube `T := J → unitInterval` from `TbeOp4552`:

1. **`HasWeakDensityLe T τ`:** By `TbeOp4552.exists_dense_subset_cube`, `T` has a dense subset `D`
   of cardinality `≤ τ`. Taking `ι := ↥D` and `ℬ d := {U | IsOpen U ∧ d.val ∈ U}` gives at most
   `τ` centered families of nonempty open sets whose union is a `π`-base of `T`.
2. **Universality:** Let `X` be a normal `T₁`-space with `HasWeakDensityLe X τ`, witnessed by
   `ι : Type` (`#ι ≤ τ`) and centered families `ℬ : ι → Set (Set X)` forming a `π`-base. Define
   `Φ : RegOpen X → Set ι` by `Φ R := {i : ι | ∃ U ∈ ℬ i, U ⊆ R.val}`. If `Φ R₁ = Φ R₂`, then
   for any `x ∈ R₁` and open `W ∋ x`, the `π`-base property yields `U ∈ ℬ i` with `U ⊆ W ∩ R₁`,
   so `i ∈ Φ R₁ = Φ R₂`, yielding `U' ∈ ℬ i` with `U' ⊆ R₂`; centeredness gives
   `(U ∩ U').Nonempty`, hence `(W ∩ R₂).Nonempty`. Thus `R₁ ⊆ closure R₂` and symmetrically
   `R₂ ⊆ closure R₁`, forcing `R₁ = R₂`. Hence `#(RegOpen X) ≤ #(Set ι) = 2 ^ #ι ≤ 2 ^ τ = #J`,
   and `TbeOp4552.exists_isEmbedding_cube_of_mk_regOpen_le` produces a topological embedding
   `X → T`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4553

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp4552
open Set Cardinal

/-- Every space with a dense subset of cardinality `≤ τ` has weak density at most `τ`. -/
lemma hasWeakDensityLe_of_dense {T : Type} [TopologicalSpace T] {τ : Cardinal.{0}}
    {D : Set T} (hDdense : Dense D) (hDcard : #D ≤ τ) : HasWeakDensityLe T τ := by
  refine ⟨↥D, fun d ↦ {U : Set T | IsOpen U ∧ d.val ∈ U}, hDcard, ?_, ?_⟩
  · intro d
    refine ⟨fun U hU ↦ ⟨hU.1, ⟨d.val, hU.2⟩⟩, ?_⟩
    intro F hF
    refine ⟨d.val, mem_iInter₂.mpr fun U hU ↦ (hF (Finset.mem_coe.mpr hU)).2⟩
  · intro V hVo hVne
    obtain ⟨x, hxV, hxD⟩ := hDdense.inter_open_nonempty V hVo hVne
    exact ⟨⟨x, hxD⟩, V, ⟨hVo, hxV⟩, Subset.rfl⟩

/-- **TBE-OP-4553** is true: for every infinite cardinal `τ`, the Tychonoff cube `[0, 1]^(2^τ)`
is a universal normal `T₁`-space of weak density at most `τ`. -/
theorem proved : QagtPartQ3.BeshimovUniversalNormalSpaceBoundedWeakDensity := by
  intro τ hτ
  let K : Type := τ.out
  have hKcard : #K = τ := Cardinal.mk_out τ
  have _ : Infinite K := Cardinal.infinite_iff.mpr (hKcard ▸ hτ)
  let J : Type := K → Bool
  have _ : Infinite J := by
    refine Cardinal.infinite_iff.mpr ?_
    calc
      ℵ₀ ≤ τ := hτ
      _ = #K := hKcard.symm
      _ ≤ (2 : Cardinal.{0}) ^ #K := le_of_lt (Cardinal.cantor #K)
      _ = #J := by simp [J]
  obtain ⟨D, hDdense, hDcard⟩ := exists_dense_subset_cube (K := K)
  refine ⟨J → unitInterval, inferInstance, inferInstance, inferInstance,
    hasWeakDensityLe_of_dense hDdense (hKcard ▸ hDcard), ?_⟩
  intro X _ _ _ ⟨ι, ℬ, hιcard, hℬcent, hℬpi⟩
  let Φ : RegOpen X → Set ι := fun R ↦ {i : ι | ∃ U ∈ ℬ i, U ⊆ R.val}
  have hΦinj : Function.Injective Φ := by
    intro R₁ R₂ hEq
    have hsub_cl : ∀ A B : RegOpen X, Φ A = Φ B → A.val ⊆ closure B.val := by
      intro A B hAB x hxA
      rw [mem_closure_iff]
      intro W hWo hxW
      obtain ⟨i, U, hUℬ, hUsub⟩ := hℬpi (W ∩ A.val) (hWo.inter (isOpen_regOpen A)) ⟨x, hxW, hxA⟩
      have hiA : i ∈ Φ A := ⟨U, hUℬ, hUsub.trans inter_subset_right⟩
      have hiB : i ∈ Φ B := hAB ▸ hiA
      obtain ⟨U', hU'ℬ, hU'sub⟩ := hiB
      classical
      have hFsub : (↑({U, U'} : Finset (Set X)) : Set (Set X)) ⊆ ℬ i := by
        intro S hS
        simp only [Finset.coe_insert, Finset.coe_singleton, mem_insert_iff,
          mem_singleton_iff] at hS
        rcases hS with rfl | rfl <;> assumption
      obtain ⟨y, hy⟩ := (hℬcent i).2 {U, U'} hFsub
      have hyU : y ∈ U := mem_iInter₂.mp hy U (by simp)
      have hyU' : y ∈ U' := mem_iInter₂.mp hy U' (by simp)
      exact ⟨y, (hUsub hyU).1, hU'sub hyU'⟩
    have hcl_eq : closure R₁.val = closure R₂.val := Subset.antisymm
      (closure_minimal (hsub_cl R₁ R₂ hEq) isClosed_closure)
      (closure_minimal (hsub_cl R₂ R₁ hEq.symm) isClosed_closure)
    apply Subtype.ext
    rw [← R₁.property, ← R₂.property, hcl_eq]
  have hRegCard : #(RegOpen X) ≤ #J := by
    calc
      #(RegOpen X) ≤ #(Set ι) := Cardinal.mk_le_of_injective hΦinj
      _ = (2 : Cardinal.{0}) ^ #ι := Cardinal.mk_set
      _ ≤ (2 : Cardinal.{0}) ^ #K := Cardinal.power_le_power_left (by norm_num) (hKcard ▸ hιcard)
      _ = #J := by simp [J]
  exact exists_isEmbedding_cube_of_mk_regOpen_le hRegCard

end TopologyByExample.OpenProblems.Solutions.TbeOp4553
