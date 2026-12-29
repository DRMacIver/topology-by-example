/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitReserve.Copies
public import TopologyByExample.Forcing.Orbit.Rule
import TopologyByExample.Forcing.FormulaMeta.Apply

/-!
# Fitting the reserved orders into the iteration

Products for the first three tasks survive forcing with any ccc order.
Use a free product only if it passes all the indicated product tests.
The remaining stages visit prescribed preorders with invariant labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitReserve

open TransitiveModel OrbitProduct

variable {V : Set ZFSet.{u}} {I R S X w : ZFSet.{u}}

open TreePoset CaptureFormula

/-- When the flag is zero the free stage can be used, subject to
preserving all the preorders reserved for later. -/
@[expose] def Allowed (V : Set ZFSet.{u}) (I t X R : ZFSet.{u}) : Prop :=
  t = ∅ ∧ ∀ S ∈ X, Linked V I R S

theorem uniform_allowed : Uniform.{u} fun V _ ρ ↦ Allowed V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold Allowed
  uform_auto [uniform_linked]

/-- Possible decisions at a stage with proposed order `R`. -/
@[expose] def Decision (V : Set ZFSet.{u}) (I t X w d α k R S : ZFSet.{u}) : Prop :=
  ((α = ∅ ∨ k ∈ zfNat 3) ∧ S = R) ∨
    (α ≠ ∅ ∧ k = zfNat 3 ∧ ((Allowed V I t X R ∧ S = R) ∨
      (¬ Allowed V I t X R ∧ S = ZFSet.prod I I))) ∨
    (α ≠ ∅ ∧ k ∉ zfNat 4 ∧ S = copy I w (apply d α))

theorem uniform_decision : Uniform.{u} fun V _ ρ ↦
    Decision V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) := by
  have ht : Term.{u} fun _ _ ρ ↦ copy (ρ 0) (ρ 1) (ρ 2) := by
    refine Term.of_mem (fun _ _ _ h ↦ copy_mem (h 0) (h 1) (h 2)) ?_
    simp only [copy, ZFSet.mem_pairSep]
    uform_auto
  unfold Decision
  uform_auto [uniform_allowed, ht]

theorem Decision.first {t d α k : ZFSet.{u}} (h : Decision V I t X w d α k R S)
    (hs : α = ∅ ∨ k ∈ zfNat 3) : S = R := by
  rcases h with ⟨-, h⟩ | ⟨hn, rfl, -⟩ | ⟨hn, hk, -⟩
  · exact h
  · exact (hs.elim hn (ZFSet.mem_irrefl _)).elim
  exact (hs.elim hn (fun hm ↦ hk (ZFSet.mem_insert_of_mem _ hm))).elim

theorem Decision.third {t d α : ZFSet.{u}} (h : Decision V I t X w d α (zfNat 3) R S)
    (hn : α ≠ ∅) : (Allowed V I t X R ∧ S = R) ∨
      (¬ Allowed V I t X R ∧ S = ZFSet.prod I I) := by
  rcases h with ⟨hs, -⟩ | ⟨-, -, h⟩ | ⟨-, hk, -⟩
  · exact (hs.elim hn (ZFSet.mem_irrefl _)).elim
  · exact h
  exact (hk (ZFSet.mem_insert _ _)).elim

theorem Decision.last {t d α k : ZFSet.{u}} (h : Decision V I t X w d α k R S)
    (hn : α ≠ ∅) (hk : k ∉ zfNat 4) : S = copy I w (apply d α) := by
  rcases h with ⟨hs, -⟩ | ⟨-, rfl, -⟩ | ⟨-, -, h⟩
  · exact (hs.elim hn (fun hm ↦ hk (ZFSet.mem_insert_of_mem _ hm))).elim
  · exact (hk (ZFSet.mem_insert _ _)).elim
  exact h

end TopologyByExample.Forcing.OrbitReserve
