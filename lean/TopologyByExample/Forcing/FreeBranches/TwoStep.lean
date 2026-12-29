/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Evaluation
public import TopologyByExample.Forcing.Preservation.Closed
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.ProperPreservation.Tests

/-!
# Local tests after countably closed forcing

Evaluate a table in the first extension and code its tests there by a subset of
`ω × ω`. Countable closure puts this code in the ground model. Since it works at every
first coordinate in the generic filter, a condition in that filter makes it work at
every stronger first coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel RowHitting ProperPreservation

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {Q : ForcedPosetData M P}
  {D e r : ZFSet.{u}}

private theorem tests_in_ground (hP : IsCountablyClosedIn M.carrier P) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (hQ : HasTests (M.extend P hG).carrier (Q.eval hG) e r)
    (he : e ∈ M.carrier) (hD : D ∈ M.carrier) (ht : SetTable (twoStepPoset M P Q) e D) :
    ∃ B ∈ M.carrier, B ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
      ∀ p ∈ G, ∀ σ ∈ Q.B, ZFSet.pair p σ ∈ twoStepP M P Q →
        ∀ H ∈ M.carrier, Passes ZFSet.omega e r B H →
          Answer (twoStepP M P Q) (twoStepPoset M P Q).le D H (ZFSet.pair p σ) := by
  obtain ⟨D', hD', ht', hlift⟩ := exists_evaluated_table hG he hD ht
  obtain ⟨B, hB, hBs, hBt⟩ :=
    IndexedRows.HasTests.exists_code (J := ZFSet.omega) hQ hD' ht'
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hh := ((isCountablyClosedIn_iff_isSigmaClosed P).mp hP).sequences hG
  have hc := isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega
  have hm : B ∈ powersetIn M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega) := by
    rw [← hh.powersetIn_eq omega_mem_aleph1In (prod_mem hw hw) hc]
    exact (mem_powersetIn (hh.subset (prod_mem hw hw))).mpr ⟨hB, hBs⟩
  refine ⟨B, ((mem_powersetIn (prod_mem hw hw)).mp hm).1, hBs,
    fun p hp σ hσ h H hH hpass ↦ hlift p hp σ hσ h H ?_⟩
  exact hBt M.carrier hh.subset H hH hpass.1 hpass.2.1 hpass.2.2 _
    (TwoStep.eval_mem hG h hp)

/-- A countably closed first step and global tests in the second step give local tests
in the two-step order. -/
theorem localTests_twoStepPoset (hP : IsCountablyClosedIn M.carrier P)
    (hQ : ∀ G (hG : IsGeneric P G), HasTests (M.extend P hG).carrier (Q.eval hG) e r)
    (he : e ∈ M.carrier) (hr : r ∈ M.carrier) :
    LocalTests M.carrier (twoStepPoset M P Q).P (twoStepPoset M P Q).le e r := by
  intro D hD ht c hc
  obtain ⟨a, τ, rfl⟩ := TwoStep.pair_of_mem hc
  obtain ⟨G, hG, ha⟩ := exists_generic M P (mem_twoStepP.mp hc).1
  obtain ⟨B, hB, hBs, hBt⟩ := tests_in_ground hP hG (hQ G hG) he hD ht
  let Good (p : ZFSet.{u}) := ∀ σ ∈ Q.B, ∀ z ∈ twoStepP M P Q, z = ZFSet.pair p σ →
    ∀ H ∈ M.carrier, Passes ZFSet.omega e r B H →
      Answer (twoStepP M P Q) (twoStepPoset M P Q).le D H z
  have hd : Definable1 M.carrier fun p ↦ ¬ Good p := by
    have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
    have := Q.B_mem
    have := twoStepP_mem M P Q
    have := (twoStepPoset M P Q).le_mem
    unfold Good Passes Answer
    zfdef
  obtain ⟨a', ha', hl, h⟩ := hG.exists_decides ha hd
  have hg : Good a' := by
    rintro σ hσ z hz rfl
    exact hBt a' ha' σ hσ hz
  have hh := h.resolve_left (not_not.mpr hg)
  have hle := TwoStep.strengthen hc hl
  refine ⟨_, hle.mem_left, hle, B, hB, fun _ hz ↦ ZFSet.mem_prod.mp (hBs hz),
    fun x hx hxx ↦ ?_⟩
  obtain ⟨p, σ, rfl⟩ := TwoStep.pair_of_mem hx
  obtain ⟨hp, hσ, -⟩ := mem_twoStepP.mp hx
  exact (not_not.mp (hh p hp (twoStepPoset_le_iff.mp hxx).2.2.1)) σ hσ _ hx rfl

end TopologyByExample.Forcing.FreeBranches
