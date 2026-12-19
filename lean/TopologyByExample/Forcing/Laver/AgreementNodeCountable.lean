/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer008
public import TopologyByExample.Forcing.Internal.Selector

/-!
# Collecting a countable set of exceptions

For a definable relation, internally countably many statements each
true outside an internally countable exceptional set hold together
outside a single such set. The internal selector matters when the model
is not closed under arbitrary countable sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.AgreementNode

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- An internally countable family of definable tests on `X`, each true
off an internally countable set, has one common countable exceptional set
in the model. -/
theorem uniform_exceptions {I X : ZFSet.{u}} {Q : ZFSet.{u} → ZFSet.{u} → Prop}
    (hX : X ∈ M) (hI : I ∈ M) (hi : IsCountableIn M I) (hq : Definable2 M Q)
    (he : ∀ i ∈ I, ∃ C ∈ M, C ⊆ X ∧ IsCountableIn M C ∧
      ∀ x ∈ X, x ∉ C → Q i x) :
    ∃ C ∈ M, C ⊆ X ∧ IsCountableIn M C ∧ ∀ x ∈ X, x ∉ C → ∀ i ∈ I, Q i x := by
  let P (i C : ZFSet.{u}) := IsCountableIn M C ∧ ∀ x ∈ X, x ∉ C → Q i x
  have hp : Definable2 M P :=
    ((definable1_isCountableIn (M := M)).reindex fun _ ↦ 1).and
      (DefinablePred.ball_const trans hX
        ((Delta0Pred.mem nonempty 0 2).not.toDefinable.imp
          (hq.reindex (fun | 0 => 1 | _ => 0))))
  obtain ⟨F, hF, hf, hsel⟩ := exists_selector_of_definable hI (powersetIn_mem hX) hp
    fun i hi ↦ by
      obtain ⟨C, hC, hc, hr⟩ := he i hi
      exact ⟨C, (mem_powersetIn hX).mpr ⟨hC, hc⟩, hr⟩
  have hfn := isFunction_of_isFunc hf
  have hfr : ZFSet.IsFunc I (ran F) F := dom_eq_of_isFunc hf ▸ hfn.isFunc_dom_ran
  have hr : IsCountableIn M (ran F) := by
    refine isCountableIn_of_hasSurjectionIn (ran_mem hF) hI ⟨F, hF, hfr, ?_⟩ hi
    intro C hc
    obtain ⟨i, hi⟩ := mem_ran.mp hc
    exact ⟨i, (ZFSet.pair_mem_prod.mp (hf.1 hi)).1, hi⟩
  refine ⟨ZFSet.sUnion (ran F), sUnion_mem (ran_mem hF), ?_,
    isCountableIn_sUnion_of_isCountableIn (ran_mem hF) hr ?_, fun x hx hxc i hii ↦ ?_⟩
  · intro x hx
    obtain ⟨C, hc, hx⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨i, hi⟩ := mem_ran.mp hc
    exact ((mem_powersetIn hX).mp (ZFSet.pair_mem_prod.mp (hf.1 hi)).2).2 hx
  · intro C hc
    obtain ⟨i, hi⟩ := mem_ran.mp hc
    rw [← apply_eq_of_mem hfn hi]
    exact (hsel i (ZFSet.pair_mem_prod.mp (hf.1 hi)).1).1
  exact (hsel i hii).2 x hx fun hmem ↦
    hxc (ZFSet.mem_sUnion.mpr ⟨_, apply_mem_codomain hfr hii, hmem⟩)

end TopologyByExample.Forcing.AgreementNode
