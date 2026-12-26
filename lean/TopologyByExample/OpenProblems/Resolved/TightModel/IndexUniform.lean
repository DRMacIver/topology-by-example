/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.LocalIndex

/-!
# One subsequence for every branch

We apply the submodel argument to Dow and Tall's simultaneous
convergence problem. The only hypotheses on the tests are that
they persist on subcones and after indices are deleted modulo
finite, and that on any cone the test works somewhere after
some thinning. No continuum hypothesis is needed.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead

namespace Indices

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B X Y L U W T R I f g a b x y z k m n p q r s t α β δ θ K : ZFSet.{u}}

open PPointLimit

/-- A thinning test with the two monotonicity properties. -/
structure Thinning (T : ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The test is definable from ground parameters. -/
  formula : Definable2 V P
  /-- Moving to a subcone preserves success. -/
  up : ∀ t ∈ T, ∀ s ∈ T, t ⊆ s → ∀ B ∈ pool V, P t B → P s B
  /-- Thinning an infinite index set modulo finite preserves success. -/
  down : ∀ t ∈ T, ∀ B ∈ pool V, P t B → ∀ A ∈ pool V, AlmostSub A B → P t A
  /-- Each infinite subsequence can be thinned on a smaller cone. -/
  dense : ∀ A ∈ pool V, ∀ t ∈ T, ∃ y ∈ T, t ⊆ y ∧ ∃ B ∈ pool V, B ⊆ A ∧ P y B

/-- A relation with dense refinements can be met on a common level
with a single index set, in the ground model. -/
theorem Thinning.uniform {P : ZFSet.{u} → ZFSet.{u} → Prop} (H : Thinning (V := V) T P)
    (hT : T ∈ V) (ht : IsBinarySouslinTreeIn V T) (ha : A ∈ pool V) :
    ∃ B ∈ pool V, B ⊆ A ∧ ∃ δ ∈ aleph1In V, ∀ t ∈ T, δ ⊆ dom t → P t B := by
  let U := pool V
  have hu : U ∈ V := pool_mem
  let R := ZFSet.sep (fun z ↦ ∃ y ∈ T, ∃ B ∈ U, z = ZFSet.pair y B ∧ P y B)
    (ZFSet.prod T U)
  have hr : R ∈ V := sep_mem_of_definable (by zfdef [H.formula]) (prod_mem hT hu)
  have he (s) (hs : s ∈ T) (X) (hx : X ∈ U) : ZFSet.pair s X ∈ R ↔ P s X := by
    constructor
    · intro h
      obtain ⟨-, _, _, _, _, he, hp⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact hp
    exact fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hx⟩, s, hs, X, hx, rfl, h⟩
  obtain ⟨θ, K, M, hk⟩ := model_for [T, U, R, A] (V := V) (by
    intro x hx
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · exact hT
    · exact hu
    · exact hr
    exact trans hu ha)
  have htk := hk T (by simp)
  have huk := hk U (by simp)
  have hrk := hk R (by simp)
  have hak := hk A (by simp)
  let δ := Model.height V K
  have hδ : δ ∈ aleph1In V := M.height_mem
  have hi : K ∩ U ∈ V := inter_mem M.elem.1 hu
  have adv (s) (hs : s ∈ level T δ) (X) (hx : X ∈ K ∩ U) :
      ∃ Y ∈ K ∩ U, Y ⊆ X ∧ P s Y := by
    obtain ⟨hxk, hx⟩ := ZFSet.mem_inter.mp hx
    have hm (t) (ht : t ∈ T) (s) (hs : s ∈ T) (hle : t ⊆ s) (B) (hb : B ∈ U) :
        ZFSet.pair t B ∈ R → ZFSet.pair s B ∈ R :=
      fun h ↦ (he _ hs _ hb).mpr (H.up _ ht _ hs hle _ hb ((he _ ht _ hb).mp h))
    have hd (t) (ht : t ∈ T) : ∃ y ∈ T, t ⊆ y ∧ Works R U X y := by
      obtain ⟨y, hy, hty, B, hb, hbx, hp⟩ := H.dense _ hx t ht
      exact ⟨y, hy, hty, B, hb, hbx, (he _ hy _ hb).mpr hp⟩
    obtain ⟨B, hb, hbx, hp⟩ := local_choice M ht htk hrk huk hxk hm hd hs
    exact ⟨B, hb, hbx, (he _ (ZFSet.mem_sep.mp hs).1 _ (ZFSet.mem_inter.mp hb).2).mp hp⟩
  obtain ⟨B, hb, hba, h⟩ := diagonal hi (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
    (ZFSet.mem_inter.mpr ⟨hak, ha⟩) (level_mem hT hδ) (level_count hT ht hδ)
    (level_nonempty hT ht hδ) H.formula adv
  refine ⟨B, hb, hba, δ, hδ, ?_⟩
  intro t ht' hdt
  obtain ⟨s, hs, hd, hst⟩ := TreePoset.exists_restrict ht ht' hδ hdt
  obtain ⟨X, hx, hp, hbx⟩ := h s (ZFSet.mem_sep.mpr ⟨hs, hd⟩)
  exact H.up _ hs _ ht' hst _ hb
    (H.down _ hs _ (ZFSet.mem_inter.mp hx).2 hp _ hb hbx)

end Indices

end TopologyByExample.Forcing.LevelSelection
