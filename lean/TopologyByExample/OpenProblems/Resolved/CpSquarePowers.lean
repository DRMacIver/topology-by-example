/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.JournalFollowUps
import TopologyByExample.OpenProblems.Resolved.CompactHereditaryCardinals

/-!
# From squares of pointwise function spaces to finite powers

The `n`-th power of `Cₚ(X)` is the pointwise function space on the sum of `n` copies
of `X`. If a hereditary property passes from each such function space to its square,
it passes to every finite power. This identifies the two finite-power questions
TBE-OP-1856 and TBE-OP-2273 with the square questions TBE-OP-11242 and TBE-OP-11243.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CpSquarePowers

open CpTheoryAndFunctionSpaces JournalFollowUps Solutions.CompactHereditaryCardinals

private def split (X : Type) [TopologicalSpace X] (n : ℕ) :
    CpSpace (Fin n × X) ≃ₜ (Fin n → CpSpace X) where
  toFun f i := ⟨fun x ↦ f.val (i, x), f.property.comp (continuous_const.prodMk continuous_id)⟩
  invFun g := ⟨fun p ↦ (g p.1).val p.2, continuous_prod_of_discrete_left.mpr fun i ↦
    (g i).property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by
    refine continuous_pi fun i ↦ Continuous.subtype_mk ?_ _
    exact continuous_pi fun x ↦ (continuous_apply (i, x)).comp
      (show Continuous (fun f : CpSpace (Fin n × X) ↦ f.val) from continuous_subtypeVal)
  continuous_invFun := by
    refine Continuous.subtype_mk ?_ _
    exact continuous_pi fun p ↦ (continuous_apply p.2).comp
      ((show Continuous (fun f : CpSpace X ↦ f.val) from continuous_subtypeVal).comp
        (continuous_apply p.1))

private theorem step (Y : Type) [TopologicalSpace Y] (n : ℕ) :
    ∃ f : (Fin (n + 2) → Y) → (Fin (n + 1) → Y) × (Fin (n + 1) → Y), IsEmbedding f := by
  let f := fun u : Fin (n + 2) → Y ↦ (fun _ : Fin (n + 1) ↦ u 0, fun i : Fin (n + 1) ↦ u i.succ)
  let g := fun p : (Fin (n + 1) → Y) × (Fin (n + 1) → Y) ↦
    Fin.cons (α := fun _ : Fin (n + 2) ↦ Y) (p.1 0) p.2
  have h : Function.LeftInverse g f := by
    intro u
    funext i
    cases i using Fin.cases <;> simp [g, f]
  refine ⟨f, h.isEmbedding (continuous_pi fun i ↦ ?_) ?_⟩
  · cases i using Fin.cases with
    | zero =>
      simp only [g, Fin.cons_zero]
      exact (continuous_apply 0).comp continuous_fst
    | succ i =>
      simp only [g, Fin.cons_succ]
      exact (continuous_apply i).comp continuous_snd
  · exact (continuous_pi fun _ ↦ continuous_apply 0).prodMk
      (continuous_pi fun i ↦ continuous_apply i.succ)

private theorem finitePowers (P : ∀ Y : Type, [TopologicalSpace Y] → Prop)
    (pull : ∀ {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z] {f : Y → Z},
      IsEmbedding f → P Z → P Y)
    (sq : ∀ (Y : Type) [TopologicalSpace Y], T35Space Y → Nonempty Y →
      P (CpSpace Y) → P (CpSpace Y × CpSpace Y))
    (X : Type) [TopologicalSpace X] [T35Space X] (hx : P (CpSpace X)) (n : ℕ) :
    P (Fin n → CpSpace X) := by
  have trivialPower (m : ℕ) [Subsingleton (Fin m → CpSpace X)] : P (Fin m → CpSpace X) := by
    let z : CpSpace X := ⟨fun _ ↦ 0, continuous_const⟩
    have h : Function.LeftInverse (fun _ : CpSpace X ↦ fun _ : Fin m ↦ z)
        (fun _ : Fin m → CpSpace X ↦ z) := fun _ ↦ Subsingleton.elim _ _
    exact pull (h.isEmbedding continuous_const continuous_const) hx
  cases isEmpty_or_nonempty X with
  | inl h =>
    have : Subsingleton (CpSpace X) := by unfold CpSpace; infer_instance
    exact trivialPower n
  | inr h =>
    cases n with
    | zero => exact trivialPower 0
    | succ n =>
      induction n with
      | zero => exact pull (Homeomorph.piUnique fun _ : Fin 1 ↦ CpSpace X).isEmbedding hx
      | succ n ih =>
        let e := split X (n + 1)
        have hs := sq (Fin (n + 1) × X) inferInstance inferInstance (pull e.isEmbedding ih)
        obtain ⟨f, hf⟩ := step (CpSpace X) n
        exact pull (((e.prodCongr e).symm.isEmbedding).comp hf) hs

private theorem pullSpread {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]
    {f : Y → Z} (hf : IsEmbedding f) (h : topSpread Z ≤ ℵ₀) : topSpread Y ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro _ ⟨D, hd, rfl⟩
  have hb : BddAbove {κ : Cardinal.{0} | ∃ E : Set Z, IsDiscrete E ∧ #E = κ} := by
    refine ⟨#Z, ?_⟩
    rintro _ ⟨E, _, rfl⟩
    exact mk_set_le E
  rw [← mk_image_eq hf.injective]
  exact (le_csSup hb ⟨_, hd.image hf.isInducing, rfl⟩).trans h

/-- The finite-power and square versions of the countable spread question coincide. -/
public theorem spread : CpCountableSpreadFinitePowers ↔ CpSquareCountableSpread := by
  constructor
  · intro Xpow X _ ht _ hx
    exact pullSpread Homeomorph.finTwoArrow.symm.isEmbedding (Xpow X ht hx 2)
  · intro sq X _ ht hx n
    exact finitePowers (fun Y [_] ↦ topSpread Y ≤ ℵ₀) (fun hf ↦ pullSpread hf) sq X hx n

private theorem pullHL {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]
    {f : Y → Z} (hf : IsEmbedding f) (_ : HereditarilyLindelofSpace Z) :
    HereditarilyLindelofSpace Y :=
  ⟨fun _ _ ↦ hf.isLindelof_iff.mpr (HereditarilyLindelofSpace.isLindelof _)⟩

/-- The finite-power and square versions of hereditary Lindelöfness coincide. -/
public theorem hereditaryLindelof :
    CpHereditarilyLindelofFinitePowers ↔ CpSquareCountableHereditarilyLindelof := by
  constructor
  · intro Xpow X _ ht _ hx
    exact topHereditaryLindelof_le_aleph0_iff.mpr (pullHL
      Homeomorph.finTwoArrow.symm.isEmbedding
      (Xpow X ht (topHereditaryLindelof_le_aleph0_iff.mp hx) 2))
  · intro sq X _ ht hx n
    apply finitePowers (fun Y [_] ↦ HereditarilyLindelofSpace Y) (fun hf ↦ pullHL hf) _ X hx n
    intro Y _ hy hn hp
    exact topHereditaryLindelof_le_aleph0_iff.mp
      (sq Y hy hn (topHereditaryLindelof_le_aleph0_iff.mpr hp))

end TopologyByExample.OpenProblems.Resolved.CpSquarePowers
