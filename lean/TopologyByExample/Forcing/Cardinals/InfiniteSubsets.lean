/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountableUnions
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Countable choice supplies countably infinite subsets

Choose a finite subset of each prescribed size and take their union.
The choice and the resulting witness are internal to the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X : ZFSet.{u}}

/-- Arbitrarily large finite subsets exist without any choice principle. -/
theorem finite_subset_of_size (hx : X ∈ M) (hi : ¬ IsFiniteIn M X) (n : ℕ) :
    ∃ s ∈ finSubsetsIn M X, HasBijectionIn M (zfNat n) s := by
  induction n with
  | zero => exact ⟨∅, empty_mem_finSubsetsIn hx, hasBijectionIn_refl (empty_mem M)⟩
  | succ n ih =>
    obtain ⟨s, hs, hb⟩ := ih
    obtain ⟨hm, hsub, hf⟩ := (mem_finSubsetsIn hx).mp hs
    obtain ⟨x, hxx, hxs⟩ : ∃ x ∈ X, x ∉ s := by
      by_contra! h
      exact hi (isFiniteIn_of_subset hx hm (fun _ h' ↦ h _ h') hf)
    exact ⟨_, insert_mem_finSubsetsIn hx hxx hs,
      hasBijectionIn_insert_of_notMem hm (trans hx hxx) hxs hb⟩

theorem CountableChoiceIn.infinite_subset (hc : CountableChoiceIn M) (hx : X ∈ M)
    (hi : ¬ IsFiniteIn M X) :
    ∃ B ∈ M, B ⊆ X ∧ IsCountableIn M B ∧ ¬ IsFiniteIn M B := by
  obtain ⟨f, hf, he, h⟩ := hc.select omega_mem isCountableIn_omega (finSubsetsIn_mem hx)
    definable_hasBijectionIn (forall_mem_omega.mpr (finite_subset_of_size hx hi))
  let B := ZFSet.sUnion (ran f)
  have hm : B ∈ M := sUnion_mem (ran_mem hf)
  have hs : ran f ⊆ finSubsetsIn M X := by
    intro s h
    obtain ⟨n, hn⟩ := mem_ran.mp h
    exact (ZFSet.pair_mem_prod.mp (he.1 hn)).2
  refine ⟨B, hm, ?_, ?_, ?_⟩
  · intro x h
    obtain ⟨s, hsr, hxs⟩ := ZFSet.mem_sUnion.mp h
    exact subset_of_mem_finSubsetsIn hx (hs hsr) hxs
  · refine hc.unions _ (ran_mem hf) (isCountableIn_ran_of_isFunc_omega hf he) ?_
    intro s hsr
    exact isCountableIn_of_finite (trans (ran_mem hf) hsr) (finite_of_mem_finSubsetsIn hx (hs hsr))
  · rintro ⟨n, hb⟩
    let k := zfNat.{u} (n + 1)
    have hk : k ∈ ZFSet.omega := zfNat_mem_omega _
    have hr : apply f k ∈ ran f :=
      mem_ran.mpr ⟨k, pair_apply_mem (isFunction_of_isFunc he) ((dom_eq_of_isFunc he).symm ▸ hk)⟩
    have hkm := trans (ran_mem hf) hr
    obtain ⟨g, hg, hg', _⟩ := h k hk
    obtain ⟨d, hd, hd', _⟩ := hasBijectionIn_symm (zfNat_mem n) hm hb
    apply (isCardinalIn_zfNat (M := M) (n + 1)).2 _ (zfNat_mem_iff.mpr (Nat.lt_succ_self n))
    exact hasInjectionIn_trans (zfNat_mem _) hm (zfNat_mem _)
      (hasInjectionIn_trans (zfNat_mem _) hkm hm ⟨g, hg, hg'⟩
        (hasInjectionIn_of_subset hkm fun _ h ↦ ZFSet.mem_sUnion.mpr ⟨_, hr, h⟩)) ⟨d, hd, hd'⟩

end TopologyByExample.Forcing
