/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementNodeAvoid
public import TopologyByExample.Forcing.Laver.AgreementNode

/-!
# A definable property of pure Laver extensions

The property used for fusion is avoidance at the stem off an
internally countable subset of the family. At each fixed level the
single-node thinning gives a pure extension with this property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.AgreementNode

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {X T U B Z t : ZFSet.{u}}

/-- A condition below `T` witnessing avoidance at its stem with an
internally countable exceptional subset of `X`. -/
def Good (M : Set ZFSet.{u}) [TransitiveModel M] (X T B Z V : ZFSet.{u}) : Prop :=
  ∃ t ∈ T, ((laverPoset M).Le V T ∧ IsLaverStem V t) ∧
    ∃ C ∈ powersetIn M X, IsCountableIn M C ∧ ∀ x ∈ X, x ∉ C → Avoid M B Z V t x

/-- The pure-extension property is definable in the model. -/
theorem definable_good (hX : X ∈ M) (hT : IsLaverTree M T) (hB : B ∈ M) (hZ : Z ∈ M) :
    Definable1 M (Good M X T B Z) :=
  DefinablePred.bex_const trans hT.1 ((definable2_laver_le_stem hT).and
    (DefinablePred.bex_const trans (powersetIn_mem hX)
      ((definable1_isCountableIn (M := M)).and (DefinablePred.ball_const trans hX
        ((Delta0Pred.mem nonempty 0 1).not.toDefinable.imp (definable_avoid hB hZ 3 2 0))))))

/-- At any stem, decisions of bounded width on the children give a
pure extension witnessing the property used for fusion. -/
theorem exists_good {b : ZFSet.{u}} (hX : X ∈ M) (hsub : X ⊆ omegaFunsIn M)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hU : (laverPoset M).Le U T) (ht : IsLaverStem U t)
    (hb : b ∈ ZFSet.omega) (hB : B ∈ M) (hZ : Z ∈ M)
    (h : ∀ k ∈ ZFSet.omega, snoc t k ∈ U →
      ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V (snoc t k) ∧
        ∃ a ∈ B, HasInjectionIn M a b ∧
          ZFSet.pair (dom t) (ZFSet.pair V (ZFSet.pair k a)) ∈ Z) :
    ∃ V, (laverPoset M).Le V U ∧ IsLaverStem V t ∧ Good M X T B Z V := by
  obtain ⟨hu, -, hut⟩ := laverPoset_le_iff.mp hU
  let D := ZFSet.sep (fun p ↦ ZFSet.pair (dom t) p ∈ Z) (ran Z)
  have hd : Definable1 M (fun p ↦ ZFSet.pair (dom t) p ∈ Z) :=
    ((Delta0Pred.pair_mem_const trans nonempty hZ 0 1).spec
      (dom_mem (trans hu.1 ht.1))).toDefinable
  have hD : D ∈ M := sep_mem_of_definable hd (ran_mem hZ)
  obtain ⟨V, hV, hv, C, hC, hc, hw, hmiss⟩ :=
    thin hX hsub hbd hsep hu ht hb hB hD fun k hk hu ↦ by
      obtain ⟨W, hW, hs, a, ha, hba, he⟩ := h k hk hu
      exact ⟨W, hW, hs, a, ha, hba, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, he⟩, he⟩⟩
  have hbM := trans (M := M) omega_mem hb
  have hcnt : IsCountableIn M C :=
    isCountableIn_of_hasInjectionIn hC hbM hw
      (hasInjectionIn_of_subset hbM (isOrdinal_omega.isTransitive _ hb))
  refine ⟨V, hV, hv, t, hut ht.1, ⟨hV.trans hU, hv⟩, C, (mem_powersetIn hX).mpr
    ⟨hC, hc⟩, hcnt, fun x hx hcx ↦ (avoid_iff (hsub hx)).mpr ?_⟩
  obtain ⟨N, hN, hn⟩ := hmiss x hx hcx
  refine ⟨N, hN, fun k hk hnk hu ↦ ?_⟩
  obtain ⟨W, hW, hs, a, ha, he, hi⟩ := hn k hk hnk hu
  exact ⟨W, hW, hs, a, ha, (ZFSet.mem_sep.mp he).2, hi⟩

end TopologyByExample.Forcing.AgreementNode
