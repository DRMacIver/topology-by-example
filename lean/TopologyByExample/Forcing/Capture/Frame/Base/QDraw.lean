/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.QColour

/-!
# Drawing from the first finitely many prescriptions

At cutoff `q` we use the first `q` prescriptions from a countable family,
drawing one piece for each. The index sets themselves need not be
configurations. We use a countable union in the model to obtain a single
test on triples of configurations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel


open Trace CreatureQSet CreatureQSet.Params PartitionForcing
open Filter (atTop)

namespace Coding

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {S X B Y a δ z q i j l d e O : ZFSet.{u}} {D : Params M}
  {R T U : ZFSet.{u} → Prop}

variable {w H p α ξ : ZFSet.{u}}
variable {r : ZFSet.{u}}

/-- At cutoff `q` use the prescriptions numbered below `q`. -/
def Draw (V : Set ZFSet.{u}) [TransitiveModel V] (D : Params M)
    (Y e H δ r z q w : ZFSet.{u}) : Prop :=
  ∃ a ∈ b3FinSubsetsIn V δ, (∃ i ∈ q, row r a i) ∧ Chosen V D Y e H a z q w

/-- Pack a draw from a single prescription as a test on one configuration. -/
def Packed (V : Set ZFSet.{u}) [TransitiveModel V] (D : Params M)
    (S Y e H r a x : ZFSet.{u}) : Prop :=
  ∃ z ∈ S, ∃ q ∈ S, ∃ w ∈ S, x = ZFSet.pair z (ZFSet.pair q w) ∧
    (∃ i ∈ q, row r a i) ∧ Chosen V D Y e H a z q w

/-- Measurability after taking the countable union. -/
theorem draw_test (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (D : Params M) (hy : Y ∈ V) (he : e ∈ V) (hi : IsInjection (pool V) ZFSet.omega e)
    (hH : H ∈ B) (hδ : δ ∈ aleph1In V) (hr : r ∈ V)
    (hf : IsInjection (b3FinSubsetsIn V δ) ZFSet.omega r) :
    Ternary S B (Draw V D Y e H δ r) := by
  have h := F.alg
  have hS := hs.domain
  have hh := trans hs.tests hH
  have hp := pool_mem (V := V)
  have hd := trans aleph1In_mem hδ
  have ha := b3FinSubsetsIn_mem hd
  have hu : Definable2 V (Packed V D S Y e H r) := by
    unfold Packed Chosen first OptionAt row
    zfdef [accept_def hmv D hy]
  have ht := hs.union ha (fin_countable hd (isCountableIn_of_mem_aleph1In hδ)) hu (by
    intro a ha'
    obtain ⟨i, hir, -⟩ := hf.1.2 a ha'
    have his := h.nat (ZFSet.pair_mem_prod.mp (hf.1.1 hir)).2
    have hh : Unary S B (fun q ↦ ∃ k ∈ q, row r a k) := by
      refine Read.of_iff h.toDomain (Read.mem h (.const his) (.var 0)) fun ρ _ ↦ ?_
      exact ⟨fun h ↦ ⟨i, h, hir⟩, fun ⟨k, hk, hkr⟩ ↦
        (isFunction_of_isFunc hf.1).2 a k i hkr hir ▸ hk⟩
    have hc := chosen_test hmv F hs D hy he hi hH (trans ha ha')
    apply Unary.test
    unfold Packed
    trace_def h [hh, hc])
  refine Read.of_iff h.toDomain ((ht.unary h).app
    (.pair (.var 0) (.pair (.var 1) (.var 2)))) fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨a, ha, z, -, q, -, w, -, heq, hr, hw⟩
    obtain ⟨rfl, heq'⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
    exact ⟨a, ha, hr, hw⟩
  · rintro ⟨a, ha, hr, hw⟩
    exact ⟨a, ha, _, hρ 0, _, hρ 1, _, hρ 2, rfl, hr, hw⟩

/-- Use all letters in the pieces drawn at this cutoff. -/
def sample (V : Set ZFSet.{u}) [TransitiveModel V] (D : Params M)
    (Y e H δ r z q l : ZFSet.{u}) : Prop :=
  ∃ j ∈ ZFSet.omega, ∃ O ∈ b3FinSubsetsIn V ZFSet.omega,
    Draw V D Y e H δ r z q (ZFSet.pair j O) ∧ ∃ d ∈ O, Paired j d l

/-- Membership in the sample is measurable. -/
theorem sample_test (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (D : Params M) (hy : Y ∈ V) (he : e ∈ V) (hi : IsInjection (pool V) ZFSet.omega e)
    (hH : H ∈ B) (hδ : δ ∈ aleph1In V) (hr : r ∈ V)
    (hf : IsInjection (b3FinSubsetsIn V δ) ZFSet.omega r) :
    Ternary S B (sample V D Y e H δ r) := by
  have h := F.alg
  have hω := F.naturals
  have ho := hs.countable h (b3FinSubsetsIn_mem omega_mem)
    (fin_countable omega_mem isCountableIn_omega) (fin_sub V h.toDomain)
  unfold sample
  trace_def h [draw_test hmv F hs D hy he hi hH hδ hr hf, paired_test h hs]

/-- Each requested prescription contributes its chosen piece at all late cutoffs. -/
theorem sample_tail (hc : Closed V D S Y e H δ) (hz : z ∈ S) (hd : δ ∈ V)
    (hf : IsInjection (b3FinSubsetsIn V δ) ZFSet.omega r)
    (ht : ∀ a, Small δ a → ∀ n : ℕ, ∃ j O,
      Chosen V D Y e H a z (zfNat n) (ZFSet.pair (zfNat j) O))
    (hh : ∀ᶠ n in atTop, ∀ l ∈ ZFSet.omega, sample V D Y e H δ r z (zfNat n) l → R l) :
    Large D Y R := by
  refine hc.large hz fun a ha ↦ ?_
  have ha' := (fin_iff hd).mpr ha
  obtain ⟨i, hir, -⟩ := hf.1.2 a ha'
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hf.1.1 hir)).2
  filter_upwards [hh, Filter.eventually_gt_atTop i] with n hn hi
  obtain ⟨j, O, hw⟩ := ht a ha n
  refine ⟨j, O, hw, fun d h ↦ hn _ (letter_mem j d) ?_⟩
  exact ⟨_, zfNat_mem_omega j, O, hw.piece.2.1,
    ⟨a, ha', ⟨_, zfNat_mem_iff.mpr hi, hir⟩, hw⟩, _, h,
    ⟨zfNat_mem_omega _, zfNat_mem_omega _, letter_mem _ _, rfl⟩⟩

end Coding

end TopologyByExample.Forcing.Capture
