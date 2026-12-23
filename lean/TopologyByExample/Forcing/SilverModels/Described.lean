/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Formula
public import TopologyByExample.Forcing.SilverModels.Poset
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.PartitionForcing.Hereditary

/-!
# Silver forcing with small names

In the iteration of Silver forcing given by the bounded formulas, every subset of the product of the
set of cells and the preceding forcing is a name for a condition. Such names can have size `ℵ₂`.
The constructions of an uncountable `Q`-set need an iteration whose conditions are small, so we
define the iteration again with nice names.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Silver

open TransitiveModel ProperIteration BoundedQSet
open PartitionForcing

/-- The parameters in the formula for Silver forcing. -/
@[expose] noncomputable def parameters : ℕ → ZFSet.{u}
  | 2 => base
  | 3 => cells
  | 4 => ZFSet.omega
  | _ => zfNat 2

/-- With the parameters, the formula expresses the order of Silver forcing. -/
theorem test_iff (M : CTM.{u}) (c g σ τ : ZFSet.{u}) :
    (silverBounded M).Test (assign parameters c g σ τ ∘ fun i ↦ min i 5) ↔
      (silverBounded M).Order σ τ := by
  have h : (fun i ↦ (assign parameters c g σ τ ∘ fun i ↦ min i 5) (i + 3)) =
      (silverBounded M).env := by
    funext i
    rcases i with _ | _ | i
    · rfl
    · rfl
    · have : min (i + 2 + 3) 5 = 5 := by omega
      simp only [Function.comp_apply, this]
      rfl
  unfold BoundedPoset.Test
  rw [h]
  exact Iff.rfl

/-- Silver forcing is given by one formula in all models. -/
@[expose] noncomputable def silverDescribed (M : CTM.{u}) : Described M.carrier where
  form := fun _ ρ ↦ (silverBounded M).Test (ρ ∘ fun i ↦ min i 5)
  par := parameters
  X := cells
  one := ∅
  pure := ((silverBounded M).test_def.reindex fun i ↦ min i 5).toPureFormula
  par_mem := fun i ↦ by
    have h2 : zfNat.{u} 2 ∈ M.carrier := trans omega_mem (zfNat_mem_omega 2)
    unfold parameters
    split
    exacts [base_mem, cells_mem, omega_mem, h2]
  X_mem := cells_mem
  one_mem := empty_mem _
  one_subset := ZFSet.empty_subset _
  poset := fun _ _ hN _ _ _ _ ↦ silver hN
  poset_one := fun _ _ _ _ _ _ _ ↦ rfl
  poset_subset := fun _ _ hN _ _ _ _ _ hp ↦ ((mem_silver hN).mp hp).2.1
  form_iff := fun _ _ hN c g _ _ σ hσ τ hτ ↦ (test_iff M c g σ τ).trans
    ((BoundedPoset.poset_le hN).trans ((and_iff_right hσ).trans (and_iff_right hτ))).symm

/-- The iteration of Silver forcing with nice names. -/
@[expose] noncomputable def niceSilver (M : CTM.{u}) : CSIterSpec M (aleph2In M.carrier) :=
  (silverDescribed M).spec (empty_mem M.carrier)

variable {M : CTM.{u}}

/-- The iterand is Silver forcing. -/
theorem supplies_niceSilver : Supplies (niceSilver M) fun N Q ↦
    ∃ h : M.carrier ⊆ N.carrier, Q = silver h :=
  (silverDescribed M).supplies_spec _ fun _ hN _ _ _ _ ↦ ⟨hN, rfl⟩

/-- The names of the conditions are small. -/
theorem niceSilver_small (γ : ZFSet.{u}) (P : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier P) (hs : P.P ⊆ PartitionForcing.Small M.carrier) :
    (niceSilver M).stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2 : zfNat.{u} 2 ⊆ ZFSet.omega :=
    isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)
  have hc := isCountableIn_prod hω hω (hasInjectionIn_of_subset hω fun _ h ↦ h)
    (hasInjectionIn_of_subset hω fun _ h ↦ h)
  have hsub : cells.{u} ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := fun z hz ↦ by
    obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, h2 hb⟩
  refine (silverDescribed M).names_small hcc hs (fun z hz ↦ ?_)
    (hasInjectionIn_trans cells_mem (prod_mem hω hω) aleph1In_mem
      (hasInjectionIn_of_subset cells_mem hsub) (hasInjectionIn_trans (prod_mem hω hω) hω
        aleph1In_mem hc (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1))))
  obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
  exact small_pair (small_trans omega_small hi) (small_trans omega_small hb)

end TopologyByExample.Forcing.Silver
