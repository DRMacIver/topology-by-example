/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# A predetermined CPA strategy under CH

Use the empty iteration and a constant function at each inning, enumerating
Cantor space. A positive reply must be nonempty.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal
namespace TopologyByExample.OpenProblems.Resolved.CpaEnumeration
open PorterWoodsMonkSetTheory

private theorem positive_nonempty {w : CountableWellOrder} {A : Set (w.carrier → ℕ → Bool)}
    (h : ¬ InCountableFubiniIter w A) : A.Nonempty := by
  by_contra hempty
  exact h ⟨fun _ _ ↦ ∅, fun _ _ ↦ countable_empty, fun x _ hx ↦ hempty ⟨x, hx⟩⟩

/-- TBE-OP-1321 holds under CH by enumerating Cantor space. -/
public theorem op1321 (h : continuum.{0} = ℵ₁) :
    CPAGameForCountableIdealPlayerIWinEquivCH := by
  have hc : #(ℕ → Bool) = #TopologyByExample.OmegaOne := by
    simp only [mk_arrow, lift_id, mk_nat, mk_bool, two_power_aleph0, h,
      OrdinalCardinalities.omegaOne]
  obtain ⟨e⟩ := Cardinal.eq.mp hc.symm
  let w : CountableWellOrder := ⟨∅, inferInstance, inferInstance⟩
  refine ⟨fun _ ↦ h, fun _ ↦ ⟨TopologyByExample.OmegaOne, inferInstance, inferInstance,
    OrdinalCardinalities.omegaOne, fun a ↦ le_aleph0_iff_set_countable.mpr
      (TopologyByExample.OmegaOne.countable_Iio a),
    fun a _ ↦ ⟨w, univ, fun _ ↦ e a⟩, ?_, ?_⟩⟩
  · intro a hist
    refine ⟨?_, ?_, ?_⟩
    · exact fun _ ho _ _ ↦ ho _ isOpen_univ
    · rintro ⟨σ, -, hs⟩
      exact hs (fun _ _ ↦ false) (fun γ ↦ (notMem_empty γ.val γ.property).elim) (mem_univ _)
    · intro U ho
      exact fun _ hopen _ _ ↦ hopen _ (ho.preimage continuous_const)
  · intro play valid c
    obtain ⟨a, rfl⟩ := e.surjective c
    obtain ⟨he, -, hn, -⟩ := valid a
    obtain ⟨x, hx⟩ := positive_nonempty hn
    exact ⟨a, he, x, hx, rfl⟩

end TopologyByExample.OpenProblems.Resolved.CpaEnumeration
